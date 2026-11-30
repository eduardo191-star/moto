.class public Lcom/android/server/wifi/hal/WifiHalHidlImpl;
.super Ljava/lang/Object;
.source "WifiHalHidlImpl.java"

# interfaces
.implements Lcom/android/server/wifi/hal/IWifiHal;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mFrameworkCallback:Lcom/android/server/wifi/hal/WifiHal$Callback;

.field private mFrameworkDeathRecipient:Lcom/android/server/wifi/hal/WifiHal$DeathRecipient;

.field private mHalCallback10:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiEventCallback;

.field private mHalCallback15:Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiEventCallback;

.field private mIsVendorHalSupported:Z

.field private final mLock:Ljava/lang/Object;

.field private mServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_2/IServiceManager;

.field private mServiceManagerDeathRecipient:Lcom/android/server/wifi/hal/WifiHalHidlImpl$ServiceManagerDeathRecipient;

.field private final mServiceNotificationCallback:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceNotification;

.field private mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

.field private mWifi:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifi;

.field private mWifiDeathRecipient:Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiDeathRecipient;


# direct methods
.method public static synthetic $r8$lambda$COQ59A0K7w0l4vx_B_76qImL1N8(Lcom/android/server/wifi/hal/WifiHalHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->lambda$getChipIdsInternal$7(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V

    return-void
.end method

.method public static synthetic $r8$lambda$HvU4iVNvSS8yUmQS1UotFcZ-SbQ(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)Ljava/util/List;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->lambda$getChipIds$1()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$JxiscI3n8H4dGgq9RgECQ1CVFk4(Lcom/android/server/wifi/hal/WifiHalHidlImpl;Lcom/android/server/wifi/hal/WifiHal$Callback;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->lambda$registerEventCallback$2(Lcom/android/server/wifi/hal/WifiHal$Callback;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$V_mM4GAfgQW1b2cgY5jIp0gce9E(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->lambda$isStarted$4()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$_9ze5kccmM3Tf8DSNGp0Qbilr-Y(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->lambda$stop$5()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$_PswKpo50u_BmYkRLrvroEi2Crk(Lcom/android/server/wifi/hal/WifiHalHidlImpl;I)Lcom/android/server/wifi/hal/WifiChip;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->lambda$getChip$0(I)Lcom/android/server/wifi/hal/WifiChip;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$opT201kJVB6g_oT2A4_KDGaHPj0(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)Ljava/lang/Integer;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->lambda$start$3()Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$xFZIrdV3eW5kPysFH2kOYl5TJzE(Lcom/android/server/wifi/hal/WifiHalHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->lambda$getChipInternal$6(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)Lcom/android/server/wifi/hal/WifiHal$Callback;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mFrameworkCallback:Lcom/android/server/wifi/hal/WifiHal$Callback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFrameworkDeathRecipient(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)Lcom/android/server/wifi/hal/WifiHal$DeathRecipient;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mFrameworkDeathRecipient:Lcom/android/server/wifi/hal/WifiHal$DeathRecipient;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHalCallback10(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiEventCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mHalCallback10:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiEventCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmServiceManager(Lcom/android/server/wifi/hal/WifiHalHidlImpl;Lcom/android/wifi/x/android/hidl/manager/V1_2/IServiceManager;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_2/IServiceManager;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmWifi(Lcom/android/server/wifi/hal/WifiHalHidlImpl;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifi;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mWifi:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifi;

    return-void
.end method

.method static bridge synthetic -$$Nest$minitWifiIfNecessaryLocked(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->initWifiIfNecessaryLocked()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)V
    .registers 5

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mLock:Ljava/lang/Object;

    .line 357
    new-instance v0, Lcom/android/server/wifi/hal/WifiHalHidlImpl$1;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl$1;-><init>(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)V

    iput-object v0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mServiceNotificationCallback:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceNotification;

    .line 58
    const-string v0, "WifiHalHidlImpl"

    const-string v1, "Creating the Wifi HAL using the HIDL implementation"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mContext:Landroid/content/Context;

    .line 60
    iput-object p2, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    .line 61
    new-instance p1, Lcom/android/server/wifi/hal/WifiHalHidlImpl$ServiceManagerDeathRecipient;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/android/server/wifi/hal/WifiHalHidlImpl$ServiceManagerDeathRecipient;-><init>(Lcom/android/server/wifi/hal/WifiHalHidlImpl;Lcom/android/server/wifi/hal/WifiHalHidlImpl-IA;)V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mServiceManagerDeathRecipient:Lcom/android/server/wifi/hal/WifiHalHidlImpl$ServiceManagerDeathRecipient;

    .line 62
    new-instance p1, Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiDeathRecipient;

    invoke-direct {p1, p0, p2}, Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiDeathRecipient;-><init>(Lcom/android/server/wifi/hal/WifiHalHidlImpl;Lcom/android/server/wifi/hal/WifiHalHidlImpl-IA;)V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mWifiDeathRecipient:Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiDeathRecipient;

    .line 63
    new-instance p1, Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiEventCallback;

    invoke-direct {p1, p0, p2}, Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiEventCallback;-><init>(Lcom/android/server/wifi/hal/WifiHalHidlImpl;Lcom/android/server/wifi/hal/WifiHalHidlImpl-IA;)V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mHalCallback10:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiEventCallback;

    .line 64
    new-instance p1, Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiEventCallbackV15;

    invoke-direct {p1, p0, p2}, Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiEventCallbackV15;-><init>(Lcom/android/server/wifi/hal/WifiHalHidlImpl;Lcom/android/server/wifi/hal/WifiHalHidlImpl-IA;)V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mHalCallback15:Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiEventCallback;

    return-void
.end method

.method private checkHalVersionByInterfaceName(Ljava/lang/String;)Z
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 510
    :cond_4
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_2/IServiceManager;

    const-string v2, "WifiHalHidlImpl"

    if-nez v1, :cond_10

    .line 511
    const-string p0, "checkHalVersionByInterfaceName called but mServiceManager is null!?"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 515
    :cond_10
    :try_start_10
    const-string v3, "default"

    invoke-interface {v1, p1, v3}, Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;->getTransport(Ljava/lang/String;Ljava/lang/String;)B

    move-result p0
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_16} :catch_1b

    if-eqz p0, :cond_1a

    const/4 p0, 0x1

    return p0

    :cond_1a
    return v0

    :catch_1b
    move-exception p1

    .line 518
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Exception while operating on IServiceManager: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 519
    const-string v1, "getTransport"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v0
.end method

.method private getChipIdsInternal(Ljava/lang/String;)Ljava/util/List;
    .registers 5

    .line 204
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 206
    :try_start_5
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mWifi:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifi;

    new-instance v2, Lcom/android/server/wifi/hal/WifiHalHidlImpl$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/wifi/hal/WifiHalHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifi;->getChipIds(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifi$getChipIdsCallback;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_f} :catch_10

    goto :goto_14

    :catch_10
    move-exception v1

    .line 212
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 214
    :goto_14
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method private getChipInternal(Ljava/lang/String;I)Lcom/android/server/wifi/hal/WifiChip;
    .registers 6

    .line 190
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 192
    :try_start_5
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mWifi:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifi;

    new-instance v2, Lcom/android/server/wifi/hal/WifiHalHidlImpl$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/wifi/hal/WifiHalHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, p2, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifi;->getChip(ILcom/android/wifi/x/android/hardware/wifi/V1_0/IWifi$getChipCallback;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_f} :catch_10

    goto :goto_14

    :catch_10
    move-exception p2

    .line 198
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 200
    :goto_14
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/wifi/hal/WifiChip;

    return-object p0
.end method

.method private static getServiceManager()Lcom/android/wifi/x/android/hidl/manager/V1_2/IServiceManager;
    .registers 3

    .line 558
    :try_start_0
    invoke-static {}, Lcom/android/wifi/x/android/hidl/manager/V1_2/IServiceManager;->getService()Lcom/android/wifi/x/android/hidl/manager/V1_2/IServiceManager;

    move-result-object v0
    :try_end_4
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_4} :catch_5

    return-object v0

    :catch_5
    move-exception v0

    .line 560
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Exception getting IServiceManager: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiHalHidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return-object v0
.end method

.method private getVersion()Ljava/lang/String;
    .registers 2

    .line 478
    const-string v0, "android.hardware.wifi@1.6::IWifi"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->checkHalVersionByInterfaceName(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 480
    const-string p0, "1.6"

    return-object p0

    .line 481
    :cond_b
    const-string v0, "android.hardware.wifi@1.5::IWifi"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->checkHalVersionByInterfaceName(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 483
    const-string p0, "1.5"

    return-object p0

    .line 484
    :cond_16
    const-string v0, "android.hardware.wifi@1.4::IWifi"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->checkHalVersionByInterfaceName(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 486
    const-string p0, "1.4"

    return-object p0

    .line 487
    :cond_21
    const-string v0, "android.hardware.wifi@1.3::IWifi"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->checkHalVersionByInterfaceName(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 489
    const-string p0, "1.3"

    return-object p0

    .line 490
    :cond_2c
    const-string v0, "android.hardware.wifi@1.2::IWifi"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->checkHalVersionByInterfaceName(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_37

    .line 492
    const-string p0, "1.2"

    return-object p0

    .line 493
    :cond_37
    const-string v0, "android.hardware.wifi@1.1::IWifi"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->checkHalVersionByInterfaceName(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_42

    .line 495
    const-string p0, "1.1"

    return-object p0

    .line 498
    :cond_42
    const-string p0, "1.0"

    return-object p0
.end method

.method protected static halToFrameworkWifiStatusCode(I)I
    .registers 4

    const/16 v0, 0x9

    packed-switch p0, :pswitch_data_2c

    .line 547
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid WifiStatusCode received: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "WifiHalHidlImpl"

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

    .line 587
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with remote exception: "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "WifiHalHidlImpl"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    .line 588
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mWifi:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifi;

    return-void
.end method

.method private initServiceManagerIfNecessaryLocked()V
    .registers 7

    .line 373
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_2/IServiceManager;

    const-string v1, "WifiHalHidlImpl"

    if-eqz v0, :cond_c

    .line 374
    const-string p0, "mServiceManager already exists"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 377
    :cond_c
    const-string v0, "initServiceManagerIfNecessaryLocked"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 381
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->getServiceManagerMockable()Lcom/android/wifi/x/android/hidl/manager/V1_2/IServiceManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_2/IServiceManager;

    if-nez v0, :cond_1f

    .line 383
    const-string p0, "Failed to get IServiceManager instance"

    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1f
    const/4 v2, 0x0

    .line 388
    :try_start_20
    iget-object v3, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mServiceManagerDeathRecipient:Lcom/android/server/wifi/hal/WifiHalHidlImpl$ServiceManagerDeathRecipient;

    const-wide/16 v4, 0x0

    invoke-interface {v0, v3, v4, v5}, Lcom/android/wifi/x/android/hidl/manager/V1_2/IServiceManager;->linkToDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z

    move-result v0

    if-nez v0, :cond_34

    .line 389
    const-string v0, "Error on linkToDeath on IServiceManager"

    invoke-static {v1, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 390
    iput-object v2, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_2/IServiceManager;

    return-void

    :catch_32
    move-exception v0

    goto :goto_50

    .line 393
    :cond_34
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_2/IServiceManager;

    const-string v3, "android.hardware.wifi@1.0::IWifi"

    const-string v4, ""

    iget-object v5, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mServiceNotificationCallback:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceNotification;

    invoke-interface {v0, v3, v4, v5}, Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;->registerForNotifications(Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceNotification;)Z

    move-result v0

    if-nez v0, :cond_49

    .line 395
    const-string v0, "Failed to register a listener for IWifi service"

    invoke-static {v1, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 396
    iput-object v2, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_2/IServiceManager;
    :try_end_49
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_49} :catch_32

    .line 403
    :cond_49
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->isSupportedInternal()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mIsVendorHalSupported:Z

    return-void

    .line 399
    :goto_50
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Exception while operating on IServiceManager: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 400
    iput-object v2, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_2/IServiceManager;

    return-void
.end method

.method private initWifiIfNecessaryLocked()V
    .registers 7

    .line 407
    const-string v0, "mWifi was retrieved. HAL is running version "

    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mWifi:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifi;

    const-string v2, "WifiHalHidlImpl"

    if-eqz v1, :cond_e

    .line 408
    const-string p0, "mWifi already exists"

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 411
    :cond_e
    const-string v1, "initWifiIfNecessaryLocked"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 414
    :try_start_13
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->getWifiServiceMockable()Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifi;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mWifi:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifi;

    if-nez v1, :cond_23

    .line 416
    const-string p0, "IWifi not (yet) available - but have a listener for it ..."

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :catch_21
    move-exception p0

    goto :goto_4f

    .line 420
    :cond_23
    iget-object v3, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mWifiDeathRecipient:Lcom/android/server/wifi/hal/WifiHalHidlImpl$WifiDeathRecipient;

    const-wide/16 v4, 0x0

    invoke-interface {v1, v3, v4, v5}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifi;->linkToDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z

    move-result v1

    if-nez v1, :cond_33

    .line 421
    const-string p0, "Error on linkToDeath on IWifi - will retry later"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 426
    :cond_33
    const-string v1, "stop"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->stopInternal(Ljava/lang/String;)Z

    .line 427
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->registerHalCallback()Z

    .line 428
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->getVersion()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4e
    .catch Landroid/os/RemoteException; {:try_start_13 .. :try_end_4e} :catch_21

    return-void

    .line 430
    :goto_4f
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Exception while operating on IWifi: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z
    .registers 3

    .line 581
    iget p0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->code:I

    if-nez p0, :cond_6

    const/4 p0, 0x1

    return p0

    .line 582
    :cond_6
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with status: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiHalHidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method private isStartedInternal(Ljava/lang/String;)Z
    .registers 3

    .line 266
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mWifi:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifi;

    invoke-interface {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifi;->isStarted()Z

    move-result p0
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return p0

    :catch_7
    move-exception v0

    .line 268
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private isSupportedInternal()Z
    .registers 5

    .line 440
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_2/IServiceManager;

    const/4 v0, 0x0

    const-string v1, "WifiHalHidlImpl"

    if-nez p0, :cond_d

    .line 441
    const-string p0, "isSupported: called but mServiceManager is null!?"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 445
    :cond_d
    :try_start_d
    const-string v2, "android.hardware.wifi@1.0::IWifi"

    .line 446
    invoke-interface {p0, v2}, Lcom/android/wifi/x/android/hidl/manager/V1_2/IServiceManager;->listManifestByInterface(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p0

    .line 447
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0
    :try_end_17
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_17} :catch_1a

    xor-int/lit8 p0, p0, 0x1

    return p0

    :catch_1a
    move-exception p0

    .line 449
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Exception while operating on IServiceManager: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method private synthetic lambda$getChip$0(I)Lcom/android/server/wifi/hal/WifiChip;
    .registers 3

    .line 76
    const-string v0, "getChip"

    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->getChipInternal(Ljava/lang/String;I)Lcom/android/server/wifi/hal/WifiChip;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getChipIds$1()Ljava/util/List;
    .registers 2

    .line 89
    const-string v0, "getChipIds"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->getChipIdsInternal(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getChipIdsInternal$7(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    .registers 5

    .line 207
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_8

    .line 208
    iput-object p4, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_8
    return-void
.end method

.method private synthetic lambda$getChipInternal$6(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;)V
    .registers 5

    .line 193
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_11

    .line 194
    new-instance p1, Lcom/android/server/wifi/hal/WifiChip;

    iget-object p3, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    invoke-direct {p1, p4, p3, p0}, Lcom/android/server/wifi/hal/WifiChip;-><init>(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)V

    iput-object p1, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_11
    return-void
.end method

.method private synthetic lambda$isStarted$4()Ljava/lang/Boolean;
    .registers 2

    .line 145
    const-string v0, "isStarted"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->isStartedInternal(Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$registerEventCallback$2(Lcom/android/server/wifi/hal/WifiHal$Callback;)Ljava/lang/Boolean;
    .registers 2

    .line 101
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->registerEventCallbackInternal(Lcom/android/server/wifi/hal/WifiHal$Callback;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$start$3()Ljava/lang/Integer;
    .registers 2

    .line 133
    const-string v0, "start"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->startInternal(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$stop$5()Ljava/lang/Boolean;
    .registers 2

    .line 157
    const-string v0, "stop"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->stopInternal(Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private registerEventCallbackInternal(Lcom/android/server/wifi/hal/WifiHal$Callback;)Z
    .registers 5

    .line 218
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mFrameworkCallback:Lcom/android/server/wifi/hal/WifiHal$Callback;

    const-string v1, "WifiHalHidlImpl"

    const/4 v2, 0x0

    if-eqz v0, :cond_d

    .line 219
    const-string p0, "Framework callback is already registered"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_d
    if-nez p1, :cond_15

    .line 222
    const-string p0, "Cannot register a null callback"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 226
    :cond_15
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->registerHalCallback()Z

    move-result v0

    if-nez v0, :cond_1c

    return v2

    .line 227
    :cond_1c
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mFrameworkCallback:Lcom/android/server/wifi/hal/WifiHal$Callback;

    const/4 p0, 0x1

    return p0
.end method

.method private registerHalCallback()Z
    .registers 5

    .line 232
    const-string v0, "registerHalCallback"

    const/4 v1, 0x0

    .line 234
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->getWifiV1_5Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifi;

    move-result-object v2

    if-eqz v2, :cond_12

    .line 237
    iget-object v3, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mHalCallback15:Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiEventCallback;

    invoke-interface {v2, v3}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifi;->registerEventCallback_1_5(Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiEventCallback;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object v2

    goto :goto_1a

    :catch_10
    move-exception v2

    goto :goto_2d

    .line 239
    :cond_12
    iget-object v2, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mWifi:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifi;

    iget-object v3, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mHalCallback10:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiEventCallback;

    invoke-interface {v2, v3}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifi;->registerEventCallback(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiEventCallback;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object v2

    .line 242
    :goto_1a
    invoke-direct {p0, v2, v0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2b

    .line 243
    const-string v2, "WifiHalHidlImpl"

    const-string v3, "Unable to register HAL callback"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x0

    .line 244
    iput-object v2, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mWifi:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifi;
    :try_end_2a
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_2a} :catch_10

    return v1

    :cond_2b
    const/4 p0, 0x1

    return p0

    .line 249
    :goto_2d
    invoke-direct {p0, v2, v0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v1
.end method

.method protected static serviceDeclared()Z
    .registers 5

    .line 460
    const-string v0, "WifiHalHidlImpl"

    const/4 v1, 0x0

    :try_start_3
    invoke-static {}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->getServiceManager()Lcom/android/wifi/x/android/hidl/manager/V1_2/IServiceManager;

    move-result-object v2

    if-nez v2, :cond_f

    .line 462
    const-string v2, "Unable to get service manager to check for service."

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 465
    :cond_f
    const-string v3, "android.hardware.wifi@1.0::IWifi"

    .line 466
    const-string v4, "default"

    invoke-interface {v2, v3, v4}, Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;->getTransport(Ljava/lang/String;Ljava/lang/String;)B

    move-result v0
    :try_end_17
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_17} :catch_1c

    if-eqz v0, :cond_1b

    const/4 v0, 0x1

    return v0

    :cond_1b
    return v1

    .line 472
    :catch_1c
    const-string v2, "Unable to check for existence of HIDL service."

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method private startInternal(Ljava/lang/String;)I
    .registers 3

    .line 256
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mWifi:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifi;

    invoke-interface {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifi;->start()Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object v0

    .line 257
    iget v0, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->code:I

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->halToFrameworkWifiStatusCode(I)I

    move-result p0
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_c} :catch_d

    return p0

    :catch_d
    move-exception v0

    .line 259
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/16 p0, 0x9

    return p0
.end method

.method private stopInternal(Ljava/lang/String;)Z
    .registers 3

    .line 275
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mWifi:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifi;

    invoke-interface {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifi;->stop()Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object v0

    .line 276
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_a} :catch_b

    return p0

    :catch_b
    move-exception v0

    .line 278
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;
    .registers 4

    .line 592
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mWifi:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifi;

    if-nez p0, :cond_1d

    .line 593
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "Cannot call "

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " because mWifi is null"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiHalHidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object p2

    .line 596
    :cond_1d
    invoke-interface {p3}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getChip(I)Lcom/android/server/wifi/hal/WifiChip;
    .registers 5

    .line 73
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 75
    :try_start_3
    const-string v1, "getChip"

    new-instance v2, Lcom/android/server/wifi/hal/WifiHalHidlImpl$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, p1}, Lcom/android/server/wifi/hal/WifiHalHidlImpl$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/hal/WifiHalHidlImpl;I)V

    const/4 p1, 0x0

    invoke-direct {p0, v1, p1, v2}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiChip;

    monitor-exit v0

    return-object p0

    :catchall_13
    move-exception p0

    .line 77
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    throw p0
.end method

.method public getChipIds()Ljava/util/List;
    .registers 5

    .line 86
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 88
    :try_start_3
    const-string v1, "getChipIds"

    new-instance v2, Lcom/android/server/wifi/hal/WifiHalHidlImpl$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)V

    const/4 v3, 0x0

    invoke-direct {p0, v1, v3, v2}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    monitor-exit v0

    return-object p0

    :catchall_13
    move-exception p0

    .line 90
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    throw p0
.end method

.method protected getServiceManagerMockable()Lcom/android/wifi/x/android/hidl/manager/V1_2/IServiceManager;
    .registers 1

    .line 568
    invoke-static {}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->getServiceManager()Lcom/android/wifi/x/android/hidl/manager/V1_2/IServiceManager;

    move-result-object p0

    return-object p0
.end method

.method protected getWifiServiceMockable()Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifi;
    .registers 3

    const/4 p0, 0x1

    .line 573
    :try_start_1
    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifi;->getService(Z)Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifi;

    move-result-object p0
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_5} :catch_6

    return-object p0

    :catch_6
    move-exception p0

    .line 575
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Exception getting IWifi service: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "WifiHalHidlImpl"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method protected getWifiV1_5Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifi;
    .registers 1

    .line 553
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mWifi:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifi;

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifi;->castFrom(Landroid/os/IHwInterface;)Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifi;

    move-result-object p0

    return-object p0
.end method

.method public initialize(Lcom/android/server/wifi/hal/WifiHal$DeathRecipient;)V
    .registers 5

    .line 167
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 168
    :try_start_3
    const-string v1, "WifiHalHidlImpl"

    const-string v2, "Initializing the WiFi HAL"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 169
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mFrameworkDeathRecipient:Lcom/android/server/wifi/hal/WifiHal$DeathRecipient;

    .line 170
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->initServiceManagerIfNecessaryLocked()V

    .line 171
    iget-boolean p1, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mIsVendorHalSupported:Z

    if-eqz p1, :cond_19

    .line 172
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->initWifiIfNecessaryLocked()V

    goto :goto_19

    :catchall_17
    move-exception p0

    goto :goto_1b

    .line 174
    :cond_19
    :goto_19
    monitor-exit v0

    return-void

    :goto_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_17

    throw p0
.end method

.method public invalidate()V
    .registers 3

    .line 181
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 182
    :try_start_4
    iput-object v1, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mWifi:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifi;

    .line 183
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

    .line 110
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 111
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mWifi:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifi;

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

    .line 112
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw p0
.end method

.method public isStarted()Z
    .registers 5

    .line 142
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 144
    :try_start_3
    const-string v1, "isStarted"

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v3, Lcom/android/server/wifi/hal/WifiHalHidlImpl$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)V

    invoke-direct {p0, v1, v2, v3}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_18
    move-exception p0

    .line 146
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_18

    throw p0
.end method

.method public isSupported()Z
    .registers 2

    .line 120
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 121
    :try_start_3
    iget-boolean p0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mIsVendorHalSupported:Z

    monitor-exit v0

    return p0

    :catchall_7
    move-exception p0

    .line 122
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public registerEventCallback(Lcom/android/server/wifi/hal/WifiHal$Callback;)Z
    .registers 6

    .line 98
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 100
    :try_start_3
    const-string v1, "registerEventCallback"

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v3, Lcom/android/server/wifi/hal/WifiHalHidlImpl$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, p1}, Lcom/android/server/wifi/hal/WifiHalHidlImpl$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/hal/WifiHalHidlImpl;Lcom/android/server/wifi/hal/WifiHal$Callback;)V

    invoke-direct {p0, v1, v2, v3}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_18
    move-exception p0

    .line 102
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_18

    throw p0
.end method

.method public start()I
    .registers 5

    .line 130
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 132
    :try_start_3
    const-string v1, "start"

    const/16 v2, 0x9

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v3, Lcom/android/server/wifi/hal/WifiHalHidlImpl$$ExternalSyntheticLambda7;

    invoke-direct {v3, p0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)V

    invoke-direct {p0, v1, v2, v3}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    monitor-exit v0

    return p0

    :catchall_1c
    move-exception p0

    .line 134
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_1c

    throw p0
.end method

.method public stop()Z
    .registers 5

    .line 154
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 156
    :try_start_3
    const-string v1, "stop"

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v3, Lcom/android/server/wifi/hal/WifiHalHidlImpl$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/hal/WifiHalHidlImpl;)V

    invoke-direct {p0, v1, v2, v3}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    .line 158
    monitor-exit v0

    return p0

    :catchall_18
    move-exception p0

    .line 159
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_18

    throw p0
.end method
