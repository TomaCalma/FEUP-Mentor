## Architecture and Design

This project will have three main components: app UI, client logic and server. The application will follow the layered architecture pattern. The main reason for choosing this pattern is that each layer will have an independent responsability, which means that their behaviours will be isolated. This is important because, for example, the UI component will not have to worry about the communication with the server, thus facilitating its implementation.

### Logical architecture

<img width="561" height="981" src="https://github.com/LEIC-ES-2021-22/3LEIC02T1/blob/master/images/LogicalArchitecture.png">

### Physical architecture

<img width="751" height="311" src="https://github.com/LEIC-ES-2021-22/3LEIC02T1/blob/master/images/PhysicalArchitecture.png">


The physical architecture follows the client-server pattern. The nodes are the backend, which represents the server, and the phone, which represents the client. The phone will run the application on the flutter engine and the backend will provide an API to be consumed by the client via HTTP requests.


### Vertical prototype

With the intent of getting a grasp on the fundamentals of the flutter framework, we implemented the UI of the main screen, focusing on the exploration of the many features this framework offers.

- Main Screen UI

<table>
  <td style="padding: 0">
  <img width="250" height="428" src="https://github.com/LEIC-ES-2021-22/3LEIC02T1/blob/master/images/prototype_main_screen.jpg"/>
  </td>
</table>