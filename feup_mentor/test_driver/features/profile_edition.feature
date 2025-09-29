Feature: Mentor profile edition

    The mentor register screen should the show the current profile and allow changes to the profile details.

Scenario: See profile edition screen with current information
    Given I am signed in with the following information: id: "202300000", name: "Mentor Example", email: "202300000@fe.up.pt", picture: ""
    And I have a mentor profile with the following information: availability: "25/07/2025", categories: "Ajuda UCs:Integração", maxMentees: "3", motivation: "Ser mentor."
    When I navigate to "Mentor Register Screen"
    Then I expect the text "Edição do perfil de mentor" to be present
    And I expect the text "3" to be present within the "mentees"
    And I expect the text "25/7/2025" to be present
    And I expect the text "Ser mentor." to be present within the "motivation"

Scenario: Edit mentor profile
    Given I am signed in with the following information: id: "202300000", name: "Mentor Example", email: "202300000@fe.up.pt", picture: ""
    And I have a mentor profile with the following information: availability: "25/07/2025", categories: "Ajuda UCs:Integração", maxMentees: "3", motivation: "Ser mentor."
    And I navigate to "Mentor Register Screen"
    And I fill the "motivation" field with "I want to be a mentor"
    And I tap the "save changes" button
    Then I wait until the widget of type "SnackBar" is present
    And I expect the "snackbar message" to be "Perfil de mentor editado com sucesso!"

Scenario: Fail profile edition
    Given I am signed in with the following information: id: "202300000", name: "Mentor Example", email: "202300000@fe.up.pt", picture: ""
    And I have a mentor profile with the following information: availability: "25/07/2025", categories: "Ajuda UCs:Integração", maxMentees: "3", motivation: "Ser mentor."
    And I navigate to "Mentor Register Screen"
    When I tap the "Integração" widget
    And I tap the "Ajuda UCs" widget
    And I tap the "save changes" button
    Then I expect the "category error message" to be "Seleciona pelo menos uma categoria de mentoria"
