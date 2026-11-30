.class public interface abstract Lcom/android/sdksandbox/ILoadSdkInSandboxCallback;
.super Ljava/lang/Object;
.source "ILoadSdkInSandboxCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/sdksandbox/ILoadSdkInSandboxCallback$Stub;
    }
.end annotation


# virtual methods
.method public abstract onLoadSdkError(Landroid/app/sdksandbox/LoadSdkException;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
.end method

.method public abstract onLoadSdkSuccess(Landroid/app/sdksandbox/SandboxedSdk;Lcom/android/sdksandbox/ISdkSandboxManagerToSdkSandboxCallback;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
.end method
