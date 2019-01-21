# StackController

The stack controller is responsible on managing the controller layers, transition between Layers and manage the lifecycle of the controllers
within the stack. It also manages the back press queue and pops the controllers according to the layers configurations.

Every controller can implicitly add layers to its closest stack parent in the hierarchy, we will use the [Splash Screen] as an example.
In the splash screen example we defined the root Cyborg view to be a stack controller:


```xml
<com.nu.art.cyborg.core.CyborgView
    android:id="@+id/Tag_RootStack_0"
    ...
    cyborg:controller="com.nu.art.cyborg.core.CyborgStackController"
    ...
    />
```

We have defined the Controller_SplashScreen to be the root controller in that stack"

```xml
<com.nu.art.cyborg.core.CyborgView
    android:id="@+id/Tag_RootStack_0"
    ...
    cyborg:rootController="com.nu.art.cyborg.splash.ui.controllers.Controller_SplashScreen"
    ...
    />
```

We have also defined that The root controller, would not remain in stack:
Which means that when a new screen would be layered on top of the root Controller, the root controller would be destroyed and garbage collected.

```xml
<com.nu.art.cyborg.core.CyborgView
    android:id="@+id/Tag_RootStack_0"
    ...
    cyborg:rootKeep="false"
    ...
    />
```


You can define a default transition and transition duration for the stack, and can override each new layer when adding it programmatically:
```xml
<com.nu.art.cyborg.core.CyborgView
    android:id="@+id/Tag_RootStack_0"
    ...
    cyborg:transition="Fade"
    cyborg:transitionDuration="400"
    ...
    />
```


You can define a default transition and transition duration for the stack, and can override each new layer when adding it programmatically:
```xml
<com.nu.art.cyborg.core.CyborgView
    android:id="@+id/Tag_RootStack_0"
    ...
    cyborg:rootTag="SplashScreen"
    ...
    />
```


You can add a controller to the stack from every Controller that is in the stack. To create and add a new layer:
We create a new layer builder that is attached to the parent stack, and tell it which
controller we want to inject into the stack above our **Controller_SplashScreen**

When done configuring the stack layer builder we call the **.build()** and the controller would be animated onto the stack.

```java
    ...

    private void moveToNextScreen() {
        shownSplash = true;
        createLayerBuilder()
            .setControllerType(Controller_Homepage.class)
            .build();
    }

    ...
```



NEXT: [Understa]