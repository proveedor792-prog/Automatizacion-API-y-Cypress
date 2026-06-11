Feature: Autenticación en Restful Booker

@token
  Scenario: Obtener token de autenticación
    Given url 'https://restful-booker.herokuapp.com/auth'
    And header Content-Type = 'application/json'
    And request { "username": "admin", "password": "password123" }
    When method post
    Then status 200
    And match response contains { token: '#string' }
    * def token = response.token
    * print 'Token generado:', token

  Scenario: Usar un username incorrecta
    Given url 'https://restful-booker.herokuapp.com/auth'
    And header Content-Type = 'application/json'
    And request { "username": "casa", "password": "password123" }
    When method post
    Then status 200
    And match response contains { reason: '#string' }
  * print 'Response:', response

    Scenario: Usar un password incorrecta
    Given url 'https://restful-booker.herokuapp.com/auth'
    And header Content-Type = 'application/json'
    And request { "username": "admin", "password": "casa" }
    When method post
    Then status 200
    And match response contains { reason: '#string' }
  * print 'Response:', response