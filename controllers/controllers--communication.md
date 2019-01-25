## Controllers Communication

To understand why Controllers need to communicate we need to understand the possible hierarchies of Controllers.

#### Controller can be nested within a parent controller:
In this case the parent controller can hold a direct reference to the child controller and act on that reference.
The other way around though, is a bit trickier... in the pure Android/Java way you would pass a listener to the child controller and the last would act on the listener.

#### Controller can be a Sibling of another controller:
In this case both sibling controllers cannot obtain a reference to each other unless managed by a common parent to oversee the exchange of reference between the two,
kind of what you would do with Fragments trying to communicate between one another.. they will do that via the Activity.. which is ridicules.

#### Controller might or might not be in the view hierarchy:
This is implementation specific, but it would probably be managed from the Activity.. which is again, ridicules.

Cyborg handles these situations with dispatching an event.
The receiving controller would implement an interface and the communicating controller would dispatch an event with that interface.

Let's talk a look at this [complex yet unrealistic example]:

 * Controller1 listen to events from Controller3.
 * Controller2 listen to events from Controller1 and Controller3.
 * Controller3 listen to events from Controller2.

You should run the example, and look at the code.. it would make much more sense then!


[complex yet unrealistic example]: (https://github.com/nu-art/cyborg-video-demo/tree/master/tutorials/002-controllers/controller-communication)