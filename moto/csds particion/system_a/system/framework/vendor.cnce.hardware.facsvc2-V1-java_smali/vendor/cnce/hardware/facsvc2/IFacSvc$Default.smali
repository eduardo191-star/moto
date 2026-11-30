.class public Lvendor/cnce/hardware/facsvc2/IFacSvc$Default;
.super Ljava/lang/Object;
.source "IFacSvc.java"

# interfaces
.implements Lvendor/cnce/hardware/facsvc2/IFacSvc;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lvendor/cnce/hardware/facsvc2/IFacSvc;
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

    .line 89
    const/4 v0, 0x0

    return-object v0
.end method

.method public cancel_fp_notify()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 21
    return-void
.end method

.method public customer_cmd_handle([B)[B
    .registers 3
    .param p1, "val"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 25
    const/4 v0, 0x0

    return-object v0
.end method

.method public fac_cmd_handle([B)[B
    .registers 3
    .param p1, "val"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 30
    const/4 v0, 0x0

    return-object v0
.end method

.method public fac_cmd_handle_string(ILjava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p1, "cmd_id"    # I
    .param p2, "argv"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 35
    const/4 v0, 0x0

    return-object v0
.end method

.method public fac_partition_read(II)[B
    .registers 4
    .param p1, "offset"    # I
    .param p2, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 40
    const/4 v0, 0x0

    return-object v0
.end method

.method public fac_partition_read_string(II)Ljava/lang/String;
    .registers 4
    .param p1, "offset"    # I
    .param p2, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 45
    const/4 v0, 0x0

    return-object v0
.end method

.method public fac_partition_write(II[B)I
    .registers 5
    .param p1, "offset"    # I
    .param p2, "length"    # I
    .param p3, "val"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 50
    const/4 v0, 0x0

    return v0
.end method

.method public fac_partition_write_string(IILjava/lang/String;)I
    .registers 5
    .param p1, "offset"    # I
    .param p2, "length"    # I
    .param p3, "val"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 55
    const/4 v0, 0x0

    return v0
.end method

.method public fp_test(I)I
    .registers 3
    .param p1, "cmd"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 60
    const/4 v0, 0x0

    return v0
.end method

.method public getInterfaceHash()Ljava/lang/String;
    .registers 2

    .line 85
    const-string v0, ""

    return-object v0
.end method

.method public getInterfaceVersion()I
    .registers 2

    .line 81
    const/4 v0, 0x0

    return v0
.end method

.method public register_callback(Lvendor/cnce/hardware/facsvc2/IFacSvcCb;)V
    .registers 2
    .param p1, "callback"    # Lvendor/cnce/hardware/facsvc2/IFacSvcCb;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 64
    return-void
.end method

.method public set_fp_nofity(Lvendor/cnce/hardware/facsvc2/IFacSvcCb;)V
    .registers 2
    .param p1, "clientCallback"    # Lvendor/cnce/hardware/facsvc2/IFacSvcCb;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 73
    return-void
.end method

.method public set_mdm_log_state(I)I
    .registers 3
    .param p1, "state"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 77
    const/4 v0, 0x0

    return v0
.end method
