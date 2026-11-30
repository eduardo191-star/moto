.class public Lcom/android/server/ConsumerIrService;
.super Landroid/hardware/IConsumerIrService$Stub;
.source "ConsumerIrService.java"


# static fields
.field private static final MAX_XMIT_TIME:I = 0x1e8480

.field private static final TAG:Ljava/lang/String; = "ConsumerIrService"


# instance fields
.field private mAidlService:Landroid/hardware/ir/IConsumerIr;

.field private final mContext:Landroid/content/Context;

.field private final mHalLock:Ljava/lang/Object;

.field private final mHasNativeHal:Z

.field private final mWakeLock:Landroid/os/PowerManager$WakeLock;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;

    .line 48
    invoke-direct {p0}, Landroid/hardware/IConsumerIrService$Stub;-><init>()V

    .line 45
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/ConsumerIrService;->mHalLock:Ljava/lang/Object;

    .line 46
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/ConsumerIrService;->mAidlService:Landroid/hardware/ir/IConsumerIr;

    .line 49
    iput-object p1, p0, Lcom/android/server/ConsumerIrService;->mContext:Landroid/content/Context;

    .line 50
    const-string/jumbo v0, "power"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 52
    .local v0, "pm":Landroid/os/PowerManager;
    const-string v1, "ConsumerIrService"

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/ConsumerIrService;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    .line 53
    iget-object v1, p0, Lcom/android/server/ConsumerIrService;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v1, v2}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    .line 55
    invoke-direct {p0}, Lcom/android/server/ConsumerIrService;->getHalService()Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/ConsumerIrService;->mHasNativeHal:Z

    .line 57
    iget-object v1, p0, Lcom/android/server/ConsumerIrService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-string v2, "android.hardware.consumerir"

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_47

    .line 58
    iget-boolean v1, p0, Lcom/android/server/ConsumerIrService;->mHasNativeHal:Z

    if-eqz v1, :cond_3f

    goto :goto_4b

    .line 59
    :cond_3f
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "FEATURE_CONSUMER_IR present, but no IR HAL loaded!"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 61
    :cond_47
    iget-boolean v1, p0, Lcom/android/server/ConsumerIrService;->mHasNativeHal:Z

    if-nez v1, :cond_4c

    .line 64
    :goto_4b
    return-void

    .line 62
    :cond_4c
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "IR HAL present, but FEATURE_CONSUMER_IR is not set!"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private getHalService()Z
    .registers 3

    .line 74
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Landroid/hardware/ir/IConsumerIr;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/default"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 75
    .local v0, "fqName":Ljava/lang/String;
    nop

    .line 76
    invoke-static {v0}, Landroid/os/ServiceManager;->waitForDeclaredService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    .line 75
    invoke-static {v1}, Landroid/hardware/ir/IConsumerIr$Stub;->asInterface(Landroid/os/IBinder;)Landroid/hardware/ir/IConsumerIr;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/ConsumerIrService;->mAidlService:Landroid/hardware/ir/IConsumerIr;

    .line 77
    iget-object v1, p0, Lcom/android/server/ConsumerIrService;->mAidlService:Landroid/hardware/ir/IConsumerIr;

    if-eqz v1, :cond_24

    .line 78
    const/4 v1, 0x1

    return v1

    .line 82
    :cond_24
    invoke-static {}, Lcom/android/server/ConsumerIrService;->getHidlHalService()Z

    move-result v1

    return v1
.end method

.method private static native getHidlHalService()Z
.end method

