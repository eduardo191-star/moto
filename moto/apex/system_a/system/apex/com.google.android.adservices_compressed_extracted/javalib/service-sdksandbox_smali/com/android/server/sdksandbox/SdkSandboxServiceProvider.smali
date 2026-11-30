.class public interface abstract Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;
.super Ljava/lang/Object;
.source "SdkSandboxServiceProvider.java"


# virtual methods
.method public abstract bindService(Lcom/android/server/sdksandbox/CallingInfo;Landroid/content/ServiceConnection;)V
.end method

.method public abstract dump(Ljava/io/PrintWriter;)V
.end method

.method public abstract getSandboxStatusForApp(Lcom/android/server/sdksandbox/CallingInfo;)I
.end method

.method public abstract getSdkSandboxServiceForApp(Lcom/android/server/sdksandbox/CallingInfo;)Lcom/android/sdksandbox/ISdkSandboxService;
.end method

.method public abstract isSandboxBoundForApp(Lcom/android/server/sdksandbox/CallingInfo;)Z
.end method

.method public abstract onAppDeath(Lcom/android/server/sdksandbox/CallingInfo;)V
.end method

.method public abstract onSandboxDeath(Lcom/android/server/sdksandbox/CallingInfo;)V
.end method

.method public abstract onServiceConnected(Lcom/android/server/sdksandbox/CallingInfo;Lcom/android/sdksandbox/ISdkSandboxService;)V
.end method

.method public abstract onServiceDisconnected(Lcom/android/server/sdksandbox/CallingInfo;)V
.end method

.method public abstract stopSandboxService(Lcom/android/server/sdksandbox/CallingInfo;)V
.end method

.method public abstract toSandboxProcessName(Lcom/android/server/sdksandbox/CallingInfo;)Ljava/lang/String;
.end method

.method public abstract toSandboxProcessNameForInstrumentation(Lcom/android/server/sdksandbox/CallingInfo;)Ljava/lang/String;
.end method

.method public abstract unbindService(Lcom/android/server/sdksandbox/CallingInfo;)V
.end method
