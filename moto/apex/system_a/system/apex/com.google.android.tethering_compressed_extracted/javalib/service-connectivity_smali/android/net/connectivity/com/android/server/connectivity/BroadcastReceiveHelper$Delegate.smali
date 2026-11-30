.class public interface abstract Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper$Delegate;
.super Ljava/lang/Object;
.source "BroadcastReceiveHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/BroadcastReceiveHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Delegate"
.end annotation


# virtual methods
.method public abstract onExternalApplicationsAvailable([Ljava/lang/String;)V
.end method

.method public abstract onPackageAdded(Ljava/lang/String;I)V
.end method

.method public abstract onPackageRemoved(Ljava/lang/String;I)V
.end method

.method public abstract onPackageReplaced(Ljava/lang/String;I)V
.end method

.method public abstract onUserAdded(Landroid/os/UserHandle;)V
.end method

.method public abstract onUserRemoved(Landroid/os/UserHandle;)V
.end method
