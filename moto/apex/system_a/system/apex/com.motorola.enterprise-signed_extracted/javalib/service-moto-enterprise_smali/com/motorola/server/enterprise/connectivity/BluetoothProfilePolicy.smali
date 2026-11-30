.class public Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;
.super Ljava/lang/Object;
.source "BluetoothProfilePolicy.java"


# static fields
.field static final DEBUG_LOG:Z

.field static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private lastBleScanState:Z

.field private lastBluetoothState:Z

.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

.field private final mReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method static bridge synthetic -$$Nest$mturnServicesBackOn(Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->turnServicesBackOn()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 34
    sget-boolean v0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    sput-boolean v0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->DEBUG_LOG:Z

    .line 35
    const-class v0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 4

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    new-instance v0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy$1;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy$1;-><init>(Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 50
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->mContext:Landroid/content/Context;

    .line 51
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 52
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->wireBroadcastReceiver()V

    .line 54
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    return-void
.end method

.method private convertStateToValue(Z)I
    .registers 2

    if-eqz p1, :cond_9

    .line 334
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPolicyEnabledState()I

    move-result p0

    goto :goto_f

    .line 335
    :cond_9
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPolicyDisabledState()I

    move-result p0

    :goto_f
    return p0
.end method

.method private convertValueToState(I)Z
    .registers 2

    .line 339
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPolicyEnabledState()I

    move-result p0

    if-ne p1, p0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    return p0
.end method

.method private getGoogleBluetoothProfilesState()Z
    .registers 4

    .line 317
    const-string v0, "getGoogleBluetoothProfilesState"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->logIfDebuggable(Ljava/lang/String;)V

    .line 319
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_d

    const/4 p0, 0x0

    return p0

    .line 323
    :cond_d
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 324
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getDisallowBluetoothSharingGooglePropertyName()Ljava/lang/String;

    move-result-object v0

    .line 325
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 328
    invoke-virtual {v1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPolicyDisabledState()I

    move-result v2

    .line 326
    invoke-virtual {v1, v0, v2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getGlobalSettingInt(Ljava/lang/String;I)I

    move-result v0

    .line 330
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->convertValueToState(I)Z

    move-result p0

    return p0
.end method

.method private getMotoBluetoothProfilesState()Z
    .registers 4

    .line 300
    const-string v0, "getMotoBluetoothProfilesState"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->logIfDebuggable(Ljava/lang/String;)V

    .line 302
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_d

    const/4 p0, 0x0

    return p0

    .line 306
    :cond_d
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 307
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getDisallowBluetoothSharingCustomPropertyName()Ljava/lang/String;

    move-result-object v0

    .line 308
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 311
    invoke-virtual {v1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getPolicyDisabledState()I

    move-result v2

    .line 309
    invoke-virtual {v1, v0, v2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getGlobalSettingInt(Ljava/lang/String;I)I

    move-result v0

    .line 313
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->convertValueToState(I)Z

    move-result p0

    return p0
.end method

.method private hasMotoDevicePolicyAdapterService()Z
    .registers 1

    .line 153
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result p0

    return p0
.end method

.method private isBLEScanEnabled()Z
    .registers 3

    .line 180
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "ble_scan_always_enabled"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_11

    move v1, v0

    :cond_11
    return v1
.end method

.method private logIfDebuggable(Ljava/lang/String;)V
    .registers 2

    .line 343
    sget-boolean p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->DEBUG_LOG:Z

    if-eqz p0, :cond_9

    .line 344
    sget-object p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method

.method private putMotorolaRestriction(Z)V
    .registers 5

    .line 279
    const-string v0, "putMotorolaRestriction"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->logIfDebuggable(Ljava/lang/String;)V

    .line 281
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_c

    return-void

    .line 285
    :cond_c
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 286
    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getDisallowBluetoothSharingCustomPropertyName()Ljava/lang/String;

    move-result-object v0

    .line 288
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 290
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->convertStateToValue(Z)I

    move-result p1

    .line 292
    :try_start_1a
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0, v0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->putGlobalSettingInt(Ljava/lang/String;I)V
    :try_end_1f
    .catchall {:try_start_1a .. :try_end_1f} :catchall_23

    .line 295
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_23
    move-exception p0

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 296
    throw p0
.end method

.method private resetUserRestrictionSetByMotoDpms()V
    .registers 3

    .line 246
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    const-string v1, "no_bluetooth_sharing"

    invoke-virtual {v0, v1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->resetUserRestrictionSetByMotoDpms(Ljava/lang/String;)V

    .line 248
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->isOrganizationOwnedDeviceWithManagedProfile()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 249
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0, v1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->resetParentUserRestrictionSetByMotoDpms(Ljava/lang/String;)V

    :cond_14
    return-void
.end method

.method private setBLEScanState(I)V
    .registers 3

    .line 185
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "ble_scan_always_enabled"

    invoke-static {p0, v0, p1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    return-void
.end method

.method private setUserRestrictionSetByMotoDpms(Z)V
    .registers 5

    .line 232
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    const-string v1, "no_bluetooth_sharing"

    const-string v2, "bt_profile"

    invoke-virtual {v0, v1, p1, v2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->setUserRestrictionByMotoDpms(Ljava/lang/String;ZLjava/lang/String;)V

    .line 237
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->isOrganizationOwnedDeviceWithManagedProfile()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 238
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0, v1, p1, v2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->setParentUserRestrictionByMotoDpms(Ljava/lang/String;ZLjava/lang/String;)V

    :cond_16
    return-void
.end method

.method private turnServicesBackOn()V
    .registers 4

    .line 190
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->mContext:Landroid/content/Context;

    const-string v1, "bluetooth"

    .line 191
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/bluetooth/BluetoothManager;

    .line 192
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothManager;->getAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    if-nez v0, :cond_18

    .line 195
    sget-object p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->LOG_TAG:Ljava/lang/String;

    const-string v0, "setBlockedBtProfiles: bluetoothAdapter is null"

    invoke-static {p0, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 199
    :cond_18
    iget-boolean v1, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->lastBleScanState:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_23

    const/4 v1, 0x1

    .line 200
    invoke-direct {p0, v1}, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->setBLEScanState(I)V

    .line 201
    iput-boolean v2, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->lastBleScanState:Z

    .line 204
    :cond_23
    iget-boolean v1, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->lastBluetoothState:Z

    if-eqz v1, :cond_2c

    .line 205
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->enable()Z

    .line 206
    iput-boolean v2, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->lastBluetoothState:Z

    :cond_2c
    return-void
.end method

.method private wireBroadcastReceiver()V
    .registers 4

    .line 58
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 59
    const-string v1, "android.bluetooth.adapter.action.STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 60
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->mReceiver:Landroid/content/BroadcastReceiver;

    const/4 v2, 0x2

    invoke-virtual {v1, p0, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    return-void
.end method


# virtual methods
.method public enqueueSetBlockedBtProfiles([I)V
    .registers 9

    .line 86
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 90
    :cond_7
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 92
    invoke-static {p1}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object p1

    new-instance v1, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p1, v1}, Ljava/util/stream/IntStream;->mapToObj(Ljava/util/function/IntFunction;)Ljava/util/stream/Stream;

    move-result-object p1

    const-string v1, ","

    .line 93
    invoke-static {v1}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 95
    iget-object v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBlockedBtProfiles:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3a

    .line 96
    sget-boolean p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->DEBUG_LOG:Z

    if-eqz p0, :cond_39

    .line 97
    sget-object p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->LOG_TAG:Ljava/lang/String;

    const-string p1, "setBlockedBtProfiles new value is equals to old one"

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_39
    return-void

    .line 102
    :cond_3a
    iput-object p1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBlockedBtProfiles:Ljava/lang/String;

    .line 103
    iget-object v1, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v1, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    .line 105
    iget-object v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBlockedBtProfiles:Ljava/lang/String;

    const/16 v1, 0x14

    .line 106
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    .line 108
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->putMotorolaRestriction(Z)V

    .line 110
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_5e

    .line 111
    sget-object p1, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->LOG_TAG:Ljava/lang/String;

    const-string v0, "setBlockedBtProfiles: Policy disapplication started"

    invoke-static {p1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_65

    .line 113
    :cond_5e
    sget-object p1, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->LOG_TAG:Ljava/lang/String;

    const-string v0, "setBlockedBtProfiles: Policy application started"

    invoke-static {p1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    :goto_65
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 119
    :try_start_69
    iget-object p1, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->mContext:Landroid/content/Context;

    const-string v2, "bluetooth"

    .line 120
    invoke-virtual {p1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/bluetooth/BluetoothManager;

    .line 121
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothManager;->getAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object p1

    if-nez p1, :cond_86

    .line 124
    sget-object p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->LOG_TAG:Ljava/lang/String;

    const-string p1, "setBlockedBtProfiles: bluetoothAdapter is null"

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_80
    .catchall {:try_start_69 .. :try_end_80} :catchall_84

    .line 148
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_84
    move-exception p0

    goto :goto_cc

    .line 128
    :cond_86
    :try_start_86
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->isBLEScanEnabled()Z

    move-result v2

    .line 129
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v3

    .line 131
    sget-boolean v4, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->DEBUG_LOG:Z

    if-eqz v4, :cond_b0

    .line 132
    sget-object v4, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "setBlockedBtProfiles: BLE Scan Enabled -> "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, " - Bluetooth Enabled -> "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b0
    const/4 v4, 0x1

    if-eqz v2, :cond_b9

    const/4 v2, 0x0

    .line 137
    invoke-direct {p0, v2}, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->setBLEScanState(I)V

    .line 138
    iput-boolean v4, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->lastBleScanState:Z

    :cond_b9
    if-eqz v3, :cond_c1

    .line 142
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothAdapter;->disable()Z

    .line 143
    iput-boolean v4, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->lastBluetoothState:Z

    goto :goto_c8

    .line 144
    :cond_c1
    iget-boolean p1, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->lastBluetoothState:Z

    if-nez p1, :cond_c8

    .line 145
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->turnServicesBackOn()V
    :try_end_c8
    .catchall {:try_start_86 .. :try_end_c8} :catchall_84

    .line 148
    :cond_c8
    :goto_c8
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :goto_cc
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 149
    throw p0
.end method

.method public getBlockedBtProfiles()[I
    .registers 6

    .line 157
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBlockedBtProfiles:Ljava/lang/String;

    .line 159
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_12

    .line 160
    new-array p0, v1, [I

    return-object p0

    .line 163
    :cond_12
    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 164
    array-length v0, p0

    new-array v0, v0, [I

    .line 167
    array-length v2, p0

    move v3, v1

    :goto_1d
    if-ge v1, v2, :cond_2c

    aget-object v4, p0, v1

    .line 168
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    aput v4, v0, v3

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1d

    .line 172
    :cond_2c
    sget-boolean p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->DEBUG_LOG:Z

    if-eqz p0, :cond_4a

    .line 173
    sget-object p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getBlockedBtProfiles: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4a
    return-object v0
.end method

.method public reset(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 5

    .line 259
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 263
    :cond_7
    iget-object p1, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mBlockedBtProfiles:Ljava/lang/String;

    .line 265
    :try_start_9
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1e

    const/4 v0, 0x0

    .line 266
    new-array v0, v0, [I

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->enqueueSetBlockedBtProfiles([I)V
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_15} :catch_16

    goto :goto_1e

    :catch_16
    move-exception v0

    .line 269
    sget-object v1, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Cannot reset bluetooth profile policy"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1e
    :goto_1e
    const/16 v0, 0x14

    .line 271
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3a

    .line 272
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->getGoogleBluetoothProfilesState()Z

    move-result p1

    if-nez p1, :cond_3a

    .line 273
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->resetUserRestrictionSetByMotoDpms()V

    .line 274
    sget-object p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Bluetooth Sharing allowed"

    invoke-static {p0, p1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3a
    return-void
.end method

.method public setBluetoothSharingState(Ljava/lang/String;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 3

    .line 212
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->hasMotoDevicePolicyAdapterService()Z

    move-result p2

    if-nez p2, :cond_7

    return-void

    .line 217
    :cond_7
    :try_start_7
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->getMotoBluetoothProfilesState()Z

    move-result p2

    if-eqz p2, :cond_1b

    const/4 p1, 0x1

    .line 218
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->setUserRestrictionSetByMotoDpms(Z)V

    .line 219
    sget-object p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Bluetooth Sharing Disallowed"

    invoke-static {p0, p1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_40

    :catch_19
    move-exception p0

    goto :goto_39

    :cond_1b
    const/16 p2, 0x14

    .line 220
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_40

    .line 221
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->getGoogleBluetoothProfilesState()Z

    move-result p1

    if-nez p1, :cond_40

    const/4 p1, 0x0

    .line 222
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->setUserRestrictionSetByMotoDpms(Z)V

    .line 223
    sget-object p0, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Bluetooth Sharing allowed"

    invoke-static {p0, p1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_38
    .catch Ljava/lang/SecurityException; {:try_start_7 .. :try_end_38} :catch_19

    goto :goto_40

    .line 226
    :goto_39
    sget-object p1, Lcom/motorola/server/enterprise/connectivity/BluetoothProfilePolicy;->LOG_TAG:Ljava/lang/String;

    const-string p2, "Bluetooth Sharing Disallowed Error: "

    invoke-static {p1, p2, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_40
    :goto_40
    return-void
.end method
