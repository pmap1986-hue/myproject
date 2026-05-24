# language: es

Feature: Pruebas de actualización de idioma por ID vía PUT

  # Background: Configuración base para todos los escenarios
  Background:
    * url 'https://labqa-api-rest-crud-basic-tqa.onrender.com/api/v1'
    * def idiomaId = 28
    * def idiomaOriginal = {idioma:"Aleman",descripcion:"Idioma hablado principalmente en Alemania"}
    * def idiomaActualizado = { idioma:"Aleman",descripcion: 'Idioma actualizado para pruebas PUT' }
    # Se recomienda centralizar la URL en karate-config.js para proyectos grandes

  # Escenario 1: Actualizar idioma y validar status y tipos de datos
  Scenario: Actualizar idioma y validar status y tipos de datos
    Given path 'idiomas', idiomaId
    And request idiomaActualizado
    When method put
    Then status 200
    And match response == { id: '#number', idioma: '#string', descripcion: '#string' }
    # Se valida que el id sea numérico y los otros campos sean string

  # Escenario 2: Actualizar idioma, validar status y valores completos de la respuesta
  Scenario: Actualizar idioma, validar status y valores completos de la respuesta
    Given path 'idiomas', idiomaId
    And request idiomaActualizado
    When method put
    Then status 200
    And match response == { id: '#(idiomaId)', idioma: '#(idiomaActualizado.idioma)', descripcion: '#(idiomaActualizado.descripcion)' }
    # Se valida el body completo, incluyendo el valor exacto del id y la descripción actualizada
