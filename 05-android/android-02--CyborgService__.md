# Services

I've been trying really really hard to understand why the hell services are needed in Android, except for the obvious reason of keeping the application process up and running.

Any action you would like to perform can be simply and even preferably be executed using a **Runnable** executed on a thread pool, and NOT in a service! why...? so you can perform that action independently from anywhere you'd like, without overly complicating things with intent and Parcelables.

(NOTE: See my Cyborg best practices)

So use services to keep your application alive, or for aidl, just do yourself a favor and create a module to handle any action you want to perform.

An example for a foreground service:

```java
public class MyForegroundService extends ApplicationService {}
```