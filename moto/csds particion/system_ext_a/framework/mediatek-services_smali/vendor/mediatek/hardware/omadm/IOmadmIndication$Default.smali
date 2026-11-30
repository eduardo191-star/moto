.class public Lvendor/mediatek/hardware/omadm/IOmadmIndication$Default;
.super Ljava/lang/Object;
.source "IOmadmIndication.java"

# interfaces
.implements Lvendor/mediatek/hardware/omadm/IOmadmIndication;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/mediatek/hardware/omadm/IOmadmIndication;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 2

    .line 61
    const/4 v0, 0x0

    return-object v0
.end method

.method public getApnIntTypeInfo(II)I
    .registers 4
    .param p1, "iidex"    # I
    .param p2, "apncls"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 21
    const/4 v0, 0x0

    return v0
.end method

.method public getApnStringTypeInfo(II)Ljava/lang/String;
    .registers 4
    .param p1, "iidex"    # I
    .param p2, "apncls"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 25
    const/4 v0, 0x0

    return-object v0
.end method

.method public getIntTypeInfo(I)I
    .registers 3
    .param p1, "iidex"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 29
    const/4 v0, 0x0

    return v0
.end method

.method public getInterfaceHash()Ljava/lang/String;
    .registers 2

    .line 57
    const-string v0, ""

    return-object v0
.end method

.method public getInterfaceVersion()I
    .registers 2

    .line 53
    const/4 v0, 0x0

    return v0
.end method

.method public getStringTypeInfo(I)Ljava/lang/String;
    .registers 3
    .param p1, "iidex"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 33
    const/4 v0, 0x0

    return-object v0
.end method

.method public requestAdminNetwork(Z)I
    .registers 3
    .param p1, "enable"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 37
    const/4 v0, 0x0

    return v0
.end method

.method public setApnIntTypeInfo(III)I
    .registers 5
    .param p1, "iidex"    # I
    .param p2, "apncls"    # I
    .param p3, "i_info"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 41
    const/4 v0, 0x0

    return v0
.end method

.method public setApnStringTypeInfo(IILjava/lang/String;)I
    .registers 5
    .param p1, "iidex"    # I
    .param p2, "apncls"    # I
    .param p3, "s_info"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 45
    const/4 v0, 0x0

    return v0
.end method

.method public setIntTypeInfo(II)I
    .registers 4
    .param p1, "iidex"    # I
    .param p2, "i_info"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 49
    const/4 v0, 0x0

    return v0
.end method
