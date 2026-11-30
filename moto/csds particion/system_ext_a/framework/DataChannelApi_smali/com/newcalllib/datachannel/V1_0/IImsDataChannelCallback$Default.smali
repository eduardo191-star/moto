.class public Lcom/newcalllib/datachannel/V1_0/IImsDataChannelCallback$Default;
.super Ljava/lang/Object;
.source "IImsDataChannelCallback.java"

# interfaces
.implements Lcom/newcalllib/datachannel/V1_0/IImsDataChannelCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/newcalllib/datachannel/V1_0/IImsDataChannelCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 2

    .line 21
    const/4 v0, 0x0

    return-object v0
.end method

.method public onApplicationDataChannelResponse(Lcom/newcalllib/datachannel/V1_0/IImsDataChannel;)V
    .registers 2
    .param p1, "dc"    # Lcom/newcalllib/datachannel/V1_0/IImsDataChannel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 18
    return-void
.end method

.method public onBootstrapDataChannelResponse(Lcom/newcalllib/datachannel/V1_0/IImsDataChannel;)V
    .registers 2
    .param p1, "dc"    # Lcom/newcalllib/datachannel/V1_0/IImsDataChannel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 14
    return-void
.end method
