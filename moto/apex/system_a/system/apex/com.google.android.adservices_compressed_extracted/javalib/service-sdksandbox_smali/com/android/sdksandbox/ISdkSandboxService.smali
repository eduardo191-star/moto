.class public interface abstract Lcom/android/sdksandbox/ISdkSandboxService;
.super Ljava/lang/Object;
.source "ISdkSandboxService.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/sdksandbox/ISdkSandboxService$Stub;
    }
.end annotation


# virtual methods
.method public abstract computeSdkStorage(Ljava/util/List;Ljava/util/List;Lcom/android/sdksandbox/IComputeSdkStorageCallback;)V
.end method

.method public abstract initialize(Landroid/app/sdksandbox/ISdkToServiceCallback;)V
.end method

.method public abstract loadSdk(Ljava/lang/String;Landroid/content/pm/ApplicationInfo;Ljava/lang/String;Ljava/lang/String;Landroid/content/pm/ApplicationInfo;Landroid/os/Bundle;Lcom/android/sdksandbox/ILoadSdkInSandboxCallback;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
.end method

.method public abstract notifySdkSandboxClientImportanceChange(Z)V
.end method

.method public abstract syncDataFromClient(Landroid/app/sdksandbox/SharedPreferencesUpdate;)V
.end method

.method public abstract unloadSdk(Ljava/lang/String;Lcom/android/sdksandbox/IUnloadSdkInSandboxCallback;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
.end method
