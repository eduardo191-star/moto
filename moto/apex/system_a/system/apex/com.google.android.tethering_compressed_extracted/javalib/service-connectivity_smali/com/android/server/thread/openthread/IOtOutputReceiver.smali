.class public interface abstract Lcom/android/server/thread/openthread/IOtOutputReceiver;
.super Ljava/lang/Object;
.source "IOtOutputReceiver.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/thread/openthread/IOtOutputReceiver$Stub;
    }
.end annotation


# virtual methods
.method public abstract onComplete()V
.end method

.method public abstract onError(ILjava/lang/String;)V
.end method

.method public abstract onOutput(Ljava/lang/String;)V
.end method
