.class public Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannelServiceController$Default;
.super Ljava/lang/Object;
.source "IImsDataChannelServiceController.java"

# interfaces
.implements Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannelServiceController;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannelServiceController;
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

    .line 22
    const/4 v0, 0x0

    return-object v0
.end method

.method public createImsDataChannel([Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .registers 5
    .param p1, "dcIds"    # [Ljava/lang/String;
    .param p2, "appInfoXml"    # Ljava/lang/String;
    .param p3, "slotId"    # I
    .param p4, "telecommCallId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 13
    return-void
.end method

.method public deleteImsDataChannel([Ljava/lang/String;ILjava/lang/String;)V
    .registers 4
    .param p1, "dcIds"    # [Ljava/lang/String;
    .param p2, "slotId"    # I
    .param p3, "telecommCallId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 16
    return-void
.end method

.method public setImsDataChannelCallback(Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannelCallback;ILjava/lang/String;)V
    .registers 4
    .param p1, "l"    # Lcom/ct/ertclib/dc/aidl/V1_0/IImsDataChannelCallback;
    .param p2, "slotId"    # I
    .param p3, "telecommCallId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 19
    return-void
.end method
