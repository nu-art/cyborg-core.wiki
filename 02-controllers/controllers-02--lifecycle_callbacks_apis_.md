# Controller lifecycle

Cyborg's controller follow the basic lifecycle of Android Activity, which is far simpler than the ~20 states a Fragment has

In case you are not familiar with the common Android lifecycle:


Cyborg's controllers have a few extra "lifecycle" callbacks, but you don't really have to implement them,
they are used for a more complex behavior:

#### Creation Callbacks:

 * extractMembers - You should have seen this in action in the [Controllers Overview] wiki.

#### State loss callbacks:

 * onPreSaveState
 * onPostRestoredState
 * onReady

You can learn more about these with [Controllers State loss] wiki.


#### Callbacks:

 * onBackPressed - **Don't get confused**.. calling this method would do **nothing**!! This callback would be called when user pressed the back button or you called **getActivity().onBackPressed()**


#### APIs

 * blockTouchEvents / enableTouchEvents - Will block or enable touch events from propagating to behind views.
 * dismissOnTouchEvent - Will call activity.onBackPressed() once user touch the view of the root controller useful for dismissible dialogs.
 * [canExecute] - Will return true only if **dt** has passed since last call to it.. useful when user can press too many buttons in one screen.
 * [getStack] - Will return an instance of the stack controller this controller is in.
 * [injectController] - Will inject a controller into the designated view.
 * [setupRecycler] - Will assist in creating a RecyclerView.
 * [setupViewPager] - Will assist in creating a ViewPager.
 * [setupSpinner] - Will assist in creating a Spinner.


[setupRecycler]: views-01--recycler-view__
[setupViewPager]: views-03--view-pager__
[setupSpinner]: views-04--spinner__
[getStack]: controllers-22--get-stack__
[injectController]: controllers-20--injecting-dynamically__
[Controllers Overview]: controllers-01--overview
[Controllers State loss]: controllers-04--state-loss__
[canExecute]: controllers-21--can-execute__