.class public Lcom/android/server/wifi/hal/WifiHalAidlImpl;
.super Ljava/lang/Object;
.source "WifiHalAidlImpl.java"

# interfaces
.implements Lcom/android/server/wifi/hal/IWifiHal;


# static fields
.field private static final HAL_INSTANCE_NAME:Ljava/lang/String;

.field private static sServiceVersion:I


# instance fields
.field private mContext:Landroid/content/Context;

.field private mFrameworkCallback:Lcom/android/server/wifi/hal/WifiHal$Callback;

.field private mFrameworkDeathRecipient:Lcom/android/server/wifi/hal/WifiHal$DeathRecipient;

.field private mHalCallback:Lcom/android/wifi/x/android/hardware/wifi/IWifiEventCallback;

.field private final mLock:Ljava/lang/Object;

.field private mServiceDeathRecipient:Landroid/os/IBinder$DeathRecipient;

.field private mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

.field private mWifi:Lcom/android/wifi/x/android/hardware/wifi/IWifi;


# direct methods
.method static bridge synthetic -$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiHalAidlImpl;)Lcom/android/server/wifi/hal/WifiHal$Callback;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mFrameworkCallback:Lcom/android/server/wifi/hal/WifiHal$Callback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFrameworkDeathRecipient(Lcom/android/server/wifi/hal/WifiHalAidlImpl;)Lcom/android/server/wifi/hal/WifiHal$DeathRecipient;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mFrameworkDeathRecipient:Lcom/android/server/wifi/hal/WifiHal$DeathRecipient;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/wifi/hal/WifiHalAidlImpl;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmWifi(Lcom/android/server/wifi/hal/WifiHalAidlImpl;Lcom/android/wifi/x/android/hardware/wifi/IWifi;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mWifi:Lcom/android/wifi/x/android/hardware/wifi/IWifi;

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 44
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/android/wifi/x/android/hardware/wifi/IWifi;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/default"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->HAL_INSTANCE_NAME:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)V
    .registers 5

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mLock:Ljava/lang/Object;

    .line 58
    const-string v0, "WifiHalAidlImpl"

    const-string v1, "Creating the Wifi HAL using the AIDL implementation"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mContext:Landroid/content/Context;

    .line 60
    iput-object p2, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    .line 61
    new-instance p1, Lcom/android/server/wifi/hal/WifiHalAidlImpl$WifiDeathRecipient;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/android/server/wifi/hal/WifiHalAidlImpl$WifiDeathRecipient;-><init>(Lcom/android/server/wifi/hal/WifiHalAidlImpl;Lcom/android/server/wifi/hal/WifiHalAidlImpl-IA;)V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mServiceDeathRecipient:Landroid/os/IBinder$DeathRecipient;

    .line 62
    new-instance p1, Lcom/android/server/wifi/hal/WifiHalAidlImpl$WifiEventCallback;

    invoke-direct {p1, p0, p2}, Lcom/android/server/wifi/hal/WifiHalAidlImpl$WifiEventCallback;-><init>(Lcom/android/server/wifi/hal/WifiHalAidlImpl;Lcom/android/server/wifi/hal/WifiHalAidlImpl-IA;)V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mHalCallback:Lcom/android/wifi/x/android/hardware/wifi/IWifiEventCallback;

    return-void
.end method

.method private checkWifiAndLogFailure(Ljava/lang/String;)Z
    .registers 3

    .line 398
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mWifi:Lcom/android/wifi/x/android/hardware/wifi/IWifi;

    if-nez p0, :cond_1e

    .line 399
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Unable to call "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " because IWifi is null."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiHalAidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    :cond_1e
    const/4 p0, 0x1

    return p0
.end method

.method protected static halToFrameworkWifiStatusCode(I)I
    .registers 4

    const/16 v0, 0x9

    packed-switch p0, :pswitch_data_2c

    .line 363
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid WifiStatusCode received: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "WifiHalAidlImpl"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :pswitch_18
    return v0

    :pswitch_19
    const/16 p0, 0x8

    return p0

    :pswitch_1c
    const/4 p0, 0x7

    return p0

    :pswitch_1e
    const/4 p0, 0x6

    return p0

    :pswitch_20
    const/4 p0, 0x5

    return p0

    :pswitch_22
    const/4 p0, 0x4

    return p0

    :pswitch_24
    const/4 p0, 0x3

    return p0

    :pswitch_26
    const/4 p0, 0x2

    return p0

    :pswitch_28
    const/4 p0, 0x1

    return p0

    :pswitch_2a
    const/4 p0, 0x0

    return p0

    :pswitch_data_2c
    .packed-switch 0x0
        :pswitch_2a
        :pswitch_28
        :pswitch_26
        :pswitch_24
        :pswitch_22
        :pswitch_20
        :pswitch_1e
        :pswitch_1c
        :pswitch_19
        :pswitch_18
    .end packed-switch
.end method

.method private handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V
    .registers 4

    const/4 v0, 0x0

    .line 406
    iput-object v0, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mWifi:Lcom/android/wifi/x/android/hardware/wifi/IWifi;

    .line 407
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with remote exception: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiHalAidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V
    .registers 3

    .line 411
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with service-specific exception: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiHalAidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected static isServiceVersionAtLeast(I)Z
    .registers 2

    .line 394
    sget v0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->sServiceVersion:I

    if-gt p0, v0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method private registerHalCallback()Z
    .registers 5

    .line 131
    const-string v0, "registerHalCallback"

    const/4 v1, 0x0

    .line 133
    :try_start_3
    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->checkWifiAndLogFailure(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_a

    return v1

    .line 134
    :cond_a
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mWifi:Lcom/android/wifi/x/android/hardware/wifi/IWifi;

    iget-object v3, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mHalCallback:Lcom/android/wifi/x/android/hardware/wifi/IWifiEventCallback;

    invoke-interface {v2, v3}, Lcom/android/wifi/x/android/hardware/wifi/IWifi;->registerEventCallback(Lcom/android/wifi/x/android/hardware/wifi/IWifiEventCallback;)V
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_11} :catch_15
    .catch Landroid/os/ServiceSpecificException; {:try_start_3 .. :try_end_11} :catch_13

    const/4 p0, 0x1

    return p0

    :catch_13
    move-exception v2

    goto :goto_17

    :catch_15
    move-exception v2

    goto :goto_1b

    .line 139
    :goto_17
    invoke-direct {p0, v2, v0}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_1e

    .line 137
    :goto_1b
    invoke-direct {p0, v2, v0}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    :goto_1e
    return v1
.end method

.method protected static serviceDeclared()Z
    .registers 1

    .line 167
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_d

    sget-object v0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->HAL_INSTANCE_NAME:Ljava/lang/String;

    invoke-static {v0}, Landroid/os/ServiceManager;->isDeclared(Ljava/lang/String;)Z

    move-result v0

    return v0

    :cond_d
    const/4 v0, 0x0

    return v0
.end method

.method private stopInternal()Z
    .registers 3

    .line 223
    const-string v0, "stopInternal"

    .line 225
    :try_start_2
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mWifi:Lcom/android/wifi/x/android/hardware/wifi/IWifi;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/IWifi;->stop()V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_7} :catch_b
    .catch Landroid/os/ServiceSpecificException; {:try_start_2 .. :try_end_7} :catch_9

    const/4 p0, 0x1

    return p0

    :catch_9
    move-exception v1

    goto :goto_d

    :catch_b
    move-exception v1

    goto :goto_11

    .line 230
    :goto_d
    invoke-direct {p0, v1, v0}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_14

    .line 228
    :goto_11
    invoke-direct {p0, v1, v0}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    :goto_14
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public getChip(I)Lcom/android/server/wifi/hal/WifiChip;
    .registers 7

    .line 72
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 74
    :try_start_4
    const-string v2, "getChip"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->checkWifiAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_23
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_21
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return-object v1

    :catchall_e
    move-exception p0

    goto :goto_32

    .line 75
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mWifi:Lcom/android/wifi/x/android/hardware/wifi/IWifi;

    invoke-interface {v2, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifi;->getChip(I)Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;

    move-result-object p1

    .line 76
    new-instance v2, Lcom/android/server/wifi/hal/WifiChip;

    iget-object v3, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    invoke-direct {v2, p1, v3, v4}, Lcom/android/server/wifi/hal/WifiChip;-><init>(Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)V
    :try_end_1f
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1f} :catch_23
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_1f} :catch_21
    .catchall {:try_start_10 .. :try_end_1f} :catchall_e

    :try_start_1f
    monitor-exit v0

    return-object v2

    :catch_21
    move-exception p1

    goto :goto_25

    :catch_23
    move-exception p1

    goto :goto_2b

    .line 80
    :goto_25
    const-string v2, "getChip"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_30

    .line 78
    :goto_2b
    const-string v2, "getChip"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 82
    :goto_30
    monitor-exit v0

    return-object v1

    .line 83
    :goto_32
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_1f .. :try_end_33} :catchall_e

    throw p0
