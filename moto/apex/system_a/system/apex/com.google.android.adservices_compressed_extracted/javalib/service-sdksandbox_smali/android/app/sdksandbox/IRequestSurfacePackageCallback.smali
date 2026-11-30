.class public interface abstract Landroid/app/sdksandbox/IRequestSurfacePackageCallback;
.super Ljava/lang/Object;
.source "IRequestSurfacePackageCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/app/sdksandbox/IRequestSurfacePackageCallback$Stub;
    }
.end annotation


# virtual methods
.method public abstract onSurfacePackageError(ILjava/lang/String;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
.end method

.method public abstract onSurfacePackageReady(Landroid/view/SurfaceControlViewHost$SurfacePackage;ILandroid/os/Bundle;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
.end method
