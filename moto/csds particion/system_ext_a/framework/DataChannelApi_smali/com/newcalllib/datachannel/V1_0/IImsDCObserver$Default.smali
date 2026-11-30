.class public Lcom/newcalllib/datachannel/V1_0/IImsDCObserver$Default;
.super Ljava/lang/Object;
.source "IImsDCObserver.java"

# interfaces
.implements Lcom/newcalllib/datachannel/V1_0/IImsDCObserver;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/newcalllib/datachannel/V1_0/IImsDCObserver;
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

    .line 27
    const/4 v0, 0x0

    return-object v0
.end method

.method public onDataChannelStateChange(Lcom/newcalllib/datachannel/V1_0/ImsDCStatus;I)V
    .registers 3
    .param p1, "status"    # Lcom/newcalllib/datachannel/V1_0/ImsDCStatus;
    .param p2, "errCode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 20
    return-void
.end method

.method public onMessage([BI)V
    .registers 3
    .param p1, "data"    # [B
    .param p2, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 24
    return-void
.end method
