.class public abstract Landroid/app/sdksandbox/IRequestSurfacePackageCallback$Stub;
.super Landroid/os/Binder;
.source "IRequestSurfacePackageCallback.java"

# interfaces
.implements Landroid/app/sdksandbox/IRequestSurfacePackageCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/app/sdksandbox/IRequestSurfacePackageCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/app/sdksandbox/IRequestSurfacePackageCallback$Stub$Proxy;
    }
.end annotation


# direct methods
.method public static asInterface(Landroid/os/IBinder;)Landroid/app/sdksandbox/IRequestSurfacePackageCallback;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 45
    :cond_4
    const-string v0, "android.app.sdksandbox.IRequestSurfacePackageCallback"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 46
    instance-of v1, v0, Landroid/app/sdksandbox/IRequestSurfacePackageCallback;

    if-eqz v1, :cond_13

    .line 47
    check-cast v0, Landroid/app/sdksandbox/IRequestSurfacePackageCallback;

    return-object v0

    .line 49
    :cond_13
    new-instance v0, Landroid/app/sdksandbox/IRequestSurfacePackageCallback$Stub$Proxy;

    invoke-direct {v0, p0}, Landroid/app/sdksandbox/IRequestSurfacePackageCallback$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method
