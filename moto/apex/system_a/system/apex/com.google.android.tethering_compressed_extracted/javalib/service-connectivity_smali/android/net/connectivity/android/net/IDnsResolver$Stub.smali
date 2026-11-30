.class public abstract Landroid/net/connectivity/android/net/IDnsResolver$Stub;
.super Landroid/os/Binder;
.source "IDnsResolver.java"

# interfaces
.implements Landroid/net/connectivity/android/net/IDnsResolver;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/android/net/IDnsResolver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/android/net/IDnsResolver$Stub$Proxy;
    }
.end annotation


# direct methods
.method public static asInterface(Landroid/os/IBinder;)Landroid/net/connectivity/android/net/IDnsResolver;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 105
    :cond_4
    sget-object v0, Landroid/net/connectivity/android/net/IDnsResolver;->DESCRIPTOR:Ljava/lang/String;

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 106
    instance-of v1, v0, Landroid/net/connectivity/android/net/IDnsResolver;

    if-eqz v1, :cond_13

    .line 107
    check-cast v0, Landroid/net/connectivity/android/net/IDnsResolver;

    return-object v0

    .line 109
    :cond_13
    new-instance v0, Landroid/net/connectivity/android/net/IDnsResolver$Stub$Proxy;

    invoke-direct {v0, p0}, Landroid/net/connectivity/android/net/IDnsResolver$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method