.end method

.method public getChipIds()Ljava/util/List;
    .registers 8

    .line 93
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 95
    :try_start_4
    const-string v2, "getChipIds"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->checkWifiAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_2d
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_2b
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return-object v1

    :catchall_e
    move-exception p0

    goto :goto_3e

    .line 96
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mWifi:Lcom/android/wifi/x/android/hardware/wifi/IWifi;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/IWifi;->getChipIds()[I

    move-result-object v2

    .line 97
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 98
    array-length v4, v2

    const/4 v5, 0x0

    :goto_1d
    if-ge v5, v4, :cond_2f

    aget v6, v2, v5

    .line 99
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_28} :catch_2d
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_28} :catch_2b
    .catchall {:try_start_10 .. :try_end_28} :catchall_e

    add-int/lit8 v5, v5, 0x1

    goto :goto_1d

    :catch_2b
    move-exception v2

    goto :goto_31

    :catch_2d
    move-exception v2

    goto :goto_37

    .line 101
    :cond_2f
    :try_start_2f
    monitor-exit v0

    return-object v3

    .line 105
    :goto_31
    const-string v3, "getChipIds"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_3c

    .line 103
    :goto_37
    const-string v3, "getChipIds"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 107
    :goto_3c
    monitor-exit v0

    return-object v1

    .line 108
    :goto_3e
    monitor-exit v0
    :try_end_3f
    .catchall {:try_start_2f .. :try_end_3f} :catchall_e

    throw p0
