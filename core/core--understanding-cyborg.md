## Understanding Cyborg

Cyborg's main goal is to simplify Android development mainly by minimizing usage of Android problematic components like Activities and Fragments,
it is a **MVVM** framework that consist of three main scopes:

  * (**V**) Views - About the views there is not a lot to talk about except that Cyborg gives you a simpler way to manage
    custom views with custom attributes using the [AttributesSetter].
  * (**VM**) Controllers - The Controllers are the heart of your application's UI, each controller manages internally
    a [CyborgView], and exposes a very convenient API for the most common Android basic functionality that otherwise you
    would need to re-implement yourself. The [StackController] will replace your previously infamous "FragmentsBackStack",
    and will expose a much friendlier API for more complex operations between UI "Screens".
  * (**M**) Modules - The Modules are the heart of your application logic, each module would encapsulate a piece of logic
    and can be declared as groups in your [ModulesPack], and while functioning as groups they will become the application
    behavior. It is important to manage them correctly and keep a close eye on your subprojects, and your modules and [ModulesPack]
    dependencies throughout the project as a whole.
.

There are some derivative components:

  * [EventDispatcher] - Communication between components.


Cyborg's default Activity extends AppCompatActivity, and would most likely be the only Activity you will ever need (90% of apps).
Cyborg comes with a variety of Modules that already expose most of Android's underline functionality that otherwise can take days to develop,
and can allow UI behaviour that otherwise will be impossible to do with pure Android components.

Cyborg provides you with a common infrastructure that is shared throughout the ENTIRE framework. All Modules and controllers have logger api


[AttributesSetter]: advance--attributes-setter
[ModulesPack]: modules--ModulesPack
[StackController]: stack--overview
[EventDispatcher]: infra--EventDispatcher
[CyborgView]: controllers--xml-example
