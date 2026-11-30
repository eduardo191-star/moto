.class final Lcom/android/server/nearby/NearbyService$SystemInjector;
.super Ljava/lang/Object;
.source "NearbyService.java"

# interfaces
.implements Lcom/android/server/nearby/injector/Injector;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/nearby/NearbyService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SystemInjector"
.end annotation


# instance fields
.field private mAppOpsManager:Landroid/app/AppOpsManager;

.field private mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

.field private final mContext:Landroid/content/Context;

.field private mContextHubManager:Landroid/hardware/location/ContextHubManager;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 233
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 234
    iput-object p1, p0, Lcom/android/server/nearby/NearbyService$SystemInjector;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getAppOpsManager()Landroid/app/AppOpsManager;
    .registers 1

    .line 252
    iget-object p0, p0, Lcom/android/server/nearby/NearbyService$SystemInjector;->mAppOpsManager:Landroid/app/AppOpsManager;

    return-object p0
.end method

.method public getBluetoothAdapter()Landroid/bluetooth/BluetoothAdapter;
    .registers 1

    .line 240
    iget-object p0, p0, Lcom/android/server/nearby/NearbyService$SystemInjector;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    return-object p0
.end method

.method public getContextHubManager()Landroid/hardware/location/ContextHubManager;
    .registers 1

    .line 246
    iget-object p0, p0, Lcom/android/server/nearby/NearbyService$SystemInjector;->mContextHubManager:Landroid/hardware/location/ContextHubManager;

    return-object p0
.end method

.method declared-synchronized initializeAppOpsManager()V
    .registers 3

    monitor-enter p0

    .line 276
    :try_start_1
    iget-object v0, p0, Lcom/android/server/nearby/NearbyService$SystemInjector;->mAppOpsManager:Landroid/app/AppOpsManager;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_15

    if-eqz v0, :cond_7

    .line 277
    monitor-exit p0

    return-void

    .line 279
    :cond_7
    :try_start_7
    iget-object v0, p0, Lcom/android/server/nearby/NearbyService$SystemInjector;->mContext:Landroid/content/Context;

    const-class v1, Landroid/app/AppOpsManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AppOpsManager;

    iput-object v0, p0, Lcom/android/server/nearby/NearbyService$SystemInjector;->mAppOpsManager:Landroid/app/AppOpsManager;
    :try_end_13
    .catchall {:try_start_7 .. :try_end_13} :catchall_15

    .line 280
    monitor-exit p0

    return-void

    :catchall_15
    move-exception v0

    :try_start_16
    monitor-exit p0
    :try_end_17
    .catchall {:try_start_16 .. :try_end_17} :catchall_15

    throw v0
.end method

.method declared-synchronized initializeBluetoothAdapter()V
    .registers 3

    monitor-enter p0

    .line 256
    :try_start_1
    iget-object v0, p0, Lcom/android/server/nearby/NearbyService$SystemInjector;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_1d

    if-eqz v0, :cond_7

    .line 257
    monitor-exit p0

    return-void

    .line 259
    :cond_7
    :try_start_7
    iget-object v0, p0, Lcom/android/server/nearby/NearbyService$SystemInjector;->mContext:Landroid/content/Context;

    const-class v1, Landroid/bluetooth/BluetoothManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/bluetooth/BluetoothManager;
    :try_end_11
    .catchall {:try_start_7 .. :try_end_11} :catchall_1d

    if-nez v0, :cond_15

    .line 261
    monitor-exit p0

    return-void

    .line 263
    :cond_15
    :try_start_15
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothManager;->getAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/nearby/NearbyService$SystemInjector;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;
    :try_end_1b
    .catchall {:try_start_15 .. :try_end_1b} :catchall_1d

    .line 264
    monitor-exit p0

    return-void

    :catchall_1d
    move-exception v0

    :try_start_1e
    monitor-exit p0
    :try_end_1f
    .catchall {:try_start_1e .. :try_end_1f} :catchall_1d

    throw v0
.end method

.method declared-synchronized initializeContextHubManager()V
    .registers 3

    monitor-enter p0

    .line 267
    :try_start_1
    iget-object v0, p0, Lcom/android/server/nearby/NearbyService$SystemInjector;->mContextHubManager:Landroid/hardware/location/ContextHubManager;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_22

    if-eqz v0, :cond_7

    .line 268
    monitor-exit p0

    return-void

    .line 270
    :cond_7
    :try_start_7
    iget-object v0, p0, Lcom/android/server/nearby/NearbyService$SystemInjector;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.hardware.context_hub"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_24

    .line 271
    iget-object v0, p0, Lcom/android/server/nearby/NearbyService$SystemInjector;->mContext:Landroid/content/Context;

    const-class v1, Landroid/hardware/location/ContextHubManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/location/ContextHubManager;

    iput-object v0, p0, Lcom/android/server/nearby/NearbyService$SystemInjector;->mContextHubManager:Landroid/hardware/location/ContextHubManager;
    :try_end_21
    .catchall {:try_start_7 .. :try_end_21} :catchall_22

    goto :goto_24

    :catchall_22
    move-exception v0

    goto :goto_26

    .line 273
    :cond_24
    :goto_24
    monitor-exit p0

    return-void

    :goto_26
    :try_start_26
    monitor-exit p0
    :try_end_27
    .catchall {:try_start_26 .. :try_end_27} :catchall_22

    throw v0
.end method
