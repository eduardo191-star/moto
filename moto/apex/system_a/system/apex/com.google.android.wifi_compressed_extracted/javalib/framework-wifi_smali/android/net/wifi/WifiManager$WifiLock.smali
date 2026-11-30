.class public Landroid/net/wifi/WifiManager$WifiLock;
.super Ljava/lang/Object;
.source "WifiManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/wifi/WifiManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "WifiLock"
.end annotation


# instance fields
.field private final greylist-max-o mBinder:Landroid/os/IBinder;

.field private greylist-max-o mHeld:Z

.field greylist-max-o mLockType:I

.field private greylist-max-o mRefCount:I

.field private greylist-max-o mRefCounted:Z

.field private greylist-max-o mTag:Ljava/lang/String;

.field private greylist-max-o mWorkSource:Landroid/os/WorkSource;

.field final synthetic blacklist this$0:Landroid/net/wifi/WifiManager;


# direct methods
.method private constructor blacklist <init>(Landroid/net/wifi/WifiManager;ILjava/lang/String;)V
    .registers 6
    .param p1, "this$0"    # Landroid/net/wifi/WifiManager;
    .param p2, "lockType"    # I
    .param p3, "tag"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 8485
    iput-object p1, p0, Landroid/net/wifi/WifiManager$WifiLock;->this$0:Landroid/net/wifi/WifiManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8486
    iput-object p3, p0, Landroid/net/wifi/WifiManager$WifiLock;->mTag:Ljava/lang/String;

    .line 8487
    iput p2, p0, Landroid/net/wifi/WifiManager$WifiLock;->mLockType:I

    .line 8488
    new-instance v0, Landroid/os/Binder;

    invoke-direct {v0}, Landroid/os/Binder;-><init>()V

    iput-object v0, p0, Landroid/net/wifi/WifiManager$WifiLock;->mBinder:Landroid/os/IBinder;

    .line 8489
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/wifi/WifiManager$WifiLock;->mRefCount:I

    .line 8490
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroid/net/wifi/WifiManager$WifiLock;->mRefCounted:Z

    .line 8491
    iput-boolean v0, p0, Landroid/net/wifi/WifiManager$WifiLock;->mHeld:Z

    .line 8492
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/net/wifi/WifiManager;ILjava/lang/String;Landroid/net/wifi/WifiManager-IA;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Landroid/net/wifi/WifiManager$WifiLock;-><init>(Landroid/net/wifi/WifiManager;ILjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public whitelist acquire()V
    .registers 11

    .line 8506
    iget-object v1, p0, Landroid/net/wifi/WifiManager$WifiLock;->mBinder:Landroid/os/IBinder;

    monitor-enter v1

    .line 8507
    :try_start_3
    iget-boolean v0, p0, Landroid/net/wifi/WifiManager$WifiLock;->mRefCounted:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_10

    iget v0, p0, Landroid/net/wifi/WifiManager$WifiLock;->mRefCount:I

    add-int/2addr v0, v2

    iput v0, p0, Landroid/net/wifi/WifiManager$WifiLock;->mRefCount:I

    if-ne v0, v2, :cond_78

    goto :goto_14

    :cond_10
    iget-boolean v0, p0, Landroid/net/wifi/WifiManager$WifiLock;->mHeld:Z
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_7a

    if-nez v0, :cond_78

    .line 8509
    :goto_14
    :try_start_14
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    move-object v9, v0

    .line 8510
    .local v9, "extras":Landroid/os/Bundle;
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 8511
    const-string v0, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    iget-object v3, p0, Landroid/net/wifi/WifiManager$WifiLock;->this$0:Landroid/net/wifi/WifiManager;

    .line 8512
    invoke-static {v3}, Landroid/net/wifi/WifiManager;->-$$Nest$mgetAttributionSourceInternal(Landroid/net/wifi/WifiManager;)Landroid/content/AttributionSource;

    move-result-object v3

    .line 8511
    invoke-virtual {v9, v0, v3}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 8514
    :cond_2b
    iget-object v0, p0, Landroid/net/wifi/WifiManager$WifiLock;->this$0:Landroid/net/wifi/WifiManager;

    iget-object v3, v0, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v4, p0, Landroid/net/wifi/WifiManager$WifiLock;->mBinder:Landroid/os/IBinder;

    iget v5, p0, Landroid/net/wifi/WifiManager$WifiLock;->mLockType:I

    iget-object v6, p0, Landroid/net/wifi/WifiManager$WifiLock;->mTag:Ljava/lang/String;

    iget-object v7, p0, Landroid/net/wifi/WifiManager$WifiLock;->mWorkSource:Landroid/os/WorkSource;

    iget-object v0, p0, Landroid/net/wifi/WifiManager$WifiLock;->this$0:Landroid/net/wifi/WifiManager;

    invoke-static {v0}, Landroid/net/wifi/WifiManager;->-$$Nest$fgetmContext(Landroid/net/wifi/WifiManager;)Landroid/content/Context;

    move-result-object v0

    .line 8515
    invoke-virtual {v0}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v8

    .line 8514
    invoke-interface/range {v3 .. v9}, Landroid/net/wifi/IWifiManager;->acquireWifiLock(Landroid/os/IBinder;ILjava/lang/String;Landroid/os/WorkSource;Ljava/lang/String;Landroid/os/Bundle;)Z

    .line 8516
    iget-object v3, p0, Landroid/net/wifi/WifiManager$WifiLock;->this$0:Landroid/net/wifi/WifiManager;

    monitor-enter v3
    :try_end_47
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_47} :catch_72
    .catchall {:try_start_14 .. :try_end_47} :catchall_7a

    .line 8517
    :try_start_47
    iget-object v0, p0, Landroid/net/wifi/WifiManager$WifiLock;->this$0:Landroid/net/wifi/WifiManager;

    invoke-static {v0}, Landroid/net/wifi/WifiManager;->-$$Nest$fgetmActiveLockCount(Landroid/net/wifi/WifiManager;)I

    move-result v0
    :try_end_4d
    .catchall {:try_start_47 .. :try_end_4d} :catchall_6f

    .line 8518
    iget-object v4, p0, Landroid/net/wifi/WifiManager$WifiLock;->this$0:Landroid/net/wifi/WifiManager;

    .line 8517
    const/16 v5, 0x32

    if-ge v0, v5, :cond_60

    .line 8522
    :try_start_53
    invoke-static {v4}, Landroid/net/wifi/WifiManager;->-$$Nest$fgetmActiveLockCount(Landroid/net/wifi/WifiManager;)I

    move-result v0

    add-int/2addr v0, v2

    invoke-static {v4, v0}, Landroid/net/wifi/WifiManager;->-$$Nest$fputmActiveLockCount(Landroid/net/wifi/WifiManager;I)V

    .line 8523
    monitor-exit v3
    :try_end_5c
    .catchall {:try_start_53 .. :try_end_5c} :catchall_6f

    .line 8526
    .end local v9    # "extras":Landroid/os/Bundle;
    nop

    .line 8527
    :try_start_5d
    iput-boolean v2, p0, Landroid/net/wifi/WifiManager$WifiLock;->mHeld:Z
    :try_end_5f
    .catchall {:try_start_5d .. :try_end_5f} :catchall_7a

    goto :goto_78

    .line 8518
    .restart local v9    # "extras":Landroid/os/Bundle;
    :cond_60
    :try_start_60
    iget-object v0, v4, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v2, p0, Landroid/net/wifi/WifiManager$WifiLock;->mBinder:Landroid/os/IBinder;

    invoke-interface {v0, v2}, Landroid/net/wifi/IWifiManager;->releaseWifiLock(Landroid/os/IBinder;)Z

    .line 8519
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v2, "Exceeded maximum number of wifi locks"

    invoke-direct {v0, v2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .end local v9    # "extras":Landroid/os/Bundle;
    .end local p0    # "this":Landroid/net/wifi/WifiManager$WifiLock;
    throw v0

    .line 8523
    .restart local v9    # "extras":Landroid/os/Bundle;
    .restart local p0    # "this":Landroid/net/wifi/WifiManager$WifiLock;
    :catchall_6f
    move-exception v0

    monitor-exit v3
    :try_end_71
    .catchall {:try_start_60 .. :try_end_71} :catchall_6f

    .end local p0    # "this":Landroid/net/wifi/WifiManager$WifiLock;
    :try_start_71
    throw v0
    :try_end_72
    .catch Landroid/os/RemoteException; {:try_start_71 .. :try_end_72} :catch_72
    .catchall {:try_start_71 .. :try_end_72} :catchall_7a

    .line 8524
    .end local v9    # "extras":Landroid/os/Bundle;
    .restart local p0    # "this":Landroid/net/wifi/WifiManager$WifiLock;
    :catch_72
    move-exception v0

    .line 8525
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_73
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    .end local p0    # "this":Landroid/net/wifi/WifiManager$WifiLock;
    throw v2

    .line 8529
    .end local v0    # "e":Landroid/os/RemoteException;
    .restart local p0    # "this":Landroid/net/wifi/WifiManager$WifiLock;
    :cond_78
    :goto_78
    monitor-exit v1

    .line 8530
    return-void

    .line 8529
    :catchall_7a
    move-exception v0

    monitor-exit v1
    :try_end_7c
    .catchall {:try_start_73 .. :try_end_7c} :catchall_7a

    throw v0
.end method

.method protected whitelist test-api finalize()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 8641
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 8642
    iget-object v0, p0, Landroid/net/wifi/WifiManager$WifiLock;->mBinder:Landroid/os/IBinder;

    monitor-enter v0

    .line 8643
    :try_start_6
    iget-boolean v1, p0, Landroid/net/wifi/WifiManager$WifiLock;->mHeld:Z
    :try_end_8
    .catchall {:try_start_6 .. :try_end_8} :catchall_2e

    if-eqz v1, :cond_2c

    .line 8645
    :try_start_a
    iget-object v1, p0, Landroid/net/wifi/WifiManager$WifiLock;->this$0:Landroid/net/wifi/WifiManager;

    iget-object v1, v1, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v2, p0, Landroid/net/wifi/WifiManager$WifiLock;->mBinder:Landroid/os/IBinder;

    invoke-interface {v1, v2}, Landroid/net/wifi/IWifiManager;->releaseWifiLock(Landroid/os/IBinder;)Z

    .line 8646
    iget-object v1, p0, Landroid/net/wifi/WifiManager$WifiLock;->this$0:Landroid/net/wifi/WifiManager;

    monitor-enter v1
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_16} :catch_26
    .catchall {:try_start_a .. :try_end_16} :catchall_2e

    .line 8647
    :try_start_16
    iget-object v2, p0, Landroid/net/wifi/WifiManager$WifiLock;->this$0:Landroid/net/wifi/WifiManager;

    invoke-static {v2}, Landroid/net/wifi/WifiManager;->-$$Nest$fgetmActiveLockCount(Landroid/net/wifi/WifiManager;)I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-static {v2, v3}, Landroid/net/wifi/WifiManager;->-$$Nest$fputmActiveLockCount(Landroid/net/wifi/WifiManager;I)V

    .line 8648
    monitor-exit v1

    .line 8651
    goto :goto_2c

    .line 8648
    :catchall_23
    move-exception v2

    monitor-exit v1
    :try_end_25
    .catchall {:try_start_16 .. :try_end_25} :catchall_23

    .end local p0    # "this":Landroid/net/wifi/WifiManager$WifiLock;
    :try_start_25
    throw v2
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_25 .. :try_end_26} :catch_26
    .catchall {:try_start_25 .. :try_end_26} :catchall_2e

    .line 8649
    .restart local p0    # "this":Landroid/net/wifi/WifiManager$WifiLock;
    :catch_26
    move-exception v1

    .line 8650
    .local v1, "e":Landroid/os/RemoteException;
    :try_start_27
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    .end local p0    # "this":Landroid/net/wifi/WifiManager$WifiLock;
    throw v2

    .line 8653
    .end local v1    # "e":Landroid/os/RemoteException;
    .restart local p0    # "this":Landroid/net/wifi/WifiManager$WifiLock;
    :cond_2c
    :goto_2c
    monitor-exit v0

    .line 8654
    return-void

    .line 8653
    :catchall_2e
    move-exception v1

    monitor-exit v0
    :try_end_30
    .catchall {:try_start_27 .. :try_end_30} :catchall_2e

    throw v1