.end method

.method protected getServiceBinderMockable()Landroid/os/IBinder;
    .registers 1

    .line 385
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mWifi:Lcom/android/wifi/x/android/hardware/wifi/IWifi;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return-object p0

    .line 386
    :cond_6
    invoke-interface {p0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object p0

    return-object p0
.end method

.method protected getWifiServiceMockable()Lcom/android/wifi/x/android/hardware/wifi/IWifi;
    .registers 4

    const/4 p0, 0x0

    .line 371
    :try_start_1
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 372
    sget-object v0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->HAL_INSTANCE_NAME:Ljava/lang/String;

    .line 373
    invoke-static {v0}, Landroid/os/ServiceManager;->waitForDeclaredService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 372
    invoke-static {v0}, Lcom/android/wifi/x/android/hardware/wifi/IWifi$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/wifi/x/android/hardware/wifi/IWifi;

    move-result-object p0
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_11} :catch_12

    return-object p0

    :catch_12
    move-exception v0

    goto :goto_15

    :cond_14
    return-object p0

    .line 378
    :goto_15
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unable to get IWifi service, "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiHalAidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0
.end method

.method public initialize(Lcom/android/server/wifi/hal/WifiHal$DeathRecipient;)V
    .registers 6

    .line 240
    const-string v0, "Remote Version: "

    .line 241
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 242
    :try_start_5
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mWifi:Lcom/android/wifi/x/android/hardware/wifi/IWifi;

    if-eqz v2, :cond_14

    .line 243
    const-string p0, "WifiHalAidlImpl"

    const-string p1, "Service is already initialized"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    monitor-exit v1

    return-void

    :catchall_12
    move-exception p0

    goto :goto_75

    .line 247
    :cond_14
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->getWifiServiceMockable()Lcom/android/wifi/x/android/hardware/wifi/IWifi;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mWifi:Lcom/android/wifi/x/android/hardware/wifi/IWifi;

    if-nez v2, :cond_25

    .line 249
    const-string p0, "WifiHalAidlImpl"

    const-string p1, "Unable to obtain the IWifi binder"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 250
    monitor-exit v1

    return-void

    .line 252
    :cond_25
    const-string v2, "WifiHalAidlImpl"

    const-string v3, "Obtained the IWifi binder. Local Version: 3"

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2c
    .catchall {:try_start_5 .. :try_end_2c} :catchall_12

    .line 256
    :try_start_2c
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mWifi:Lcom/android/wifi/x/android/hardware/wifi/IWifi;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/IWifi;->getInterfaceVersion()I

    move-result v2

    sput v2, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->sServiceVersion:I

    .line 257
    const-string v2, "WifiHalAidlImpl"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->sServiceVersion:I

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 258
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->getServiceBinderMockable()Landroid/os/IBinder;

    move-result-object v0

    if-nez v0, :cond_58

    .line 260
    const-string p1, "WifiHalAidlImpl"

    const-string v0, "Unable to obtain the service binder"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_54
    .catch Landroid/os/RemoteException; {:try_start_2c .. :try_end_54} :catch_56
    .catchall {:try_start_2c .. :try_end_54} :catchall_12

    .line 261
    :try_start_54
    monitor-exit v1
    :try_end_55
    .catchall {:try_start_54 .. :try_end_55} :catchall_12

    return-void

    :catch_56
    move-exception p1

    goto :goto_6e

    .line 263
    :cond_58
    :try_start_58
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mServiceDeathRecipient:Landroid/os/IBinder$DeathRecipient;

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V

    .line 264
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mFrameworkDeathRecipient:Lcom/android/server/wifi/hal/WifiHal$DeathRecipient;

    .line 267
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->stopInternal()Z

    .line 268
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->registerHalCallback()Z

    .line 269
    const-string p1, "WifiHalAidlImpl"

    const-string v0, "Initialization is complete"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6d
    .catch Landroid/os/RemoteException; {:try_start_58 .. :try_end_6d} :catch_56
    .catchall {:try_start_58 .. :try_end_6d} :catchall_12

    goto :goto_73

    .line 271
    :goto_6e
    :try_start_6e
    const-string v0, "initialize"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 273
    :goto_73
    monitor-exit v1

    return-void

    :goto_75
    monitor-exit v1
    :try_end_76
    .catchall {:try_start_6e .. :try_end_76} :catchall_12

    throw p0
