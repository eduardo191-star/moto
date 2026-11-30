.class public interface abstract Lcom/android/server/thread/openthread/IOtStatusReceiver;
.super Ljava/lang/Object;
.source "IOtStatusReceiver.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/thread/openthread/IOtStatusReceiver$Stub;
    }
.end annotation


# virtual methods
.method public abstract onError(ILjava/lang/String;)V
.end method

.method public abstract onSuccess()V
.end method
