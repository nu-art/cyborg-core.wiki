# Creating Screen Layouts (Activity layout)
While using Cyborg, you will NOT use fragments (unless it came from an SDK), instead your layout will look somewhat like this:

(You could always two CyborgViews in any ViewGroup)


    <?xml version="1.0" encoding="utf-8"?>
    <com.nu.art.software.cyborg.core.CyborgView
        xmlns:android="http://schemas.android.com/apk/res/android" 
        xmlns:cyborg="http://schemas.android.com/apk/res-auto"
        android:layout_width="match_parent"
        android:layout_height="match_parent"
    
        cyborg:controller=".MyController"
        cyborg:tag="mytag"/>


Note the bold texts and keep in mind:

 - In order to fully access the advantages of Cyborg you will have to use CyborgViews instead of where you've used Fragments.
 - Define the Cyborg controller class type FQN (com.app.package.MyController) or RQN (.MyController) associated with the CyborgView.
 - Make sure you define a unique id to each of you CyborgViews.
 - In order to save your controller state make sure you set a tag to your controller. if you would like to save custom data, you'd need to override the **onSaveState** method.


Next: [Controller](https://github.com/nu-art/cyborg-core/wiki/Controller)