.end method

.method public invalidate()V
    .registers 3

    .line 280
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 281
    :try_start_4
    iput-object v1, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mWifi:Lcom/android/wifi/x/android/hardware/wifi/IWifi;

    .line 282
    monitor-exit v0

    return-void

    :catchall_8
    move-exception p0

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_8

    throw p0
.end method

.method public isInitializationComplete()Z
    .registers 2

    .line 149
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 150
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mWifi:Lcom/android/wifi/x/android/hardware/wifi/IWifi;

    if-eqz p0, :cond_9

    const/4 p0, 0x1

    goto :goto_a

    :cond_9
    const/4 p0, 0x0

    :goto_a
    monitor-exit v0

    return p0

    :catchall_c
    move-exception p0

    .line 151
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw p0
.end method

.method public isStarted()Z
    .registers 5

    .line 197
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 199
    :try_start_4
    const-string v2, "isStarted"

    invoke-direct {p0, v2}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->checkWifiAndLogFailure(Ljava/lang/String;)Z

    move-result v2
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_a} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_4 .. :try_end_a} :catch_18
    .catchall {:try_start_4 .. :try_end_a} :catchall_e

    if-nez v2, :cond_10

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_29

    .line 200
    :cond_10
    :try_start_10
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mWifi:Lcom/android/wifi/x/android/hardware/wifi/IWifi;

    invoke-interface {v2}, Lcom/android/wifi/x/android/hardware/wifi/IWifi;->isStarted()Z

    move-result p0
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_16} :catch_1a
    .catch Landroid/os/ServiceSpecificException; {:try_start_10 .. :try_end_16} :catch_18
    .catchall {:try_start_10 .. :try_end_16} :catchall_e

    :try_start_16
    monitor-exit v0

    return p0

    :catch_18
    move-exception v2

    goto :goto_1c

    :catch_1a
    move-exception v2

    goto :goto_22

    .line 204
    :goto_1c
    const-string v3, "isStarted"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    goto :goto_27

    .line 202
    :goto_22
    const-string v3, "isStarted"

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 206
    :goto_27
    monitor-exit v0

    return v1

    .line 207
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_16 .. :try_end_2a} :catchall_e

    throw p0
