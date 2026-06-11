Feature: Actualizar reserva en Restful Booker
Background:
  * def auth = karate.callSingle('Autenticacion_RestfulBooker.feature@token')
  * def token = auth.token

Scenario: Actualizar booking con token
  Given url 'https://restful-booker.herokuapp.com/booking/3'
  And header Content-Type = 'application/json'
  And header Accept = 'application/json'
  And header Cookie = 'token=' + token
  And request
  """
  {
    "firstname" : "James",
    "lastname" : "Brown",
    "totalprice" : 111,
    "depositpaid" : true,
    "bookingdates" : {
        "checkin" : "2018-01-01",
        "checkout" : "2019-01-01"
    },
    "additionalneeds" : "Breakfast"
  }
  """
  When method put
  Then status 200
      And match response contains
    """
    {
        "firstname": "#string",
        "lastname": "#string",
        "totalprice": "#number",
        "depositpaid": "#boolean",
        "bookingdates": {
            "checkin": "#string",
            "checkout": "#string"
        },
        "additionalneeds" : "#string"
    }
    """
  * print 'Reserva actualizada con token:', response

Scenario: Usar el token incorrecto
  Given url 'https://restful-booker.herokuapp.com/booking/3'
  And header Content-Type = 'application/json'
  And header Accept = 'application/json'
  And header Cookie = 'token=' + '14522'
  And request
  """
  {
    "firstname" : "James",
    "lastname" : "Brown",
    "totalprice" : 111,
    "depositpaid" : true,
    "bookingdates" : {
        "checkin" : "2018-01-01",
        "checkout" : "2019-01-01"
    },
    "additionalneeds" : "Breakfast"
  }
  """
  When method put
  Then status 403
  And match response contains
    """
    "Forbidden"
    """
  * print 'Reserva actualizada con token:', response