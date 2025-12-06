@ConfigRelationsCountController
Feature: Obtener conteo de config relations mediante POST /api/v1/portal/config-relation-component/getCount

  Background:
    * configure logPrettyResponse = false
    * configure logPrettyRequest = false
    * def loginBody = read('classpath:JsonRequest/loginTokenRequest.json')
    * def loginResponse = call read('classpath:api/loginToken.feature') { request: loginBody }
    * def authToken = loginResponse.response.token
    * def headers = headersConfigRelationConToken(authToken)
    * configure headers = headers
    * def schemaUtil = Java.type('util.JsonSchemaUtil')
    * def schemaText = karate.readAsString('classpath:Schema/sc_getCount.json')

  @obtenerCountSinFiltros
  Scenario: Obtener conteo de relaciones sin filtros
    Given url baseUrl + '/getCount'
    And param limit = 1000
    And param page = 1
    When method POST
    Then status 200
    And match response.success == true
    And match response.data == '#number'
    * def responseText = karate.pretty(response)
    * def isValid = schemaUtil.isValid(schemaText, responseText)
    * match isValid == true
    And print 'Total de relaciones:', response.data
    And print response
    And print '=== TIEMPO DE RESPUESTA ===', responseTime / 1000, 's'

  @obtenerCountConFiltros
  Scenario: Obtener conteo de relaciones con filtros
    Given url baseUrl + '/getCount'
    And param limit = 1000
    And param page = 1
    And param status = '1'
    When method POST
    Then status 200
    And match response.success == true
    And match response.data == '#number'
    * def responseText = karate.pretty(response)
    * def isValid = schemaUtil.isValid(schemaText, responseText)
    * match isValid == true
    And print 'Total de relaciones con filtros:', response.data
    And print '=== TIEMPO DE RESPUESTA ===', responseTime / 1000, 's'