.end method

.method public whitelist isHeld()Z
    .registers 3

    .line 8584
    iget-object v0, p0, Landroid/net/wifi/WifiManager$WifiLock;->mBinder:Landroid/os/IBinder;

    monitor-enter v0

    .line 8585
    :try_start_3
    iget-boolean v1, p0, Landroid/net/wifi/WifiManager$WifiLock;->mHeld:Z

    monitor-exit v0

    return v1

    .line 8586
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public whitelist release()V
    .registers 5

    .line 8545
    iget-object v0, p0, Landroid/net/wifi/WifiManager$WifiLock;->mBinder:Landroid/os/IBinder;

    monitor-enter v0

    .line 8546
    :try_start_3
    iget-boolean v1, p0, Landroid/net/wifi/WifiManager$WifiLock;->mRefCounted:Z

    if-eqz v1, :cond_10

    iget v1, p0, Landroid/net/wifi/WifiManager$WifiLock;->mRefCount:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Landroid/net/wifi/WifiManager$WifiLock;->mRefCount:I

    if-nez v1, :cond_3a

    goto :goto_14

    :cond_10
    iget-boolean v1, p0, Landroid/net/wifi/WifiManager$WifiLock;->mHeld:Z
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_5b

    if-eqz v1, :cond_3a

    .line 8548
    :goto_14
    :try_start_14
    iget-object v1, p0, Landroid/net/wifi/WifiManager$WifiLock;->this$0:Landroid/net/wifi/WifiManager;

    iget-object v1, v1, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v2, p0, Landroid/net/wifi/WifiManager$WifiLock;->mBinder:Landroid/os/IBinder;

    invoke-interface {v1, v2}, Landroid/net/wifi/IWifiManager;->releaseWifiLock(Landroid/os/IBinder;)Z

    .line 8549
    iget-object v1, p0, Landroid/net/wifi/WifiManager$WifiLock;->this$0:Landroid/net/wifi/WifiManager;

    monitor-enter v1
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_20} :catch_34
    .catchall {:try_start_14 .. :try_end_20} :catchall_5b

    .line 8550
    :try_start_20
    iget-object v2, p0, Landroid/net/wifi/WifiManager$WifiLock;->this$0:Landroid/net/wifi/WifiManager;

    invoke-static {v2}, Landroid/net/wifi/WifiManager;->-$$Nest$fgetmActiveLockCount(Landroid/net/wifi/WifiManager;)I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-static {v2, v3}, Landroid/net/wifi/WifiManager;->-$$Nest$fputmActiveLockCount(Landroid/net/wifi/WifiManager;I)V

    .line 8551
    monitor-exit v1
    :try_end_2c
    .catchall {:try_start_20 .. :try_end_2c} :catchall_31

    .line 8554
    nop

    .line 8555
    const/4 v1, 0x0

    :try_start_2e
    iput-boolean v1, p0, Landroid/net/wifi/WifiManager$WifiLock;->mHeld:Z
    :try_end_30
    .catchall {:try_start_2e .. :try_end_30} :catchall_5b

    goto :goto_3a

    .line 8551
    :catchall_31
    move-exception v2

    :try_start_32
    monitor-exit v1
    :try_end_33
    .catchall {:try_start_32 .. :try_end_33} :catchall_31

    .end local p0    # "this":Landroid/net/wifi/WifiManager$WifiLock;
    :try_start_33
    throw v2
    :try_end_34
    .catch Landroid/os/RemoteException; {:try_start_33 .. :try_end_34} :catch_34
    .catchall {:try_start_33 .. :try_end_34} :catchall_5b

    .line 8552
    .restart local p0    # "this":Landroid/net/wifi/WifiManager$WifiLock;
    :catch_34
    move-exception v1

    .line 8553
    .local v1, "e":Landroid/os/RemoteException;
    :try_start_35
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v2

    .end local p0    # "this":Landroid/net/wifi/WifiManager$WifiLock;
    throw v2

    .line 8557
    .end local v1    # "e":Landroid/os/RemoteException;
    .restart local p0    # "this":Landroid/net/wifi/WifiManager$WifiLock;
    :cond_3a
    :goto_3a
    iget v1, p0, Landroid/net/wifi/WifiManager$WifiLock;->mRefCount:I

    if-ltz v1, :cond_40

    .line 8560
    monitor-exit v0

    .line 8561
    return-void

    .line 8558
    :cond_40
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "WifiLock under-locked "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Landroid/net/wifi/WifiManager$WifiLock;->mTag:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/net/wifi/WifiManager$WifiLock;
    throw v1

    .line 8560
    .restart local p0    # "this":Landroid/net/wifi/WifiManager$WifiLock;
    :catchall_5b
    move-exception v1

    monitor-exit v0
    :try_end_5d
    .catchall {:try_start_35 .. :try_end_5d} :catchall_5b

    throw v1
