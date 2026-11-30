.class public abstract Lcom/android/server/art/IArtdNotification$Stub;
.super Landroid/os/Binder;
.source "IArtdNotification.java"

# interfaces
.implements Lcom/android/server/art/IArtdNotification;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/IArtdNotification;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/IArtdNotification$Stub$Proxy;
    }
.end annotation


# direct methods
.method public static asInterface(Landroid/os/IBinder;)Lcom/android/server/art/IArtdNotification;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 54
    :cond_4
    const-string v0, "com.android.server.art.IArtdNotification"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 55
    instance-of v1, v0, Lcom/android/server/art/IArtdNotification;

    if-eqz v1, :cond_13

    .line 56
    check-cast v0, Lcom/android/server/art/IArtdNotification;

    return-object v0

    .line 58
    :cond_13
    new-instance v0, Lcom/android/server/art/IArtdNotification$Stub$Proxy;

    invoke-direct {v0, p0}, Lcom/android/server/art/IArtdNotification$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method
