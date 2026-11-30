.class public Lcom/mediatek/gnssdebugreport/IGnssDebugReportService$Default;
.super Ljava/lang/Object;
.source "IGnssDebugReportService.java"

# interfaces
.implements Lcom/mediatek/gnssdebugreport/IGnssDebugReportService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/gnssdebugreport/IGnssDebugReportService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist addListener(Lcom/mediatek/gnssdebugreport/IDebugReportCallback;)V
    .registers 2
    .param p1, "callback"    # Lcom/mediatek/gnssdebugreport/IDebugReportCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 27
    return-void
.end method

.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 2

    .line 33
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist removeListener(Lcom/mediatek/gnssdebugreport/IDebugReportCallback;)V
    .registers 2
    .param p1, "callback"    # Lcom/mediatek/gnssdebugreport/IDebugReportCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 30
    return-void
.end method

.method public blacklist startDebug(Lcom/mediatek/gnssdebugreport/IDebugReportCallback;)Z
    .registers 3
    .param p1, "callback"    # Lcom/mediatek/gnssdebugreport/IDebugReportCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 13
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist startRecReport(Lcom/mediatek/gnssdebugreport/IDebugReportCallback;)V
    .registers 2
    .param p1, "callback"    # Lcom/mediatek/gnssdebugreport/IDebugReportCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 21
    return-void
.end method

.method public blacklist stopDebug(Lcom/mediatek/gnssdebugreport/IDebugReportCallback;)Z
    .registers 3
    .param p1, "callback"    # Lcom/mediatek/gnssdebugreport/IDebugReportCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 17
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist stopRecReport(Lcom/mediatek/gnssdebugreport/IDebugReportCallback;)V
    .registers 2
    .param p1, "callback"    # Lcom/mediatek/gnssdebugreport/IDebugReportCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 24
    return-void
.end method
