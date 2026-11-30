.class Lcom/android/server/wifi/WifiCarrierInfoManager$WifiCarrierInfoStoreManagerDataSource;
.super Ljava/lang/Object;
.source "WifiCarrierInfoManager.java"

# interfaces
.implements Lcom/android/server/wifi/WifiCarrierInfoStoreManagerData$DataSource;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;


# direct methods
.method public static synthetic $r8$lambda$yh3hZZ8KX1VsyuUKXPRrIRbZkvQ(Lcom/android/server/wifi/WifiCarrierInfoManager$WifiCarrierInfoStoreManagerDataSource;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiCarrierInfoManager$WifiCarrierInfoStoreManagerDataSource;->lambda$setAutoJoinFlippedOnOobPseudonymEnabled$0()V

    return-void
.end method

.method private constructor <init>(Lcom/android/server/wifi/WifiCarrierInfoManager;)V
    .registers 2

    .line 354
    iput-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$WifiCarrierInfoStoreManagerDataSource;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiCarrierInfoManager;Lcom/android/server/wifi/WifiCarrierInfoManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager$WifiCarrierInfoStoreManagerDataSource;-><init>(Lcom/android/server/wifi/WifiCarrierInfoManager;)V

    return-void
.end method

.method private synthetic lambda$setAutoJoinFlippedOnOobPseudonymEnabled$0()V
    .registers 2

    .line 388
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$WifiCarrierInfoStoreManagerDataSource;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/wifi/WifiCarrierInfoManager;)Lcom/android/server/wifi/DeviceConfigFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/DeviceConfigFacade;->isOobPseudonymEnabled()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 389
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$WifiCarrierInfoStoreManagerDataSource;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$mtryResetAutoJoinOnOobPseudonymFlagChanged(Lcom/android/server/wifi/WifiCarrierInfoManager;Z)V

    :cond_12
    return-void
.end method


# virtual methods
.method public getAutoJoinFlippedOnOobPseudonymEnabled()Z
    .registers 1

    .line 397
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$WifiCarrierInfoStoreManagerDataSource;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmAutoJoinFlippedOnOobPseudonymEnabled(Lcom/android/server/wifi/WifiCarrierInfoManager;)Z

    move-result p0

    return p0
.end method

.method public getCarrierNetworkOffloadMap(Z)Landroid/util/SparseBooleanArray;
    .registers 3

    .line 359
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$WifiCarrierInfoStoreManagerDataSource;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmCarrierNetworkOffloadMapLock(Lcom/android/server/wifi/WifiCarrierInfoManager;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 361
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$WifiCarrierInfoStoreManagerDataSource;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    if-eqz p1, :cond_12

    .line 360
    :try_start_b
    invoke-static {p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmMergedCarrierNetworkOffloadMap(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/util/SparseBooleanArray;

    move-result-object p0

    goto :goto_16

    :catchall_10
    move-exception p0

    goto :goto_18

    .line 361
    :cond_12
    invoke-static {p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmUnmergedCarrierNetworkOffloadMap(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/util/SparseBooleanArray;

    move-result-object p0

    :goto_16
    monitor-exit v0

    return-object p0

    .line 362
    :goto_18
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_b .. :try_end_19} :catchall_10

    throw p0
.end method

.method public hasNewDataToSerialize()Z
    .registers 1

    .line 410
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$WifiCarrierInfoStoreManagerDataSource;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmHasNewSharedDataToSerialize(Lcom/android/server/wifi/WifiCarrierInfoManager;)Z

    move-result p0

    return p0
.end method

.method public reset()V
    .registers 3

    .line 402
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$WifiCarrierInfoStoreManagerDataSource;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmCarrierNetworkOffloadMapLock(Lcom/android/server/wifi/WifiCarrierInfoManager;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 403
    :try_start_7
    iget-object v1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$WifiCarrierInfoStoreManagerDataSource;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {v1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmMergedCarrierNetworkOffloadMap(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/util/SparseBooleanArray;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/SparseBooleanArray;->clear()V

    .line 404
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$WifiCarrierInfoStoreManagerDataSource;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmUnmergedCarrierNetworkOffloadMap(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/util/SparseBooleanArray;

    move-result-object p0

    invoke-virtual {p0}, Landroid/util/SparseBooleanArray;->clear()V

    .line 405
    monitor-exit v0

    return-void

    :catchall_1b
    move-exception p0

    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_7 .. :try_end_1d} :catchall_1b

    throw p0
.end method

.method public serializeComplete()V
    .registers 2

    .line 367
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$WifiCarrierInfoStoreManagerDataSource;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fputmHasNewSharedDataToSerialize(Lcom/android/server/wifi/WifiCarrierInfoManager;Z)V

    return-void
.end method

.method public setAutoJoinFlippedOnOobPseudonymEnabled(Z)V
    .registers 3

    .line 384
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$WifiCarrierInfoStoreManagerDataSource;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {v0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fputmAutoJoinFlippedOnOobPseudonymEnabled(Lcom/android/server/wifi/WifiCarrierInfoManager;Z)V

    .line 386
    iget-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$WifiCarrierInfoStoreManagerDataSource;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmAutoJoinFlippedOnOobPseudonymEnabled(Lcom/android/server/wifi/WifiCarrierInfoManager;)Z

    move-result p1

    if-nez p1, :cond_1b

    .line 387
    iget-object p1, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$WifiCarrierInfoStoreManagerDataSource;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmHandler(Lcom/android/server/wifi/WifiCarrierInfoManager;)Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lcom/android/server/wifi/WifiCarrierInfoManager$WifiCarrierInfoStoreManagerDataSource$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/WifiCarrierInfoManager$WifiCarrierInfoStoreManagerDataSource$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiCarrierInfoManager$WifiCarrierInfoStoreManagerDataSource;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1b
    return-void
.end method

.method public setCarrierNetworkOffloadMap(Landroid/util/SparseBooleanArray;Z)V
    .registers 4

    .line 373
    iget-object v0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$WifiCarrierInfoStoreManagerDataSource;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fgetmCarrierNetworkOffloadMapLock(Lcom/android/server/wifi/WifiCarrierInfoManager;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 377
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$WifiCarrierInfoStoreManagerDataSource;->this$0:Lcom/android/server/wifi/WifiCarrierInfoManager;

    if-eqz p2, :cond_11

    .line 375
    :try_start_b
    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fputmMergedCarrierNetworkOffloadMap(Lcom/android/server/wifi/WifiCarrierInfoManager;Landroid/util/SparseBooleanArray;)V

    goto :goto_14

    :catchall_f
    move-exception p0

    goto :goto_16

    .line 377
    :cond_11
    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->-$$Nest$fputmUnmergedCarrierNetworkOffloadMap(Lcom/android/server/wifi/WifiCarrierInfoManager;Landroid/util/SparseBooleanArray;)V

    .line 379
    :goto_14
    monitor-exit v0

    return-void

    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_b .. :try_end_17} :catchall_f

    throw p0
.end method
