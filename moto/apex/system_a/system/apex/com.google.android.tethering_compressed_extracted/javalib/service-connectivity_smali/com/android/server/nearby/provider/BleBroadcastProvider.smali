.class public Lcom/android/server/nearby/provider/BleBroadcastProvider;
.super Landroid/bluetooth/le/AdvertiseCallback;
.source "BleBroadcastProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/nearby/provider/BleBroadcastProvider$BroadcastListener;
    }
.end annotation


# instance fields
.field mAdvertisingSetCallback:Landroid/bluetooth/le/AdvertisingSetCallback;

.field private mBroadcastListener:Lcom/android/server/nearby/provider/BleBroadcastProvider$BroadcastListener;

.field private final mExecutor:Ljava/util/concurrent/Executor;

.field private final mInjector:Lcom/android/server/nearby/injector/Injector;

.field private mIsAdvertising:Z


# direct methods
.method public static synthetic $r8$lambda$JeGgooxDYhHMGdhNcXkOfk9rPns(Lcom/android/server/nearby/provider/BleBroadcastProvider;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/nearby/provider/BleBroadcastProvider;->lambda$onStartSuccess$0()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmBroadcastListener(Lcom/android/server/nearby/provider/BleBroadcastProvider;)Lcom/android/server/nearby/provider/BleBroadcastProvider$BroadcastListener;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/nearby/provider/BleBroadcastProvider;->mBroadcastListener:Lcom/android/server/nearby/provider/BleBroadcastProvider$BroadcastListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmIsAdvertising(Lcom/android/server/nearby/provider/BleBroadcastProvider;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/nearby/provider/BleBroadcastProvider;->mIsAdvertising:Z

    return-void
.end method

.method public constructor <init>(Lcom/android/server/nearby/injector/Injector;Ljava/util/concurrent/Executor;)V
    .registers 3

    .line 58
    invoke-direct {p0}, Landroid/bluetooth/le/AdvertiseCallback;-><init>()V

    .line 59
    iput-object p1, p0, Lcom/android/server/nearby/provider/BleBroadcastProvider;->mInjector:Lcom/android/server/nearby/injector/Injector;

    .line 60
    iput-object p2, p0, Lcom/android/server/nearby/provider/BleBroadcastProvider;->mExecutor:Ljava/util/concurrent/Executor;

    .line 61
    invoke-direct {p0}, Lcom/android/server/nearby/provider/BleBroadcastProvider;->getAdvertisingSetCallback()Landroid/bluetooth/le/AdvertisingSetCallback;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/nearby/provider/BleBroadcastProvider;->mAdvertisingSetCallback:Landroid/bluetooth/le/AdvertisingSetCallback;

    return-void
.end method

.method private static getAdvertiseSettings()Landroid/bluetooth/le/AdvertiseSettings;
    .registers 3

    .line 165
    new-instance v0, Landroid/bluetooth/le/AdvertiseSettings$Builder;

    invoke-direct {v0}, Landroid/bluetooth/le/AdvertiseSettings$Builder;-><init>()V

    const/4 v1, 0x1

    .line 166
    invoke-virtual {v0, v1}, Landroid/bluetooth/le/AdvertiseSettings$Builder;->setAdvertiseMode(I)Landroid/bluetooth/le/AdvertiseSettings$Builder;

    move-result-object v0

    const/4 v2, 0x2

    .line 167
    invoke-virtual {v0, v2}, Landroid/bluetooth/le/AdvertiseSettings$Builder;->setTxPowerLevel(I)Landroid/bluetooth/le/AdvertiseSettings$Builder;

    move-result-object v0

    .line 168
    invoke-virtual {v0, v1}, Landroid/bluetooth/le/AdvertiseSettings$Builder;->setConnectable(Z)Landroid/bluetooth/le/AdvertiseSettings$Builder;

    move-result-object v0

    .line 169
    invoke-virtual {v0}, Landroid/bluetooth/le/AdvertiseSettings$Builder;->build()Landroid/bluetooth/le/AdvertiseSettings;

    move-result-object v0

    return-object v0
.end method

.method private getAdvertisingSetCallback()Landroid/bluetooth/le/AdvertisingSetCallback;
    .registers 2

    .line 182
    new-instance v0, Lcom/android/server/nearby/provider/BleBroadcastProvider$1;

    invoke-direct {v0, p0}, Lcom/android/server/nearby/provider/BleBroadcastProvider$1;-><init>(Lcom/android/server/nearby/provider/BleBroadcastProvider;)V

    return-object v0
.end method

.method private static getAdvertisingSetParameters()Landroid/bluetooth/le/AdvertisingSetParameters;
    .registers 2

    .line 173
    new-instance v0, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;

    invoke-direct {v0}, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;-><init>()V

    const/16 v1, 0x190

    .line 174
    invoke-virtual {v0, v1}, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->setInterval(I)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;

    move-result-object v0

    const/4 v1, -0x7

    .line 175
    invoke-virtual {v0, v1}, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->setTxPowerLevel(I)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 176
    invoke-virtual {v0, v1}, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->setIncludeTxPower(Z)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;

    move-result-object v0

    .line 177
    invoke-virtual {v0, v1}, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->setConnectable(Z)Landroid/bluetooth/le/AdvertisingSetParameters$Builder;

    move-result-object v0

    .line 178
    invoke-virtual {v0}, Landroid/bluetooth/le/AdvertisingSetParameters$Builder;->build()Landroid/bluetooth/le/AdvertisingSetParameters;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lambda$onStartSuccess$0()V
    .registers 3

    .line 150
    iget-object v0, p0, Lcom/android/server/nearby/provider/BleBroadcastProvider;->mBroadcastListener:Lcom/android/server/nearby/provider/BleBroadcastProvider$BroadcastListener;

    if-eqz v0, :cond_8

    const/4 v1, 0x0

    .line 151
    invoke-interface {v0, v1}, Lcom/android/server/nearby/provider/BleBroadcastProvider$BroadcastListener;->onStatusChanged(I)V

    :cond_8
    const/4 v0, 0x1

    .line 153
    iput-boolean v0, p0, Lcom/android/server/nearby/provider/BleBroadcastProvider;->mIsAdvertising:Z

    return-void
.end method


# virtual methods
.method public onStartFailure(I)V
    .registers 2

    .line 159
    iget-object p0, p0, Lcom/android/server/nearby/provider/BleBroadcastProvider;->mBroadcastListener:Lcom/android/server/nearby/provider/BleBroadcastProvider$BroadcastListener;

    if-eqz p0, :cond_8

    const/4 p1, 0x1

    .line 160
    invoke-interface {p0, p1}, Lcom/android/server/nearby/provider/BleBroadcastProvider$BroadcastListener;->onStatusChanged(I)V

    :cond_8
    return-void
.end method

.method public onStartSuccess(Landroid/bluetooth/le/AdvertiseSettings;)V
    .registers 3

    .line 149
    iget-object p1, p0, Lcom/android/server/nearby/provider/BleBroadcastProvider;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v0, Lcom/android/server/nearby/provider/BleBroadcastProvider$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/nearby/provider/BleBroadcastProvider$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/nearby/provider/BleBroadcastProvider;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public start(I[BLcom/android/server/nearby/provider/BleBroadcastProvider$BroadcastListener;)V
    .registers 15

    .line 69
    const-string v1, "NearbyService"

    iget-boolean v0, p0, Lcom/android/server/nearby/provider/BleBroadcastProvider;->mIsAdvertising:Z

    if-eqz v0, :cond_9

    .line 70
    invoke-virtual {p0}, Lcom/android/server/nearby/provider/BleBroadcastProvider;->stop()V

    .line 73
    :cond_9
    iget-object v0, p0, Lcom/android/server/nearby/provider/BleBroadcastProvider;->mInjector:Lcom/android/server/nearby/injector/Injector;

    invoke-interface {v0}, Lcom/android/server/nearby/injector/Injector;->getBluetoothAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    const/4 v2, 0x1

    if-eqz v0, :cond_76

    .line 75
    iget-object v3, p0, Lcom/android/server/nearby/provider/BleBroadcastProvider;->mInjector:Lcom/android/server/nearby/injector/Injector;

    .line 76
    invoke-interface {v3}, Lcom/android/server/nearby/injector/Injector;->getBluetoothAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v3

    invoke-virtual {v3}, Landroid/bluetooth/BluetoothAdapter;->getBluetoothLeAdvertiser()Landroid/bluetooth/le/BluetoothLeAdvertiser;

    move-result-object v4

    if-eqz v4, :cond_76

    .line 79
    new-instance v3, Landroid/bluetooth/le/AdvertiseData$Builder;

    invoke-direct {v3}, Landroid/bluetooth/le/AdvertiseData$Builder;-><init>()V

    sget-object v5, Lcom/android/server/nearby/presence/PresenceConstants;->PRESENCE_UUID:Landroid/os/ParcelUuid;

    .line 81
    invoke-virtual {v3, v5, p2}, Landroid/bluetooth/le/AdvertiseData$Builder;->addServiceData(Landroid/os/ParcelUuid;[B)Landroid/bluetooth/le/AdvertiseData$Builder;

    move-result-object p2

    invoke-virtual {p2}, Landroid/bluetooth/le/AdvertiseData$Builder;->build()Landroid/bluetooth/le/AdvertiseData;

    move-result-object v6

    .line 83
    :try_start_2d
    iput-object p3, p0, Lcom/android/server/nearby/provider/BleBroadcastProvider;->mBroadcastListener:Lcom/android/server/nearby/provider/BleBroadcastProvider$BroadcastListener;

    if-eqz p1, :cond_64

    if-eq p1, v2, :cond_3c

    .line 107
    const-string p0, "Failed to start advertising set because the advertisement is wrong."

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_76

    :catch_39
    move-exception v0

    move-object p0, v0

    goto :goto_71

    .line 91
    :cond_3c
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isLeExtendedAdvertisingSupported()Z

    move-result p1

    if-eqz p1, :cond_5e

    .line 92
    iget-object p1, p0, Lcom/android/server/nearby/provider/BleBroadcastProvider;->mAdvertisingSetCallback:Landroid/bluetooth/le/AdvertisingSetCallback;

    if-nez p1, :cond_4c

    .line 93
    invoke-direct {p0}, Lcom/android/server/nearby/provider/BleBroadcastProvider;->getAdvertisingSetCallback()Landroid/bluetooth/le/AdvertisingSetCallback;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/nearby/provider/BleBroadcastProvider;->mAdvertisingSetCallback:Landroid/bluetooth/le/AdvertisingSetCallback;

    .line 96
    :cond_4c
    invoke-static {}, Lcom/android/server/nearby/provider/BleBroadcastProvider;->getAdvertisingSetParameters()Landroid/bluetooth/le/AdvertisingSetParameters;

    move-result-object v5

    iget-object v10, p0, Lcom/android/server/nearby/provider/BleBroadcastProvider;->mAdvertisingSetCallback:Landroid/bluetooth/le/AdvertisingSetCallback;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 95
    invoke-virtual/range {v4 .. v10}, Landroid/bluetooth/le/BluetoothLeAdvertiser;->startAdvertisingSet(Landroid/bluetooth/le/AdvertisingSetParameters;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/PeriodicAdvertisingParameters;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/AdvertisingSetCallback;)V

    .line 99
    const-string p0, "Start to broadcast V1 advertisement."

    invoke-static {v1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 101
    :cond_5e
    const-string p0, "Failed to start advertising set because the chipset does not supports LE Extended Advertising feature."

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_76

    .line 86
    :cond_64
    invoke-static {}, Lcom/android/server/nearby/provider/BleBroadcastProvider;->getAdvertiseSettings()Landroid/bluetooth/le/AdvertiseSettings;

    move-result-object p1

    invoke-virtual {v4, p1, v6, p0}, Landroid/bluetooth/le/BluetoothLeAdvertiser;->startAdvertising(Landroid/bluetooth/le/AdvertiseSettings;Landroid/bluetooth/le/AdvertiseData;Landroid/bluetooth/le/AdvertiseCallback;)V

    .line 88
    const-string p0, "Start to broadcast V0 advertisement."

    invoke-static {v1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_70
    .catch Ljava/lang/NullPointerException; {:try_start_2d .. :try_end_70} :catch_39
    .catch Ljava/lang/IllegalStateException; {:try_start_2d .. :try_end_70} :catch_39
    .catch Ljava/lang/SecurityException; {:try_start_2d .. :try_end_70} :catch_39
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2d .. :try_end_70} :catch_39

    return-void

    .line 113
    :goto_71
    const-string p1, "Failed to start advertising."

    invoke-static {v1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 119
    :cond_76
    :goto_76
    invoke-interface {p3, v2}, Lcom/android/server/nearby/provider/BleBroadcastProvider$BroadcastListener;->onStatusChanged(I)V

    return-void
.end method

.method public stop()V
    .registers 3

    .line 127
    iget-boolean v0, p0, Lcom/android/server/nearby/provider/BleBroadcastProvider;->mIsAdvertising:Z

    if-eqz v0, :cond_28

    .line 128
    iget-object v0, p0, Lcom/android/server/nearby/provider/BleBroadcastProvider;->mInjector:Lcom/android/server/nearby/injector/Injector;

    invoke-interface {v0}, Lcom/android/server/nearby/injector/Injector;->getBluetoothAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    if-eqz v0, :cond_20

    .line 130
    iget-object v0, p0, Lcom/android/server/nearby/provider/BleBroadcastProvider;->mInjector:Lcom/android/server/nearby/injector/Injector;

    .line 131
    invoke-interface {v0}, Lcom/android/server/nearby/injector/Injector;->getBluetoothAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getBluetoothLeAdvertiser()Landroid/bluetooth/le/BluetoothLeAdvertiser;

    move-result-object v0

    if-eqz v0, :cond_20

    .line 133
    invoke-virtual {v0, p0}, Landroid/bluetooth/le/BluetoothLeAdvertiser;->stopAdvertising(Landroid/bluetooth/le/AdvertiseCallback;)V

    .line 134
    iget-object v1, p0, Lcom/android/server/nearby/provider/BleBroadcastProvider;->mAdvertisingSetCallback:Landroid/bluetooth/le/AdvertisingSetCallback;

    invoke-virtual {v0, v1}, Landroid/bluetooth/le/BluetoothLeAdvertiser;->stopAdvertisingSet(Landroid/bluetooth/le/AdvertisingSetCallback;)V

    :cond_20
    const/4 v0, 0x0

    .line 137
    iput-object v0, p0, Lcom/android/server/nearby/provider/BleBroadcastProvider;->mBroadcastListener:Lcom/android/server/nearby/provider/BleBroadcastProvider$BroadcastListener;

    const/4 v1, 0x0

    .line 138
    iput-boolean v1, p0, Lcom/android/server/nearby/provider/BleBroadcastProvider;->mIsAdvertising:Z

    .line 143
    iput-object v0, p0, Lcom/android/server/nearby/provider/BleBroadcastProvider;->mAdvertisingSetCallback:Landroid/bluetooth/le/AdvertisingSetCallback;

    :cond_28
    return-void
.end method
