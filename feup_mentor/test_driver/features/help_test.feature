Feature: Help screen navigation

  The user sees the help screen and swipes through the three help pages..

  Scenario: Swipe through the pages
    Given I navigate to "Help Screen"
    When I swipe left by 200 pixels on the "help page"
    And I swipe left by 200 pixels on the "help page"
    And I tap the "continue" button
    Then I expect the text "Informações - Mentorado" to be absent