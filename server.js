const express = require('express')
const mysql = require('mysql2/promise')
const fs = require('fs')
const path = require('path')

const app = express()

const dbConfig = {
  host:     process.env.DB_HOST     || 'localhost',
  port:     process.env.DB_PORT     || 3306,
  database: process.env.DB_NAME     || '1234',
  user:     process.env.DB_USER     || 'root',
  password: process.env.DB_PASSWORD || '01019696239Aa'
}

function loadQueries() {
  const content = fs.readFileSync(path.join(__dirname, 'queries.sql'), 'utf8')
  const queries = {}
  const blocks = content.split(/-- Query (\d+):[^\n]*\n/)
  for (let i = 1; i < blocks.length; i += 2) {
    const id = parseInt(blocks[i])
    const body = blocks[i + 1].trim().replace(/;$/, '').trim()
    queries[id] = body
  }
  return queries
}

app.use(express.static(path.join(__dirname)))

app.get('/api/query/:id', async (req, res) => {
  const id = parseInt(req.params.id)
  const queryStr = loadQueries()[id]
  if (!queryStr) return res.status(404).json({ error: 'Query not found' })

  let conn
  try {
    conn = await mysql.createConnection(dbConfig)
    const statements = queryStr.split(';').map(s => s.trim()).filter(s => s.length > 0)

    let rows = []
    let columns = []
    let rowsAffected = 0

    for (const stmt of statements) {
      const [result, fields] = await conn.query(stmt)
      if (Array.isArray(result)) {
        rows = result
        columns = fields ? fields.map(f => f.name) : []
      } else {
        rowsAffected += result.affectedRows || 0
      }
    }

    res.json({ columns, rows, rowsAffected: columns.length === 0 ? rowsAffected : null })
  } catch (err) {
    res.status(500).json({ error: err.message })
  } finally {
    if (conn) conn.end()
  }
})

app.get('/api/counts', async (req, res) => {
  const tables = ['tbl_Customer','tbl_Manager','tbl_Supplier','tbl_Cashier','tbl_Product',
                   'tbl_Sale','tbl_Sale_Item','tbl_Payment','tbl_Purchase','tbl_Purchase_Item','tbl_Refund']
  let conn
  try {
    conn = await mysql.createConnection(dbConfig)
    const counts = {}
    await Promise.all(tables.map(async t => {
      const [[row]] = await conn.query(`SELECT COUNT(*) AS n FROM \`${t}\``)
      counts[t] = row.n
    }))
    res.json(counts)
  } catch (err) {
    res.status(500).json({ error: err.message })
  } finally {
    if (conn) conn.end()
  }
})

app.get('/api/table/:name', async (req, res) => {
  let conn
  try {
    conn = await mysql.createConnection(dbConfig)
    const name = req.params.name
    const [rows, fields] = await conn.query(`SELECT * FROM \`${name}\``)
    const columns = fields ? fields.map(f => f.name) : []
    res.json({ columns, rows })
  } catch (err) {
    res.status(500).json({ error: err.message })
  } finally {
    if (conn) conn.end()
  }
})

const PORT = process.env.PORT || 3000
app.listen(PORT, () => {
  console.log(`Running at http://localhost:${PORT}`)
})
