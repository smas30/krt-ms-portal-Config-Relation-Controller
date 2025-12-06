@obtenerConfigRelationPorIdController
Feature: Obtener config relation por ID mediante GET /api/v1/portal/config-relation-component/{id}

  Background:
    * configure logPrettyResponse = false
    * configure logPrettyRequest = false
    * def loginBody = read('classpath:JsonRequest/loginTokenRequest.json')
    * def loginResponse = call read('classpath:api/loginToken.feature') { request: loginBody }
    * def authToken = loginResponse.response.token
    * def headers = headersConfigRelationConToken(authToken)
    * configure headers = headers

  @obtenerPorId
  Scenario: Obtener una config relation por ID
    * def obtenerListaResponse = call read('classpath:api/obtenerConfigRelationsAll.feature@obtenerTodasLasRelaciones')
    * def relaciones = obtenerListaResponse.response.data.data
    * def relationId = relaciones[relaciones.length - 1].id
    Given url baseUrl + '/' + relationId
    When method GET
    Then status 200
    And match response.success == true
    And match response.data.id == relationId
    And print response

  @obtenerPorIdInexistente
  Scenario: Obtener una config relation por ID inexistente
    Given url baseUrl + '/999999'
    When method GET
    Then status 400
    And print response

