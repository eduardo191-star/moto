.class public interface abstract Lcom/newcalllib/datachannel/V1_0/IImsDataChannelServiceController;
.super Ljava/lang/Object;
.source "IImsDataChannelServiceController.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/newcalllib/datachannel/V1_0/IImsDataChannelServiceController$Stub;,
        Lcom/newcalllib/datachannel/V1_0/IImsDataChannelServiceController$Default;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "com.newcalllib.datachannel.V1_0.IImsDataChannelServiceController"


# virtual methods
.method public abstract createImsDataChannel([Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract setImsDataChannelCallback(Lcom/newcalllib/datachannel/V1_0/IImsDataChannelCallback;ILjava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
