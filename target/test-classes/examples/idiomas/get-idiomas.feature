# language: es

Feature: Pruebas del endpoint GET /idiomas/{id}

  # Background: Configuración base para todos los escenarios
  Background:
    * url 'https://labqa-api-rest-crud-basic-tqa.onrender.com/api/v1'
    * def idiomaId = 28
    # Se recomienda centralizar la URL en karate-config.js para proyectos grandes

  # Escenario 1: Validar status 200 y tipo de datos en la respuesta
  Scenario: Obtener idioma por ID y validar status y tipos de datos
    Given path 'idiomas' , idiomaId
    When method get
    Then status 200
    And match response == { id: '#number', idioma: '#string', descripcion: '#string' }
    # Se valida que el id sea numérico y los otros campos sean string

  # Escenario 2: Validar status 200 y valor del id en la respuesta
  Scenario: Obtener idioma por ID y validar status y valor del id
    Given path 'idiomas' , idiomaId
    When method get
    Then status 200
    And match response.id == idiomaId
    # Solo se valida el valor exacto del id, los demás campos pueden variar

