.class public Lcom/android/server/nearby/managers/BluetoothFinderManager;
.super Ljava/lang/Object;
.source "BluetoothFinderManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/nearby/managers/BluetoothFinderManager$BluetoothFinderDeathRecipient;
    }
.end annotation


# static fields
.field private static final HAL_INSTANCE_NAME:Ljava/lang/String;


# instance fields
.field private mBluetoothFinder:Lcom/android/server/nearby/android/hardware/bluetooth/finder/IBluetoothFinder;

.field private final mLock:Ljava/lang/Object;

.field private mServiceDeathRecipient:Landroid/os/IBinder$DeathRecipient;


# direct methods
.method public static synthetic $r8$lambda$tYnmKcsrXCYdCK4CnbBsM-R6DPc(I)[Lcom/android/server/nearby/android/hardware/bluetooth/finder/Eid;
    .registers 1

    .line 113
    new-array p0, p0, [Lcom/android/server/nearby/android/hardware/bluetooth/finder/Eid;

    return-object p0
.end method

.method public static synthetic $r8$lambda$x5Z6IkDjOAjDpFo9g4bdlPqsjV0(Landroid/nearby/PoweredOffFindingEphemeralId;)Lcom/android/server/nearby/android/hardware/bluetooth/finder/Eid;
    .registers 2

    .line 110
    new-instance v0, Lcom/android/server/nearby/android/hardware/bluetooth/finder/Eid;

    invoke-direct {v0}, Lcom/android/server/nearby/android/hardware/bluetooth/finder/Eid;-><init>()V

    .line 111
    iget-object p0, p0, Landroid/nearby/PoweredOffFindingEphemeralId;->bytes:[B

    iput-object p0, v0, Lcom/android/server/nearby/android/hardware/bluetooth/finder/Eid;->bytes:[B

    return-object v0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/nearby/managers/BluetoothFinderManager;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/nearby/managers/BluetoothFinderManager;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmBluetoothFinder(Lcom/android/server/nearby/managers/BluetoothFinderManager;Lcom/android/server/nearby/android/hardware/bluetooth/finder/IBluetoothFinder;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/nearby/managers/BluetoothFinderManager;->mBluetoothFinder:Lcom/android/server/nearby/android/hardware/bluetooth/finder/IBluetoothFinder;

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 41
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/android/server/nearby/android/hardware/bluetooth/finder/IBluetoothFinder;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/default"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/nearby/managers/BluetoothFinderManager;->HAL_INSTANCE_NAME:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/nearby/managers/BluetoothFinderManager;->mLock:Ljava/lang/Object;

    return-void
.end method

.method private checkHalAndLogFailure(Ljava/lang/String;)Z
    .registers 3

    .line 151
    iget-object v0, p0, Lcom/android/server/nearby/managers/BluetoothFinderManager;->mBluetoothFinder:Lcom/android/server/nearby/android/hardware/bluetooth/finder/IBluetoothFinder;

    if-nez v0, :cond_24

    invoke-direct {p0}, Lcom/android/server/nearby/managers/BluetoothFinderManager;->initBluetoothFinderHal()Z

    move-result p0

    if-nez p0, :cond_24

    .line 152
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Unable to call "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " because IBluetoothFinder is null."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "NearbyService"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_24
    const/4 p0, 0x1

    return p0
.end method

.method private handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V
    .registers 4

    const/4 v0, 0x0

    .line 159
    iput-object v0, p0, Lcom/android/server/nearby/managers/BluetoothFinderManager;->mBluetoothFinder:Lcom/android/server/nearby/android/hardware/bluetooth/finder/IBluetoothFinder;

    .line 160
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with remote exception: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "NearbyService"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V
    .registers 3

    .line 164
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with service-specific exception: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "NearbyService"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private initBluetoothFinderHal()Z
    .registers 8

    .line 48
    const-string v0, "initBluetoothFinderHal encountered an exception: "

    const-string v1, "Obtained IBluetoothFinder. Local ver: 1, Remote ver: "

    .line 49
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_c

    return v3

    .line 50
    :cond_c
    iget-object v2, p0, Lcom/android/server/nearby/managers/BluetoothFinderManager;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 51
    :try_start_f
    iget-object v4, p0, Lcom/android/server/nearby/managers/BluetoothFinderManager;->mBluetoothFinder:Lcom/android/server/nearby/android/hardware/bluetooth/finder/IBluetoothFinder;

    const/4 v5, 0x1

    if-eqz v4, :cond_1f

    .line 52
    const-string p0, "NearbyService"

    const-string v0, "Bluetooth Finder HAL is already initialized"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 53
    monitor-exit v2
    :try_end_1c
    .catchall {:try_start_f .. :try_end_1c} :catchall_1d

    return v5

    :catchall_1d
    move-exception p0

    goto :goto_87

    .line 56
    :cond_1f
    :try_start_1f
    invoke-virtual {p0}, Lcom/android/server/nearby/managers/BluetoothFinderManager;->getServiceMockable()Lcom/android/server/nearby/android/hardware/bluetooth/finder/IBluetoothFinder;

    move-result-object v4

    iput-object v4, p0, Lcom/android/server/nearby/managers/BluetoothFinderManager;->mBluetoothFinder:Lcom/android/server/nearby/android/hardware/bluetooth/finder/IBluetoothFinder;

    if-nez v4, :cond_34

    .line 58
    const-string v1, "NearbyService"

    const-string v4, "Unable to obtain IBluetoothFinder"

    invoke-static {v1, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_1f .. :try_end_2e} :catch_32
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_2e} :catch_30
    .catchall {:try_start_1f .. :try_end_2e} :catchall_1d

    .line 59
    :try_start_2e
    monitor-exit v2
    :try_end_2f
    .catchall {:try_start_2e .. :try_end_2f} :catchall_1d

    return v3

    :catch_30
    move-exception p0

    goto :goto_6e

    :catch_32
    move-exception v0

    goto :goto_80

    .line 61
    :cond_34
    :try_start_34
    const-string v4, "NearbyService"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/nearby/managers/BluetoothFinderManager;->mBluetoothFinder:Lcom/android/server/nearby/android/hardware/bluetooth/finder/IBluetoothFinder;

    .line 62
    invoke-interface {v1}, Lcom/android/server/nearby/android/hardware/bluetooth/finder/IBluetoothFinder;->getInterfaceVersion()I

    move-result v1

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 61
    invoke-static {v4, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 64
    invoke-virtual {p0}, Lcom/android/server/nearby/managers/BluetoothFinderManager;->getServiceBinderMockable()Landroid/os/IBinder;

    move-result-object v1

    if-nez v1, :cond_5a

    .line 66
    const-string v1, "NearbyService"

    const-string v4, "Unable to obtain the service binder for IBluetoothFinder"

    invoke-static {v1, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_58
    .catch Landroid/os/RemoteException; {:try_start_34 .. :try_end_58} :catch_32
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_58} :catch_30
    .catchall {:try_start_34 .. :try_end_58} :catchall_1d

    .line 67
    :try_start_58
    monitor-exit v2
    :try_end_59
    .catchall {:try_start_58 .. :try_end_59} :catchall_1d

    return v3

    .line 69
    :cond_5a
    :try_start_5a
    new-instance v4, Lcom/android/server/nearby/managers/BluetoothFinderManager$BluetoothFinderDeathRecipient;

    const/4 v6, 0x0

    invoke-direct {v4, p0, v6}, Lcom/android/server/nearby/managers/BluetoothFinderManager$BluetoothFinderDeathRecipient;-><init>(Lcom/android/server/nearby/managers/BluetoothFinderManager;Lcom/android/server/nearby/managers/BluetoothFinderManager-IA;)V

    iput-object v4, p0, Lcom/android/server/nearby/managers/BluetoothFinderManager;->mServiceDeathRecipient:Landroid/os/IBinder$DeathRecipient;

    .line 70
    invoke-interface {v1, v4, v3}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 72
    const-string v1, "NearbyService"

    const-string v4, "Bluetooth Finder HAL initialization was successful"

    invoke-static {v1, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6c
    .catch Landroid/os/RemoteException; {:try_start_5a .. :try_end_6c} :catch_32
    .catch Ljava/lang/Exception; {:try_start_5a .. :try_end_6c} :catch_30
    .catchall {:try_start_5a .. :try_end_6c} :catchall_1d

    .line 73
    :try_start_6c
    monitor-exit v2

    return v5

    .line 77
    :goto_6e
    const-string v1, "NearbyService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_85

    .line 75
    :goto_80
    const-string v1, "initBluetoothFinderHal"

    invoke-direct {p0, v0, v1}, Lcom/android/server/nearby/managers/BluetoothFinderManager;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 79
    :goto_85
    monitor-exit v2

    return v3

    .line 80
    :goto_87
    monitor-exit v2
    :try_end_88
    .catchall {:try_start_6c .. :try_end_88} :catchall_1d

    throw p0
.end method


# virtual methods
.method public getPoweredOffFinderMode()Z
    .registers 4

    .line 139
    const-string v0, "getPoweredOffMode"

    invoke-direct {p0, v0}, Lcom/android/server/nearby/managers/BluetoothFinderManager;->checkHalAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 141
    :cond_a
    :try_start_a
    iget-object v1, p0, Lcom/android/server/nearby/managers/BluetoothFinderManager;->mBluetoothFinder:Lcom/android/server/nearby/android/hardware/bluetooth/finder/IBluetoothFinder;

    invoke-interface {v1}, Lcom/android/server/nearby/android/hardware/bluetooth/finder/IBluetoothFinder;->getPoweredOffFinderMode()Z

    move-result p0
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_10} :catch_13
    .catch Landroid/os/ServiceSpecificException; {:try_start_a .. :try_end_10} :catch_11

    return p0

    :catch_11
    move-exception v1

    goto :goto_15

    :catch_13
    move-exception v1

    goto :goto_19

    .line 145
    :goto_15
    invoke-direct {p0, v1, v0}, Lcom/android/server/nearby/managers/BluetoothFinderManager;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_1c

    .line 143
    :goto_19
    invoke-direct {p0, v1, v0}, Lcom/android/server/nearby/managers/BluetoothFinderManager;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    :goto_1c
    return v2
.end method

.method protected getServiceBinderMockable()Landroid/os/IBinder;
    .registers 1

    .line 91
    iget-object p0, p0, Lcom/android/server/nearby/managers/BluetoothFinderManager;->mBluetoothFinder:Lcom/android/server/nearby/android/hardware/bluetooth/finder/IBluetoothFinder;

    invoke-interface {p0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object p0

    return-object p0
.end method

.method protected getServiceMockable()Lcom/android/server/nearby/android/hardware/bluetooth/finder/IBluetoothFinder;
    .registers 1

    .line 85
    sget-object p0, Lcom/android/server/nearby/managers/BluetoothFinderManager;->HAL_INSTANCE_NAME:Ljava/lang/String;

    .line 86
    invoke-static {p0}, Landroid/os/ServiceManager;->waitForDeclaredService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object p0

    .line 85
    invoke-static {p0}, Lcom/android/server/nearby/android/hardware/bluetooth/finder/IBluetoothFinder$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/server/nearby/android/hardware/bluetooth/finder/IBluetoothFinder;

    move-result-object p0

    return-object p0
.end method

.method public sendEids(Ljava/util/List;)V
    .registers 4

    .line 107
    const-string v0, "sendEids"

    invoke-direct {p0, v0}, Lcom/android/server/nearby/managers/BluetoothFinderManager;->checkHalAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_9

    goto :goto_32

    .line 108
    :cond_9
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v1, Lcom/android/server/nearby/managers/BluetoothFinderManager$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/android/server/nearby/managers/BluetoothFinderManager$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p1, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v1, Lcom/android/server/nearby/managers/BluetoothFinderManager$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/android/server/nearby/managers/BluetoothFinderManager$$ExternalSyntheticLambda1;-><init>()V

    .line 113
    invoke-interface {p1, v1}, Ljava/util/stream/Stream;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/android/server/nearby/android/hardware/bluetooth/finder/Eid;

    .line 115
    :try_start_21
    iget-object v1, p0, Lcom/android/server/nearby/managers/BluetoothFinderManager;->mBluetoothFinder:Lcom/android/server/nearby/android/hardware/bluetooth/finder/IBluetoothFinder;

    invoke-interface {v1, p1}, Lcom/android/server/nearby/android/hardware/bluetooth/finder/IBluetoothFinder;->sendEids([Lcom/android/server/nearby/android/hardware/bluetooth/finder/Eid;)V
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_21 .. :try_end_26} :catch_29
    .catch Landroid/os/ServiceSpecificException; {:try_start_21 .. :try_end_26} :catch_27

    return-void

    :catch_27
    move-exception p1

    goto :goto_2b

    :catch_29
    move-exception p1

    goto :goto_2f

    .line 119
    :goto_2b
    invoke-direct {p0, p1, v0}, Lcom/android/server/nearby/managers/BluetoothFinderManager;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_32

    .line 117
    :goto_2f
    invoke-direct {p0, p1, v0}, Lcom/android/server/nearby/managers/BluetoothFinderManager;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    :goto_32
    return-void
.end method

.method public setPoweredOffFinderMode(Z)V
    .registers 4

    .line 126
    const-string v0, "setPoweredOffMode"

    invoke-direct {p0, v0}, Lcom/android/server/nearby/managers/BluetoothFinderManager;->checkHalAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_9

    goto :goto_1a

    .line 128
    :cond_9
    :try_start_9
    iget-object v1, p0, Lcom/android/server/nearby/managers/BluetoothFinderManager;->mBluetoothFinder:Lcom/android/server/nearby/android/hardware/bluetooth/finder/IBluetoothFinder;

    invoke-interface {v1, p1}, Lcom/android/server/nearby/android/hardware/bluetooth/finder/IBluetoothFinder;->setPoweredOffFinderMode(Z)V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_e} :catch_11
    .catch Landroid/os/ServiceSpecificException; {:try_start_9 .. :try_end_e} :catch_f

    return-void

    :catch_f
    move-exception p1

    goto :goto_13

    :catch_11
    move-exception p1

    goto :goto_17

    .line 132
    :goto_13
    invoke-direct {p0, p1, v0}, Lcom/android/server/nearby/managers/BluetoothFinderManager;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_1a

    .line 130
    :goto_17
    invoke-direct {p0, p1, v0}, Lcom/android/server/nearby/managers/BluetoothFinderManager;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    :goto_1a
    return-void
.end method
