## Requirements

### Use case model 

 <p align="center" justify="center">
  <img width="1012" height="1143" src="https://github.com/LEIC-ES-2021-22/3LEIC02T1/blob/master/images/UseCaseDiagram.png"/>
</p>

|||
| --- | --- |
| *Name* | Create mentor profile |
| *Actor* |  Student | 
| *Description* | The student creates a mentor profile with information that can be relevant for the mentorship match. |
| *Preconditions* | - The student is logged in. |
| *Postconditions* | - The student's mentor profile is created with the information provided. |
| *Normal flow* | 1. The student enters the app and goes to the mentoring screen. <br> 2. The system shows a screen with the option to mentor or be mentored. <br> 3. The student selects the option to mentor. <br> 4. The system shows a screen that lets the student fill their profile information. <br> 5. The student completes the registration. <br> 6. The mentoring screen is shown with information of the mentoring status. |
| *Alternative flows and exceptions* | None |

|||
| --- | --- |
| *Name* | Search available mentors |
| *Actor* |  Student | 
| *Description* | The student searches for available mentors. |
| *Preconditions* | - The student is logged in. |
| *Postconditions* | - The student sees a page with the results of the search. |
| *Normal flow* | 1. The student enters the app and goes to the mentoring screen. <br> 2. The system shows a screen with the option to mentor or be mentored. <br> 3. The student selects the option to be mentored. <br> 4. The system shows a screen that lets the student search for mentors. <br> 5. The student selects the desired filters for the search and clicks the button to search. <br> 6. A screen with the results of the search is shown. |
| *Alternative flows and exceptions* | 1. [Already a mentee] If the user is a mentee, the screen shown on step 2 will have the option to be mentored disabled. |

|||
| --- | --- |
| *Name* | Request mentorship from available mentor |
| *Actor* |  Student | 
| *Description* | The student can request mentorship from an available mentor. |
| *Preconditions* | - The student is logged in. <br>- The student isn't a mentee |
| *Postconditions* | - The selected mentor receives a mentoring request. |
| *Normal flow* | 1. The student enters the app and goes to the mentoring screen. <br> 2. The system shows a screen with the option to mentor or be mentored. <br> 3. The student selects the option to be mentored. <br> 4. The system shows a screen that lets the student search for mentors. <br> 5. The student selects the desired filters for the search and clicks the button to search. <br> 6. A screen with the results of the search is shown. <br> 7. The student selects the option to request mentorship from the desired mentor. <br> 8. The system shows that the request was sent successfully. |
| *Alternative flows and exceptions* | 1. [Already a mentee] If the user is a mentee, the screen shown on step 2 will have the option to be mentored disabled. <br> 2. [Extend mentorship] If the user was already mentored by the specific mentor in the past, after step 2, the user may select the extend mentorship option on the list of previous mentors. |

|||
| --- | --- |
| *Name* | Filter results |
| *Actor* |  Student | 
| *Description* | The student can filter the results of the mentors search. |
| *Preconditions* | - The student is logged in. |
| *Postconditions* | - The results of the search are filtered with the selected filters. |
| *Normal flow* | 1. The student enters the app and goes to the mentoring screen. <br> 2. The system shows a screen with the option to mentor or be mentored. <br> 3. The student selects the option to be mentored. <br> 4. The system shows a screen that lets the student search for mentors. <br> 5. The student selects the desired filters for the search and clicks the button to search. <br> 6. A screen with the results of the search is shown. <br> 7. The student selects the option to filter the results. <br> 8. The system shows the available filters. <br> 9. The student selects the desired filters. <br> 10. The system shows the results filtered by the selected filters.  |
| *Alternative flows and exceptions* | None |

|||
| --- | --- |
| *Name* | See mentor's information |
| *Actor* |  Student | 
| *Description* | The student sees relevant information about the mentor including details of their mentor profile. |
| *Preconditions* | - The student is logged in. |
| *Postconditions* | - The information about the mentor is shown. |
| *Normal flow* | 1. The student enters the app and goes to the mentoring screen. <br> 2. The system shows a screen with the option to mentor or be mentored. <br> 3. The student selects the option to be mentored. <br> 4. The system shows a screen that lets the student search for mentors. <br> 5. The student selects the desired filters for the search and clicks the button to search. <br> 6. A screen with the results of the search is shown. <br> 7. The student selects the option to see the details of a specific mentor. <br> The system shows the details of the selected mentor. |
| *Alternative flows and exceptions* | None |

|||
| --- | --- |
| *Name* | Send message |
| *Actor* |  Student involved in mentorship | 
| *Description* | A student involved in mentorship selects (one of) their matched mentor/mentee and sends them a message. |
| *Preconditions* | - The student is logged in. <br> - The student is matched with a mentor/mentee. |
| *Postconditions* | - The message is saved and can be seen by the student and their mentor/mentee. |
| *Normal flow* | 1. The student enters the app and goes to the mentoring screen. <br> 2. The system shows a screen with the mentors/mentees they are or were matched with. <br> 3. The student selects the chat option on a mentor/mentee. <br> 4. A chat screen with the option to send a message is shown to the student. <br> 5. The student writes the message and sends it. |
| *Alternative flows and exceptions* | 1. [Message sending error] If, on step 4 or 5 the student has no connection to the internet, an error will be shown and no message will be sent. |

