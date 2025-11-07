// Vardiya API – Backend smoke
describe('Vardiya API', () => {
  const email = `admin_${Date.now()}@example.com`
  const password = 'Passw0rd!'
  let token = ''
  let shiftId = null
  let userId = null

  it('REGISTER -> 201', () => {
    cy.request('POST', '/auth/register', {
      user: { full_name: 'Test Admin', email, password, role: 'admin' }
    }).then((res) => {
      expect(res.status).to.eq(201)
      expect(res.body).to.have.property('id')
      userId = res.body.id
    })
  })

  it('LOGIN -> JWT', () => {
    cy.request('POST', '/auth/login', { email, password })
      .then((res) => {
        expect(res.status).to.eq(200)
        expect(res.body).to.have.property('token')
        token = res.body.token
      })
  })

  it('CREATE SHIFT -> 201', () => {
    const shift = {
      title: 'Gece Vardiyası',
      location: 'Merkez',
      starts_at: '2025-11-07T22:00:00+03:00',
      ends_at:   '2025-11-08T06:00:00+03:00',
      notes: 'API test'
    }
    cy.request({
      method: 'POST',
      url: '/shifts',
      headers: { Authorization: `Bearer ${token}` },
      body: { shift }
    }).then((res) => {
      expect(res.status).to.eq(201)
      shiftId = res.body.id
    })
  })

  it('LIST SHIFTS -> 200', () => {
    cy.request({
      method: 'GET',
      url: '/shifts',
      headers: { Authorization: `Bearer ${token}` },
    }).then((res) => {
      expect(res.status).to.eq(200)
      expect(res.body).to.be.an('array')
      expect(res.body.length).to.be.greaterThan(0)
    })
  })

  it('CREATE AVAILABILITY -> 201', () => {
    cy.request({
      method: 'POST',
      url: '/availabilities',
      headers: { Authorization: `Bearer ${token}` },
      body: { availability: {
        user_id: userId,
        day_of_week: 1,         // Pazartesi
        start_time: '09:00',
        end_time: '17:00'
      }}
    }).its('status').should('eq', 201)
  })

  it('REQUEST TIME OFF -> 201', () => {
    cy.request({
      method: 'POST',
      url: '/time_off_requests',
      headers: { Authorization: `Bearer ${token}` },
      body: { time_off_request: {
        user_id: userId,
        start_date: '2025-11-10',
        end_date:   '2025-11-12',
        status: 'pending',
        reason: 'Tatildeyim'
      }}
    }).then((res) => {
      expect(res.status).to.eq(201)
      expect(res.body.status).to.eq('pending')
    })
  })
})

