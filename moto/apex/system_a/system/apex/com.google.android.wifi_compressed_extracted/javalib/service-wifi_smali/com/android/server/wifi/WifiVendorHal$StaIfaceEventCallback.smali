.class Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;
.super Ljava/lang/Object;
.source "WifiVendorHal.java"

# interfaces
.implements Lcom/android/server/wifi/hal/WifiStaIface$Callback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiVendorHal;


# direct methods
.method public static synthetic $r8$lambda$7o-oF02jLmZcVoO-v0SjQIcnphs(Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;III)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;->lambda$onTwtSessionTeardown$2(III)V

    return-void
.end method

.method public static synthetic $r8$lambda$QbJ9qnvC7i63CDReYTeIU73eGJk(Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;IILandroid/os/Bundle;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;->lambda$onTwtSessionStats$3(IILandroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$osn_UFzsE1NL-qUR6TrFOIA11iM(Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;->lambda$onTwtFailure$0(II)V

    return-void
.end method

.method public static synthetic $r8$lambda$qpFqYzfuid7KYI_ee7D1PC4XpHA(Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;IIJII)V
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p6}, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;->lambda$onTwtSessionCreate$1(IIJII)V

    return-void
.end method

.method private constructor <init>(Lcom/android/server/wifi/WifiVendorHal;)V
    .registers 2

    .line 1687
    iput-object p1, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiVendorHal;Lcom/android/server/wifi/WifiVendorHal-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;-><init>(Lcom/android/server/wifi/WifiVendorHal;)V

    return-void
.end method

.method private synthetic lambda$onTwtFailure$0(II)V
    .registers 4

    .line 1747
    iget-object v0, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    invoke-static {v0}, Lcom/android/server/wifi/WifiVendorHal;->-$$Nest$fgetmWifiTwtEvents(Lcom/android/server/wifi/WifiVendorHal;)Lcom/android/server/wifi/WifiNative$WifiTwtEvents;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 1748
    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    invoke-static {p0}, Lcom/android/server/wifi/WifiVendorHal;->-$$Nest$fgetmWifiTwtEvents(Lcom/android/server/wifi/WifiVendorHal;)Lcom/android/server/wifi/WifiNative$WifiTwtEvents;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/WifiNative$WifiTwtEvents;->onTwtFailure(II)V

    return-void
.end method

.method private synthetic lambda$onTwtSessionCreate$1(IIJII)V
    .registers 14

    .line 1768
    iget-object v0, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    invoke-static {v0}, Lcom/android/server/wifi/WifiVendorHal;->-$$Nest$fgetmWifiTwtEvents(Lcom/android/server/wifi/WifiVendorHal;)Lcom/android/server/wifi/WifiNative$WifiTwtEvents;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 1769
    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    invoke-static {p0}, Lcom/android/server/wifi/WifiVendorHal;->-$$Nest$fgetmWifiTwtEvents(Lcom/android/server/wifi/WifiVendorHal;)Lcom/android/server/wifi/WifiNative$WifiTwtEvents;

    move-result-object v0

    move v1, p1

    move v2, p2

    move-wide v3, p3

    move v5, p5

    move v6, p6

    invoke-interface/range {v0 .. v6}, Lcom/android/server/wifi/WifiNative$WifiTwtEvents;->onTwtSessionCreate(IIJII)V

    return-void
.end method

.method private synthetic lambda$onTwtSessionStats$3(IILandroid/os/Bundle;)V
    .registers 5

    .line 1807
    iget-object v0, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    invoke-static {v0}, Lcom/android/server/wifi/WifiVendorHal;->-$$Nest$fgetmWifiTwtEvents(Lcom/android/server/wifi/WifiVendorHal;)Lcom/android/server/wifi/WifiNative$WifiTwtEvents;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 1808
    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    invoke-static {p0}, Lcom/android/server/wifi/WifiVendorHal;->-$$Nest$fgetmWifiTwtEvents(Lcom/android/server/wifi/WifiVendorHal;)Lcom/android/server/wifi/WifiNative$WifiTwtEvents;

    move-result-object p0

    invoke-interface {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiNative$WifiTwtEvents;->onTwtSessionStats(IILandroid/os/Bundle;)V

    return-void
.end method

.method private synthetic lambda$onTwtSessionTeardown$2(III)V
    .registers 5

    .line 1789
    iget-object v0, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    invoke-static {v0}, Lcom/android/server/wifi/WifiVendorHal;->-$$Nest$fgetmWifiTwtEvents(Lcom/android/server/wifi/WifiVendorHal;)Lcom/android/server/wifi/WifiNative$WifiTwtEvents;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 1790
    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    invoke-static {p0}, Lcom/android/server/wifi/WifiVendorHal;->-$$Nest$fgetmWifiTwtEvents(Lcom/android/server/wifi/WifiVendorHal;)Lcom/android/server/wifi/WifiNative$WifiTwtEvents;

    move-result-object p0

    invoke-interface {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiNative$WifiTwtEvents;->onTwtSessionTeardown(III)V

    return-void
.end method


# virtual methods
.method public onBackgroundFullScanResult(IILandroid/net/wifi/ScanResult;)V
    .registers 7

    .line 1702
    iget-object v0, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    iget-object v0, v0, Lcom/android/server/wifi/WifiVendorHal;->mVerboseLog:Lcom/android/server/wifi/WifiLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onBackgroundFullScanResult "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/android/server/wifi/WifiLog;->d(Ljava/lang/String;)V

    .line 1704
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1705
    :try_start_18
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mScan:Lcom/android/server/wifi/WifiVendorHal$CurrentBackgroundScan;

    if-eqz p0, :cond_2c

    iget v1, p0, Lcom/android/server/wifi/WifiVendorHal$CurrentBackgroundScan;->cmdId:I

    if-eq p1, v1, :cond_23

    goto :goto_2c

    .line 1706
    :cond_23
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal$CurrentBackgroundScan;->eventHandler:Lcom/android/server/wifi/WifiNative$ScanEventHandler;

    .line 1707
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_18 .. :try_end_26} :catchall_2a

    .line 1708
    invoke-interface {p0, p3, p2}, Lcom/android/server/wifi/WifiNative$ScanEventHandler;->onFullScanResult(Landroid/net/wifi/ScanResult;I)V

    return-void

    :catchall_2a
    move-exception p0

    goto :goto_2e

    .line 1705
    :cond_2c
    :goto_2c
    :try_start_2c
    monitor-exit v0

    return-void

    .line 1707
    :goto_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_2c .. :try_end_2f} :catchall_2a

    throw p0
.end method

.method public onBackgroundScanFailure(I)V
    .registers 5

    .line 1690
    iget-object v0, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    iget-object v0, v0, Lcom/android/server/wifi/WifiVendorHal;->mVerboseLog:Lcom/android/server/wifi/WifiLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onBackgroundScanFailure "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/android/server/wifi/WifiLog;->d(Ljava/lang/String;)V

    .line 1692
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1693
    :try_start_18
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mScan:Lcom/android/server/wifi/WifiVendorHal$CurrentBackgroundScan;

    if-eqz p0, :cond_2d

    iget v1, p0, Lcom/android/server/wifi/WifiVendorHal$CurrentBackgroundScan;->cmdId:I

    if-eq p1, v1, :cond_23

    goto :goto_2d

    .line 1694
    :cond_23
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal$CurrentBackgroundScan;->eventHandler:Lcom/android/server/wifi/WifiNative$ScanEventHandler;

    .line 1695
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_18 .. :try_end_26} :catchall_2b

    const/4 p1, 0x3

    .line 1696
    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiNative$ScanEventHandler;->onScanStatus(I)V

    return-void

    :catchall_2b
    move-exception p0

    goto :goto_2f

    .line 1693
    :cond_2d
    :goto_2d
    :try_start_2d
    monitor-exit v0

    return-void

    .line 1695
    :goto_2f
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_2d .. :try_end_30} :catchall_2b

    throw p0
