.class public interface abstract Landroid/app/sdksandbox/ISdkSandboxManager;
.super Ljava/lang/Object;
.source "ISdkSandboxManager.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/app/sdksandbox/ISdkSandboxManager$_Parcel;,
        Landroid/app/sdksandbox/ISdkSandboxManager$Stub;
    }
.end annotation


# virtual methods
.method public abstract addSdkSandboxProcessDeathCallback(Ljava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;Landroid/app/sdksandbox/ISdkSandboxProcessDeathCallback;)V
.end method

.method public abstract getAdServicesManager()Landroid/os/IBinder;
.end method

.method public abstract getAppOwnedSdkSandboxInterfaces(Ljava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;)Ljava/util/List;
.end method

.method public abstract getSandboxedSdks(Ljava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;)Ljava/util/List;
.end method

.method public abstract isSdkSandboxServiceRunning(Ljava/lang/String;)Z
.end method

.method public abstract loadSdk(Ljava/lang/String;Landroid/os/IBinder;Ljava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;Landroid/os/Bundle;Landroid/app/sdksandbox/ILoadSdkCallback;)V
.end method

.method public abstract logSandboxActivityApiLatency(III)V
.end method

.method public abstract logSandboxApiLatency(Landroid/app/sdksandbox/SandboxLatencyInfo;)V
.end method

.method public abstract registerAppOwnedSdkSandboxInterface(Ljava/lang/String;Landroid/app/sdksandbox/AppOwnedSdkSandboxInterface;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
.end method

.method public abstract removeSdkSandboxProcessDeathCallback(Ljava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;Landroid/app/sdksandbox/ISdkSandboxProcessDeathCallback;)V
.end method

.method public abstract requestSurfacePackage(Ljava/lang/String;Ljava/lang/String;Landroid/os/IBinder;IIILandroid/app/sdksandbox/SandboxLatencyInfo;Landroid/os/Bundle;Landroid/app/sdksandbox/IRequestSurfacePackageCallback;)V
.end method

.method public abstract stopSdkSandbox(Ljava/lang/String;)V
.end method

.method public abstract syncDataFromClient(Ljava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;Landroid/app/sdksandbox/SharedPreferencesUpdate;Landroid/app/sdksandbox/ISharedPreferencesSyncCallback;)V
.end method

.method public abstract unloadSdk(Ljava/lang/String;Ljava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
.end method

.method public abstract unregisterAppOwnedSdkSandboxInterface(Ljava/lang/String;Ljava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
.end method
