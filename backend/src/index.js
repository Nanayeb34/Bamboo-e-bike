import express from 'express'
import cors from 'cors'
import { Low } from 'lowdb'
import { JSONFile } from 'lowdb/node'
import { nanoid } from 'nanoid'

const app = express()
app.use(cors())
app.use(express.json())

const db = new Low(new JSONFile('./data.json'), {
  users: [],
  stations: [
    { id: 's1', name: 'Library Station', bikes: 8, accessible: 3 },
    { id: 's2', name: 'Science Block', bikes: 5, accessible: 2 },
    { id: 's3', name: 'Student Center', bikes: 12, accessible: 4 },
  ],
  bikes: [
    { id: 'B001', stationId: 's1', battery: 85, accessible: false },
    { id: 'B002', stationId: 's1', battery: 92, accessible: true },
    { id: 'B003', stationId: 's1', battery: 78, accessible: false },
  ],
  pricing: [
    { id: 'p30', minutes: 30, priceGhs: 2.5 },
    { id: 'p60', minutes: 60, priceGhs: 4.5 },
    { id: 'p120', minutes: 120, priceGhs: 8.0 },
  ],
  wallet: { balanceGhs: 25.5 },
  reservations: [],
  rides: [],
  feedback: [],
})
await db.read()

const port = process.env.PORT || 4000

app.post('/auth/login', async (req, res) => {
  const { email } = req.body || {}
  const user = { id: nanoid(), email, name: email?.split('@')[0] ?? 'User' }
  res.json({ token: 'demo-token', user })
})

app.get('/stations', async (req, res) => {
  await db.read()
  res.json(db.data.stations)
})

app.get('/bikes', async (req, res) => {
  const { stationId } = req.query
  await db.read()
  const bikes = db.data.bikes.filter((b) => !stationId || b.stationId === stationId)
  res.json(bikes)
})

app.get('/pricing', async (req, res) => {
  await db.read()
  res.json(db.data.pricing)
})

app.get('/wallet', async (req, res) => {
  await db.read()
  res.json(db.data.wallet)
})

app.post('/wallet/topup', async (req, res) => {
  const { amountGhs } = req.body || {}
  await db.read()
  db.data.wallet.balanceGhs += Number(amountGhs || 0)
  await db.write()
  res.json(db.data.wallet)
})

app.post('/reservations', async (req, res) => {
  const { bikeId, stationId } = req.body || {}
  const reservationId = nanoid()
  const expiresAt = new Date(Date.now() + 10 * 60 * 1000).toISOString()
  await db.read()
  db.data.reservations.push({ reservationId, bikeId, stationId, expiresAt })
  await db.write()
  res.json({ reservationId, expiresAt })
})

app.post('/rides/start', async (req, res) => {
  const { reservationId, bikeId, packageId } = req.body || {}
  const rideId = nanoid()
  const startedAt = new Date().toISOString()
  await db.read()
  db.data.rides.push({ rideId, bikeId, packageId, startedAt, endedAt: null, costGhs: 0 })
  await db.write()
  res.json({ rideId, startedAt })
})

app.post('/rides/stop', async (req, res) => {
  const { rideId } = req.body || {}
  await db.read()
  const ride = db.data.rides.find((r) => r.rideId === rideId)
  const endedAt = new Date().toISOString()
  const costGhs = 2.5
  ride.endedAt = endedAt
  ride.costGhs = costGhs
  db.data.wallet.balanceGhs = Math.max(0, db.data.wallet.balanceGhs - costGhs)
  await db.write()
  res.json({ endedAt, costGhs, newBalanceGhs: db.data.wallet.balanceGhs })
})

app.get('/rides/me', async (req, res) => {
  await db.read()
  res.json(db.data.rides)
})

app.post('/feedback', async (req, res) => {
  const { rating, category, message, rideId } = req.body || {}
  await db.read()
  db.data.feedback.push({ id: nanoid(), rating, category, message, rideId, at: new Date().toISOString() })
  await db.write()
  res.json({ ok: true })
})

app.listen(port, () => {
  console.log(`SoftTouch backend listening on http://localhost:${port}`)
}) 