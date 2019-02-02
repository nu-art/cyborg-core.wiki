# Module Packs

From experience, even a simple project if managed correctly will always have a few modules, I have worked on projects with 50 and more.

The next question is how do you manage a mess of 50 modules?
You do that by breaking the 50 modules into ModulePacks of specific goals.

For example if you have a feature in your app that 5 Modules play part in, you **SHOULD** place and initialize them in their dedicated **ModulePack_Feature**
Once you are done grouping all your modules into ModulesPack, you'd be left with which features should be initialized first.

The order of initialization of the Modules, depends on the order you list them in each ModulesPack.
The Order of initialization of the ModulesPack, depends on the order you list them when creating CyborgConfiguration.

For example Cyborg has [BasePack](../blob/master/src/main/java/com/nu/art/cyborg/core/modules/CyborgBasePack.java) that is added with all the core functionality Modules.

**NOTE:** Even if your app has a single Module, you'd still need to declare a **ModulePack** for that specific Module.
