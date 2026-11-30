.class public interface abstract Lcom/android/server/sdksandbox/SdkSandboxManagerLocal;
.super Ljava/lang/Object;
.source "SdkSandboxManagerLocal.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->SYSTEM_SERVER:Landroid/annotation/SystemApi$Client;
.end annotation


# static fields
.field public static final SERVICE_INTERFACE:Ljava/lang/String; = "com.android.sdksandbox.SdkSandboxService"

.field public static final VERIFIER_RECEIVER:Ljava/lang/String; = "com.android.server.sdksandbox.SdkSandboxVerifierReceiver"


# virtual methods
.method public abstract canAccessContentProviderFromSdkSandbox(Landroid/content/pm/ProviderInfo;)Z
.end method

.method public abstract canRegisterBroadcastReceiver(Landroid/content/IntentFilter;IZ)Z
.end method

.method public abstract canSendBroadcast(Landroid/content/Intent;)Z
.end method

.method public abstract enforceAllowedToHostSandboxedActivity(Landroid/content/Intent;ILjava/lang/String;)V
.end method

.method public abstract enforceAllowedToSendBroadcast(Landroid/content/Intent;)V
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end method

.method public abstract enforceAllowedToStartActivity(Landroid/content/Intent;)V
.end method

.method public abstract enforceAllowedToStartOrBindService(Landroid/content/Intent;)V
.end method

.method public abstract getEffectiveTargetSdkVersion(I)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/pm/PackageManager$NameNotFoundException;
        }
    .end annotation
.end method

.method public abstract getSdkSandboxApplicationInfoForInstrumentation(Landroid/content/pm/ApplicationInfo;Z)Landroid/content/pm/ApplicationInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/pm/PackageManager$NameNotFoundException;
        }
    .end annotation
.end method

.method public abstract getSdkSandboxProcessNameForInstrumentation(Landroid/content/pm/ApplicationInfo;)Ljava/lang/String;
.end method

.method public abstract isInstrumentationRunning(Ljava/lang/String;I)Z
.end method

.method public abstract notifyInstrumentationFinished(Ljava/lang/String;I)V
.end method

.method public abstract notifyInstrumentationStarted(Ljava/lang/String;I)V
.end method

.method public abstract registerAdServicesManagerService(Landroid/os/IBinder;Z)V
.end method
