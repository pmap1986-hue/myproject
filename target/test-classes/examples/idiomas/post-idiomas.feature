# language: es

Feature: Pruebas de creación de idiomas vía POST

  # Background: Configuración base para todos los escenarios
  Background:
    * url 'https://labqa-api-rest-crud-basic-tqa.onrender.com/api/v1'
    * def idiomaRequest = { idioma: 'Frances', descripcion: 'Idioma hablado en Francia' }
    # Se recomienda centralizar la URL en karate-config.js para proyectos grandes

  # Escenario 1: Validar status 201 y tipo de datos en la respuesta
  Scenario: Crear idioma y validar status y tipos de datos
    Given path 'idiomas'
    And request idiomaRequest
    When method post
    Then status 201
    And match response == { id: '#number', idioma: '#string', descripcion: '#string' }
    # Se valida que el id sea numérico y los otros campos sean string

  # Escenario 2: Validar status 201 y body completo usando ejemplos
  Scenario Outline: Crear idioma exitosamente y validar status 201 y valores completos de la respuesta: <idioma>
    Given path 'idiomas'
    And request { idioma: '<idioma>', descripcion: '<descripcion>' }
    When method post
    Then status 201
    And match response == { id: '#number', idioma: '<idioma>', descripcion: '<descripcion>' }
    # El id solo se valida como tipo numérico, los demás valores exactos

    Examples:
      | idioma   | descripcion                        |
      | Aleman   | Idioma hablado principalmente en Alemania |
      | Portugues| Idioma hablado en Brasil           |
