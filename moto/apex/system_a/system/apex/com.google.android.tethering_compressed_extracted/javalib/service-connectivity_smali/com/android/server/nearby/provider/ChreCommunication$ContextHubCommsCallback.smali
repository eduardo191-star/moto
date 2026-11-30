.class public interface abstract Lcom/android/server/nearby/provider/ChreCommunication$ContextHubCommsCallback;
.super Ljava/lang/Object;
.source "ChreCommunication.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/nearby/provider/ChreCommunication;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ContextHubCommsCallback"
.end annotation


# virtual methods
.method public abstract onHubReset()V
.end method

.method public abstract onMessageFromNanoApp(Landroid/hardware/location/NanoAppMessage;)V
.end method

.method public abstract onNanoAppRestart(J)V
.end method

.method public abstract started(Z)V
.end method
