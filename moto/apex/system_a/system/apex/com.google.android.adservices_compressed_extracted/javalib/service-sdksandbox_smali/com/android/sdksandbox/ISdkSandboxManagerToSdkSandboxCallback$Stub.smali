.class public abstract Lcom/android/sdksandbox/ISdkSandboxManagerToSdkSandboxCallback$Stub;
.super Landroid/os/Binder;
.source "ISdkSandboxManagerToSdkSandboxCallback.java"

# interfaces
.implements Lcom/android/sdksandbox/ISdkSandboxManagerToSdkSandboxCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/sdksandbox/ISdkSandboxManagerToSdkSandboxCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/sdksandbox/ISdkSandboxManagerToSdkSandboxCallback$Stub$Proxy;
    }
.end annotation


# direct methods
.method public static asInterface(Landroid/os/IBinder;)Lcom/android/sdksandbox/ISdkSandboxManagerToSdkSandboxCallback;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 42
    :cond_4
    const-string v0, "com.android.sdksandbox.ISdkSandboxManagerToSdkSandboxCallback"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 43
    instance-of v1, v0, Lcom/android/sdksandbox/ISdkSandboxManagerToSdkSandboxCallback;

    if-eqz v1, :cond_13

    .line 44
    check-cast v0, Lcom/android/sdksandbox/ISdkSandboxManagerToSdkSandboxCallback;

    return-object v0

    .line 46
    :cond_13
    new-instance v0, Lcom/android/sdksandbox/ISdkSandboxManagerToSdkSandboxCallback$Stub$Proxy;

    invoke-direct {v0, p0}, Lcom/android/sdksandbox/ISdkSandboxManagerToSdkSandboxCallback$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method
