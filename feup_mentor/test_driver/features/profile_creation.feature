Feature: Mentor profile creation

    The mentor profile should be created if the user doesn't have one and all the form is filled with valid values.

Scenario: Create mentor profile
    Given I am signed in with the following information: id: "202300000", name: "Mentor Example", email: "202300000@fe.up.pt", picture: ""
    And I navigate to "Mentor Register Screen"
    When I tap the "Integração" widget
    And I fill the "motivation" field with "I want to be a mentor"
    And I tap the "save changes" button
    Then I wait until the widget of type "SnackBar" is present
    And I expect the "snackbar message" to be "Perfil de mentor criado com sucesso!"

Scenario: Fail validation of mentor profile creation form
    Given I am signed in with the following information: id: "202300000", name: "Mentor Example", email: "202300000@fe.up.pt", picture: ""
    And I navigate to "Mentor Register Screen"
    When I tap the "save changes" button
    Then I expect the "category error message" to be "Seleciona pelo menos uma categoria de mentoria"