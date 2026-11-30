.class public interface abstract Landroid/devicelock/ILockUnlockDeviceCallback;
.super Ljava/lang/Object;
.source "ILockUnlockDeviceCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/devicelock/ILockUnlockDeviceCallback$Stub;,
        Landroid/devicelock/ILockUnlockDeviceCallback$Default;
    }
.end annotation


# static fields
.field public static final blacklist DESCRIPTOR:Ljava/lang/String; = "android.devicelock.ILockUnlockDeviceCallback"


# virtual methods
.method public abstract blacklist onDeviceLockedUnlocked()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract blacklist onError(Landroid/devicelock/ParcelableException;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
