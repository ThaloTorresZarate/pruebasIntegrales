Feature: Login
  Background: Precondicion
    Given Se navega a la pagina de login de AcmeBank

  Scenario: Escenario 1 - Login exitoso
    When Se completa el formulario con el username "admin" y el password "12345"
    Then Se verifica que el mensaje es "Bienvenido, admin"

  Scenario: Escenario 2 - Credenciales invalidas
    When Se completa el formulario con el username "hola" y el password "adios"
    Then Se verifica que el mensaje es "Credenciales inválidas"

  Scenario: Escenario 3 - Campos vacios
    When Se completa el formulario con el username "" y el password ""
    Then Se verifica que el mensaje es "Todos los campos son obligatorios"