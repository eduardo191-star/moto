.class public interface abstract Lcom/android/sdksandbox/IRequestSurfacePackageFromSdkCallback;
.super Ljava/lang/Object;
.source "IRequestSurfacePackageFromSdkCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/sdksandbox/IRequestSurfacePackageFromSdkCallback$Stub;
    }
.end annotation


# virtual methods
.method public abstract onSurfacePackageError(ILjava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
.end method

.method public abstract onSurfacePackageReady(Landroid/view/SurfaceControlViewHost$SurfacePackage;ILandroid/os/Bundle;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
.end method
