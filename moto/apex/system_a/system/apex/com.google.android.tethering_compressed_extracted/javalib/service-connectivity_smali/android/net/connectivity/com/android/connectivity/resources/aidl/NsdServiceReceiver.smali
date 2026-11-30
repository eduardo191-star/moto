.class public interface abstract Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver;
.super Ljava/lang/Object;
.source "NsdServiceReceiver.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver$Stub;
    }
.end annotation


# virtual methods
.method public abstract onCancelled()V
.end method

.method public abstract onServiceFound(Landroid/net/nsd/NsdServiceInfo;)V
.end method

.method public abstract onServiceLost(Landroid/net/nsd/NsdServiceInfo;)V
.end method
