.class public abstract Landroid/ranging/IRangingCapabilitiesCallback$Stub;
.super Landroid/os/Binder;
.source "IRangingCapabilitiesCallback.java"

# interfaces
.implements Landroid/ranging/IRangingCapabilitiesCallback;


# direct methods
.method public static asInterface(Landroid/os/IBinder;)Landroid/ranging/IRangingCapabilitiesCallback;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 42
    :cond_4
    const-string v0, "android.ranging.IRangingCapabilitiesCallback"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 43
    instance-of v1, v0, Landroid/ranging/IRangingCapabilitiesCallback;

    if-eqz v1, :cond_13

    .line 44
    check-cast v0, Landroid/ranging/IRangingCapabilitiesCallback;

    return-object v0

    .line 46
    :cond_13
    new-instance v0, Landroid/ranging/IRangingCapabilitiesCallback$Stub$Proxy;

    invoke-direct {v0, p0}, Landroid/ranging/IRangingCapabilitiesCallback$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method
