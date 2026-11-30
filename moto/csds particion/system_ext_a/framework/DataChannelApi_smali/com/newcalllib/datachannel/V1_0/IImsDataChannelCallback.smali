.class public interface abstract Lcom/newcalllib/datachannel/V1_0/IImsDataChannelCallback;
.super Ljava/lang/Object;
.source "IImsDataChannelCallback.java"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/newcalllib/datachannel/V1_0/IImsDataChannelCallback$Stub;,
        Lcom/newcalllib/datachannel/V1_0/IImsDataChannelCallback$Default;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "com.newcalllib.datachannel.V1_0.IImsDataChannelCallback"


# virtual methods
.method public abstract onApplicationDataChannelResponse(Lcom/newcalllib/datachannel/V1_0/IImsDataChannel;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method

.method public abstract onBootstrapDataChannelResponse(Lcom/newcalllib/datachannel/V1_0/IImsDataChannel;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation
.end method