.method private static native halGetCarrierFrequencies()[I
.end method

.method private static native halTransmit(I[I)I
.end method

.method private throwIfNoIrEmitter()V
    .registers 3

    .line 86
    iget-boolean v0, p0, Lcom/android/server/ConsumerIrService;->mHasNativeHal:Z

    if-eqz v0, :cond_5

    .line 89
    return-void

    .line 87
    :cond_5
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "IR emitter not available"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public getCarrierFrequencies()[I
    .registers 7
    .annotation build Landroid/annotation/EnforcePermission;
        value = "android.permission.TRANSMIT_IR"
    .end annotation

    .line 133
    invoke-super {p0}, Landroid/hardware/IConsumerIrService$Stub;->getCarrierFrequencies_enforcePermission()V

    .line 135
    invoke-direct {p0}, Lcom/android/server/ConsumerIrService;->throwIfNoIrEmitter()V

    .line 137
    iget-object v0, p0, Lcom/android/server/ConsumerIrService;->mHalLock:Ljava/lang/Object;

    monitor-enter v0

    .line 138
    :try_start_9
    iget-object v1, p0, Lcom/android/server/ConsumerIrService;->mAidlService:Landroid/hardware/ir/IConsumerIr;
    :try_end_b
    .catchall {:try_start_9 .. :try_end_b} :catchall_1e

    if-eqz v1, :cond_47

    .line 140
    :try_start_d
    iget-object v1, p0, Lcom/android/server/ConsumerIrService;->mAidlService:Landroid/hardware/ir/IConsumerIr;

    invoke-interface {v1}, Landroid/hardware/ir/IConsumerIr;->getCarrierFreqs()[Landroid/hardware/ir/ConsumerIrFreqRange;

    move-result-object v1

    .line 141
    .local v1, "output":[Landroid/hardware/ir/ConsumerIrFreqRange;
    array-length v2, v1

    if-gtz v2, :cond_22

    .line 142
    const-string v2, "ConsumerIrService"

    const-string v3, "Error getting carrier frequencies."

    invoke-static {v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_22

    .line 156
    .end local v1    # "output":[Landroid/hardware/ir/ConsumerIrFreqRange;
    :catchall_1e
    move-exception v1

    goto :goto_4d

    .line 150
    :catch_20
    move-exception v1

    goto :goto_43

    .line 144
    .restart local v1    # "output":[Landroid/hardware/ir/ConsumerIrFreqRange;
    :cond_22
    :goto_22
    array-length v2, v1

    mul-int/lit8 v2, v2, 0x2

    new-array v2, v2, [I

    .line 145
    .local v2, "result":[I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_28
    array-length v4, v1

    if-ge v3, v4, :cond_40

    .line 146
    mul-int/lit8 v4, v3, 0x2

    aget-object v5, v1, v3

    iget v5, v5, Landroid/hardware/ir/ConsumerIrFreqRange;->minHz:I

    aput v5, v2, v4

    .line 147
    mul-int/lit8 v4, v3, 0x2

    add-int/lit8 v4, v4, 0x1

    aget-object v5, v1, v3

    iget v5, v5, Landroid/hardware/ir/ConsumerIrFreqRange;->maxHz:I

    aput v5, v2, v4
    :try_end_3d
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_3d} :catch_20
    .catchall {:try_start_d .. :try_end_3d} :catchall_1e

    .line 145
    add-int/lit8 v3, v3, 0x1

    goto :goto_28

    :cond_40
    nop

    .line 149
    .end local v3    # "i":I
    :try_start_41
    monitor-exit v0

    return-object v2

    .line 150
    .end local v1    # "output":[Landroid/hardware/ir/ConsumerIrFreqRange;
    .end local v2    # "result":[I
    :goto_43
    nop

    .line 151
    .local v1, "ignore":Landroid/os/RemoteException;
    monitor-exit v0

    const/4 v0, 0x0

    return-object v0

    .line 154
    .end local v1    # "ignore":Landroid/os/RemoteException;
    :cond_47
    invoke-static {}, Lcom/android/server/ConsumerIrService;->halGetCarrierFrequencies()[I

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 156
    :goto_4d
    monitor-exit v0
    :try_end_4e
    .catchall {:try_start_41 .. :try_end_4e} :catchall_1e

    throw v1
.end method

.method public hasIrEmitter()Z
    .registers 2
    .annotation build Landroid/annotation/RequiresNoPermission;
    .end annotation

    .line 69
    iget-boolean v0, p0, Lcom/android/server/ConsumerIrService;->mHasNativeHal:Z

    return v0
.end method

.method public transmit(Ljava/lang/String;I[I)V
    .registers 11
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "carrierFrequency"    # I
    .param p3, "pattern"    # [I
    .annotation build Landroid/annotation/EnforcePermission;
        value = "android.permission.TRANSMIT_IR"
    .end annotation

    .line 95
    invoke-super {p0}, Landroid/hardware/IConsumerIrService$Stub;->transmit_enforcePermission()V

    .line 97
    const-wide/16 v0, 0x0

    .line 99
    .local v0, "totalXmitTime":J
    array-length v2, p3

    const/4 v3, 0x0

    :goto_7
    if-ge v3, v2, :cond_1a

    aget v4, p3, v3

    .line 100
    .local v4, "slice":I
    if-lez v4, :cond_12

    .line 103
    int-to-long v5, v4

    add-long/2addr v0, v5

    .line 99
    .end local v4    # "slice":I
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    .line 101
    .restart local v4    # "slice":I
    :cond_12
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "Non-positive IR slice"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 106
    .end local v4    # "slice":I
    :cond_1a
    const-wide/32 v2, 0x1e8480

    cmp-long v2, v0, v2

    if-gtz v2, :cond_6d

    .line 110
    invoke-direct {p0}, Lcom/android/server/ConsumerIrService;->throwIfNoIrEmitter()V

    .line 113
    iget-object v2, p0, Lcom/android/server/ConsumerIrService;->mHalLock:Ljava/lang/Object;

    monitor-enter v2

    .line 114
    :try_start_27
    iget-object v3, p0, Lcom/android/server/ConsumerIrService;->mAidlService:Landroid/hardware/ir/IConsumerIr;
    :try_end_29
    .catchall {:try_start_27 .. :try_end_29} :catchall_31

    if-eqz v3, :cond_4d

    .line 116
    :try_start_2b
    iget-object v3, p0, Lcom/android/server/ConsumerIrService;->mAidlService:Landroid/hardware/ir/IConsumerIr;

    invoke-interface {v3, p2, p3}, Landroid/hardware/ir/IConsumerIr;->transmit(I[I)V
    :try_end_30
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_30} :catch_33
    .catchall {:try_start_2b .. :try_end_30} :catchall_31

    .line 119
    goto :goto_69

    .line 127
    :catchall_31
    move-exception v3

    goto :goto_6b

    .line 117
    :catch_33
    move-exception v3

    nop

    .line 118
    .local v3, "ignore":Landroid/os/RemoteException;
    :try_start_35
    const-string v4, "ConsumerIrService"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Error transmitting frequency: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    nop

    .end local v3    # "ignore":Landroid/os/RemoteException;
    goto :goto_69

    .line 121
    :cond_4d
    invoke-static {p2, p3}, Lcom/android/server/ConsumerIrService;->halTransmit(I[I)I

    move-result v3

    .line 123
    .local v3, "err":I
    if-gez v3, :cond_69

    .line 124
    const-string v4, "ConsumerIrService"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Error transmitting: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    .end local v3    # "err":I
    :cond_69
    :goto_69
    monitor-exit v2

    .line 128
    return-void

    .line 127
    :goto_6b
    monitor-exit v2
    :try_end_6c
    .catchall {:try_start_35 .. :try_end_6c} :catchall_31

    throw v3

    .line 107
    :cond_6d
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "IR pattern too long"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method
