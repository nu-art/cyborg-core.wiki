# Best Practices

I would first say that World conventions are always changing... best practices change on a whisper of some famous developer or company trying to force their logic onto someone else.

My Conventions would bother you, some more than others, but the reason behind every convention is to allow the developer better readability of the code.

* So first and foremost, **customize your IDE color syntaxing**! - it doesn't matter which language you are using.. it is important that
you can distinct code elements types in a glimpse.. ([you can find mine here, yes I use white BG](https://github.com/nu-art/dev-tools/tree/master/settings))

* I would prefer to name my classes with their type first and then their function in the app, so for example:
    * A messaging controller would be: **Controller_Messaging**
    * A compose message controller would be: **Controller_MessagingCompose**
    * A video controller would be: **Controller_Video**
  
This is useful cause firstly in the project tree, files of the same type are grouped together in a package, for the way Indices Searches are running these days on IntelliJ and Eclipse, and the '_' is there for visual readability, for example:


``` 
Controller_Messaging
Controller_MessagingCompose
Controller_Video
Module_Messaging
Module_Video
```
  vs
``` 
MessagingController
ComposeMessageController
MessagingModule
VideoController
VideoModule
``` 

  For me it is easier to visually distinct the first, also in the search bar I would type **Con** that would give me all the controllers, or **ConM** to better filter.

* Same goes for the layouts and other resources:
    * A messaging controller would be: **controller__messaging**
    * A compose message controller would be: **controller__messaging_compose**
    * A video controller would be: **controller__video**

# Still work in progress...
 * Why prefs mostly in Modules
 * Why there is a render and render UI callback in the Controller
 * use fail fast / early exit