.end method

.method public isSupported()Z
    .registers 1

    .line 159
    invoke-static {}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->serviceDeclared()Z

    move-result p0

    return p0
.end method

.method public registerEventCallback(Lcom/android/server/wifi/hal/WifiHal$Callback;)Z
    .registers 5

    .line 116
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 117
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mFrameworkCallback:Lcom/android/server/wifi/hal/WifiHal$Callback;

    const/4 v2, 0x0

    if-eqz v1, :cond_13

    .line 118
    const-string p0, "WifiHalAidlImpl"

    const-string p1, "Framework callback is already registered"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    monitor-exit v0

    return v2

    :catchall_11
    move-exception p0

    goto :goto_2b

    :cond_13
    if-nez p1, :cond_1e

    .line 121
    const-string p0, "WifiHalAidlImpl"

    const-string p1, "Cannot register a null callback"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 122
    monitor-exit v0

    return v2

    .line 124
    :cond_1e
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->registerHalCallback()Z

    move-result v1

    if-nez v1, :cond_26

    monitor-exit v0

    return v2

    .line 125
    :cond_26
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mFrameworkCallback:Lcom/android/server/wifi/hal/WifiHal$Callback;

    const/4 p0, 0x1

    .line 126
    monitor-exit v0

    return p0

    .line 127
    :goto_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_3 .. :try_end_2c} :catchall_11

    throw p0
.end method

.method public start()I
    .registers 4

    .line 176
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 178
    :try_start_3
    const-string v1, "start"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->checkWifiAndLogFailure(Ljava/lang/String;)Z

    move-result v1
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_9} :catch_1b
    .catch Landroid/os/ServiceSpecificException; {:try_start_3 .. :try_end_9} :catch_19
    .catchall {:try_start_3 .. :try_end_9} :catchall_f

    if-nez v1, :cond_11

    const/16 p0, 0x9

    :try_start_d
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_d .. :try_end_e} :catchall_f

    return p0

    :catchall_f
    move-exception p0

    goto :goto_33

    .line 179
    :cond_11
    :try_start_11
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mWifi:Lcom/android/wifi/x/android/hardware/wifi/IWifi;

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/IWifi;->start()V
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_11 .. :try_end_16} :catch_1b
    .catch Landroid/os/ServiceSpecificException; {:try_start_11 .. :try_end_16} :catch_19
    .catchall {:try_start_11 .. :try_end_16} :catchall_f

    const/4 p0, 0x0

    .line 180
    :try_start_17
    monitor-exit v0

    return p0

    :catch_19
    move-exception v1

    goto :goto_1d

    :catch_1b
    move-exception v1

    goto :goto_2a

    .line 185
    :goto_1d
    const-string v2, "start"

    invoke-direct {p0, v1, v2}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->handleServiceSpecificException(Landroid/os/ServiceSpecificException;Ljava/lang/String;)V

    .line 186
    iget p0, v1, Landroid/os/ServiceSpecificException;->errorCode:I

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->halToFrameworkWifiStatusCode(I)I

    move-result p0

    monitor-exit v0

    return p0

    .line 182
    :goto_2a
    const-string v2, "start"

    invoke-direct {p0, v1, v2}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 183
    monitor-exit v0

    const/16 p0, 0xa

    return p0

    .line 188
    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_17 .. :try_end_34} :catchall_f

    throw p0
.end method

.method public stop()Z
    .registers 3

    .line 215
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 216
    :try_start_3
    const-string v1, "stop"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->checkWifiAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_10

    const/4 p0, 0x0

    monitor-exit v0

    return p0

    :catchall_e
    move-exception p0

    goto :goto_16

    .line 217
    :cond_10
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiHalAidlImpl;->stopInternal()Z

    move-result p0

    .line 218
    monitor-exit v0

    return p0

    .line 219
    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_e

    throw p0
.end method
