.class Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback;
.super Ljava/lang/Object;
.source "WifiVendorHal.java"

# interfaces
.implements Lcom/android/server/wifi/hal/WifiChip$Callback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiVendorHal;


# direct methods
.method public static synthetic $r8$lambda$7LW1Q4QJKsPzfoAYy0Gtui9HwAM(Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeEventHandler;Lcom/android/server/wifi/hal/WifiChip$RadioModeInfo;)V
    .registers 2

    .line 1942
    iget p1, p1, Lcom/android/server/wifi/hal/WifiChip$RadioModeInfo;->bandInfo:I

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeEventHandler;->onSbs(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$OcqcJxJzEV_JVdCmuB7_At9iw0U(Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeEventHandler;Lcom/android/server/wifi/hal/WifiChip$RadioModeInfo;)V
    .registers 2

    .line 1951
    iget p1, p1, Lcom/android/server/wifi/hal/WifiChip$RadioModeInfo;->bandInfo:I

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeEventHandler;->onMcc(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$jjEnT5ivjMAmHdc5Nhws_3HUuoA(Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback;Lcom/android/server/wifi/WifiNative$RingBufferStatus;[B)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback;->lambda$onDebugRingBufferDataAvailable$0(Lcom/android/server/wifi/WifiNative$RingBufferStatus;[B)V

    return-void
.end method

.method public static synthetic $r8$lambda$lnGSth498c_u6s1oFsGSH9mi5VQ(Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeEventHandler;)V
    .registers 1

    .line 1938
    invoke-interface {p0}, Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeEventHandler;->onDbs()V

    return-void
.end method

.method public static synthetic $r8$lambda$twSXPS7AHKE3_sxmwlUuMjVaU7M(Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeEventHandler;Lcom/android/server/wifi/hal/WifiChip$RadioModeInfo;)V
    .registers 2

    .line 1955
    iget p1, p1, Lcom/android/server/wifi/hal/WifiChip$RadioModeInfo;->bandInfo:I

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeEventHandler;->onScc(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$u6pyPBwhGvERUBCOtss7g2hdKfg(Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback;[BI)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback;->lambda$onDebugErrorAlert$1([BI)V

    return-void
.end method

.method private constructor <init>(Lcom/android/server/wifi/WifiVendorHal;)V
    .registers 2

    .line 1817
    iput-object p1, p0, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiVendorHal;Lcom/android/server/wifi/WifiVendorHal-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback;-><init>(Lcom/android/server/wifi/WifiVendorHal;)V

    return-void
.end method

.method private synthetic lambda$onDebugErrorAlert$1([BI)V
    .registers 5

    .line 1888
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1889
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    invoke-static {v1}, Lcom/android/server/wifi/WifiVendorHal;->-$$Nest$fgetmLogEventHandler(Lcom/android/server/wifi/WifiVendorHal;)Lcom/android/server/wifi/WifiNative$WifiLoggerEventHandler;

    move-result-object v1

    if-eqz v1, :cond_1b

    if-nez p1, :cond_e

    goto :goto_1b

    .line 1890
    :cond_e
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    invoke-static {p0}, Lcom/android/server/wifi/WifiVendorHal;->-$$Nest$fgetmLogEventHandler(Lcom/android/server/wifi/WifiVendorHal;)Lcom/android/server/wifi/WifiNative$WifiLoggerEventHandler;

    move-result-object p0

    .line 1891
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_19

    .line 1894
    invoke-interface {p0, p2, p1}, Lcom/android/server/wifi/WifiNative$WifiLoggerEventHandler;->onWifiAlert(I[B)V

    return-void

    :catchall_19
    move-exception p0

    goto :goto_1d

    .line 1889
    :cond_1b
    :goto_1b
    :try_start_1b
    monitor-exit v0

    return-void

    .line 1891
    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_1b .. :try_end_1e} :catchall_19

    throw p0
.end method

.method private synthetic lambda$onDebugRingBufferDataAvailable$0(Lcom/android/server/wifi/WifiNative$RingBufferStatus;[B)V
    .registers 5

    .line 1842
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1843
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    invoke-static {v1}, Lcom/android/server/wifi/WifiVendorHal;->-$$Nest$fgetmLogEventHandler(Lcom/android/server/wifi/WifiVendorHal;)Lcom/android/server/wifi/WifiNative$WifiLoggerEventHandler;

    move-result-object v1

    if-eqz v1, :cond_3f

    if-eqz p1, :cond_3f

    if-nez p2, :cond_10

    goto :goto_3f

    .line 1844
    :cond_10
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    invoke-static {p0}, Lcom/android/server/wifi/WifiVendorHal;->-$$Nest$fgetmLogEventHandler(Lcom/android/server/wifi/WifiVendorHal;)Lcom/android/server/wifi/WifiNative$WifiLoggerEventHandler;

    move-result-object p0

    .line 1845
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_3d

    .line 1862
    array-length v0, p2

    .line 1865
    :try_start_18
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/WifiNative$WifiLoggerEventHandler;->onRingBufferData(Lcom/android/server/wifi/WifiNative$RingBufferStatus;[B)V

    .line 1866
    array-length p0, p2
    :try_end_1c
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_18 .. :try_end_1c} :catch_20

    if-eq p0, v0, :cond_1f

    goto :goto_20

    :cond_1f
    return-void

    .line 1874
    :catch_20
    :goto_20
    const-string p0, "WifiVendorHal"

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Conversion failure detected in onDebugRingBufferDataAvailable. The input ArrayList |data| is potentially corrupted. Starting size="

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", final size="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p2, p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :catchall_3d
    move-exception p0

    goto :goto_41

    .line 1843
    :cond_3f
    :goto_3f
    :try_start_3f
    monitor-exit v0

    return-void

    .line 1845
    :goto_41
    monitor-exit v0
    :try_end_42
    .catchall {:try_start_3f .. :try_end_42} :catchall_3d

    throw p0
.end method


# virtual methods
.method public onChipReconfigureFailure(I)V
    .registers 4

    .line 1825
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mVerboseLog:Lcom/android/server/wifi/WifiLog;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onChipReconfigureFailure "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiLog;->d(Ljava/lang/String;)V

    return-void
.end method

.method public onChipReconfigured(I)V
    .registers 4

    .line 1820
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mVerboseLog:Lcom/android/server/wifi/WifiLog;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onChipReconfigured "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiLog;->d(Ljava/lang/String;)V

    return-void
.end method

.method public onDebugErrorAlert(I[B)V
    .registers 6

    .line 1885
    iget-object v0, p0, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    iget-object v0, v0, Lcom/android/server/wifi/WifiVendorHal;->mLog:Lcom/android/server/wifi/WifiLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onDebugErrorAlert "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/android/server/wifi/WifiLog;->w(Ljava/lang/String;)V

    .line 1886
    iget-object v0, p0, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    invoke-static {v0}, Lcom/android/server/wifi/WifiVendorHal;->-$$Nest$fgetmHalEventHandler(Lcom/android/server/wifi/WifiVendorHal;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p2, p1}, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback;[BI)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onDebugRingBufferDataAvailable(Lcom/android/server/wifi/WifiNative$RingBufferStatus;[B)V
    .registers 5

    .line 1840
    iget-object v0, p0, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    invoke-static {v0}, Lcom/android/server/wifi/WifiVendorHal;->-$$Nest$fgetmHalEventHandler(Lcom/android/server/wifi/WifiVendorHal;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback;Lcom/android/server/wifi/WifiNative$RingBufferStatus;[B)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onIfaceAdded(ILjava/lang/String;)V
    .registers 5

    .line 1829
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mVerboseLog:Lcom/android/server/wifi/WifiLog;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onIfaceAdded "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", name: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiLog;->d(Ljava/lang/String;)V

    return-void
.end method

.method public onIfaceRemoved(ILjava/lang/String;)V
    .registers 5

    .line 1834
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mVerboseLog:Lcom/android/server/wifi/WifiLog;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onIfaceRemoved "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", name: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiLog;->d(Ljava/lang/String;)V

    return-void
.end method

.method public onRadioModeChange(Ljava/util/List;)V
    .registers 11

    .line 1900
    iget-object v0, p0, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    iget-object v0, v0, Lcom/android/server/wifi/WifiVendorHal;->mVerboseLog:Lcom/android/server/wifi/WifiLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onRadioModeChange "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/android/server/wifi/WifiLog;->d(Ljava/lang/String;)V

    .line 1902
    sget-object v0, Lcom/android/server/wifi/WifiVendorHal;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1903
    :try_start_18
    iget-object v1, p0, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    invoke-static {v1}, Lcom/android/server/wifi/WifiVendorHal;->-$$Nest$fgetmRadioModeChangeEventHandler(Lcom/android/server/wifi/WifiVendorHal;)Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeEventHandler;

    move-result-object v1

    if-eqz v1, :cond_12d

    if-nez p1, :cond_24

    goto/16 :goto_12d

    .line 1904
    :cond_24
    iget-object v1, p0, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    invoke-static {v1}, Lcom/android/server/wifi/WifiVendorHal;->-$$Nest$fgetmRadioModeChangeEventHandler(Lcom/android/server/wifi/WifiVendorHal;)Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeEventHandler;

    move-result-object v1

    .line 1905
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_18 .. :try_end_2b} :catchall_12b

    .line 1907
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_111

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x2

    if-le v0, v2, :cond_3a

    goto/16 :goto_111

    :cond_3a
    const/4 v0, 0x0

    .line 1911
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/hal/WifiChip$RadioModeInfo;

    .line 1913
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-ne v4, v2, :cond_50

    invoke-interface {p1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wifi/hal/WifiChip$RadioModeInfo;

    goto :goto_51

    :cond_50
    move-object v4, v5

    :goto_51
    if-eqz v4, :cond_8b

    .line 1915
    iget-object v7, v3, Lcom/android/server/wifi/hal/WifiChip$RadioModeInfo;->ifaceInfos:Ljava/util/List;

    .line 1916
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    iget-object v8, v4, Lcom/android/server/wifi/hal/WifiChip$RadioModeInfo;->ifaceInfos:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    if-eq v7, v8, :cond_8b

    .line 1917
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mLog:Lcom/android/server/wifi/WifiLog;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Unexpected number of iface info in list "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v3, Lcom/android/server/wifi/hal/WifiChip$RadioModeInfo;->ifaceInfos:Ljava/util/List;

    .line 1918
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v4, Lcom/android/server/wifi/hal/WifiChip$RadioModeInfo;->ifaceInfos:Ljava/util/List;

    .line 1919
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1917
    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiLog;->e(Ljava/lang/String;)V

    return-void

    .line 1922
    :cond_8b
    iget-object v7, v3, Lcom/android/server/wifi/hal/WifiChip$RadioModeInfo;->ifaceInfos:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-eqz v7, :cond_fb

    if-le v7, v2, :cond_96

    goto :goto_fb

    .line 1930
    :cond_96
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v8

    if-ne v8, v2, :cond_c6

    if-ne v7, v6, :cond_c6

    .line 1932
    iget-object p1, p0, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    iget-object v0, v3, Lcom/android/server/wifi/hal/WifiChip$RadioModeInfo;->ifaceInfos:Ljava/util/List;

    iget-object v2, v4, Lcom/android/server/wifi/hal/WifiChip$RadioModeInfo;->ifaceInfos:Ljava/util/List;

    invoke-static {p1, v0, v2}, Lcom/android/server/wifi/WifiVendorHal;->-$$Nest$mareSameIfaceNames(Lcom/android/server/wifi/WifiVendorHal;Ljava/util/List;Ljava/util/List;)Z

    move-result p1

    if-eqz p1, :cond_b4

    .line 1933
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mLog:Lcom/android/server/wifi/WifiLog;

    const-string p1, "Unexpected for both radio infos to have same iface"

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiLog;->e(Ljava/lang/String;)V

    return-void

    .line 1936
    :cond_b4
    iget p1, v3, Lcom/android/server/wifi/hal/WifiChip$RadioModeInfo;->bandInfo:I

    iget v0, v4, Lcom/android/server/wifi/hal/WifiChip$RadioModeInfo;->bandInfo:I

    if-eq p1, v0, :cond_c0

    .line 1937
    new-instance v5, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback$$ExternalSyntheticLambda0;

    invoke-direct {v5, v1}, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeEventHandler;)V

    goto :goto_ef

    .line 1941
    :cond_c0
    new-instance v5, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback$$ExternalSyntheticLambda1;

    invoke-direct {v5, v1, v3}, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeEventHandler;Lcom/android/server/wifi/hal/WifiChip$RadioModeInfo;)V

    goto :goto_ef

    .line 1946
    :cond_c6
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-ne p1, v6, :cond_ef

    if-ne v7, v2, :cond_ef

    .line 1947
    iget-object p1, v3, Lcom/android/server/wifi/hal/WifiChip$RadioModeInfo;->ifaceInfos:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/hal/WifiChip$IfaceInfo;

    .line 1948
    iget-object v0, v3, Lcom/android/server/wifi/hal/WifiChip$RadioModeInfo;->ifaceInfos:Ljava/util/List;

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/hal/WifiChip$IfaceInfo;

    .line 1949
    iget p1, p1, Lcom/android/server/wifi/hal/WifiChip$IfaceInfo;->channel:I

    iget v0, v0, Lcom/android/server/wifi/hal/WifiChip$IfaceInfo;->channel:I

    if-eq p1, v0, :cond_ea

    .line 1950
    new-instance v5, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback$$ExternalSyntheticLambda2;

    invoke-direct {v5, v1, v3}, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeEventHandler;Lcom/android/server/wifi/hal/WifiChip$RadioModeInfo;)V

    goto :goto_ef

    .line 1954
    :cond_ea
    new-instance v5, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback$$ExternalSyntheticLambda3;

    invoke-direct {v5, v1, v3}, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/WifiNative$VendorHalRadioModeChangeEventHandler;Lcom/android/server/wifi/hal/WifiChip$RadioModeInfo;)V

    :cond_ef
    :goto_ef
    if-eqz v5, :cond_fa

    .line 1961
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    invoke-static {p0}, Lcom/android/server/wifi/WifiVendorHal;->-$$Nest$fgetmHalEventHandler(Lcom/android/server/wifi/WifiVendorHal;)Landroid/os/Handler;

    move-result-object p0

    invoke-virtual {p0, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_fa
    return-void

    .line 1925
    :cond_fb
    :goto_fb
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mLog:Lcom/android/server/wifi/WifiLog;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Unexpected number of iface info in list "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiLog;->e(Ljava/lang/String;)V

    return-void

    .line 1908
    :cond_111
    :goto_111
    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal$ChipEventCallback;->this$0:Lcom/android/server/wifi/WifiVendorHal;

    iget-object p0, p0, Lcom/android/server/wifi/WifiVendorHal;->mLog:Lcom/android/server/wifi/WifiLog;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected number of radio info in list "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiLog;->e(Ljava/lang/String;)V

    return-void

    :catchall_12b
    move-exception p0

    goto :goto_12f

    .line 1903
    :cond_12d
    :goto_12d
    :try_start_12d
    monitor-exit v0

    return-void

    .line 1905
    :goto_12f
    monitor-exit v0
    :try_end_130
    .catchall {:try_start_12d .. :try_end_130} :catchall_12b

    throw p0
.end method
