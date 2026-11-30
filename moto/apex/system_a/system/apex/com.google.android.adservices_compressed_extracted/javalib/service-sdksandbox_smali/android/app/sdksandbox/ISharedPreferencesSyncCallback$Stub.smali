.class public abstract Landroid/app/sdksandbox/ISharedPreferencesSyncCallback$Stub;
.super Landroid/os/Binder;
.source "ISharedPreferencesSyncCallback.java"

# interfaces
.implements Landroid/app/sdksandbox/ISharedPreferencesSyncCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/app/sdksandbox/ISharedPreferencesSyncCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/app/sdksandbox/ISharedPreferencesSyncCallback$Stub$Proxy;
    }
.end annotation


# direct methods
.method public static asInterface(Landroid/os/IBinder;)Landroid/app/sdksandbox/ISharedPreferencesSyncCallback;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 45
    :cond_4
    const-string v0, "android.app.sdksandbox.ISharedPreferencesSyncCallback"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 46
    instance-of v1, v0, Landroid/app/sdksandbox/ISharedPreferencesSyncCallback;

    if-eqz v1, :cond_13

    .line 47
    check-cast v0, Landroid/app/sdksandbox/ISharedPreferencesSyncCallback;

    return-object v0

    .line 49
    :cond_13
    new-instance v0, Landroid/app/sdksandbox/ISharedPreferencesSyncCallback$Stub$Proxy;

    invoke-direct {v0, p0}, Landroid/app/sdksandbox/ISharedPreferencesSyncCallback$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method