.end method

.method public onBackgroundScanResults(I[Landroid/net/wifi/WifiScanner$ScanData;)V
    .registers 6

    .line 1713
    iget-object v0, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    iget-object v0, v0, Lcom/android/server/wifi/WifiVendorHal;->mVerboseLog:Lcom/android/server/wifi/WifiLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onBackgroundScanResults "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/android/server/wifi/WifiLog;->d(Ljava/lang/String;)V

    .line 1718
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1719
    :try_start_18
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mScan:Lcom/android/server/wifi/WifiVendorHal$CurrentBackgroundScan;

    if-eqz p0, :cond_2f

    iget v1, p0, Lcom/android/server/wifi/WifiVendorHal$CurrentBackgroundScan;->cmdId:I

    if-eq p1, v1, :cond_23

    goto :goto_2f

    .line 1720
    :cond_23
    iget-object p1, p0, Lcom/android/server/wifi/WifiVendorHal$CurrentBackgroundScan;->eventHandler:Lcom/android/server/wifi/WifiNative$ScanEventHandler;

    .line 1721
    iput-object p2, p0, Lcom/android/server/wifi/WifiVendorHal$CurrentBackgroundScan;->latestScanResults:[Landroid/net/wifi/WifiScanner$ScanData;

    .line 1722
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_18 .. :try_end_28} :catchall_2d

    const/4 p0, 0x0

    .line 1723
    invoke-interface {p1, p0}, Lcom/android/server/wifi/WifiNative$ScanEventHandler;->onScanStatus(I)V

    return-void

    :catchall_2d
    move-exception p0

    goto :goto_31

    .line 1719
    :cond_2f
    :goto_2f
    :try_start_2f
    monitor-exit v0

    return-void

    .line 1722
    :goto_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_2d

    throw p0
.end method

.method public onRssiThresholdBreached(I[BI)V
    .registers 6

    .line 1728
    iget-object p2, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    iget-object p2, p2, Lcom/android/server/wifi/WifiVendorHal;->mVerboseLog:Lcom/android/server/wifi/WifiLog;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onRssiThresholdBreached "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "currRssi "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0}, Lcom/android/server/wifi/WifiLog;->d(Ljava/lang/String;)V

    .line 1730
    sget-object p2, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter p2

    .line 1731
    :try_start_20
    iget-object v0, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    invoke-static {v0}, Lcom/android/server/wifi/WifiVendorHal;->-$$Nest$fgetmWifiRssiEventHandler(Lcom/android/server/wifi/WifiVendorHal;)Lcom/android/server/wifi/WifiNative$WifiRssiEventHandler;

    move-result-object v0

    if-eqz v0, :cond_3b

    const/16 v0, 0x1d7f

    if-eq p1, v0, :cond_2d

    goto :goto_3b

    .line 1732
    :cond_2d
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    invoke-static {p0}, Lcom/android/server/wifi/WifiVendorHal;->-$$Nest$fgetmWifiRssiEventHandler(Lcom/android/server/wifi/WifiVendorHal;)Lcom/android/server/wifi/WifiNative$WifiRssiEventHandler;

    move-result-object p0

    .line 1733
    monitor-exit p2
    :try_end_34
    .catchall {:try_start_20 .. :try_end_34} :catchall_39

    int-to-byte p1, p3

    .line 1734
    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiNative$WifiRssiEventHandler;->onRssiThresholdBreached(B)V

    return-void

    :catchall_39
    move-exception p0

    goto :goto_3d

    .line 1731
    :cond_3b
    :goto_3b
    :try_start_3b
    monitor-exit p2

    return-void

    .line 1733
    :goto_3d
    monitor-exit p2
    :try_end_3e
    .catchall {:try_start_3b .. :try_end_3e} :catchall_39

    throw p0
.end method

.method public onTwtFailure(II)V
    .registers 6

    .line 1745
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1746
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    invoke-static {v1}, Lcom/android/server/wifi/WifiVendorHal;->-$$Nest$fgetmHalEventHandler(Lcom/android/server/wifi/WifiVendorHal;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, p1, p2}, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;II)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1750
    monitor-exit v0

    return-void

    :catchall_13
    move-exception p0

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    throw p0
.end method

.method public onTwtSessionCreate(IIJII)V
    .registers 17

    .line 1766
    sget-object v1, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1767
    :try_start_3
    iget-object v0, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    invoke-static {v0}, Lcom/android/server/wifi/WifiVendorHal;->-$$Nest$fgetmHalEventHandler(Lcom/android/server/wifi/WifiVendorHal;)Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda1;

    move-object v3, p0

    move v4, p1

    move v5, p2

    move-wide v6, p3

    move v8, p5

    move/from16 v9, p6

    invoke-direct/range {v2 .. v9}, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;IIJII)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1773
    monitor-exit v1

    return-void

    :catchall_1a
    move-exception v0

    move-object p0, v0

    monitor-exit v1
    :try_end_1d
    .catchall {:try_start_3 .. :try_end_1d} :catchall_1a

    throw p0
.end method

.method public onTwtSessionStats(IILandroid/os/Bundle;)V
    .registers 7

    .line 1805
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1806
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    invoke-static {v1}, Lcom/android/server/wifi/WifiVendorHal;->-$$Nest$fgetmHalEventHandler(Lcom/android/server/wifi/WifiVendorHal;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1, p2, p3}, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;IILandroid/os/Bundle;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1810
    monitor-exit v0

    return-void

    :catchall_13
    move-exception p0

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    throw p0
.end method

.method public onTwtSessionTeardown(III)V
    .registers 7

    .line 1787
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1788
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    invoke-static {v1}, Lcom/android/server/wifi/WifiVendorHal;->-$$Nest$fgetmHalEventHandler(Lcom/android/server/wifi/WifiVendorHal;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, p1, p2, p3}, Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/WifiVendorHal$StaIfaceEventCallback;III)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1792
    monitor-exit v0

    return-void

    :catchall_13
    move-exception p0

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    throw p0
.end method