|||
| --- | --- |
| *Name* | Read messages |
| *Actor* |  Student involved in mentorship | 
| *Description* | The mentor or mentee selects (one of) their matched mentor/mentee and reads all their previous exchanged messages. |
| *Preconditions* | - The student is logged in. <br> - The student is/was matched with a mentor/mentee. |
| *Postconditions* | - The student sees the messages they exchanged with their mentor/mentee. |
| *Normal flow* | 1. The student enters the app and goes to the mentoring screen. <br> 2. The system shows a screen with the mentors/mentees they are or were matched with. <br> 3. The student selects the chat option on a mentor/mentee. <br> 4. The system shows a screen with all the messages exchanged with the selected mentor/mentee. |
| *Alternative flows and exceptions* | 1. [No messages] If the student hasn't exchanged messages with this mentor/mentee, on step 4, no messages will be shown. |

|||
| --- | --- |
| *Name* | Change mentor profile |
| *Actor* |  Student registered to mentor | 
| *Description* | The student's updates their mentor profile. |
| *Preconditions* | - The student is logged in. <br> - The student has a mentor profile. |
| *Postconditions* | - The student's mentor profile is updated with the details provided. |
| *Normal flow* | 1. The student enters the app and goes to the mentoring screen. <br> 2. The system shows a screen with the option to change the mentor profile. <br> 3. The student chooses the option to change the mentor profile. <br> 4. A screen with a form filled with their profile information is shown. <br> 5. The student updates the information and saves changes. <br> 6. The system shows the updated mentor profile. |
| *Alternative flows and exceptions* | None |

|||
| --- | --- |
| *Name* | Accept mentorship request |
| *Actor* |  Student registered to mentor | 
| *Description* | The student accepts a mentorship request and becomes a mentor. |
| *Preconditions* | - The student is logged in. <br> - The student has received a mentorship request. |
| *Postconditions* | - The student becomes the mentor of the mentorship requester. |
| *Normal flow* | 1. The student enters the app and goes to the mentoring screen. <br> 2. The system shows a screen with the option to see mentorship requests. <br> 3. The student chooses the option to see mentorship requests. <br> 4. A list of mentorship requests is shown. <br> 5. The student selects the option to accept the request. |
| *Alternative flows and exceptions* | None |

|||
| --- | --- |
| *Name* | See own mentor profile |
| *Actor* |  Student registered to mentor | 
| *Description* | The student sees their mentor profile. |
| *Preconditions* | - The student is logged in. <br> - The student has a mentor profile. |
| *Postconditions* | - The system shows the student's mentor profile. |
| *Normal flow* | 1. The student enters the app and goes to the mentoring screen. <br> 2. The system shows a screen with the option to see the mentor profile. <br> 3. The student chooses the option to see the mentor profile. <br> 4. A screen with the mentor profile is shown. |
| *Alternative flows and exceptions* | None |

|||
| --- | --- |
| *Name* | Abandon mentorship |
| *Actor* |  Student involved in mentorship | 
| *Description* | The student chooses to abandon a mentorship. |
| *Preconditions* | - The student is logged in. <br> - The student is involved in a mentorship. |
| *Postconditions* | - The mentorship is terminated. |
| *Normal flow* | 1. The student enters the app and goes to the mentoring screen. <br> 2. The system shows a screen with the option to see the student's mentors/mentees. <br> 3. The student chooses the option to see their mentors/mentees. <br> 4. A screen with a list of the student's mentors/mentees is shown. <br> 5. The student selects the option to abandon a certain mentorship. <br> 6. The system updates the screen to show the mentorship ended. |
| *Alternative flows and exceptions* | None |

|||
| --- | --- |
| *Name* | Rate mentor |
| *Actor* |  Mentee | 
| *Description* | The mentee rates a specific mentor. |
| *Preconditions* | - The student is logged in. <br> The rated mentor is or was the student's mentor. |
| *Postconditions* | - A new rating for the mentor is created. |
| *Normal flow* | 1. The student enters the app and goes to the mentoring screen. <br> 2. The system shows a screen with the option to see the student's mentors. <br> 3. The student chooses the option to see their mentors. <br> 4. A screen with a list of the student's mentors is shown. <br> 5. The student selects the option to rate the mentor. <br> 6. The system shows an option to rate the mentor from one to five stars. <br> 7. The student selects the desired rating. <br> 8. The system updates the screen with the new rating. |
| *Alternative flows and exceptions* | None |

### Domain model

 <p align="center" justify="center">
  <img src="https://github.com/LEIC-ES-2021-22/3LEIC02T1/blob/master/images/DomainModel.png"/>
</p>

#### Description

This section provides a short description of each class and additional restrictions that cannot be represented in the UML diagram.

##### Class description

- Student: Represents a FEUP student 
- Programme: FEUP programme (e.g. Masters in Informatic engineering)
- Message: Message sent by a mentor or mentee to their mentee or mentor, respectively
- Mentor registration: Profile created by student that wants to become a mentor
- Mentorship: Mentorship between two students who have agreed to participate in the respective mentorship

##### Additional restrictions

- Rating: Only mentees may rate their mentors
- Mentorship: A mentee cannot have more than one mentor simultaneously
- Message: Students can only message other students who are, or have been, in a mentorship with them