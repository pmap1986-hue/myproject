Feature: Pruebas del endpoint DELETE /idiomas/{id}

  # Background: Configuración base para todos los escenarios
  Background:
    * url 'https://labqa-api-rest-crud-basic-tqa.onrender.com/api/v1'
    * def idiomaId = 28
    # Se recomienda centralizar la URL en karate-config.js para proyectos grandes

  # Escenario: Eliminar idioma por ID y validar status 204
  Scenario: Eliminar idioma por ID y validar status 204 y body vacío (no null)
    Given path 'idiomas', idiomaId
    When method delete
    Then status 204
    # Se valida que la eliminación fue exitosa con el status code 204, sin contenido en la respuesta
    And match response == ''
    # Se valida que la respuesta esté vacía, lo cual es esperado para un status 204
