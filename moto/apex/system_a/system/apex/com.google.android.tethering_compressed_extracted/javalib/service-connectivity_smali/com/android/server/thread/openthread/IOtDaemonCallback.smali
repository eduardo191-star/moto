.class public interface abstract Lcom/android/server/thread/openthread/IOtDaemonCallback;
.super Ljava/lang/Object;
.source "IOtDaemonCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/thread/openthread/IOtDaemonCallback$Stub;
    }
.end annotation


# virtual methods
.method public abstract onAddressChanged(Ljava/util/List;)V
.end method

.method public abstract onBackboneRouterStateChanged(Lcom/android/server/thread/openthread/BackboneRouterState;)V
.end method

.method public abstract onPrefixChanged(Ljava/util/List;)V
.end method

.method public abstract onStateChanged(Lcom/android/server/thread/openthread/OtDaemonState;J)V
.end method
