@ConfigRelationsByTypeComponentFatherController
Feature: Obtener config relations por tipo componente padre mediante POST /api/v1/portal/config-relation-component/getAllByTypeComponentFather/{id}

  Background:
    * configure logPrettyResponse = false
    * configure logPrettyRequest = false
    * def loginBody = read('classpath:JsonRequest/loginTokenRequest.json')
    * def loginResponse = call read('classpath:api/loginToken.feature') { request: loginBody }
    * def authToken = loginResponse.response.token
    * def headers = headersConfigRelationConToken(authToken)
    * configure headers = headers

  @obtenerPorTypeComponentFather
  Scenario: Obtener config relations por tipo componente padre
    * def obtenerListaResponse = call read('classpath:api/obtenerConfigRelationsAll.feature@obtenerTodasLasRelaciones')
    * def componentTypeId = obtenerListaResponse.response.data.data[0].componentTypeId
    Given url baseUrl + '/getAllByTypeComponentFather/' + componentTypeId
    When method POST
    Then status 200
    And match response == '#array'
    And print response

  @obtenerPorTypeComponentFatherInexistente
  Scenario: Obtener config relations por tipo componente padre inexistente
    Given url baseUrl + '/getAllByTypeComponentFather/999999999'
    When method POST
    Then status 200
    And match response == '#array'
    And match response == []

