.class public Lcom/android/server/nearby/NearbyService;
.super Landroid/nearby/INearbyManager$Stub;
.source "NearbyService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/nearby/NearbyService$SystemInjector;
    }
.end annotation


# static fields
.field public static final MANUAL_TEST:Ljava/lang/Boolean;


# instance fields
.field private final mBluetoothFinderManager:Lcom/android/server/nearby/managers/BluetoothFinderManager;

.field private final mBluetoothReceiver:Landroid/content/BroadcastReceiver;

.field private final mBroadcastProviderManager:Lcom/android/server/nearby/managers/BroadcastProviderManager;

.field private final mContext:Landroid/content/Context;

.field private final mDiscoveryProviderManager:Lcom/android/server/nearby/managers/DiscoveryManager;

.field private mInjector:Lcom/android/server/nearby/injector/Injector;

.field private final mNearbyConfiguration:Lcom/android/server/nearby/NearbyConfiguration;

.field private final mPresenceManager:Lcom/android/server/nearby/presence/PresenceManager;


# direct methods
.method static bridge synthetic -$$Nest$fgetmInjector(Lcom/android/server/nearby/NearbyService;)Lcom/android/server/nearby/injector/Injector;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/nearby/NearbyService;->mInjector:Lcom/android/server/nearby/injector/Injector;

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 61
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    sput-object v0, Lcom/android/server/nearby/NearbyService;->MANUAL_TEST:Ljava/lang/Boolean;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 88
    invoke-direct {p0}, Landroid/nearby/INearbyManager$Stub;-><init>()V

    .line 67
    new-instance v0, Lcom/android/server/nearby/NearbyService$1;

    invoke-direct {v0, p0}, Lcom/android/server/nearby/NearbyService$1;-><init>(Lcom/android/server/nearby/NearbyService;)V

    iput-object v0, p0, Lcom/android/server/nearby/NearbyService;->mBluetoothReceiver:Landroid/content/BroadcastReceiver;

    .line 89
    iput-object p1, p0, Lcom/android/server/nearby/NearbyService;->mContext:Landroid/content/Context;

    .line 90
    new-instance v0, Lcom/android/server/nearby/NearbyService$SystemInjector;

    invoke-direct {v0, p1}, Lcom/android/server/nearby/NearbyService$SystemInjector;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/server/nearby/NearbyService;->mInjector:Lcom/android/server/nearby/injector/Injector;

    .line 91
    new-instance v1, Lcom/android/server/nearby/managers/BroadcastProviderManager;

    invoke-direct {v1, p1, v0}, Lcom/android/server/nearby/managers/BroadcastProviderManager;-><init>(Landroid/content/Context;Lcom/android/server/nearby/injector/Injector;)V

    iput-object v1, p0, Lcom/android/server/nearby/NearbyService;->mBroadcastProviderManager:Lcom/android/server/nearby/managers/BroadcastProviderManager;

    .line 92
    new-instance v0, Lcom/android/server/nearby/presence/PresenceManager;

    invoke-direct {v0, p1}, Lcom/android/server/nearby/presence/PresenceManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/server/nearby/NearbyService;->mPresenceManager:Lcom/android/server/nearby/presence/PresenceManager;

    .line 93
    new-instance v0, Lcom/android/server/nearby/NearbyConfiguration;

    invoke-direct {v0}, Lcom/android/server/nearby/NearbyConfiguration;-><init>()V

    iput-object v0, p0, Lcom/android/server/nearby/NearbyService;->mNearbyConfiguration:Lcom/android/server/nearby/NearbyConfiguration;

    .line 95
    invoke-virtual {v0}, Lcom/android/server/nearby/NearbyConfiguration;->refactorDiscoveryManager()Z

    move-result v0

    .line 97
    iget-object v1, p0, Lcom/android/server/nearby/NearbyService;->mInjector:Lcom/android/server/nearby/injector/Injector;

    if-eqz v0, :cond_36

    .line 96
    new-instance v0, Lcom/android/server/nearby/managers/DiscoveryProviderManager;

    invoke-direct {v0, p1, v1}, Lcom/android/server/nearby/managers/DiscoveryProviderManager;-><init>(Landroid/content/Context;Lcom/android/server/nearby/injector/Injector;)V

    goto :goto_3b

    .line 97
    :cond_36
    new-instance v0, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;

    invoke-direct {v0, p1, v1}, Lcom/android/server/nearby/managers/DiscoveryProviderManagerLegacy;-><init>(Landroid/content/Context;Lcom/android/server/nearby/injector/Injector;)V

    :goto_3b
    iput-object v0, p0, Lcom/android/server/nearby/NearbyService;->mDiscoveryProviderManager:Lcom/android/server/nearby/managers/DiscoveryManager;

    .line 98
    new-instance p1, Lcom/android/server/nearby/managers/BluetoothFinderManager;

    invoke-direct {p1}, Lcom/android/server/nearby/managers/BluetoothFinderManager;-><init>()V

    iput-object p1, p0, Lcom/android/server/nearby/NearbyService;->mBluetoothFinderManager:Lcom/android/server/nearby/managers/BluetoothFinderManager;

    return-void
