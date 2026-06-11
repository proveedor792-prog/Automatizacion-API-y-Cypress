Feature: Obtener detalle de una reserva

  Scenario: Consultar booking por ID
    Given url 'https://restful-booker.herokuapp.com/booking/3'
    And header Accept = 'application/json'
    When method get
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
    }
    """
    * print 'Response validado:', response

  Scenario: Validar mensaje de error
    Given url 'https://restful-booker.herokuapp.com/booking/3'
    When method get
    Then status 418
    And match response == 
    """
    "I'm a Teapot"
    """
    * print 'Response completo:', response