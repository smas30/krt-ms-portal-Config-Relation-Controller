@obtenerConfigRelationsAllByIDsController
Feature: Obtener config relations por lista de IDs mediante POST /api/v1/portal/config-relation-component/getAllByIDs

  Background:
    * configure logPrettyResponse = false
    * configure logPrettyRequest = false
    * def loginBody = read('classpath:JsonRequest/loginTokenRequest.json')
    * def loginResponse = call read('classpath:api/loginToken.feature') { request: loginBody }
    * def authToken = loginResponse.response.token
    * def headers = headersConfigRelationConToken(authToken)
    * configure headers = headers

  @obtenerPorIdsList
  Scenario: Obtener config relations por lista de IDs
    * def obtenerListaResponse = call read('classpath:api/obtenerConfigRelationsAll.feature@obtenerTodasLasRelaciones')
    * def relaciones = obtenerListaResponse.response.data.data
    * def buildRequest = 
    """
    function(relaciones) {
      var ids = [];
      var max = relaciones.length > 3 ? 3 : relaciones.length;
      for (var i = 0; i < max; i++) {
        ids.push(relaciones[i].id);
      }
      return { idList: ids };
    }
    """
    * def requestBody = buildRequest(relaciones)
    Given url baseUrl + '/getAllByIDs'
    And request requestBody
    When method POST
    Then status 200
    And match response == '#array'





  @obtenerPorIDsVacia
  Scenario: Obtener config relations con lista de IDs vacía
    Given url baseUrl + '/getAllByIDs'
    And request { idList: [] }
    When method POST
    Then status 200
    And match response == '#array'