.end method

.method private enforceBluetoothPrivilegedPermission(Landroid/content/Context;)V
    .registers 3

    .line 220
    iget-object p0, p0, Lcom/android/server/nearby/NearbyService;->mNearbyConfiguration:Lcom/android/server/nearby/NearbyConfiguration;

    invoke-virtual {p0}, Lcom/android/server/nearby/NearbyConfiguration;->isTestAppSupported()Z

    move-result p0

    if-nez p0, :cond_f

    .line 221
    const-string p0, "android.permission.BLUETOOTH_PRIVILEGED"

    const-string v0, "Need BLUETOOTH PRIVILEGED permission"

    invoke-virtual {p1, p0, v0}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    :cond_f
    return-void
.end method


# virtual methods
.method public getPoweredOffModeEnabled()Z
    .registers 2

    .line 176
    iget-object v0, p0, Lcom/android/server/nearby/NearbyService;->mContext:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/android/server/nearby/NearbyService;->enforceBluetoothPrivilegedPermission(Landroid/content/Context;)V

    .line 178
    iget-object p0, p0, Lcom/android/server/nearby/NearbyService;->mBluetoothFinderManager:Lcom/android/server/nearby/managers/BluetoothFinderManager;

    invoke-virtual {p0}, Lcom/android/server/nearby/managers/BluetoothFinderManager;->getPoweredOffFinderMode()Z

    move-result p0

    return p0
.end method

.method public onBootPhase(I)V
    .registers 5

    const/16 v0, 0x1f4

    if-eq p1, v0, :cond_3c

    const/16 v0, 0x3e8

    if-eq p1, v0, :cond_9

    goto :goto_47

    .line 195
    :cond_9
    iget-object p1, p0, Lcom/android/server/nearby/NearbyService;->mInjector:Lcom/android/server/nearby/injector/Injector;

    instance-of v0, p1, Lcom/android/server/nearby/NearbyService$SystemInjector;

    if-eqz v0, :cond_1b

    .line 197
    check-cast p1, Lcom/android/server/nearby/NearbyService$SystemInjector;

    invoke-virtual {p1}, Lcom/android/server/nearby/NearbyService$SystemInjector;->initializeBluetoothAdapter()V

    .line 199
    iget-object p1, p0, Lcom/android/server/nearby/NearbyService;->mInjector:Lcom/android/server/nearby/injector/Injector;

    check-cast p1, Lcom/android/server/nearby/NearbyService$SystemInjector;

    invoke-virtual {p1}, Lcom/android/server/nearby/NearbyService$SystemInjector;->initializeContextHubManager()V

    .line 201
    :cond_1b
    iget-object p1, p0, Lcom/android/server/nearby/NearbyService;->mDiscoveryProviderManager:Lcom/android/server/nearby/managers/DiscoveryManager;

    invoke-interface {p1}, Lcom/android/server/nearby/managers/DiscoveryManager;->init()V

    .line 202
    iget-object p1, p0, Lcom/android/server/nearby/NearbyService;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/android/server/nearby/NearbyService;->mBluetoothReceiver:Landroid/content/BroadcastReceiver;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.bluetooth.adapter.action.STATE_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 206
    sget-object p1, Lcom/android/server/nearby/NearbyService;->MANUAL_TEST:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_47

    .line 207
    iget-object p0, p0, Lcom/android/server/nearby/NearbyService;->mPresenceManager:Lcom/android/server/nearby/presence/PresenceManager;

    invoke-virtual {p0}, Lcom/android/server/nearby/presence/PresenceManager;->initiate()V

    return-void

    .line 189
    :cond_3c
    iget-object p0, p0, Lcom/android/server/nearby/NearbyService;->mInjector:Lcom/android/server/nearby/injector/Injector;

    instance-of p1, p0, Lcom/android/server/nearby/NearbyService$SystemInjector;

    if-eqz p1, :cond_47

    .line 190
    check-cast p0, Lcom/android/server/nearby/NearbyService$SystemInjector;

    invoke-virtual {p0}, Lcom/android/server/nearby/NearbyService$SystemInjector;->initializeAppOpsManager()V

    :cond_47
    :goto_47
    return-void
