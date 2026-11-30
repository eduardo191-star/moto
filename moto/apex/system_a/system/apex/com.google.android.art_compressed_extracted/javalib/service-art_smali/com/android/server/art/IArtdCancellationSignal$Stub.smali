.class public abstract Lcom/android/server/art/IArtdCancellationSignal$Stub;
.super Landroid/os/Binder;
.source "IArtdCancellationSignal.java"

# interfaces
.implements Lcom/android/server/art/IArtdCancellationSignal;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/IArtdCancellationSignal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/IArtdCancellationSignal$Stub$Proxy;
    }
.end annotation


# direct methods
.method public static asInterface(Landroid/os/IBinder;)Lcom/android/server/art/IArtdCancellationSignal;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 52
    :cond_4
    const-string v0, "com.android.server.art.IArtdCancellationSignal"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 53
    instance-of v1, v0, Lcom/android/server/art/IArtdCancellationSignal;

    if-eqz v1, :cond_13

    .line 54
    check-cast v0, Lcom/android/server/art/IArtdCancellationSignal;

    return-object v0

    .line 56
    :cond_13
    new-instance v0, Lcom/android/server/art/IArtdCancellationSignal$Stub$Proxy;

    invoke-direct {v0, p0}, Lcom/android/server/art/IArtdCancellationSignal$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method
