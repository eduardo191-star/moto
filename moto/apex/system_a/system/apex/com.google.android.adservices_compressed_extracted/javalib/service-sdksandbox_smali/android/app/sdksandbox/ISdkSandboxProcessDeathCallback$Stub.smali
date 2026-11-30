.class public abstract Landroid/app/sdksandbox/ISdkSandboxProcessDeathCallback$Stub;
.super Landroid/os/Binder;
.source "ISdkSandboxProcessDeathCallback.java"

# interfaces
.implements Landroid/app/sdksandbox/ISdkSandboxProcessDeathCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/app/sdksandbox/ISdkSandboxProcessDeathCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/app/sdksandbox/ISdkSandboxProcessDeathCallback$Stub$Proxy;
    }
.end annotation


# direct methods
.method public static asInterface(Landroid/os/IBinder;)Landroid/app/sdksandbox/ISdkSandboxProcessDeathCallback;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 42
    :cond_4
    const-string v0, "android.app.sdksandbox.ISdkSandboxProcessDeathCallback"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 43
    instance-of v1, v0, Landroid/app/sdksandbox/ISdkSandboxProcessDeathCallback;

    if-eqz v1, :cond_13

    .line 44
    check-cast v0, Landroid/app/sdksandbox/ISdkSandboxProcessDeathCallback;

    return-object v0

    .line 46
    :cond_13
    new-instance v0, Landroid/app/sdksandbox/ISdkSandboxProcessDeathCallback$Stub$Proxy;

    invoke-direct {v0, p0}, Landroid/app/sdksandbox/ISdkSandboxProcessDeathCallback$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method