.end method

.method public queryOffloadCapability(Landroid/nearby/aidl/IOffloadCallback;)V
    .registers 2

    .line 154
    iget-object p0, p0, Lcom/android/server/nearby/NearbyService;->mDiscoveryProviderManager:Lcom/android/server/nearby/managers/DiscoveryManager;

    invoke-interface {p0, p1}, Lcom/android/server/nearby/managers/DiscoveryManager;->queryOffloadCapability(Landroid/nearby/aidl/IOffloadCallback;)V

    return-void
.end method

.method public registerScanListener(Landroid/nearby/ScanRequest;Landroid/nearby/IScanListener;Ljava/lang/String;Ljava/lang/String;)I
    .registers 6

    .line 111
    iget-object v0, p0, Lcom/android/server/nearby/NearbyService;->mContext:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/android/server/nearby/NearbyService;->enforceBluetoothPrivilegedPermission(Landroid/content/Context;)V

    .line 112
    iget-object v0, p0, Lcom/android/server/nearby/NearbyService;->mContext:Landroid/content/Context;

    invoke-static {v0, p3, p4}, Lcom/android/server/nearby/util/identity/CallerIdentity;->fromBinder(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/nearby/util/identity/CallerIdentity;

    move-result-object p3

    .line 113
    iget-object p4, p0, Lcom/android/server/nearby/NearbyService;->mContext:Landroid/content/Context;

    invoke-static {p4, p3}, Lcom/android/server/nearby/util/permissions/DiscoveryPermissions;->enforceDiscoveryPermission(Landroid/content/Context;Lcom/android/server/nearby/util/identity/CallerIdentity;)V

    .line 115
    iget-object p0, p0, Lcom/android/server/nearby/NearbyService;->mDiscoveryProviderManager:Lcom/android/server/nearby/managers/DiscoveryManager;

    invoke-interface {p0, p1, p2, p3}, Lcom/android/server/nearby/managers/DiscoveryManager;->registerScanListener(Landroid/nearby/ScanRequest;Landroid/nearby/IScanListener;Lcom/android/server/nearby/util/identity/CallerIdentity;)I

    move-result p0

    return p0
.end method

.method setInjector(Lcom/android/server/nearby/injector/Injector;)V
    .registers 2

    .line 103
    iput-object p1, p0, Lcom/android/server/nearby/NearbyService;->mInjector:Lcom/android/server/nearby/injector/Injector;

    return-void
.end method

.method public setPoweredOffFindingEphemeralIds(Ljava/util/List;)V
    .registers 3

    .line 160
    iget-object v0, p0, Lcom/android/server/nearby/NearbyService;->mContext:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/android/server/nearby/NearbyService;->enforceBluetoothPrivilegedPermission(Landroid/content/Context;)V

    .line 162
    iget-object p0, p0, Lcom/android/server/nearby/NearbyService;->mBluetoothFinderManager:Lcom/android/server/nearby/managers/BluetoothFinderManager;

    invoke-virtual {p0, p1}, Lcom/android/server/nearby/managers/BluetoothFinderManager;->sendEids(Ljava/util/List;)V

    return-void
.end method

.method public setPoweredOffModeEnabled(Z)V
    .registers 3

    .line 168
    iget-object v0, p0, Lcom/android/server/nearby/NearbyService;->mContext:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/android/server/nearby/NearbyService;->enforceBluetoothPrivilegedPermission(Landroid/content/Context;)V

    .line 170
    iget-object p0, p0, Lcom/android/server/nearby/NearbyService;->mBluetoothFinderManager:Lcom/android/server/nearby/managers/BluetoothFinderManager;

    invoke-virtual {p0, p1}, Lcom/android/server/nearby/managers/BluetoothFinderManager;->setPoweredOffFinderMode(Z)V

    return-void
.end method

.method public startBroadcast(Landroid/nearby/BroadcastRequestParcelable;Landroid/nearby/IBroadcastListener;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 133
    iget-object v0, p0, Lcom/android/server/nearby/NearbyService;->mContext:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/android/server/nearby/NearbyService;->enforceBluetoothPrivilegedPermission(Landroid/content/Context;)V

    .line 134
    iget-object v0, p0, Lcom/android/server/nearby/NearbyService;->mContext:Landroid/content/Context;

    .line 135
    invoke-static {v0, p3, p4}, Lcom/android/server/nearby/util/identity/CallerIdentity;->fromBinder(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/nearby/util/identity/CallerIdentity;

    move-result-object p3

    .line 134
    invoke-static {v0, p3}, Lcom/android/server/nearby/util/permissions/BroadcastPermissions;->enforceBroadcastPermission(Landroid/content/Context;Lcom/android/server/nearby/util/identity/CallerIdentity;)V

    .line 137
    iget-object p0, p0, Lcom/android/server/nearby/NearbyService;->mBroadcastProviderManager:Lcom/android/server/nearby/managers/BroadcastProviderManager;

    .line 138
    invoke-virtual {p1}, Landroid/nearby/BroadcastRequestParcelable;->getBroadcastRequest()Landroid/nearby/BroadcastRequest;

    move-result-object p1

    .line 137
    invoke-virtual {p0, p1, p2}, Lcom/android/server/nearby/managers/BroadcastProviderManager;->startBroadcast(Landroid/nearby/BroadcastRequest;Landroid/nearby/IBroadcastListener;)V

    return-void
.end method

.method public stopBroadcast(Landroid/nearby/IBroadcastListener;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 145
    iget-object v0, p0, Lcom/android/server/nearby/NearbyService;->mContext:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/android/server/nearby/NearbyService;->enforceBluetoothPrivilegedPermission(Landroid/content/Context;)V

    .line 146
    iget-object v0, p0, Lcom/android/server/nearby/NearbyService;->mContext:Landroid/content/Context;

    invoke-static {v0, p2, p3}, Lcom/android/server/nearby/util/identity/CallerIdentity;->fromBinder(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/nearby/util/identity/CallerIdentity;

    move-result-object p2

    .line 147
    iget-object p3, p0, Lcom/android/server/nearby/NearbyService;->mContext:Landroid/content/Context;

    invoke-static {p3, p2}, Lcom/android/server/nearby/util/permissions/BroadcastPermissions;->enforceBroadcastPermission(Landroid/content/Context;Lcom/android/server/nearby/util/identity/CallerIdentity;)V

    .line 149
    iget-object p0, p0, Lcom/android/server/nearby/NearbyService;->mBroadcastProviderManager:Lcom/android/server/nearby/managers/BroadcastProviderManager;

    invoke-virtual {p0, p1}, Lcom/android/server/nearby/managers/BroadcastProviderManager;->stopBroadcast(Landroid/nearby/IBroadcastListener;)V

    return-void
.end method

.method public unregisterScanListener(Landroid/nearby/IScanListener;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 122
    iget-object v0, p0, Lcom/android/server/nearby/NearbyService;->mContext:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/android/server/nearby/NearbyService;->enforceBluetoothPrivilegedPermission(Landroid/content/Context;)V

    .line 123
    iget-object v0, p0, Lcom/android/server/nearby/NearbyService;->mContext:Landroid/content/Context;

    invoke-static {v0, p2, p3}, Lcom/android/server/nearby/util/identity/CallerIdentity;->fromBinder(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/nearby/util/identity/CallerIdentity;

    move-result-object p2

    .line 124
    iget-object p3, p0, Lcom/android/server/nearby/NearbyService;->mContext:Landroid/content/Context;

    invoke-static {p3, p2}, Lcom/android/server/nearby/util/permissions/DiscoveryPermissions;->enforceDiscoveryPermission(Landroid/content/Context;Lcom/android/server/nearby/util/identity/CallerIdentity;)V

    .line 126
    iget-object p0, p0, Lcom/android/server/nearby/NearbyService;->mDiscoveryProviderManager:Lcom/android/server/nearby/managers/DiscoveryManager;

    invoke-interface {p0, p1}, Lcom/android/server/nearby/managers/DiscoveryManager;->unregisterScanListener(Landroid/nearby/IScanListener;)V

    return-void
.end method