.end method

.method public whitelist setReferenceCounted(Z)V
    .registers 2
    .param p1, "refCounted"    # Z

    .line 8575
    iput-boolean p1, p0, Landroid/net/wifi/WifiManager$WifiLock;->mRefCounted:Z

    .line 8576
    return-void
.end method

.method public whitelist setWorkSource(Landroid/os/WorkSource;)V
    .registers 9
    .param p1, "ws"    # Landroid/os/WorkSource;

    .line 8590
    iget-object v0, p0, Landroid/net/wifi/WifiManager$WifiLock;->mBinder:Landroid/os/IBinder;

    monitor-enter v0

    .line 8591
    if-eqz p1, :cond_f

    :try_start_5
    invoke-virtual {p1}, Landroid/os/WorkSource;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_f

    .line 8592
    const/4 p1, 0x0

    goto :goto_f

    .line 8622
    :catchall_d
    move-exception v1

    goto :goto_76

    .line 8594
    :cond_f
    :goto_f
    const/4 v1, 0x1

    .line 8595
    .local v1, "changed":Z
    if-nez p1, :cond_16

    .line 8596
    const/4 v2, 0x0

    iput-object v2, p0, Landroid/net/wifi/WifiManager$WifiLock;->mWorkSource:Landroid/os/WorkSource;

    goto :goto_3c

    .line 8598
    :cond_16
    invoke-virtual {p1}, Landroid/os/WorkSource;->withoutNames()Landroid/os/WorkSource;

    move-result-object v2

    move-object p1, v2

    .line 8599
    iget-object v2, p0, Landroid/net/wifi/WifiManager$WifiLock;->mWorkSource:Landroid/os/WorkSource;
    :try_end_1d
    .catchall {:try_start_5 .. :try_end_1d} :catchall_d

    .line 8603
    iget-object v3, p0, Landroid/net/wifi/WifiManager$WifiLock;->mWorkSource:Landroid/os/WorkSource;

    .line 8599
    const/4 v4, 0x1

    if-nez v2, :cond_2f

    .line 8600
    if-eqz v3, :cond_25

    goto :goto_26

    :cond_25
    const/4 v4, 0x0

    :goto_26
    move v1, v4

    .line 8601
    :try_start_27
    new-instance v2, Landroid/os/WorkSource;

    invoke-direct {v2, p1}, Landroid/os/WorkSource;-><init>(Landroid/os/WorkSource;)V

    iput-object v2, p0, Landroid/net/wifi/WifiManager$WifiLock;->mWorkSource:Landroid/os/WorkSource;

    goto :goto_3c

    .line 8603
    :cond_2f
    invoke-virtual {v3, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    xor-int/2addr v2, v4

    move v1, v2

    .line 8604
    if-eqz v1, :cond_3c

    .line 8605
    iget-object v2, p0, Landroid/net/wifi/WifiManager$WifiLock;->mWorkSource:Landroid/os/WorkSource;

    invoke-virtual {v2, p1}, Landroid/os/WorkSource;->set(Landroid/os/WorkSource;)V

    .line 8609
    :cond_3c
    :goto_3c
    if-eqz v1, :cond_74

    iget-boolean v2, p0, Landroid/net/wifi/WifiManager$WifiLock;->mHeld:Z
    :try_end_40
    .catchall {:try_start_27 .. :try_end_40} :catchall_d

    if-eqz v2, :cond_74

    .line 8611
    :try_start_42
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 8612
    .local v2, "extras":Landroid/os/Bundle;
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v3

    if-eqz v3, :cond_58

    .line 8613
    const-string v3, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    iget-object v4, p0, Landroid/net/wifi/WifiManager$WifiLock;->this$0:Landroid/net/wifi/WifiManager;

    .line 8614
    invoke-static {v4}, Landroid/net/wifi/WifiManager;->-$$Nest$mgetAttributionSourceInternal(Landroid/net/wifi/WifiManager;)Landroid/content/AttributionSource;

    move-result-object v4

    .line 8613
    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 8616
    :cond_58
    iget-object v3, p0, Landroid/net/wifi/WifiManager$WifiLock;->this$0:Landroid/net/wifi/WifiManager;

    iget-object v3, v3, Landroid/net/wifi/WifiManager;->mService:Landroid/net/wifi/IWifiManager;

    iget-object v4, p0, Landroid/net/wifi/WifiManager$WifiLock;->mBinder:Landroid/os/IBinder;

    iget-object v5, p0, Landroid/net/wifi/WifiManager$WifiLock;->mWorkSource:Landroid/os/WorkSource;

    iget-object v6, p0, Landroid/net/wifi/WifiManager$WifiLock;->this$0:Landroid/net/wifi/WifiManager;

    invoke-static {v6}, Landroid/net/wifi/WifiManager;->-$$Nest$fgetmContext(Landroid/net/wifi/WifiManager;)Landroid/content/Context;

    move-result-object v6

    .line 8617
    invoke-virtual {v6}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v6

    .line 8616
    invoke-interface {v3, v4, v5, v6, v2}, Landroid/net/wifi/IWifiManager;->updateWifiLockWorkSource(Landroid/os/IBinder;Landroid/os/WorkSource;Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_6d
    .catch Landroid/os/RemoteException; {:try_start_42 .. :try_end_6d} :catch_6e
    .catchall {:try_start_42 .. :try_end_6d} :catchall_d

    .line 8620
    .end local v2    # "extras":Landroid/os/Bundle;
    goto :goto_74

    .line 8618
    :catch_6e
    move-exception v2

    .line 8619
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_6f
    invoke-virtual {v2}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v3

    .end local p0    # "this":Landroid/net/wifi/WifiManager$WifiLock;
    .end local p1    # "ws":Landroid/os/WorkSource;
    throw v3

    .line 8622
    .end local v1    # "changed":Z
    .end local v2    # "e":Landroid/os/RemoteException;
    .restart local p0    # "this":Landroid/net/wifi/WifiManager$WifiLock;
    .restart local p1    # "ws":Landroid/os/WorkSource;
    :cond_74
    :goto_74
    monitor-exit v0

    .line 8623
    return-void

    .line 8622
    :goto_76
    monitor-exit v0
    :try_end_77
    .catchall {:try_start_6f .. :try_end_77} :catchall_d

    throw v1
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 7

    .line 8627
    iget-object v0, p0, Landroid/net/wifi/WifiManager$WifiLock;->mBinder:Landroid/os/IBinder;

    monitor-enter v0

    .line 8628
    :try_start_3
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    .line 8629
    .local v1, "s1":Ljava/lang/String;
    iget-boolean v2, p0, Landroid/net/wifi/WifiManager$WifiLock;->mHeld:Z

    if-eqz v2, :cond_12

    const-string v2, "held; "

    goto :goto_14

    :cond_12
    const-string v2, ""

    .line 8630
    .local v2, "s2":Ljava/lang/String;
    :goto_14
    iget-boolean v3, p0, Landroid/net/wifi/WifiManager$WifiLock;->mRefCounted:Z

    if-eqz v3, :cond_2e

    .line 8631
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "refcounted: refcount = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Landroid/net/wifi/WifiManager$WifiLock;->mRefCount:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .local v3, "s3":Ljava/lang/String;
    goto :goto_30

    .line 8633
    .end local v3    # "s3":Ljava/lang/String;
    :cond_2e
    const-string v3, "not refcounted"

    .line 8635
    .restart local v3    # "s3":Ljava/lang/String;
    :goto_30
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "WifiLock{ "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "; "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " }"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    monitor-exit v0

    return-object v4

    .line 8636
    .end local v1    # "s1":Ljava/lang/String;
    .end local v2    # "s2":Ljava/lang/String;
    .end local v3    # "s3":Ljava/lang/String;
    :catchall_59
    move-exception v1

    monitor-exit v0
    :try_end_5b
    .catchall {:try_start_3 .. :try_end_5b} :catchall_59

    throw v1
.end method
