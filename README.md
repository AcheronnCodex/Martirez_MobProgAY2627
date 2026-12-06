## Lab Activity 3: Laboratory Discussion
## Martirez Francis Ivan A.
## INF247
### Discussion

In this laboratory activity, I integrated reusable widgets into different screens of my Flutter application. I used the PostCard widget to display posts in both the News Feed and Profile screens. I also used the CustomButton widget for the Follow and Message buttons and the CustomInformation widget to display information in the About tab. For the notification screen, I updated the Notification widget to support profile images.

One of the challenges I encountered was handling different types of images, such as asset images and network images. I addressed this by creating a method that checks the image path and uses the appropriate image provider. I also added fallback icons for empty image values to prevent missing images from affecting the layout. Another challenge was making the widgets reusable across different screens while maintaining their appearance. I addressed this by using separate widgets with customizable parameters.

Overall, this activity helped me understand how reusable widgets make Flutter applications more organized and easier to maintain. I also learned how to integrate existing widgets into different screens instead of creating the same components repeatedly.