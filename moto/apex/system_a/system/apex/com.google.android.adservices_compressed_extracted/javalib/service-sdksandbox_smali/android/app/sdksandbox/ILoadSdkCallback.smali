.class public interface abstract Landroid/app/sdksandbox/ILoadSdkCallback;
.super Ljava/lang/Object;
.source "ILoadSdkCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/app/sdksandbox/ILoadSdkCallback$Stub;
    }
.end annotation


# virtual methods
.method public abstract onLoadSdkFailure(Landroid/app/sdksandbox/LoadSdkException;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
.end method

.method public abstract onLoadSdkSuccess(Landroid/app/sdksandbox/SandboxedSdk;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
.end method
