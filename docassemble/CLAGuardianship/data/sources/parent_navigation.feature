@parent_navigation
Feature: Continue the petition after identifying the minor's parents

  Background:
    Given I start the interview at "petition_for_appointment_of_guardian.yml"
    # ALKiln needs the three visible controls for the interview's Birthdate field.
    When I get to "parent basic information" with this data:
      | var                                        | value             |
      | acknowledged_information_use               | True              |
      | attorneys.there_are_any                    | False             |
      | who_is_making_petition                     | interested_party  |
      | children[0].name.first                     | Rowan             |
      | children[0].name.last                      | Example           |
      | children[0].address.address                | 12 Fictional Lane |
      | children[0].address.city                   | Boston            |
      | children[0].address.state                  | MA                |
      | children[0].address.zip                    | 02108             |
      | _ignore_Y2hpbGRyZW5bMF0uYmlydGhkYXRl_month | 03                |
      | _ignore_Y2hpbGRyZW5bMF0uYmlydGhkYXRl_day   | 15                |
      | _ignore_Y2hpbGRyZW5bMF0uYmlydGhkYXRl_year  | 2020              |
      | current_acting_guardian                    | False             |
      | court_choice_reason['minors_county']       | True              |
      | users[0].name.first                        | Avery             |
      | users[0].name.last                         | Example           |
      | users[0].address.address                   | 14 Fictional Lane |
      | users[0].address.city                      | Boston            |
      | users[0].address.state                     | MA                |
      | users[0].address.zip                       | 02108             |
      | users[0].relationship_to_minor             | Aunt              |
      | users.there_is_another                     | False             |
      | parents.target_number                      | 2                 |
    And I set the variable "parents[0].name.first" to "Finley"
    And I set the variable "parents[0].name.last" to "Example"
    And I set the variable "parents[0].is_deceased" to "True"
    And I tap to continue
    Then I should see the phrase "second parent"

  Scenario: The surviving parent agrees
    When I get to "parent contact information" with this data:
      | var                               | value   |
      | parents[1].name.first             | Arden   |
      | parents[1].name.last              | Example |
      | parents[1].is_deceased            | False   |
      | parents[1].agrees_to_guardianship | True    |
    And I set the variable "parents[1].address" to "children[0].address"
    And I tap to continue
    Then the question id should be "parent relationship"
    And I should see the phrase "Adding Arden Example"
    When I set the variable "parents[1].parental_relationship" to "mother"
    And I tap to continue
    Then the question id should be "other custodian during past 60 days"

  Scenario: The surviving parent does not agree
    When I get to "parent contact information" with this data:
      | var                               | value   |
      | parents[1].name.first             | Arden   |
      | parents[1].name.last              | Example |
      | parents[1].is_deceased            | False   |
      | parents[1].agrees_to_guardianship | False   |
    And I set the variable "parents[1].address" to "children[0].address"
    And I tap to continue
    Then the question id should be "other custodian during past 60 days"

  Scenario: The petitioner does not know whether the second parent is living
    When I get to "parent contact information" with this data:
      | var                    | value   |
      | parents[1].name.first  | Arden   |
      | parents[1].name.last   | Example |
      | parents[1].is_deceased | None    |
    And I set the variable "parents[1].address" to "children[0].address"
    And I tap to continue
    Then the question id should be "other custodian during past 60 days"
