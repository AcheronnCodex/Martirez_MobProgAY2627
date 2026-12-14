## Lab Activity 4A: Laboratory Discussion
## Martirez Francis Ivan A.
## INF247

### Discussion

In this laboratory activity, I learned how to make my Flutter application more interactive by adding navigation and button functionalities. I made the PostCard widget clickable so that when a user taps a post in the News Feed, it opens the Detail Screen and displays the selected post's information. I also updated the CustomInformation widget to display profile images in the Notification screen and show a person icon when no image is available. Lastly, I added a Like button in the Detail Screen that increases the number of likes when clicked.

One of the challenges I encountered was passing the post information from the News Feed to the Detail Screen. I addressed this by using Navigator.push() and passing the values through the DetailScreen constructor. Another challenge was handling the Like button and making the number increase when tapped. I solved this by using setState() to update the like count. I also learned the difference between named routes and Navigator.push(), as well as default and named constructors.

Overall, this activity helped me understand how navigation, constructors, and state management work in Flutter. I also learned how to pass data between screens and make widgets more interactive.