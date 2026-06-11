Feature: Listar Reservas

  Scenario: Listar todas las reservas
    Given url 'https://restful-booker.herokuapp.com/booking'
    When method get
    Then status 200
    And match each response[*].bookingid == '#number'
    * print 'IDs de reservas:', response

  Scenario: usar Url incorrecta
    Given url 'https://restful-booker.herokuapp.com/bote'
    When method get
    Then status 404
    And match response == 'Not Found'
    * print 'Response completo:', response