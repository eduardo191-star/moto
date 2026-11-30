.class public Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;
.super Ljava/lang/Object;
.source "SupplicantStaIfaceHalHidlImpl.java"

# interfaces
.implements Lcom/android/server/wifi/ISupplicantStaIfaceHal;


# static fields
.field public static final HAL_INSTANCE_NAME:Ljava/lang/String; = "default"

.field public static final IGNORE_NETWORK_NOT_FOUND_DURATION_MS:J = 0x3e8L

.field public static final WAIT_FOR_DEATH_TIMEOUT_MS:J = 0x32L

.field private static final WPS_DEVICE_TYPE_PATTERN:Ljava/util/regex/Pattern;


# instance fields
.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mContext:Landroid/content/Context;

.field private mCurrentNetworkConnectTimestamp:Ljava/util/Map;

.field private mCurrentNetworkFallbackSsidIndex:Ljava/util/Map;

.field private mCurrentNetworkFallbackSsids:Ljava/util/Map;

.field private mCurrentNetworkLocalConfigs:Ljava/util/Map;

.field private mCurrentNetworkRemoteHandles:Ljava/util/Map;

.field private mDeathEventHandler:Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;

.field private mDeathRecipientCookie:J

.field private mDppCallback:Lcom/android/server/wifi/WifiNative$DppEventCallback;

.field private final mEventHandler:Landroid/os/Handler;

.field private final mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

.field private mIServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

.field private mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;

.field private mISupplicantStaIfaceCallbacks:Ljava/util/Map;

.field private mISupplicantStaIfaces:Ljava/util/Map;

.field private mLinkedNetworkLocalAndRemoteConfigs:Ljava/util/Map;

.field private final mLock:Ljava/lang/Object;

.field mPmkCacheManager:Lcom/android/server/wifi/PmkCacheManager;

.field private mServiceManagerDeathRecipient:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$ServiceManagerDeathRecipient;

.field private final mServiceNotificationCallback:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceNotification;

.field private final mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

.field private mSupplicantDeathRecipient:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantDeathRecipient;

.field private mVerboseHalLoggingEnabled:Z

.field private mVerboseLoggingEnabled:Z

.field private mWaitForDeathLatch:Ljava/util/concurrent/CountDownLatch;

.field private final mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

.field private final mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;


# direct methods
.method public static synthetic $r8$lambda$263ccnmRp6FBRJ-eTunPyE2MBl0(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->lambda$getWpaDriverCapabilities_1_3$12(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$2oOSDaxeMBMhw2yuzBSpmAtX9Q8(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->lambda$addDppPeerUri$15(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$8z9l-iPQ0iTlCmk7Ephyj51H7oc(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ConnectionCapabilities;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->lambda$getConnectionCapabilities_1_3$13(Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ConnectionCapabilities;)V

    return-void
.end method

.method public static synthetic $r8$lambda$9HeiQgigaEnoo3vsEJLsxC3izDM(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ConnectionCapabilities;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->lambda$getConnectionCapabilities_1_4$14(Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ConnectionCapabilities;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Bpl-gYS2tiskx0AyeJhjDvWf7to(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Lcom/android/server/wifi/WifiNative$DppBootstrapQrCodeInfo;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/DppResponderBootstrapInfo;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->lambda$generateDppBootstrapInfoForResponder$16(Lcom/android/server/wifi/WifiNative$DppBootstrapQrCodeInfo;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/DppResponderBootstrapInfo;)V

    return-void
.end method

.method public static synthetic $r8$lambda$DdLzCWhWt4IAaYBS7f6i8EBwFHU(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;I)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->lambda$getWpaDriverCapabilities_1_4$11(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$QTghbXz9Q3wY69gp51cwAgvdj2U(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantNetwork;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->lambda$addNetwork$4(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantNetwork;)V

    return-void
.end method

.method public static synthetic $r8$lambda$QUGbkobmHtgHDXatLyWjF5v65Kw(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)V
    .registers 4

    .line 503
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-eqz v0, :cond_1a

    .line 504
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Fail to get ISupplicantIface "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SupplicantStaIfaceHalHidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 507
    :cond_1a
    iput-object p2, p0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    return-void
.end method

.method public static synthetic $r8$lambda$SQe_rrq66VXtBcGDPFTPi_DrFRs(Ljava/util/ArrayList;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/util/ArrayList;)V
    .registers 4

    .line 481
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-eqz v0, :cond_1a

    .line 482
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Getting Supplicant Interfaces failed: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SupplicantStaIfaceHalHidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 485
    :cond_1a
    invoke-virtual {p0, p2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public static synthetic $r8$lambda$WJMS1_LKNz9S7mfOwddwVKx72Bw(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Ljava/lang/String;Ljava/util/ArrayList;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->lambda$connectToNetwork$3(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Ljava/lang/String;Ljava/util/ArrayList;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Xrjzu7RMGDhYbg_SVNOGsTsgRpM(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)V
    .registers 5

    .line 536
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-eqz v0, :cond_1d

    const/4 v1, 0x5

    if-eq v0, v1, :cond_1d

    .line 538
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Failed to create ISupplicantIface "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SupplicantStaIfaceHalHidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 541
    :cond_1d
    iput-object p2, p0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    return-void
.end method

.method public static synthetic $r8$lambda$fhd8P7UBloKd2k1e1wxbuiQoxFY(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->lambda$getKeyMgmtCapabilities$10(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$hH-v-Oxta3cRZKenMpH5TRZHq3s(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->lambda$getKeyMgmtCapabilities_1_3$9(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$hdsXnrvqeLMw7KBSmPUrU7gfOpE(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;[B)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->lambda$getMacAddress$7(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;[B)V

    return-void
.end method

.method public static synthetic $r8$lambda$ri-far_5cNh4eV795WFdPCI_zrU(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/util/ArrayList;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->lambda$listNetworks$6(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/util/ArrayList;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDeathRecipientCookie(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;)J
    .registers 3

    .line 0
    iget-wide v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mDeathRecipientCookie:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmEventHandler(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mEventHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmISupplicant(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSsidTranslator(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;)Lcom/android/server/wifi/SsidTranslator;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSupplicantDeathRecipient(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;)Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantDeathRecipient;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mSupplicantDeathRecipient:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantDeathRecipient;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWaitForDeathLatch(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;)Ljava/util/concurrent/CountDownLatch;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mWaitForDeathLatch:Ljava/util/concurrent/CountDownLatch;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiMonitor(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;)Lcom/android/server/wifi/WifiMonitor;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmDeathRecipientCookie(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;J)V
    .registers 3

    .line 0
    iput-wide p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mDeathRecipientCookie:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIServiceManager(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mIServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    return-void
.end method

.method static bridge synthetic -$$Nest$mlinkToSupplicantDeath(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Landroid/os/IHwBinder$DeathRecipient;J)Z
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->linkToSupplicantDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$msupplicantServiceDiedHandler(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;J)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->supplicantServiceDiedHandler(J)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 111
    const-string v0, "^(\\d{1,2})-([0-9a-fA-F]{8})-(\\d{1,2})$"

    .line 112
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->WPS_DEVICE_TYPE_PATTERN:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/wifi/WifiMonitor;Lcom/android/server/wifi/FrameworkFacade;Landroid/os/Handler;Lcom/android/server/wifi/Clock;Lcom/android/server/wifi/WifiMetrics;Lcom/android/server/wifi/WifiGlobals;Lcom/android/server/wifi/SsidTranslator;)V
    .registers 12

    .line 205
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 114
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 115
    iput-boolean v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mVerboseLoggingEnabled:Z

    .line 116
    iput-boolean v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mVerboseHalLoggingEnabled:Z

    const/4 v0, 0x0

    .line 119
    iput-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mIServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    .line 121
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mISupplicantStaIfaces:Ljava/util/Map;

    .line 122
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mISupplicantStaIfaceCallbacks:Ljava/util/Map;

    .line 124
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mCurrentNetworkRemoteHandles:Ljava/util/Map;

    .line 126
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mCurrentNetworkLocalConfigs:Ljava/util/Map;

    .line 127
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mCurrentNetworkConnectTimestamp:Ljava/util/Map;

    .line 128
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mCurrentNetworkFallbackSsids:Ljava/util/Map;

    .line 129
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mCurrentNetworkFallbackSsidIndex:Ljava/util/Map;

    .line 130
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLinkedNetworkLocalAndRemoteConfigs:Ljava/util/Map;

    const-wide/16 v1, 0x0

    .line 138
    iput-wide v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mDeathRecipientCookie:J

    .line 144
    iput-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mDppCallback:Lcom/android/server/wifi/WifiNative$DppEventCallback;

    .line 150
    new-instance v1, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$1;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$1;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;)V

    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mServiceNotificationCallback:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceNotification;

    .line 206
    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mContext:Landroid/content/Context;

    .line 207
    iput-object p2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    .line 208
    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    .line 209
    iput-object p4, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mEventHandler:Landroid/os/Handler;

    .line 210
    iput-object p5, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mClock:Lcom/android/server/wifi/Clock;

    .line 211
    iput-object p6, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 212
    iput-object p7, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 213
    iput-object p8, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    .line 215
    new-instance p1, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$ServiceManagerDeathRecipient;

    invoke-direct {p1, p0, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$ServiceManagerDeathRecipient;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl-IA;)V

    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mServiceManagerDeathRecipient:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$ServiceManagerDeathRecipient;

    .line 216
    new-instance p1, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantDeathRecipient;

    invoke-direct {p1, p0, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantDeathRecipient;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl-IA;)V

    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mSupplicantDeathRecipient:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantDeathRecipient;

    .line 217
    new-instance p1, Lcom/android/server/wifi/PmkCacheManager;

    invoke-direct {p1, p5, p4}, Lcom/android/server/wifi/PmkCacheManager;-><init>(Lcom/android/server/wifi/Clock;Landroid/os/Handler;)V

    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mPmkCacheManager:Lcom/android/server/wifi/PmkCacheManager;

    return-void
.end method

.method private addIfaceV1_1(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;
    .registers 10

    .line 528
    const-string v0, "ISupplicant.addInterface exception: "

    const-string v1, "ISupplicant.addInterface exception: "

    const-string v2, "ISupplicant.addInterface exception: "

    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 529
    :try_start_9
    new-instance v4, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant$IfaceInfo;

    invoke-direct {v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant$IfaceInfo;-><init>()V

    .line 530
    iput-object p1, v4, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant$IfaceInfo;->name:Ljava/lang/String;

    const/4 p1, 0x0

    .line 531
    iput p1, v4, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant$IfaceInfo;->type:I

    .line 532
    new-instance p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {p1}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V
    :try_end_18
    .catchall {:try_start_9 .. :try_end_18} :catchall_2b

    const/4 v5, 0x0

    .line 534
    :try_start_19
    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getSupplicantMockableV1_1()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicant;

    move-result-object v6

    new-instance v7, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda8;

    invoke-direct {v7, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v6, v4, v7}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicant;->addInterface(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant$IfaceInfo;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicant$addInterfaceCallback;)V
    :try_end_25
    .catch Landroid/os/RemoteException; {:try_start_19 .. :try_end_25} :catch_31
    .catch Ljava/util/NoSuchElementException; {:try_start_19 .. :try_end_25} :catch_2f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_19 .. :try_end_25} :catch_2d
    .catchall {:try_start_19 .. :try_end_25} :catchall_2b

    .line 556
    :try_start_25
    iget-object p0, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;

    monitor-exit v3

    return-object p0

    :catchall_2b
    move-exception p0

    goto :goto_7b

    :catch_2d
    move-exception p1

    goto :goto_33

    :catch_2f
    move-exception p1

    goto :goto_4b

    :catch_31
    move-exception p1

    goto :goto_63

    .line 552
    :goto_33
    const-string v0, "addInterface"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleIllegalArgumentException(Ljava/lang/IllegalArgumentException;Ljava/lang/String;)V

    .line 553
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 554
    monitor-exit v3

    return-object v5

    .line 548
    :goto_4b
    const-string v0, "SupplicantStaIfaceHalHidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 549
    const-string v0, "addInterface"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleNoSuchElementException(Ljava/util/NoSuchElementException;Ljava/lang/String;)V

    .line 550
    monitor-exit v3

    return-object v5

    .line 544
    :goto_63
    const-string v1, "SupplicantStaIfaceHalHidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 545
    const-string v0, "addInterface"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 546
    monitor-exit v3

    return-object v5

    .line 557
    :goto_7b
    monitor-exit v3
    :try_end_7c
    .catchall {:try_start_25 .. :try_end_7c} :catchall_2b

    throw p0
.end method

.method private addNetwork(Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;
    .registers 7

    .line 1432
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1434
    :try_start_3
    const-string v1, "addNetwork"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    .line 1435
    monitor-exit v0

    return-object v2

    :catchall_e
    move-exception p0

    goto :goto_3a

    .line 1436
    :cond_10
    new-instance v3, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v3}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_e

    .line 1438
    :try_start_15
    new-instance v4, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda14;

    invoke-direct {v4, p0, v3}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda14;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;->addNetwork(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface$addNetworkCallback;)V
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_1d} :catch_1e
    .catchall {:try_start_15 .. :try_end_1d} :catchall_e

    goto :goto_24

    :catch_1e
    move-exception v1

    .line 1445
    :try_start_1f
    const-string v4, "addNetwork"

    invoke-direct {p0, v1, v4}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1447
    :goto_24
    iget-object v1, v3, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    if-eqz v1, :cond_38

    .line 1448
    check-cast v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantNetwork;

    .line 1450
    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantNetwork;->asBinder()Landroid/os/IHwBinder;

    move-result-object v1

    invoke-static {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;->asInterface(Landroid/os/IHwBinder;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;

    move-result-object v1

    .line 1448
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getStaNetworkMockable(Ljava/lang/String;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;)Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 1452
    :cond_38
    monitor-exit v0

    return-object v2

    .line 1454
    :goto_3a
    monitor-exit v0
    :try_end_3b
    .catchall {:try_start_1f .. :try_end_3b} :catchall_e

    throw p0
.end method

.method private addNetworkAndSaveConfig(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;)Landroid/util/Pair;
    .registers 11

    .line 951
    const-string v0, "Failed to save variables for: "

    const-string v1, "Exception while saving config params: "

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 952
    :try_start_7
    const-string v3, "addSupplicantStaNetwork via HIDL"

    invoke-static {v3}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logi(Ljava/lang/String;)V

    const/4 v3, 0x0

    if-nez p2, :cond_18

    .line 954
    const-string p0, "Cannot add NULL network!"

    invoke-static {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->loge(Ljava/lang/String;)V

    .line 955
    monitor-exit v2

    return-object v3

    :catchall_16
    move-exception p0

    goto :goto_6b

    .line 957
    :cond_18
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->addNetwork(Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;

    move-result-object v4

    if-nez v4, :cond_25

    .line 959
    const-string p0, "Failed to add a network!"

    invoke-static {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->loge(Ljava/lang/String;)V

    .line 960
    monitor-exit v2
    :try_end_24
    .catchall {:try_start_7 .. :try_end_24} :catchall_16

    return-object v3

    .line 964
    :cond_25
    :try_start_25
    invoke-virtual {v4, p2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->saveWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v1
    :try_end_29
    .catch Ljava/lang/IllegalArgumentException; {:try_start_25 .. :try_end_29} :catch_2a
    .catchall {:try_start_25 .. :try_end_29} :catchall_16

    goto :goto_3d

    :catch_2a
    move-exception v5

    .line 966
    :try_start_2b
    const-string v6, "SupplicantStaIfaceHalHidlImpl"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v1, 0x0

    :goto_3d
    if-nez v1, :cond_5f

    .line 969
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->loge(Ljava/lang/String;)V

    .line 970
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->removeAllNetworks(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_5d

    .line 971
    const-string p0, "Failed to remove all networks on failure."

    invoke-static {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->loge(Ljava/lang/String;)V

    .line 973
    :cond_5d
    monitor-exit v2

    return-object v3

    .line 975
    :cond_5f
    new-instance p0, Landroid/util/Pair;

    new-instance p1, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {p1, p2}, Landroid/net/wifi/WifiConfiguration;-><init>(Landroid/net/wifi/WifiConfiguration;)V

    invoke-direct {p0, v4, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    monitor-exit v2

    return-object p0

    .line 976
    :goto_6b
    monitor-exit v2
    :try_end_6c
    .catchall {:try_start_2b .. :try_end_6c} :catchall_16

    throw p0
.end method

.method private addRxFilter(Ljava/lang/String;B)Z
    .registers 5

    .line 2235
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2237
    :try_start_3
    const-string v1, "addRxFilter"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 2238
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_24

    .line 2240
    :cond_10
    :try_start_10
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;->addRxFilter(B)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 2241
    const-string p2, "addRxFilter"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_1c
    .catchall {:try_start_10 .. :try_end_1a} :catchall_e

    :try_start_1a
    monitor-exit v0

    return p0

    :catch_1c
    move-exception p1

    .line 2243
    const-string p2, "addRxFilter"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2244
    monitor-exit v0

    return v1

    .line 2246
    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_1a .. :try_end_25} :catchall_e

    throw p0
.end method

.method private checkHalVersionByInterfaceName(Ljava/lang/String;)Z
    .registers 7

    .line 898
    const-string v0, "Exception while operating on IServiceManager: "

    const/4 v1, 0x0

    if-nez p1, :cond_6

    return v1

    .line 901
    :cond_6
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 902
    :try_start_9
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mIServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    if-nez v3, :cond_18

    .line 903
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string p1, "checkHalVersionByInterfaceName: called but mServiceManager is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 905
    monitor-exit v2
    :try_end_15
    .catchall {:try_start_9 .. :try_end_15} :catchall_16

    return v1

    :catchall_16
    move-exception p0

    goto :goto_3c

    .line 908
    :cond_18
    :try_start_18
    const-string v4, "default"

    invoke-interface {v3, p1, v4}, Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;->getTransport(Ljava/lang/String;Ljava/lang/String;)B

    move-result p0
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_1e} :catch_23
    .catchall {:try_start_18 .. :try_end_1e} :catchall_16

    if-eqz p0, :cond_21

    const/4 v1, 0x1

    :cond_21
    :try_start_21
    monitor-exit v2

    return v1

    :catch_23
    move-exception p1

    .line 913
    const-string v3, "SupplicantStaIfaceHalHidlImpl"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 914
    const-string v0, "getTransport"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 915
    monitor-exit v2

    return v1

    .line 917
    :goto_3c
    monitor-exit v2
    :try_end_3d
    .catchall {:try_start_21 .. :try_end_3d} :catchall_16

    throw p0
.end method

.method private checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z
    .registers 7

    .line 2799
    const-string v0, "ISupplicantStaIface."

    const-string v1, "ISupplicantStaIface."

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    if-eqz p1, :cond_2e

    .line 2800
    :try_start_9
    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-eqz v3, :cond_e

    goto :goto_2e

    .line 2804
    :cond_e
    iget-boolean p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_2b

    .line 2805
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " succeeded"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2b

    :catchall_29
    move-exception p0

    goto :goto_4a

    :cond_2b
    :goto_2b
    const/4 p0, 0x1

    .line 2807
    monitor-exit v2

    return p0

    .line 2801
    :cond_2e
    :goto_2e
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed: "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 2802
    monitor-exit v2

    return p0

    .line 2809
    :goto_4a
    monitor-exit v2
    :try_end_4b
    .catchall {:try_start_9 .. :try_end_4b} :catchall_29

    throw p0
.end method

.method private checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;Ljava/lang/String;)Z
    .registers 7

    .line 2819
    const-string v0, "ISupplicantStaIface."

    const-string v1, "ISupplicantStaIface."

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    if-eqz p1, :cond_2e

    .line 2820
    :try_start_9
    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;->code:I

    if-eqz v3, :cond_e

    goto :goto_2e

    .line 2826
    :cond_e
    iget-boolean p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_2b

    .line 2827
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " succeeded"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2b

    :catchall_29
    move-exception p0

    goto :goto_4a

    :cond_2b
    :goto_2b
    const/4 p0, 0x1

    .line 2829
    monitor-exit v2

    return p0

    .line 2823
    :cond_2e
    :goto_2e
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed: "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 2824
    monitor-exit v2

    return p0

    .line 2831
    :goto_4a
    monitor-exit v2
    :try_end_4b
    .catchall {:try_start_9 .. :try_end_4b} :catchall_29

    throw p0
.end method

.method private checkSupplicantAndLogFailure(Ljava/lang/String;)Z
    .registers 5

    .line 2753
    const-string v0, "Can\'t call "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2754
    :try_start_5
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;

    if-nez p0, :cond_24

    .line 2755
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", ISupplicant is null"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 2756
    monitor-exit v1

    return p0

    :catchall_22
    move-exception p0

    goto :goto_27

    :cond_24
    const/4 p0, 0x1

    .line 2758
    monitor-exit v1

    return p0

    .line 2759
    :goto_27
    monitor-exit v1
    :try_end_28
    .catchall {:try_start_5 .. :try_end_28} :catchall_22

    throw p0
.end method

.method private checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;
    .registers 6

    .line 2767
    const-string v0, "Can\'t call "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2768
    :try_start_5
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getStaIface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p0

    if-nez p0, :cond_29

    .line 2770
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ", ISupplicantStaIface is null for iface="

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 2772
    monitor-exit v1

    return-object p0

    :catchall_27
    move-exception p0

    goto :goto_2b

    .line 2774
    :cond_29
    monitor-exit v1

    return-object p0

    .line 2775
    :goto_2b
    monitor-exit v1
    :try_end_2c
    .catchall {:try_start_5 .. :try_end_2c} :catchall_27

    throw p0
.end method

.method private checkSupplicantStaNetworkAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;
    .registers 5

    .line 2783
    const-string v0, "Can\'t call "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2784
    :try_start_5
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getCurrentNetworkRemoteHandle(Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;

    move-result-object p0

    if-nez p0, :cond_26

    .line 2786
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ", SupplicantStaNetwork is null"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 2787
    monitor-exit v1

    return-object p0

    :catchall_24
    move-exception p0

    goto :goto_28

    .line 2789
    :cond_26
    monitor-exit v1

    return-object p0

    .line 2790
    :goto_28
    monitor-exit v1
    :try_end_29
    .catchall {:try_start_5 .. :try_end_29} :catchall_24

    throw p0
.end method

.method private clearState()V
    .registers 3

    .line 645
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 646
    :try_start_4
    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;

    .line 647
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mISupplicantStaIfaces:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 648
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mCurrentNetworkLocalConfigs:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 649
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mCurrentNetworkRemoteHandles:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 650
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLinkedNetworkLocalAndRemoteConfigs:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 651
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mCurrentNetworkConnectTimestamp:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 652
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mCurrentNetworkFallbackSsidIndex:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 653
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mCurrentNetworkFallbackSsids:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    .line 654
    monitor-exit v0

    return-void

    :catchall_2b
    move-exception p0

    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_4 .. :try_end_2d} :catchall_2b

    throw p0
.end method

.method private connectToNetwork(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiSsid;)Z
    .registers 15

    .line 1059
    const-string v0, "Failed to select network configuration: "

    const-string v1, "Set PMK cache for config id "

    const-string v2, "No valid remote network handle for network configuration: "

    const-string v3, "Failed to add/save network configuration: "

    const-string v4, "Selecting supplicant SSID "

    const-string v5, "connectToNetwork "

    iget-object v6, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v6

    .line 1060
    :try_start_f
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logd(Ljava/lang/String;)V

    .line 1061
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getCurrentNetworkLocalConfig(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v5

    const/4 v7, 0x0

    if-nez p3, :cond_75

    .line 1062
    invoke-static {p2, v5}, Lcom/android/server/wifi/WifiConfigurationUtil;->isSameNetwork(Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiConfiguration;)Z

    move-result v8

    if-eqz v8, :cond_75

    .line 1063
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p3

    .line 1064
    invoke-virtual {p3}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkSelectionBSSID()Ljava/lang/String;

    move-result-object p3

    .line 1066
    invoke-virtual {v5}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkSelectionBSSID()Ljava/lang/String;

    move-result-object v3

    .line 1067
    invoke-static {p3, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_4f

    .line 1068
    const-string p3, "Network is already saved, will not trigger remove and add operation."

    invoke-static {p3}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logd(Ljava/lang/String;)V

    goto/16 :goto_122

    :catchall_4c
    move-exception p0

    goto/16 :goto_1a0

    .line 1070
    :cond_4f
    const-string p3, "Network is already saved, but need to update BSSID."

    invoke-static {p3}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logd(Ljava/lang/String;)V

    .line 1073
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p3

    invoke-virtual {p3}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkSelectionBSSID()Ljava/lang/String;

    move-result-object p3

    .line 1071
    invoke-virtual {p0, p1, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->setCurrentNetworkBssid(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_69

    .line 1074
    const-string p0, "Failed to set current network BSSID."

    invoke-static {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->loge(Ljava/lang/String;)V

    .line 1075
    monitor-exit v6

    return v7

    .line 1077
    :cond_69
    iget-object p3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mCurrentNetworkLocalConfigs:Ljava/util/Map;

    new-instance v3, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {v3, p2}, Landroid/net/wifi/WifiConfiguration;-><init>(Landroid/net/wifi/WifiConfiguration;)V

    invoke-interface {p3, p1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_122

    .line 1080
    :cond_75
    iget-object v5, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mCurrentNetworkRemoteHandles:Ljava/util/Map;

    invoke-interface {v5, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1081
    iget-object v5, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mCurrentNetworkLocalConfigs:Ljava/util/Map;

    invoke-interface {v5, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1082
    iget-object v5, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLinkedNetworkLocalAndRemoteConfigs:Ljava/util/Map;

    invoke-interface {v5, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1083
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->removeAllNetworks(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_91

    .line 1084
    const-string p0, "Failed to remove existing networks"

    invoke-static {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->loge(Ljava/lang/String;)V

    .line 1085
    monitor-exit v6

    return v7

    .line 1087
    :cond_91
    new-instance v5, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {v5, p2}, Landroid/net/wifi/WifiConfiguration;-><init>(Landroid/net/wifi/WifiConfiguration;)V

    if-eqz p3, :cond_9f

    .line 1089
    invoke-virtual {p3}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object p3

    iput-object p3, v5, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    goto :goto_f5

    .line 1091
    :cond_9f
    iget-object p3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mCurrentNetworkFallbackSsids:Ljava/util/Map;

    invoke-interface {p3, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1092
    iget-object p3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mCurrentNetworkFallbackSsidIndex:Ljava/util/Map;

    invoke-interface {p3, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1093
    iget-object p3, p2, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    if-eqz p3, :cond_f5

    .line 1096
    invoke-static {p3}, Landroid/net/wifi/WifiSsid;->fromString(Ljava/lang/String;)Landroid/net/wifi/WifiSsid;

    move-result-object p3

    .line 1097
    iget-object v8, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    invoke-virtual {v8, p2}, Lcom/android/server/wifi/SsidTranslator;->getOriginalSsid(Landroid/net/wifi/WifiConfiguration;)Landroid/net/wifi/WifiSsid;

    move-result-object v8

    if-eqz v8, :cond_f0

    .line 1099
    const-string v9, "SupplicantStaIfaceHalHidlImpl"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v9, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1100
    invoke-virtual {v8}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v5, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 1102
    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    .line 1103
    invoke-virtual {v4, p3}, Lcom/android/server/wifi/SsidTranslator;->getAllPossibleOriginalSsids(Landroid/net/wifi/WifiSsid;)Ljava/util/List;

    move-result-object v4

    .line 1104
    invoke-interface {v4, v8}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 1105
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_f0

    .line 1108
    invoke-interface {v4, v7, v8}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 1109
    iget-object v8, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mCurrentNetworkFallbackSsids:Ljava/util/Map;

    invoke-interface {v8, p1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1110
    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mCurrentNetworkFallbackSsidIndex:Ljava/util/Map;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v4, p1, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1115
    :cond_f0
    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    invoke-virtual {v4, p3, p1}, Lcom/android/server/wifi/SsidTranslator;->setTranslatedSsidForStaIface(Landroid/net/wifi/WifiSsid;Ljava/lang/String;)V

    .line 1119
    :cond_f5
    :goto_f5
    invoke-direct {p0, p1, v5}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->addNetworkAndSaveConfig(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;)Landroid/util/Pair;

    move-result-object p3

    if-nez p3, :cond_110

    .line 1121
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1122
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1121
    invoke-static {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->loge(Ljava/lang/String;)V

    .line 1123
    monitor-exit v6

    return v7

    .line 1125
    :cond_110
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mCurrentNetworkRemoteHandles:Ljava/util/Map;

    iget-object v4, p3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;

    invoke-interface {v3, p1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1126
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mCurrentNetworkLocalConfigs:Ljava/util/Map;

    iget-object p3, p3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p3, Landroid/net/wifi/WifiConfiguration;

    invoke-interface {v3, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1128
    :goto_122
    const-string p3, "connectToNetwork"

    .line 1129
    invoke-direct {p0, p1, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaNetworkAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;

    move-result-object p3

    if-nez p3, :cond_13f

    .line 1131
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1132
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1131
    invoke-static {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->loge(Ljava/lang/String;)V

    .line 1133
    monitor-exit v6

    return v7

    .line 1136
    :cond_13f
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v2

    .line 1137
    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidateSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object v2

    if-eqz v2, :cond_173

    const/4 v3, 0x2

    .line 1138
    invoke-virtual {v2, v3}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result v2

    if-nez v2, :cond_173

    .line 1139
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mPmkCacheManager:Lcom/android/server/wifi/PmkCacheManager;

    iget v3, p2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/PmkCacheManager;->get(I)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_173

    .line 1141
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logi(Ljava/lang/String;)V

    .line 1142
    new-instance v1, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0, p3, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda10;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Ljava/lang/String;)V

    invoke-interface {v2, v1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 1150
    :cond_173
    invoke-virtual {p3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->select()Z

    move-result p3

    if-nez p3, :cond_18e

    .line 1151
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->loge(Ljava/lang/String;)V

    .line 1152
    monitor-exit v6

    return v7

    .line 1154
    :cond_18e
    iget-object p2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mCurrentNetworkConnectTimestamp:Ljava/util/Map;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-interface {p2, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x1

    .line 1155
    monitor-exit v6

    return p0

    .line 1156
    :goto_1a0
    monitor-exit v6
    :try_end_1a1
    .catchall {:try_start_f .. :try_end_1a1} :catchall_4c

    throw p0
.end method

.method private frameworkToHidlDppAkm(I)I
    .registers 2

    if-eqz p1, :cond_14

    const/4 p0, 0x1

    if-eq p1, p0, :cond_13

    const/4 p0, 0x2

    if-eq p1, p0, :cond_13

    const/4 p0, 0x3

    if-eq p1, p0, :cond_13

    .line 3299
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string p1, "Invalid DppAkm received"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    :cond_13
    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method private frameworkToHidlDppCurve(I)I
    .registers 2

    if-eqz p1, :cond_1a

    const/4 p0, 0x1

    if-eq p1, p0, :cond_19

    const/4 p0, 0x2

    if-eq p1, p0, :cond_19

    const/4 p0, 0x3

    if-eq p1, p0, :cond_19

    const/4 p0, 0x4

    if-eq p1, p0, :cond_19

    const/4 p0, 0x5

    if-eq p1, p0, :cond_19

    .line 3319
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string p1, "Invalid DppAkm received"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    :cond_19
    return p0

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method

.method private frameworkToHidlDppNetRole(I)I
    .registers 2

    if-eqz p1, :cond_e

    const/4 p0, 0x1

    if-eq p1, p0, :cond_d

    .line 3331
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string p1, "Invalid DppNetRole received"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    :cond_d
    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method private getChannelBandwidth(I)I
    .registers 2

    .line 0
    const/4 p0, 0x1

    if-eq p1, p0, :cond_d

    const/4 p0, 0x2

    if-eq p1, p0, :cond_d

    const/4 p0, 0x3

    if-eq p1, p0, :cond_d

    const/4 p0, 0x4

    if-eq p1, p0, :cond_d

    const/4 p0, 0x0

    :cond_d
    return p0
.end method

.method private getConnectionCapabilities_1_3(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;)Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;
    .registers 4

    .line 3385
    new-instance v0, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;-><init>()V

    .line 3389
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getStaIfaceMockableV1_3(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_13

    .line 3392
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string p1, "getConnectionCapabilities_1_3: SupplicantStaIface is null, cannot get Connection Capabilities"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 3398
    :cond_13
    :try_start_13
    new-instance v1, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda13;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;)V

    invoke-interface {p1, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIface;->getConnectionCapabilities(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIface$getConnectionCapabilitiesCallback;)V
    :try_end_1b
    .catch Landroid/os/RemoteException; {:try_start_13 .. :try_end_1b} :catch_1c

    return-object v0

    :catch_1c
    move-exception p1

    .line 3410
    const-string v1, "getConnectionCapabilities_1_3"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return-object v0
.end method

.method private getConnectionCapabilities_1_4(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;)Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;
    .registers 4

    .line 3418
    new-instance v0, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;-><init>()V

    .line 3421
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getStaIfaceMockableV1_4(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_13

    .line 3424
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string p1, "getConnectionCapabilities_1_4: SupplicantStaIface is null, cannot get Connection Capabilities"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 3430
    :cond_13
    :try_start_13
    new-instance v1, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda12;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;)V

    invoke-interface {p1, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIface;->getConnectionCapabilities_1_4(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIface$getConnectionCapabilities_1_4Callback;)V
    :try_end_1b
    .catch Landroid/os/RemoteException; {:try_start_13 .. :try_end_1b} :catch_1c

    return-object v0

    :catch_1c
    move-exception p1

    .line 3445
    const-string v1, "getConnectionCapabilities_1_4"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return-object v0
.end method

.method private getCurrentNetworkRemoteHandle(Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;
    .registers 2

    .line 932
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mCurrentNetworkRemoteHandles:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;

    return-object p0
.end method

.method private getIfaceV1_0(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;
    .registers 10

    .line 471
    const-string v0, "ISupplicant.listInterfaces exception: "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 472
    :try_start_5
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;

    const/4 v3, 0x0

    if-nez v2, :cond_f

    .line 473
    monitor-exit v1

    return-object v3

    :catchall_c
    move-exception p0

    goto/16 :goto_95

    .line 477
    :cond_f
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V
    :try_end_14
    .catchall {:try_start_5 .. :try_end_14} :catchall_c

    .line 479
    :try_start_14
    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;

    new-instance v5, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda4;

    invoke-direct {v5, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda4;-><init>(Ljava/util/ArrayList;)V

    invoke-interface {v4, v5}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;->listInterfaces(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant$listInterfacesCallback;)V
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_1e} :catch_7c
    .catchall {:try_start_14 .. :try_end_1e} :catchall_c

    .line 492
    :try_start_1e
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_2d

    .line 493
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string p1, "Got zero HIDL supplicant ifaces. Stopping supplicant HIDL startup."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 494
    monitor-exit v1

    return-object v3

    .line 496
    :cond_2d
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 497
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    :cond_37
    if-ge v5, v4, :cond_76

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant$IfaceInfo;

    .line 498
    iget v7, v6, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant$IfaceInfo;->type:I

    if-nez v7, :cond_37

    iget-object v7, v6, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant$IfaceInfo;->name:Ljava/lang/String;

    .line 499
    invoke-static {p1, v7}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v7
    :try_end_4b
    .catchall {:try_start_1e .. :try_end_4b} :catchall_c

    if-eqz v7, :cond_37

    .line 501
    :try_start_4d
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;

    new-instance v2, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda5;

    invoke-direct {v2, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {p1, v6, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;->getInterface(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant$IfaceInfo;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant$getInterfaceCallback;)V
    :try_end_57
    .catch Landroid/os/RemoteException; {:try_start_4d .. :try_end_57} :catch_58
    .catchall {:try_start_4d .. :try_end_57} :catchall_c

    goto :goto_76

    :catch_58
    move-exception p1

    .line 510
    :try_start_59
    const-string v0, "SupplicantStaIfaceHalHidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ISupplicant.getInterface exception: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 511
    const-string v0, "getInterface"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 512
    monitor-exit v1

    return-object v3

    .line 517
    :cond_76
    :goto_76
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;

    monitor-exit v1

    return-object p0

    :catch_7c
    move-exception p1

    .line 488
    const-string v2, "SupplicantStaIfaceHalHidlImpl"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 489
    const-string v0, "listInterfaces"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 490
    monitor-exit v1

    return-object v3

    .line 518
    :goto_95
    monitor-exit v1
    :try_end_96
    .catchall {:try_start_59 .. :try_end_96} :catchall_c

    throw p0
.end method

.method private getKeyMgmtCapabilities(Ljava/lang/String;)I
    .registers 7

    .line 3102
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v0, v1}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 3103
    new-instance v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 3105
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->isV1_3()Z

    move-result v3

    if-eqz v3, :cond_22

    .line 3106
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getKeyMgmtCapabilities_1_3(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    iput-object p0, v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    goto :goto_52

    .line 3107
    :cond_22
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->isV1_2()Z

    move-result v3

    const-string v4, "SupplicantStaIfaceHalHidlImpl"

    if-eqz v3, :cond_4d

    .line 3108
    const-string v3, "getKeyMgmtCapabilities"

    invoke-direct {p0, p1, v3}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_33

    return v2

    .line 3115
    :cond_33
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getStaIfaceMockableV1_2(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_3f

    .line 3118
    const-string p0, "getKeyMgmtCapabilities: ISupplicantStaIface is null, cannot get advanced capabilities"

    invoke-static {v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 3126
    :cond_3f
    :try_start_3f
    new-instance v2, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0, v0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {p1, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaIface;->getKeyMgmtCapabilities(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaIface$getKeyMgmtCapabilitiesCallback;)V
    :try_end_47
    .catch Landroid/os/RemoteException; {:try_start_3f .. :try_end_47} :catch_48

    goto :goto_52

    :catch_48
    move-exception p1

    .line 3135
    invoke-direct {p0, p1, v3}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    goto :goto_52

    .line 3138
    :cond_4d
    const-string p0, "Method getKeyMgmtCapabilities is not supported in existing HAL"

    invoke-static {v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3142
    :goto_52
    iget-object p0, v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private getKeyMgmtCapabilities_1_3(Ljava/lang/String;)I
    .registers 5

    .line 3069
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 3070
    const-string v2, "getKeyMgmtCapabilities_1_3"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_13

    return v1

    .line 3077
    :cond_13
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getStaIfaceMockableV1_3(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_21

    .line 3079
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string p1, "getKeyMgmtCapabilities_1_3: ISupplicantStaIface V1.3 is null, cannot get advanced capabilities"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 3087
    :cond_21
    :try_start_21
    new-instance v1, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda11;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {p1, v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIface;->getKeyMgmtCapabilities_1_3(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIface$getKeyMgmtCapabilities_1_3Callback;)V
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_21 .. :try_end_29} :catch_2a

    goto :goto_2e

    :catch_2a
    move-exception p1

    .line 3095
    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 3097
    :goto_2e
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private getServiceVersion()D
    .registers 3

    .line 890
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->isV1_4()Z

    move-result v0

    if-eqz v0, :cond_c

    const-wide v0, 0x3ff6666666666666L    # 1.4

    return-wide v0

    .line 891
    :cond_c
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->isV1_3()Z

    move-result v0

    if-eqz v0, :cond_18

    const-wide v0, 0x3ff4cccccccccccdL    # 1.3

    return-wide v0

    .line 892
    :cond_18
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->isV1_2()Z

    move-result v0

    if-eqz v0, :cond_24

    const-wide v0, 0x3ff3333333333333L    # 1.2

    return-wide v0

    .line 893
    :cond_24
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->isV1_1()Z

    move-result p0

    if-eqz p0, :cond_30

    const-wide v0, 0x3ff199999999999aL    # 1.1

    return-wide v0

    :cond_30
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    return-wide v0
.end method

.method private getStaIface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;
    .registers 2

    .line 924
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mISupplicantStaIfaces:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    return-object p0
.end method

.method private getWifiStandard(I)I
    .registers 3

    .line 0
    const/4 p0, 0x1

    if-eq p1, p0, :cond_13

    const/4 p0, 0x2

    const/4 v0, 0x4

    if-eq p1, p0, :cond_12

    const/4 p0, 0x3

    if-eq p1, p0, :cond_10

    if-eq p1, v0, :cond_e

    const/4 p0, 0x0

    return p0

    :cond_e
    const/4 p0, 0x6

    return p0

    :cond_10
    const/4 p0, 0x5

    return p0

    :cond_12
    return v0

    :cond_13
    return p0
.end method

.method private getWpaDriverCapabilities_1_3(Ljava/lang/String;)Lcom/android/server/wifi/util/GeneralUtil$Mutable;
    .registers 5

    .line 3179
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 3180
    const-string v1, "getWpaDriverCapabilities_1_3"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_13

    return-object v0

    .line 3185
    :cond_13
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getStaIfaceMockableV1_3(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_21

    .line 3187
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string p1, "getWpaDriverCapabilities_1_3: SupplicantStaIface is null, cannot get wpa driver features"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 3193
    :cond_21
    :try_start_21
    new-instance v2, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {p1, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIface;->getWpaDriverCapabilities(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIface$getWpaDriverCapabilitiesCallback;)V
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_21 .. :try_end_29} :catch_2a

    return-object v0

    :catch_2a
    move-exception p1

    .line 3201
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return-object v0
.end method

.method private getWpaDriverCapabilities_1_4(Ljava/lang/String;)Lcom/android/server/wifi/util/GeneralUtil$Mutable;
    .registers 5

    .line 3147
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 3148
    const-string v1, "getWpaDriverCapabilities_1_4"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_13

    return-object v0

    .line 3153
    :cond_13
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getStaIfaceMockableV1_4(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_21

    .line 3155
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string p1, "getWpaDriverCapabilities_1_4: SupplicantStaIface is null, cannot get wpa driver features"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 3161
    :cond_21
    :try_start_21
    new-instance v2, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {p1, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIface;->getWpaDriverCapabilities_1_4(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIface$getWpaDriverCapabilities_1_4Callback;)V
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_21 .. :try_end_29} :catch_2a

    return-object v0

    :catch_2a
    move-exception p1

    .line 3172
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return-object v0
.end method

.method private handleIllegalArgumentException(Ljava/lang/IllegalArgumentException;Ljava/lang/String;)V
    .registers 6

    .line 2860
    const-string v0, "ISupplicantStaIface."

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2861
    :try_start_5
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->clearState()V

    .line 2862
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with exception"

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2863
    monitor-exit v1

    return-void

    :catchall_20
    move-exception p0

    monitor-exit v1
    :try_end_22
    .catchall {:try_start_5 .. :try_end_22} :catchall_20

    throw p0
.end method

.method private handleNoSuchElementException(Ljava/util/NoSuchElementException;Ljava/lang/String;)V
    .registers 6

    .line 2846
    const-string v0, "ISupplicantStaIface."

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2847
    :try_start_5
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->clearState()V

    .line 2848
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with exception"

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2849
    monitor-exit v1

    return-void

    :catchall_20
    move-exception p0

    monitor-exit v1
    :try_end_22
    .catchall {:try_start_5 .. :try_end_22} :catchall_20

    throw p0
.end method

.method private handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V
    .registers 6

    .line 2853
    const-string v0, "ISupplicantStaIface."

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2854
    :try_start_5
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->clearState()V

    .line 2855
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with exception"

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2856
    monitor-exit v1

    return-void

    :catchall_20
    move-exception p0

    monitor-exit v1
    :try_end_22
    .catchall {:try_start_5 .. :try_end_22} :catchall_20

    throw p0
.end method

.method private initiateAnqpQuery(Ljava/lang/String;[BLjava/util/ArrayList;Ljava/util/ArrayList;)Z
    .registers 7

    .line 2039
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2041
    :try_start_3
    const-string v1, "initiateAnqpQuery"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 2042
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_24

    .line 2044
    :cond_10
    :try_start_10
    invoke-interface {p1, p2, p3, p4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;->initiateAnqpQuery([BLjava/util/ArrayList;Ljava/util/ArrayList;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 2046
    const-string p2, "initiateAnqpQuery"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_1c
    .catchall {:try_start_10 .. :try_end_1a} :catchall_e

    :try_start_1a
    monitor-exit v0

    return p0

    :catch_1c
    move-exception p1

    .line 2048
    const-string p2, "initiateAnqpQuery"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2049
    monitor-exit v0

    return v1

    .line 2051
    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_1a .. :try_end_25} :catchall_e

    throw p0
.end method

.method private initiateHs20IconQuery(Ljava/lang/String;[BLjava/lang/String;)Z
    .registers 6

    .line 2126
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2128
    :try_start_3
    const-string v1, "initiateHs20IconQuery"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 2129
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_24

    .line 2131
    :cond_10
    :try_start_10
    invoke-interface {p1, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;->initiateHs20IconQuery([BLjava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 2132
    const-string p2, "initiateHs20IconQuery"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_1c
    .catchall {:try_start_10 .. :try_end_1a} :catchall_e

    :try_start_1a
    monitor-exit v0

    return p0

    :catch_1c
    move-exception p1

    .line 2134
    const-string p2, "initiateHs20IconQuery"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2135
    monitor-exit v0

    return v1

    .line 2137
    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_1a .. :try_end_25} :catchall_e

    throw p0
.end method

.method private initiateTdlsDiscover(Ljava/lang/String;[B)Z
    .registers 5

    .line 1931
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1933
    :try_start_3
    const-string v1, "initiateTdlsDiscover"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 1934
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_24

    .line 1936
    :cond_10
    :try_start_10
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;->initiateTdlsDiscover([B)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 1937
    const-string p2, "initiateTdlsDiscover"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_1c
    .catchall {:try_start_10 .. :try_end_1a} :catchall_e

    :try_start_1a
    monitor-exit v0

    return p0

    :catch_1c
    move-exception p1

    .line 1939
    const-string p2, "initiateTdlsDiscover"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1940
    monitor-exit v0

    return v1

    .line 1942
    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_1a .. :try_end_25} :catchall_e

    throw p0
.end method

.method private initiateTdlsSetup(Ljava/lang/String;[B)Z
    .registers 5

    .line 1964
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1966
    :try_start_3
    const-string v1, "initiateTdlsSetup"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 1967
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_24

    .line 1969
    :cond_10
    :try_start_10
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;->initiateTdlsSetup([B)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 1970
    const-string p2, "initiateTdlsSetup"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_1c
    .catchall {:try_start_10 .. :try_end_1a} :catchall_e

    :try_start_1a
    monitor-exit v0

    return p0

    :catch_1c
    move-exception p1

    .line 1972
    const-string p2, "initiateTdlsSetup"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1973
    monitor-exit v0

    return v1

    .line 1975
    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_1a .. :try_end_25} :catchall_e

    throw p0
.end method

.method private initiateTdlsTeardown(Ljava/lang/String;[B)Z
    .registers 5

    .line 1998
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2000
    :try_start_3
    const-string v1, "initiateTdlsTeardown"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 2001
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_24

    .line 2003
    :cond_10
    :try_start_10
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;->initiateTdlsTeardown([B)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 2004
    const-string p2, "initiateTdlsTeardown"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_1c
    .catchall {:try_start_10 .. :try_end_1a} :catchall_e

    :try_start_1a
    monitor-exit v0

    return p0

    :catch_1c
    move-exception p1

    .line 2006
    const-string p2, "initiateTdlsTeardown"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2007
    monitor-exit v0

    return v1

    .line 2009
    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_1a .. :try_end_25} :catchall_e

    throw p0
.end method

.method private initiateVenueUrlAnqpQuery(Ljava/lang/String;[B)Z
    .registers 6

    .line 2075
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2077
    :try_start_3
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->isV1_4()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_15

    .line 2078
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string p1, "Method initiateVenueUrlAnqpQuery is not supported in existing HAL"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2079
    monitor-exit v0

    return v2

    :catchall_13
    move-exception p0

    goto :goto_42

    .line 2081
    :cond_15
    const-string v1, "initiateVenueUrlAnqpQuery"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_1f

    .line 2082
    monitor-exit v0

    return v2

    .line 2085
    :cond_1f
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getStaIfaceMockableV1_4(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_2e

    .line 2088
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string p1, "initiateVenueUrlAnqpQuery: SupplicantStaIface is null, cannot initiate Venue URL ANQP request"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2090
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_3 .. :try_end_2d} :catchall_13

    return v2

    .line 2094
    :cond_2e
    :try_start_2e
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIface;->initiateVenueUrlAnqpQuery([B)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;

    move-result-object p1

    .line 2095
    const-string p2, "initiateVenueUrlAnqpQuery"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_38
    .catch Landroid/os/RemoteException; {:try_start_2e .. :try_end_38} :catch_3a
    .catchall {:try_start_2e .. :try_end_38} :catchall_13

    :try_start_38
    monitor-exit v0

    return p0

    :catch_3a
    move-exception p1

    .line 2097
    const-string p2, "initiateVenueUrlAnqpQuery"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2098
    monitor-exit v0

    return v2

    .line 2100
    :goto_42
    monitor-exit v0
    :try_end_43
    .catchall {:try_start_38 .. :try_end_43} :catchall_13

    throw p0
.end method

.method private isV1_1()Z
    .registers 2

    .line 855
    const-string v0, "android.hardware.wifi.supplicant@1.1::ISupplicant"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkHalVersionByInterfaceName(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private isV1_2()Z
    .registers 2

    .line 865
    const-string v0, "android.hardware.wifi.supplicant@1.2::ISupplicant"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkHalVersionByInterfaceName(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private isV1_3()Z
    .registers 2

    .line 875
    const-string v0, "android.hardware.wifi.supplicant@1.3::ISupplicant"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkHalVersionByInterfaceName(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private isV1_4()Z
    .registers 2

    .line 885
    const-string v0, "android.hardware.wifi.supplicant@1.4::ISupplicant"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkHalVersionByInterfaceName(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private synthetic lambda$addDppPeerUri$15(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V
    .registers 6

    .line 3485
    iget v0, p3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 3486
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_19

    .line 3487
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 3489
    :cond_19
    const-string p1, "addDppPeerUri"

    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    return-void
.end method

.method private synthetic lambda$addNetwork$4(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantNetwork;)V
    .registers 5

    .line 1440
    const-string v0, "addNetwork"

    invoke-direct {p0, p2, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_a

    .line 1441
    iput-object p3, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_a
    return-void
.end method

.method private synthetic lambda$connectToNetwork$3(Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;Ljava/lang/String;Ljava/util/ArrayList;)V
    .registers 4

    .line 1143
    invoke-virtual {p1, p3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setPmkCache(Ljava/util/ArrayList;)Z

    move-result p1

    if-eqz p1, :cond_c

    .line 1144
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    const/4 p1, 0x1

    invoke-virtual {p0, p2, p1}, Lcom/android/server/wifi/WifiMetrics;->setConnectionPmkCache(Ljava/lang/String;Z)V

    :cond_c
    return-void
.end method

.method private synthetic lambda$generateDppBootstrapInfoForResponder$16(Lcom/android/server/wifi/WifiNative$DppBootstrapQrCodeInfo;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/DppResponderBootstrapInfo;)V
    .registers 5

    .line 3705
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;->code:I

    if-nez v0, :cond_10

    .line 3706
    iget v0, p3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/DppResponderBootstrapInfo;->bootstrapId:I

    iput v0, p1, Lcom/android/server/wifi/WifiNative$DppBootstrapQrCodeInfo;->bootstrapId:I

    .line 3707
    iget v0, p3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/DppResponderBootstrapInfo;->listenChannel:I

    iput v0, p1, Lcom/android/server/wifi/WifiNative$DppBootstrapQrCodeInfo;->listenChannel:I

    .line 3708
    iget-object p3, p3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/DppResponderBootstrapInfo;->uri:Ljava/lang/String;

    iput-object p3, p1, Lcom/android/server/wifi/WifiNative$DppBootstrapQrCodeInfo;->uri:Ljava/lang/String;

    .line 3710
    :cond_10
    const-string p1, "generateDppBootstrapInfoForResponder"

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;Ljava/lang/String;)Z

    return-void
.end method

.method private synthetic lambda$getConnectionCapabilities_1_3$13(Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ConnectionCapabilities;)V
    .registers 5

    .line 3400
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-nez v0, :cond_1c

    .line 3401
    iget v0, p3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ConnectionCapabilities;->technology:I

    invoke-direct {p0, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getWifiStandard(I)I

    move-result v0

    iput v0, p1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->wifiStandard:I

    .line 3402
    iget v0, p3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ConnectionCapabilities;->channelBandwidth:I

    invoke-direct {p0, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getChannelBandwidth(I)I

    move-result v0

    iput v0, p1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->channelBandwidth:I

    .line 3404
    iget v0, p3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ConnectionCapabilities;->maxNumberTxSpatialStreams:I

    iput v0, p1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->maxNumberTxSpatialStreams:I

    .line 3405
    iget p3, p3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ConnectionCapabilities;->maxNumberRxSpatialStreams:I

    iput p3, p1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->maxNumberRxSpatialStreams:I

    .line 3407
    :cond_1c
    const-string p1, "getConnectionCapabilities_1_3"

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    return-void
.end method

.method private synthetic lambda$getConnectionCapabilities_1_4$14(Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ConnectionCapabilities;)V
    .registers 6

    .line 3434
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;->code:I

    if-nez v0, :cond_2c

    .line 3435
    iget-object v0, p3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ConnectionCapabilities;->V1_3:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ConnectionCapabilities;

    iget v0, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ConnectionCapabilities;->technology:I

    invoke-direct {p0, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getWifiStandard(I)I

    move-result v0

    iput v0, p1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->wifiStandard:I

    .line 3436
    iget-object v0, p3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ConnectionCapabilities;->V1_3:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ConnectionCapabilities;

    iget v0, v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ConnectionCapabilities;->channelBandwidth:I

    invoke-direct {p0, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getChannelBandwidth(I)I

    move-result v0

    iput v0, p1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->channelBandwidth:I

    .line 3438
    iget v0, p3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ConnectionCapabilities;->legacyMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1f

    const/4 v0, 0x1

    goto :goto_20

    :cond_1f
    const/4 v0, 0x0

    :goto_20
    iput-boolean v0, p1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->is11bMode:Z

    .line 3439
    iget-object p3, p3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ConnectionCapabilities;->V1_3:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ConnectionCapabilities;

    iget v0, p3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ConnectionCapabilities;->maxNumberTxSpatialStreams:I

    iput v0, p1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->maxNumberTxSpatialStreams:I

    .line 3440
    iget p3, p3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ConnectionCapabilities;->maxNumberRxSpatialStreams:I

    iput p3, p1, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->maxNumberRxSpatialStreams:I

    .line 3442
    :cond_2c
    const-string p1, "getConnectionCapabilities_1_4"

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;Ljava/lang/String;)Z

    return-void
.end method

.method private synthetic lambda$getKeyMgmtCapabilities$10(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V
    .registers 6

    .line 3128
    iget v0, p3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 3129
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_19

    .line 3130
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 3132
    :cond_19
    const-string p1, "getKeyMgmtCapabilities"

    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    return-void
.end method

.method private synthetic lambda$getKeyMgmtCapabilities_1_3$9(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V
    .registers 5

    .line 3089
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-nez v0, :cond_a

    .line 3090
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    iput-object p3, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 3092
    :cond_a
    const-string p1, "getKeyMgmtCapabilities_1_3"

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    return-void
.end method

.method private synthetic lambda$getMacAddress$7(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;[B)V
    .registers 5

    .line 2155
    const-string v0, "getMacAddress"

    invoke-direct {p0, p2, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_e

    .line 2156
    invoke-static {p3}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object p0

    iput-object p0, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_e
    return-void
.end method

.method private synthetic lambda$getWpaDriverCapabilities_1_3$12(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;I)V
    .registers 5

    .line 3195
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-nez v0, :cond_a

    .line 3196
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    iput-object p3, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 3198
    :cond_a
    const-string p1, "getWpaDriverCapabilities_1_3"

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    return-void
.end method

.method private synthetic lambda$getWpaDriverCapabilities_1_4$11(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;I)V
    .registers 5

    .line 3164
    iget v0, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;->code:I

    if-nez v0, :cond_a

    .line 3167
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    iput-object p3, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 3169
    :cond_a
    const-string p1, "getWpaDriverCapabilities_1_4"

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;Ljava/lang/String;)Z

    return-void
.end method

.method private synthetic lambda$listNetworks$6(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/util/ArrayList;)V
    .registers 5

    .line 1625
    const-string v0, "listNetworks"

    invoke-direct {p0, p2, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_a

    .line 1626
    iput-object p3, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_a
    return-void
.end method

.method private linkToServiceManagerDeath()Z
    .registers 7

    .line 236
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 237
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mIServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    const/4 v2, 0x0

    if-nez v1, :cond_c

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_a

    return v2

    :catchall_a
    move-exception p0

    goto :goto_35

    .line 239
    :cond_c
    :try_start_c
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mServiceManagerDeathRecipient:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$ServiceManagerDeathRecipient;

    const-wide/16 v4, 0x0

    invoke-interface {v1, v3, v4, v5}, Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;->linkToDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z

    move-result v1

    if-nez v1, :cond_29

    .line 240
    const-string v1, "SupplicantStaIfaceHalHidlImpl"

    const-string v3, "Error on linkToDeath on IServiceManager"

    invoke-static {v1, v3}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 241
    iget-wide v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mDeathRecipientCookie:J

    invoke-direct {p0, v3, v4}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->supplicantServiceDiedHandler(J)V

    const/4 v1, 0x0

    .line 242
    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mIServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;
    :try_end_25
    .catch Landroid/os/RemoteException; {:try_start_c .. :try_end_25} :catch_27
    .catchall {:try_start_c .. :try_end_25} :catchall_a

    .line 243
    :try_start_25
    monitor-exit v0

    return v2

    :catch_27
    move-exception p0

    goto :goto_2c

    :cond_29
    const/4 p0, 0x1

    .line 249
    monitor-exit v0

    return p0

    .line 246
    :goto_2c
    const-string v1, "SupplicantStaIfaceHalHidlImpl"

    const-string v3, "IServiceManager.linkToDeath exception"

    invoke-static {v1, v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 247
    monitor-exit v0

    return v2

    .line 250
    :goto_35
    monitor-exit v0
    :try_end_36
    .catchall {:try_start_25 .. :try_end_36} :catchall_a

    throw p0
.end method

.method private linkToSupplicantDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z
    .registers 7

    .line 299
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 300
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;

    const/4 v2, 0x0

    if-nez v1, :cond_c

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_a

    return v2

    :catchall_a
    move-exception p0

    goto :goto_2e

    .line 302
    :cond_c
    :try_start_c
    invoke-interface {v1, p1, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;->linkToDeath(Landroid/os/IHwBinder$DeathRecipient;J)Z

    move-result p1

    if-nez p1, :cond_22

    .line 303
    const-string p1, "SupplicantStaIfaceHalHidlImpl"

    const-string p2, "Error on linkToDeath on ISupplicant"

    invoke-static {p1, p2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 304
    iget-wide p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mDeathRecipientCookie:J

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->supplicantServiceDiedHandler(J)V
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_c .. :try_end_1e} :catch_20
    .catchall {:try_start_c .. :try_end_1e} :catchall_a

    .line 305
    :try_start_1e
    monitor-exit v0

    return v2

    :catch_20
    move-exception p0

    goto :goto_25

    :cond_22
    const/4 p0, 0x1

    .line 311
    monitor-exit v0

    return p0

    .line 308
    :goto_25
    const-string p1, "SupplicantStaIfaceHalHidlImpl"

    const-string p2, "ISupplicant.linkToDeath exception"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 309
    monitor-exit v0

    return v2

    .line 312
    :goto_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_1e .. :try_end_2f} :catchall_a

    throw p0
.end method

.method private listNetworks(Ljava/lang/String;)Ljava/util/ArrayList;
    .registers 5

    .line 1618
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1620
    :try_start_3
    const-string v1, "listNetworks"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_10

    const/4 p0, 0x0

    .line 1621
    monitor-exit v0

    return-object p0

    :catchall_e
    move-exception p0

    goto :goto_2a

    .line 1622
    :cond_10
    new-instance v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v1}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_e

    .line 1624
    :try_start_15
    new-instance v2, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {p1, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;->listNetworks(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface$listNetworksCallback;)V
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_1d} :catch_1e
    .catchall {:try_start_15 .. :try_end_1d} :catchall_e

    goto :goto_24

    :catch_1e
    move-exception p1

    .line 1630
    :try_start_1f
    const-string v2, "listNetworks"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1632
    :goto_24
    iget-object p0, v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Ljava/util/ArrayList;

    monitor-exit v0

    return-object p0

    .line 1633
    :goto_2a
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_1f .. :try_end_2b} :catchall_e

    throw p0
.end method

.method private static logd(Ljava/lang/String;)V
    .registers 2

    .line 2960
    const-string v0, "SupplicantStaIfaceHalHidlImpl"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static loge(Ljava/lang/String;)V
    .registers 2

    .line 2968
    const-string v0, "SupplicantStaIfaceHalHidlImpl"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static logi(Ljava/lang/String;)V
    .registers 2

    .line 2964
    const-string v0, "SupplicantStaIfaceHalHidlImpl"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private registerCallback(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback;)Z
    .registers 5

    .line 1531
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    if-nez p1, :cond_a

    .line 1533
    :try_start_6
    monitor-exit v0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_8

    return v1

    :catchall_8
    move-exception p0

    goto :goto_1e

    .line 1535
    :cond_a
    :try_start_a
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;->registerCallback(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 1536
    const-string p2, "registerCallback"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_14} :catch_16
    .catchall {:try_start_a .. :try_end_14} :catchall_8

    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 1538
    const-string p2, "registerCallback"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1539
    monitor-exit v0

    return v1

    .line 1541
    :goto_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_14 .. :try_end_1f} :catchall_8

    throw p0
.end method

.method private registerCallbackV1_1(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicantStaIface;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicantStaIfaceCallback;)Z
    .registers 6

    .line 1547
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1548
    :try_start_3
    const-string v1, "registerCallback_1_1"

    const/4 v2, 0x0

    if-nez p1, :cond_c

    .line 1550
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_a

    return v2

    :catchall_a
    move-exception p0

    goto :goto_1c

    .line 1552
    :cond_c
    :try_start_c
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicantStaIface;->registerCallback_1_1(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicantStaIfaceCallback;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 1553
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_c .. :try_end_14} :catch_16
    .catchall {:try_start_c .. :try_end_14} :catchall_a

    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 1555
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1556
    monitor-exit v0

    return v2

    .line 1558
    :goto_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_14 .. :try_end_1d} :catchall_a

    throw p0
.end method

.method private registerCallbackV1_2(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaIface;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaIfaceCallback;)Z
    .registers 6

    .line 1564
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1565
    :try_start_3
    const-string v1, "registerCallback_1_2"

    const/4 v2, 0x0

    if-nez p1, :cond_c

    .line 1567
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_a

    return v2

    :catchall_a
    move-exception p0

    goto :goto_1c

    .line 1569
    :cond_c
    :try_start_c
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaIface;->registerCallback_1_2(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaIfaceCallback;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 1570
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_c .. :try_end_14} :catch_16
    .catchall {:try_start_c .. :try_end_14} :catchall_a

    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 1572
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1573
    monitor-exit v0

    return v2

    .line 1575
    :goto_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_14 .. :try_end_1d} :catchall_a

    throw p0
.end method

.method private registerCallbackV1_3(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIface;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIfaceCallback;)Z
    .registers 6

    .line 1581
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1582
    :try_start_3
    const-string v1, "registerCallback_1_3"

    const/4 v2, 0x0

    if-nez p1, :cond_c

    .line 1584
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_a

    return v2

    :catchall_a
    move-exception p0

    goto :goto_1c

    .line 1586
    :cond_c
    :try_start_c
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIface;->registerCallback_1_3(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIfaceCallback;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 1587
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_c .. :try_end_14} :catch_16
    .catchall {:try_start_c .. :try_end_14} :catchall_a

    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 1589
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1590
    monitor-exit v0

    return v2

    .line 1592
    :goto_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_14 .. :try_end_1d} :catchall_a

    throw p0
.end method

.method private registerCallbackV1_4(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIface;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback;)Z
    .registers 6

    .line 1598
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1599
    :try_start_3
    const-string v1, "registerCallback_1_4"

    const/4 v2, 0x0

    if-nez p1, :cond_c

    .line 1601
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_a

    return v2

    :catchall_a
    move-exception p0

    goto :goto_1c

    .line 1604
    :cond_c
    :try_start_c
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIface;->registerCallback_1_4(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;

    move-result-object p1

    .line 1605
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_c .. :try_end_14} :catch_16
    .catchall {:try_start_c .. :try_end_14} :catchall_a

    :try_start_14
    monitor-exit v0

    return p0

    :catch_16
    move-exception p1

    .line 1607
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1608
    monitor-exit v0

    return v2

    .line 1610
    :goto_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_14 .. :try_end_1d} :catchall_a

    throw p0
.end method

.method private removeAllNetworksExcept(Ljava/lang/String;I)Z
    .registers 10

    .line 3960
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3961
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->listNetworks(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_15

    .line 3963
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string p1, "removeAllNetworksExcept failed, got null networks"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3964
    monitor-exit v0

    return v2

    :catchall_13
    move-exception p0

    goto :goto_4c

    .line 3966
    :cond_15
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    move v4, v2

    :cond_1a
    :goto_1a
    if-ge v4, v3, :cond_49

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-ne p2, v5, :cond_2b

    goto :goto_1a

    .line 3970
    :cond_2b
    invoke-direct {p0, p1, v5}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->removeNetwork(Ljava/lang/String;I)Z

    move-result v6

    if-nez v6, :cond_1a

    .line 3971
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "removeAllNetworksExcept failed to remove network: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3972
    monitor-exit v0

    return v2

    :cond_49
    const/4 p0, 0x1

    .line 3975
    monitor-exit v0

    return p0

    .line 3976
    :goto_4c
    monitor-exit v0
    :try_end_4d
    .catchall {:try_start_3 .. :try_end_4d} :catchall_13

    throw p0
.end method

.method private removeIfaceV1_1(Ljava/lang/String;)Z
    .registers 10

    .line 592
    const-string v0, "ISupplicant.removeInterface exception: "

    const-string v1, "ISupplicant.removeInterface exception: "

    const-string v2, "ISupplicant.removeInterface exception: "

    const-string v3, "Failed to remove iface "

    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v4

    const/4 v5, 0x0

    .line 594
    :try_start_c
    new-instance v6, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant$IfaceInfo;

    invoke-direct {v6}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant$IfaceInfo;-><init>()V

    .line 595
    iput-object p1, v6, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant$IfaceInfo;->name:Ljava/lang/String;

    .line 596
    iput v5, v6, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant$IfaceInfo;->type:I

    .line 597
    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getSupplicantMockableV1_1()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicant;

    move-result-object p1

    invoke-interface {p1, v6}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicant;->removeInterface(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant$IfaceInfo;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 598
    iget v6, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    if-eqz v6, :cond_3e

    .line 599
    const-string v6, "SupplicantStaIfaceHalHidlImpl"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;->code:I

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v6, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_34
    .catch Landroid/os/RemoteException; {:try_start_c .. :try_end_34} :catch_3c
    .catch Ljava/util/NoSuchElementException; {:try_start_c .. :try_end_34} :catch_3a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_c .. :try_end_34} :catch_38
    .catchall {:try_start_c .. :try_end_34} :catchall_36

    .line 600
    :try_start_34
    monitor-exit v4

    return v5

    :catchall_36
    move-exception p0

    goto :goto_89

    :catch_38
    move-exception p1

    goto :goto_41

    :catch_3a
    move-exception p1

    goto :goto_59

    :catch_3c
    move-exception p1

    goto :goto_71

    :cond_3e
    const/4 p0, 0x1

    .line 615
    monitor-exit v4

    return p0

    .line 611
    :goto_41
    const-string v0, "SupplicantStaIfaceHalHidlImpl"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 612
    const-string v0, "removeInterface"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleIllegalArgumentException(Ljava/lang/IllegalArgumentException;Ljava/lang/String;)V

    .line 613
    monitor-exit v4

    return v5

    .line 607
    :goto_59
    const-string v0, "SupplicantStaIfaceHalHidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 608
    const-string v0, "removeInterface"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleNoSuchElementException(Ljava/util/NoSuchElementException;Ljava/lang/String;)V

    .line 609
    monitor-exit v4

    return v5

    .line 603
    :goto_71
    const-string v1, "SupplicantStaIfaceHalHidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 604
    const-string v0, "removeInterface"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 605
    monitor-exit v4

    return v5

    .line 616
    :goto_89
    monitor-exit v4
    :try_end_8a
    .catchall {:try_start_34 .. :try_end_8a} :catchall_36

    throw p0
.end method

.method private removeNetwork(Ljava/lang/String;I)Z
    .registers 5

    .line 1463
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1465
    :try_start_3
    const-string v1, "removeNetwork"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 1466
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_24

    .line 1468
    :cond_10
    :try_start_10
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;->removeNetwork(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 1469
    const-string p2, "removeNetwork"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_1c
    .catchall {:try_start_10 .. :try_end_1a} :catchall_e

    :try_start_1a
    monitor-exit v0

    return p0

    :catch_1c
    move-exception p1

    .line 1471
    const-string p2, "removeNetwork"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1472
    monitor-exit v0

    return v1

    .line 1474
    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_1a .. :try_end_25} :catchall_e

    throw p0
.end method

.method private removeRxFilter(Ljava/lang/String;B)Z
    .registers 5

    .line 2276
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2278
    :try_start_3
    const-string v1, "removeRxFilter"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 2279
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_24

    .line 2281
    :cond_10
    :try_start_10
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;->removeRxFilter(B)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 2282
    const-string p2, "removeRxFilter"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_1c
    .catchall {:try_start_10 .. :try_end_1a} :catchall_e

    :try_start_1a
    monitor-exit v0

    return p0

    :catch_1c
    move-exception p1

    .line 2284
    const-string p2, "removeRxFilter"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2285
    monitor-exit v0

    return v1

    .line 2287
    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_1a .. :try_end_25} :catchall_e

    throw p0
.end method

.method public static serviceDeclared()Z
    .registers 4

    const/4 v0, 0x0

    .line 766
    :try_start_1
    invoke-static {}, Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;->getService()Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    move-result-object v1

    .line 767
    const-string v2, "android.hardware.wifi.supplicant@1.0::ISupplicant"

    .line 768
    const-string v3, "default"

    invoke-interface {v1, v2, v3}, Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;->getTransport(Ljava/lang/String;Ljava/lang/String;)B

    move-result v1
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_d} :catch_11

    if-eqz v1, :cond_10

    const/4 v0, 0x1

    :cond_10
    return v0

    .line 774
    :catch_11
    const-string v1, "SupplicantStaIfaceHalHidlImpl"

    const-string v2, "Unable to check for existence of HIDL service."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method private setBtCoexistenceMode(Ljava/lang/String;B)Z
    .registers 5

    .line 2321
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2323
    :try_start_3
    const-string v1, "setBtCoexistenceMode"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 2324
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_24

    .line 2326
    :cond_10
    :try_start_10
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;->setBtCoexistenceMode(B)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 2327
    const-string p2, "setBtCoexistenceMode"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_1c
    .catchall {:try_start_10 .. :try_end_1a} :catchall_e

    :try_start_1a
    monitor-exit v0

    return p0

    :catch_1c
    move-exception p1

    .line 2329
    const-string p2, "setBtCoexistenceMode"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2330
    monitor-exit v0

    return v1

    .line 2332
    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_1a .. :try_end_25} :catchall_e

    throw p0
.end method

.method private setConcurrencyPriority(I)Z
    .registers 5

    .line 2736
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2738
    :try_start_3
    const-string v1, "setConcurrencyPriority"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 2740
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;

    invoke-interface {v1, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;->setConcurrencyPriority(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 2741
    const-string v1, "setConcurrencyPriority"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_1e
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    :try_start_1c
    monitor-exit v0

    return p0

    :catch_1e
    move-exception p1

    .line 2743
    const-string v1, "setConcurrencyPriority"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2744
    monitor-exit v0

    return v2

    .line 2746
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_e

    throw p0
.end method

.method private setCountryCode(Ljava/lang/String;[B)Z
    .registers 5

    .line 2397
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2399
    :try_start_3
    const-string v1, "setCountryCode"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 2400
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_24

    .line 2402
    :cond_10
    :try_start_10
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;->setCountryCode([B)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 2403
    const-string p2, "setCountryCode"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_1c
    .catchall {:try_start_10 .. :try_end_1a} :catchall_e

    :try_start_1a
    monitor-exit v0

    return p0

    :catch_1c
    move-exception p1

    .line 2405
    const-string p2, "setCountryCode"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2406
    monitor-exit v0

    return v1

    .line 2408
    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_1a .. :try_end_25} :catchall_e

    throw p0
.end method

.method private setDebugParams(IZZ)Z
    .registers 7

    .line 2703
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2705
    :try_start_3
    const-string v1, "setDebugParams"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v2

    :catchall_e
    move-exception p0

    goto :goto_26

    .line 2707
    :cond_10
    :try_start_10
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;

    .line 2708
    invoke-interface {v1, p1, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;->setDebugParams(IZZ)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 2709
    const-string p2, "setDebugParams"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1c} :catch_1e
    .catchall {:try_start_10 .. :try_end_1c} :catchall_e

    :try_start_1c
    monitor-exit v0

    return p0

    :catch_1e
    move-exception p1

    .line 2711
    const-string p2, "setDebugParams"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2712
    monitor-exit v0

    return v2

    .line 2714
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_e

    throw p0
.end method

.method private setupStaIface(Ljava/lang/String;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;
    .registers 5

    .line 415
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getStaIfaceMockable(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p2

    .line 418
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->trySetupStaIfaceV1_1(Ljava/lang/String;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 419
    const-string p0, "Newer HAL is found, skip V1_0 remaining init flow."

    invoke-static {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logd(Ljava/lang/String;)V

    return-object p2

    .line 423
    :cond_10
    new-instance v0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallback;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallback;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Ljava/lang/String;)V

    .line 424
    invoke-direct {p0, p2, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->registerCallback(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback;)Z

    move-result v1

    if-eqz v1, :cond_21

    .line 428
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mISupplicantStaIfaceCallbacks:Ljava/util/Map;

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p2

    .line 425
    :cond_21
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Init StaIface V1_0 failed."

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private supplicantServiceDiedHandler(J)V
    .registers 6

    .line 658
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 659
    :try_start_3
    iget-wide v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mDeathRecipientCookie:J

    cmp-long p1, v1, p1

    if-eqz p1, :cond_14

    .line 660
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string p1, "Ignoring stale death recipient notification"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 661
    monitor-exit v0

    return-void

    :catchall_12
    move-exception p0

    goto :goto_27

    .line 663
    :cond_14
    const-string p1, "SupplicantStaIfaceHalHidlImpl"

    const-string p2, "Handling service death"

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 664
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->clearState()V

    .line 665
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mDeathEventHandler:Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;

    if-eqz p0, :cond_25

    .line 666
    invoke-interface {p0}, Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;->onDeath()V

    .line 668
    :cond_25
    monitor-exit v0

    return-void

    :goto_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_3 .. :try_end_28} :catchall_12

    throw p0
.end method

.method private terminate_V1_1()V
    .registers 4

    .line 722
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 724
    :try_start_3
    const-string v1, "terminate"

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantAndLogFailure(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_f

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_d

    return-void

    :catchall_d
    move-exception p0

    goto :goto_28

    .line 726
    :cond_f
    :try_start_f
    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getSupplicantMockableV1_1()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicant;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicant;->terminate()V
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_f .. :try_end_16} :catch_19
    .catch Ljava/util/NoSuchElementException; {:try_start_f .. :try_end_16} :catch_17
    .catchall {:try_start_f .. :try_end_16} :catchall_d

    goto :goto_26

    :catch_17
    move-exception v1

    goto :goto_1b

    :catch_19
    move-exception v1

    goto :goto_21

    .line 730
    :goto_1b
    :try_start_1b
    const-string v2, "terminate"

    invoke-direct {p0, v1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleNoSuchElementException(Ljava/util/NoSuchElementException;Ljava/lang/String;)V

    goto :goto_26

    .line 728
    :goto_21
    const-string v2, "terminate"

    invoke-direct {p0, v1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 732
    :goto_26
    monitor-exit v0

    return-void

    :goto_28
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_1b .. :try_end_29} :catchall_d

    throw p0
.end method

.method private trySetupStaIfaceV1_1(Ljava/lang/String;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;)Z
    .registers 5

    .line 380
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->isV1_1()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 383
    :cond_8
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->trySetupStaIfaceV1_2(Ljava/lang/String;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_15

    .line 384
    const-string p0, "Newer HAL is found, skip V1_1 remaining init flow."

    invoke-static {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logd(Ljava/lang/String;)V

    return v1

    .line 388
    :cond_15
    new-instance v0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_1;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_1;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Ljava/lang/String;)V

    .line 390
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getStaIfaceMockableV1_1(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicantStaIface;

    move-result-object p2

    invoke-direct {p0, p2, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->registerCallbackV1_1(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicantStaIface;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicantStaIfaceCallback;)Z

    move-result p2

    if-eqz p2, :cond_2a

    .line 394
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mISupplicantStaIfaceCallbacks:Ljava/util/Map;

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return v1

    .line 391
    :cond_2a
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Init StaIface V1_1 failed."

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private trySetupStaIfaceV1_2(Ljava/lang/String;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;)Z
    .registers 5

    .line 360
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->isV1_2()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 363
    :cond_8
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->trySetupStaIfaceV1_3(Ljava/lang/String;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_15

    .line 364
    const-string p0, "Newer HAL is found, skip V1_2 remaining init flow."

    invoke-static {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logd(Ljava/lang/String;)V

    return v1

    .line 368
    :cond_15
    new-instance v0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_2;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_2;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Ljava/lang/String;)V

    .line 370
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getStaIfaceMockableV1_2(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaIface;

    move-result-object p2

    invoke-direct {p0, p2, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->registerCallbackV1_2(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaIface;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaIfaceCallback;)Z

    move-result p2

    if-eqz p2, :cond_2a

    .line 374
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mISupplicantStaIfaceCallbacks:Ljava/util/Map;

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return v1

    .line 371
    :cond_2a
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Init StaIface V1_2 failed."

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private trySetupStaIfaceV1_3(Ljava/lang/String;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;)Z
    .registers 5

    .line 341
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->isV1_3()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 344
    :cond_8
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->trySetupStaIfaceV1_4(Ljava/lang/String;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_15

    .line 345
    const-string p0, "Newer HAL is found, skip V1_3 remaining init flow."

    invoke-static {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logd(Ljava/lang/String;)V

    return v1

    .line 348
    :cond_15
    new-instance v0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Ljava/lang/String;)V

    .line 350
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getStaIfaceMockableV1_3(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIface;

    move-result-object p2

    invoke-direct {p0, p2, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->registerCallbackV1_3(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIface;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIfaceCallback;)Z

    move-result p2

    if-eqz p2, :cond_2a

    .line 354
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mISupplicantStaIfaceCallbacks:Ljava/util/Map;

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return v1

    .line 351
    :cond_2a
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Init StaIface V1_3 failed."

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private trySetupStaIfaceV1_4(Ljava/lang/String;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;)Z
    .registers 4

    .line 327
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->isV1_4()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 329
    :cond_8
    new-instance v0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_4;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_4;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Ljava/lang/String;)V

    .line 331
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getStaIfaceMockableV1_4(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIface;

    move-result-object p2

    invoke-direct {p0, p2, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->registerCallbackV1_4(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIface;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback;)Z

    move-result p2

    if-eqz p2, :cond_1e

    .line 335
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mISupplicantStaIfaceCallbacks:Ljava/util/Map;

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x1

    return p0

    .line 332
    :cond_1e
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Init StaIface V1_4 failed."

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public addDppPeerUri(Ljava/lang/String;Ljava/lang/String;)I
    .registers 8

    .line 3458
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v0, v1}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 3459
    new-instance v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 3461
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->isV1_2()Z

    move-result v3

    const-string v4, "SupplicantStaIfaceHalHidlImpl"

    if-nez v3, :cond_1f

    .line 3462
    const-string p0, "Method addDppPeerUri is not supported in existing HAL"

    invoke-static {v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 3466
    :cond_1f
    const-string v3, "addDppPeerUri"

    invoke-direct {p0, p1, v3}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_28

    return v2

    .line 3473
    :cond_28
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getStaIfaceMockableV1_2(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_34

    .line 3476
    const-string p0, "addDppPeerUri: ISupplicantStaIface is null"

    invoke-static {v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 3483
    :cond_34
    :try_start_34
    new-instance v4, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0, v0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {p1, p2, v4}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaIface;->addDppPeerUri(Ljava/lang/String;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaIface$addDppPeerUriCallback;)V
    :try_end_3c
    .catch Landroid/os/RemoteException; {:try_start_34 .. :try_end_3c} :catch_45

    .line 3496
    iget-object p0, v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :catch_45
    move-exception p1

    .line 3492
    invoke-direct {p0, p1, v3}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v2
.end method

.method public addHlpReq(Ljava/lang/String;[B[B)Z
    .registers 7

    .line 2459
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2461
    :try_start_3
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->isV1_3()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3d

    .line 2462
    const-string v1, "filsHlpAddRequest"

    .line 2463
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_16

    .line 2465
    monitor-exit v0

    return v2

    :catchall_14
    move-exception p0

    goto :goto_46

    .line 2470
    :cond_16
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getStaIfaceMockableV1_3(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_25

    .line 2473
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string p1, "filsHlpAddRequest: ISupplicantStaIface is null, cannot addHlpReq"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2475
    monitor-exit v0
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_14

    return v2

    .line 2478
    :cond_25
    :try_start_25
    invoke-static {p3}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayToArrayList([B)Ljava/util/ArrayList;

    move-result-object p3

    .line 2479
    invoke-interface {p1, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIface;->filsHlpAddRequest([BLjava/util/ArrayList;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 2480
    const-string p2, "filsHlpAddRequest"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_25 .. :try_end_33} :catch_35
    .catchall {:try_start_25 .. :try_end_33} :catchall_14

    :try_start_33
    monitor-exit v0

    return p0

    :catch_35
    move-exception p1

    .line 2482
    const-string p2, "filsHlpAddRequest"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2483
    monitor-exit v0

    return v2

    .line 2486
    :cond_3d
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string p1, "Method filsHlpAddRequest is not supported in existing HAL"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2487
    monitor-exit v0

    return v2

    .line 2489
    :goto_46
    monitor-exit v0
    :try_end_47
    .catchall {:try_start_33 .. :try_end_47} :catchall_14

    throw p0
.end method

.method protected addPmkCacheEntry(Ljava/lang/String;IJLjava/util/ArrayList;)V
    .registers 16

    .line 2944
    const-string v1, "SupplicantStaIfaceHalHidlImpl"

    const-string v0, "Cannot add PMK cache for "

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getMacAddress(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 2946
    :try_start_8
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mPmkCacheManager:Lcom/android/server/wifi/PmkCacheManager;

    invoke-static {v2}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v4

    const/4 v6, 0x0

    move v5, p2

    move-wide v7, p3

    move-object v9, p5

    invoke-virtual/range {v3 .. v9}, Lcom/android/server/wifi/PmkCacheManager;->add(Landroid/net/MacAddress;ILandroid/net/MacAddress;JLjava/util/ArrayList;)Z

    move-result p0

    if-nez p0, :cond_2b

    .line 2948
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_27
    .catch Ljava/lang/IllegalArgumentException; {:try_start_8 .. :try_end_27} :catch_28

    return-void

    :catch_28
    move-exception v0

    move-object p0, v0

    goto :goto_2c

    :cond_2b
    return-void

    .line 2951
    :goto_2c
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Cannot add PMK cache: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public addRxFilter(Ljava/lang/String;I)Z
    .registers 7

    .line 2217
    const-string v0, "Invalid Rx Filter type: "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x0

    if-eqz p2, :cond_21

    const/4 v3, 0x1

    if-eq p2, v3, :cond_20

    .line 2227
    :try_start_b
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2228
    monitor-exit v1

    return v2

    :catchall_1e
    move-exception p0

    goto :goto_27

    :cond_20
    move v2, v3

    .line 2230
    :cond_21
    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->addRxFilter(Ljava/lang/String;B)Z

    move-result p0

    monitor-exit v1

    return p0

    .line 2231
    :goto_27
    monitor-exit v1
    :try_end_28
    .catchall {:try_start_b .. :try_end_28} :catchall_1e

    throw p0
.end method

.method public connectToFallbackSsid(Ljava/lang/String;)Z
    .registers 10

    .line 1019
    const-string v0, "connectToFallbackSsid "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1020
    :try_start_5
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mCurrentNetworkFallbackSsids:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    const/4 v3, 0x0

    if-eqz v2, :cond_66

    .line 1021
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_17

    goto :goto_66

    .line 1028
    :cond_17
    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mCurrentNetworkFallbackSsidIndex:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, p1, v5}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v5, 0x1

    add-int/2addr v4, v5

    .line 1029
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    if-lt v4, v6, :cond_30

    move v4, v3

    .line 1032
    :cond_30
    iget-object v6, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mCurrentNetworkFallbackSsidIndex:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, p1, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1033
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/WifiSsid;

    .line 1034
    const-string v6, "SupplicantStaIfaceHalHidlImpl"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " at index "

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1035
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getCurrentNetworkLocalConfig(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    invoke-direct {p0, p1, v0, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->connectToNetwork(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiSsid;)Z

    if-eqz v4, :cond_62

    move v3, v5

    .line 1036
    :cond_62
    monitor-exit v1

    return v3

    :catchall_64
    move-exception p0

    goto :goto_68

    .line 1022
    :cond_66
    :goto_66
    monitor-exit v1

    return v3

    .line 1037
    :goto_68
    monitor-exit v1
    :try_end_69
    .catchall {:try_start_5 .. :try_end_69} :catchall_64

    throw p0
.end method

.method public connectToNetwork(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;)Z
    .registers 4

    const/4 v0, 0x0

    .line 991
    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->connectToNetwork(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;Landroid/net/wifi/WifiSsid;)Z

    move-result p0

    return p0
.end method

.method public deregisterDeathHandler()Z
    .registers 3

    .line 636
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mDeathEventHandler:Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;

    if-nez v0, :cond_b

    .line 637
    const-string v0, "SupplicantStaIfaceHalHidlImpl"

    const-string v1, "No Death handler present"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b
    const/4 v0, 0x0

    .line 639
    iput-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mDeathEventHandler:Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;

    const/4 p0, 0x1

    return p0
.end method

.method public disableCurrentNetwork(Ljava/lang/String;)Z
    .registers 6

    .line 1262
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1263
    :try_start_3
    const-string v1, "disableCurrentNetwork"

    .line 1264
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaNetworkAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;

    move-result-object v1

    if-nez v1, :cond_10

    const/4 p0, 0x0

    .line 1265
    monitor-exit v0

    return p0

    :catchall_e
    move-exception p0

    goto :goto_27

    .line 1266
    :cond_10
    const-string v2, "SupplicantStaIfaceHalHidlImpl"

    const-string v3, "Remove fallback ssids to avoid endless loop"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1267
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mCurrentNetworkFallbackSsids:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1268
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mCurrentNetworkFallbackSsidIndex:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1269
    invoke-virtual {v1}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->disable()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1270
    :goto_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_3 .. :try_end_28} :catchall_e

    throw p0
.end method

.method public disconnect(Ljava/lang/String;)Z
    .registers 5

    .line 1875
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1877
    :try_start_3
    const-string v1, "disconnect"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 1878
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_24

    .line 1880
    :cond_10
    :try_start_10
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;->disconnect()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 1881
    const-string v2, "disconnect"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_1c
    .catchall {:try_start_10 .. :try_end_1a} :catchall_e

    :try_start_1a
    monitor-exit v0

    return p0

    :catch_1c
    move-exception p1

    .line 1883
    const-string v2, "disconnect"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1884
    monitor-exit v0

    return v1

    .line 1886
    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_1a .. :try_end_25} :catchall_e

    throw p0
.end method

.method public dump(Ljava/io/PrintWriter;)V
    .registers 5

    .line 4001
    const-string v0, "Dump of SupplicantStaIfaceHalHidlImpl"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4002
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Service Version: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getServiceVersion()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4003
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mISupplicant: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;

    if-eqz v1, :cond_27

    const/4 v1, 0x1

    goto :goto_28

    :cond_27
    const/4 v1, 0x0

    :goto_28
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4004
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ifaces: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mISupplicantStaIfaces:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public enableAutoReconnect(Ljava/lang/String;Z)Z
    .registers 5

    .line 2671
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2673
    :try_start_3
    const-string v1, "enableAutoReconnect"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 2674
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_24

    .line 2676
    :cond_10
    :try_start_10
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;->enableAutoReconnect(Z)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 2677
    const-string p2, "enableAutoReconnect"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_1c
    .catchall {:try_start_10 .. :try_end_1a} :catchall_e

    :try_start_1a
    monitor-exit v0

    return p0

    :catch_1c
    move-exception p1

    .line 2679
    const-string p2, "enableAutoReconnect"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2680
    monitor-exit v0

    return v1

    .line 2682
    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_1a .. :try_end_25} :catchall_e

    throw p0
.end method

.method public enableVerboseLogging(ZZ)V
    .registers 4

    .line 224
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 225
    :try_start_3
    iput-boolean p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mVerboseLoggingEnabled:Z

    .line 226
    iput-boolean p2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mVerboseHalLoggingEnabled:Z

    .line 227
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->setLogLevel(Z)Z

    .line 228
    monitor-exit v0

    return-void

    :catchall_c
    move-exception p0

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw p0
.end method

.method public flushAllHlp(Ljava/lang/String;)Z
    .registers 5

    .line 2418
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2420
    :try_start_3
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->isV1_3()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_39

    .line 2421
    const-string v1, "filsHlpFlushRequest"

    .line 2422
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_16

    .line 2424
    monitor-exit v0

    return v2

    :catchall_14
    move-exception p0

    goto :goto_42

    .line 2429
    :cond_16
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getStaIfaceMockableV1_3(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_25

    .line 2432
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string p1, "filsHlpFlushRequest: ISupplicantStaIface is null, cannot flushAllHlp"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2434
    monitor-exit v0
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_14

    return v2

    .line 2437
    :cond_25
    :try_start_25
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIface;->filsHlpFlushRequest()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 2438
    const-string v1, "filsHlpFlushRequest"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_25 .. :try_end_2f} :catch_31
    .catchall {:try_start_25 .. :try_end_2f} :catchall_14

    :try_start_2f
    monitor-exit v0

    return p0

    :catch_31
    move-exception p1

    .line 2440
    const-string v1, "filsHlpFlushRequest"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2441
    monitor-exit v0

    return v2

    .line 2444
    :cond_39
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string p1, "Method filsHlpFlushRequest is not supported in existing HAL"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2445
    monitor-exit v0

    return v2

    .line 2447
    :goto_42
    monitor-exit v0
    :try_end_43
    .catchall {:try_start_2f .. :try_end_43} :catchall_14

    throw p0
.end method

.method public generateDppBootstrapInfoForResponder(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/android/server/wifi/WifiNative$DppBootstrapQrCodeInfo;
    .registers 8

    .line 3678
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v0, v1}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 3679
    new-instance v0, Lcom/android/server/wifi/WifiNative$DppBootstrapQrCodeInfo;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiNative$DppBootstrapQrCodeInfo;-><init>()V

    .line 3682
    const-string v1, "generateDppBootstrapInfoForResponder"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_15

    return-object v0

    .line 3689
    :cond_15
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getStaIfaceMockableV1_4(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_23

    .line 3692
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string p1, "generateDppBootstrapInfoForResponder: SupplicantStaIface V1.4 is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 3700
    :cond_23
    :try_start_23
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object p2

    .line 3701
    invoke-direct {p0, p4}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->frameworkToHidlDppCurve(I)I

    move-result p4

    new-instance v2, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Lcom/android/server/wifi/WifiNative$DppBootstrapQrCodeInfo;)V

    .line 3699
    invoke-interface {p1, p2, p3, p4, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIface;->generateDppBootstrapInfoForResponder([BLjava/lang/String;ILcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIface$generateDppBootstrapInfoForResponderCallback;)V
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_23 .. :try_end_33} :catch_34

    return-object v0

    :catch_34
    move-exception p1

    .line 3713
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return-object v0
.end method

.method public getAdvancedCapabilities(Ljava/lang/String;)Ljava/util/BitSet;
    .registers 5

    .line 2980
    new-instance v0, Ljava/util/BitSet;

    invoke-direct {v0}, Ljava/util/BitSet;-><init>()V

    .line 2981
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getKeyMgmtCapabilities(Ljava/lang/String;)I

    move-result p1

    and-int/lit16 v1, p1, 0x400

    .line 2983
    const-string v2, "SupplicantStaIfaceHalHidlImpl"

    if-eqz v1, :cond_1d

    const/16 v1, 0x1b

    .line 2985
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    .line 2987
    iget-boolean v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_1d

    .line 2988
    const-string v1, "getAdvancedCapabilities: SAE supported"

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1d
    const/high16 v1, 0x20000

    and-int/2addr v1, p1

    if-eqz v1, :cond_30

    const/16 v1, 0x1c

    .line 2994
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    .line 2996
    iget-boolean v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_30

    .line 2997
    const-string v1, "getAdvancedCapabilities: SUITE_B supported"

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_30
    const/high16 v1, 0x400000

    and-int/2addr v1, p1

    if-eqz v1, :cond_43

    const/16 v1, 0x1d

    .line 3003
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    .line 3005
    iget-boolean v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_43

    .line 3006
    const-string v1, "getAdvancedCapabilities: OWE supported"

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_43
    const/high16 v1, 0x800000

    and-int/2addr v1, p1

    if-eqz v1, :cond_6a

    const/16 v1, 0x1f

    .line 3012
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    .line 3014
    iget-boolean v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_56

    .line 3015
    const-string v1, "getAdvancedCapabilities: DPP supported"

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3017
    :cond_56
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->isV1_4()Z

    move-result v1

    if-eqz v1, :cond_6a

    const/16 v1, 0x2f

    .line 3018
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    .line 3019
    iget-boolean v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_6a

    .line 3020
    const-string v1, "getAdvancedCapabilities: DPP ENROLLEE RESPONDER supported"

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3025
    :cond_6a
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->isV1_4()Z

    move-result v1

    if-eqz v1, :cond_88

    const/16 v1, 0x30

    .line 3026
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    const/16 v1, 0x33

    .line 3027
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    .line 3028
    iget-boolean v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_88

    .line 3029
    const-string v1, "getAdvancedCapabilities: Passpoint T&C supported"

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3030
    const-string v1, "getAdvancedCapabilities: RFC 7542 decorated identity supported"

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_88
    and-int/lit16 v1, p1, 0x1000

    if-eqz v1, :cond_9a

    const/16 v1, 0x25

    .line 3036
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    .line 3038
    iget-boolean v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_9a

    .line 3039
    const-string v1, "getAdvancedCapabilities: WAPI supported"

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9a
    const/high16 v1, 0x40000

    and-int/2addr v1, p1

    if-eqz v1, :cond_ad

    const/16 v1, 0x26

    .line 3045
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    .line 3047
    iget-boolean v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_ad

    .line 3048
    const-string v1, "getAdvancedCapabilities: FILS_SHA256 supported"

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_ad
    const/high16 v1, 0x80000

    and-int/2addr v1, p1

    if-eqz v1, :cond_c0

    const/16 v1, 0x27

    .line 3053
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    .line 3055
    iget-boolean v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_c0

    .line 3056
    const-string v1, "getAdvancedCapabilities: FILS_SHA384 supported"

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3060
    :cond_c0
    iget-boolean p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_d5

    .line 3061
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "getAdvancedCapabilities: Capability flags = "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_d5
    return-object v0
.end method

.method public getConnectionCapabilities(Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;
    .registers 4

    .line 3357
    new-instance v0, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;-><init>()V

    .line 3358
    const-string v1, "getConnectionCapabilities"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_e

    return-object v0

    .line 3362
    :cond_e
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->isV1_4()Z

    move-result v1

    if-eqz v1, :cond_19

    .line 3363
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getConnectionCapabilities_1_4(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;)Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;

    move-result-object p0

    return-object p0

    .line 3364
    :cond_19
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->isV1_3()Z

    move-result v1

    if-eqz v1, :cond_24

    .line 3365
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getConnectionCapabilities_1_3(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;)Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;

    move-result-object p0

    return-object p0

    .line 3367
    :cond_24
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string p1, "Method getConnectionCapabilities is not supported in existing HAL"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method public getConnectionMloLinksInfo(Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$ConnectionMloLinksInfo;
    .registers 2

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getCurrentNetworkEapAnonymousIdentity(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 1312
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1313
    :try_start_3
    const-string v1, "getCurrentNetworkEapAnonymousIdentity"

    .line 1314
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaNetworkAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;

    move-result-object p0

    if-nez p0, :cond_10

    const/4 p0, 0x0

    .line 1316
    monitor-exit v0

    return-object p0

    :catchall_e
    move-exception p0

    goto :goto_16

    .line 1317
    :cond_10
    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->fetchEapAnonymousIdentity()Ljava/lang/String;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 1318
    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_e

    throw p0
.end method

.method protected getCurrentNetworkId(Ljava/lang/String;)I
    .registers 3

    .line 316
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 317
    :try_start_3
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getCurrentNetworkLocalConfig(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    if-nez p0, :cond_e

    const/4 p0, -0x1

    .line 319
    monitor-exit v0

    return p0

    :catchall_c
    move-exception p0

    goto :goto_12

    .line 321
    :cond_e
    iget p0, p0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    monitor-exit v0

    return p0

    .line 322
    :goto_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_c

    throw p0
.end method

.method protected getCurrentNetworkLocalConfig(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;
    .registers 2

    .line 939
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mCurrentNetworkLocalConfigs:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/WifiConfiguration;

    return-object p0
.end method

.method public getCurrentNetworkSecurityParams(Ljava/lang/String;)Landroid/net/wifi/SecurityParams;
    .registers 2

    .line 3986
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getCurrentNetworkLocalConfig(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    if-nez p0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 3992
    :cond_8
    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidateSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object p0

    return-object p0
.end method

.method protected getDppCallback()Lcom/android/server/wifi/WifiNative$DppEventCallback;
    .registers 1

    .line 3805
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mDppCallback:Lcom/android/server/wifi/WifiNative$DppEventCallback;

    return-object p0
.end method

.method public getMacAddress(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 2147
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2149
    :try_start_3
    const-string v1, "getMacAddress"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_10

    const/4 p0, 0x0

    .line 2150
    monitor-exit v0

    return-object p0

    :catchall_e
    move-exception p0

    goto :goto_2a

    .line 2151
    :cond_10
    new-instance v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v1}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_e

    .line 2153
    :try_start_15
    new-instance v2, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {p1, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;->getMacAddress(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface$getMacAddressCallback;)V
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_1d} :catch_1e
    .catchall {:try_start_15 .. :try_end_1d} :catchall_e

    goto :goto_24

    :catch_1e
    move-exception p1

    .line 2160
    :try_start_1f
    const-string v2, "getMacAddress"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2162
    :goto_24
    iget-object p0, v1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    monitor-exit v0

    return-object p0

    .line 2163
    :goto_2a
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_1f .. :try_end_2b} :catchall_e

    throw p0
.end method

.method protected getServiceManagerMockable()Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;
    .registers 2

    .line 783
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter p0

    .line 784
    :try_start_3
    invoke-static {}, Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;->getService()Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    move-result-object v0

    monitor-exit p0

    return-object v0

    :catchall_9
    move-exception v0

    .line 785
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw v0
.end method

.method public getSignalPollResults(Ljava/lang/String;)Lcom/android/server/wifi/WifiSignalPollResults;
    .registers 2

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method protected getStaIfaceMockable(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;
    .registers 2

    .line 812
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter p0

    .line 813
    :try_start_3
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;->asBinder()Landroid/os/IHwBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;->asInterface(Landroid/os/IHwBinder;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    monitor-exit p0

    return-object p1

    :catchall_d
    move-exception p1

    .line 814
    monitor-exit p0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw p1
.end method

.method protected getStaIfaceMockableV1_1(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicantStaIface;
    .registers 2

    .line 819
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter p0

    .line 821
    :try_start_3
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;->asBinder()Landroid/os/IHwBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicantStaIface;->asInterface(Landroid/os/IHwBinder;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicantStaIface;

    move-result-object p1

    monitor-exit p0

    return-object p1

    :catchall_d
    move-exception p1

    .line 822
    monitor-exit p0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw p1
.end method

.method protected getStaIfaceMockableV1_2(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaIface;
    .registers 2

    .line 827
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter p0

    .line 829
    :try_start_3
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;->asBinder()Landroid/os/IHwBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaIface;->asInterface(Landroid/os/IHwBinder;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaIface;

    move-result-object p1

    monitor-exit p0

    return-object p1

    :catchall_d
    move-exception p1

    .line 830
    monitor-exit p0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw p1
.end method

.method protected getStaIfaceMockableV1_3(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIface;
    .registers 2

    .line 835
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter p0

    .line 837
    :try_start_3
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;->asBinder()Landroid/os/IHwBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIface;->asInterface(Landroid/os/IHwBinder;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIface;

    move-result-object p1

    monitor-exit p0

    return-object p1

    :catchall_d
    move-exception p1

    .line 838
    monitor-exit p0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw p1
.end method

.method protected getStaIfaceMockableV1_4(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIface;
    .registers 2

    .line 843
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter p0

    .line 845
    :try_start_3
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;->asBinder()Landroid/os/IHwBinder;

    move-result-object p1

    invoke-static {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIface;->asInterface(Landroid/os/IHwBinder;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIface;

    move-result-object p1

    monitor-exit p0

    return-object p1

    :catchall_d
    move-exception p1

    .line 846
    monitor-exit p0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw p1
.end method

.method protected getStaNetworkMockable(Ljava/lang/String;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;)Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;
    .registers 12

    .line 1487
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1488
    :try_start_3
    new-instance v2, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;

    iget-object v5, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mContext:Landroid/content/Context;

    iget-object v6, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v7, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 1491
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getAdvancedCapabilities(Ljava/lang/String;)Ljava/util/BitSet;

    move-result-object v8

    move-object v4, p1

    move-object v3, p2

    invoke-direct/range {v2 .. v8}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;-><init>(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaNetwork;Ljava/lang/String;Landroid/content/Context;Lcom/android/server/wifi/WifiMonitor;Lcom/android/server/wifi/WifiGlobals;Ljava/util/BitSet;)V

    .line 1493
    iget-boolean p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mVerboseLoggingEnabled:Z

    iget-boolean p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mVerboseHalLoggingEnabled:Z

    invoke-virtual {v2, p1, p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->enableVerboseLogging(ZZ)V

    .line 1495
    monitor-exit v1

    return-object v2

    :catchall_1d
    move-exception v0

    move-object p0, v0

    .line 1496
    monitor-exit v1
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_1d

    throw p0
.end method

.method protected getSupplicantMockable()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;
    .registers 3

    .line 789
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter p0

    const/4 v0, 0x1

    .line 790
    :try_start_4
    invoke-static {v0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;->getService(Z)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 794
    monitor-exit p0

    return-object v0

    :catchall_c
    move-exception v0

    goto :goto_16

    .line 792
    :cond_e
    new-instance v0, Ljava/util/NoSuchElementException;

    const-string v1, "Cannot get ISupplicant default service."

    invoke-direct {v0, v1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 795
    :goto_16
    monitor-exit p0
    :try_end_17
    .catchall {:try_start_4 .. :try_end_17} :catchall_c

    throw v0
.end method

.method protected getSupplicantMockableV1_1()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicant;
    .registers 3

    .line 800
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 803
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getSupplicantMockable()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;

    move-result-object p0

    .line 802
    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicant;->castFrom(Landroid/os/IHwInterface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicant;

    move-result-object p0

    if-eqz p0, :cond_11

    .line 807
    monitor-exit v0

    return-object p0

    :catchall_f
    move-exception p0

    goto :goto_19

    .line 805
    :cond_11
    new-instance p0, Ljava/util/NoSuchElementException;

    const-string v1, "Cannot cast to V1.1 service."

    invoke-direct {p0, v1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 808
    :goto_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_f

    throw p0
.end method

.method public getWpaDriverFeatureSet(Ljava/lang/String;)Ljava/util/BitSet;
    .registers 5

    .line 3211
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 3212
    new-instance v0, Ljava/util/BitSet;

    invoke-direct {v0}, Ljava/util/BitSet;-><init>()V

    .line 3214
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->isV1_4()Z

    move-result v1

    const-string v2, "SupplicantStaIfaceHalHidlImpl"

    if-eqz v1, :cond_1c

    .line 3215
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getWpaDriverCapabilities_1_4(Ljava/lang/String;)Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    move-result-object p1

    goto :goto_26

    .line 3216
    :cond_1c
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->isV1_3()Z

    move-result v1

    if-eqz v1, :cond_8f

    .line 3217
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getWpaDriverCapabilities_1_3(Ljava/lang/String;)Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    move-result-object p1

    .line 3223
    :goto_26
    iget-object v1, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    and-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_5a

    const/16 v1, 0x23

    .line 3224
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    .line 3225
    iget-boolean v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_40

    .line 3226
    const-string v1, "getWpaDriverFeatureSet: MBO supported"

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3228
    :cond_40
    iget-object v1, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    and-int/lit8 v1, v1, 0x2

    if-eqz v1, :cond_5a

    const/16 v1, 0x24

    .line 3230
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    .line 3231
    iget-boolean v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_5a

    .line 3232
    const-string v1, "getWpaDriverFeatureSet: OCE supported"

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3237
    :cond_5a
    iget-object v1, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    and-int/lit8 v1, v1, 0x4

    if-eqz v1, :cond_74

    const/16 v1, 0x28

    .line 3239
    invoke-virtual {v0, v1}, Ljava/util/BitSet;->set(I)V

    .line 3240
    iget-boolean v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_74

    .line 3241
    const-string v1, "getWpaDriverFeatureSet: SAE-PK supported"

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3245
    :cond_74
    iget-object p1, p1, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    and-int/lit8 p1, p1, 0x8

    if-eqz p1, :cond_8e

    const/16 p1, 0x32

    .line 3247
    invoke-virtual {v0, p1}, Ljava/util/BitSet;->set(I)V

    .line 3248
    iget-boolean p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_8e

    .line 3249
    const-string p0, "getWpaDriverFeatureSet: WFD-R2 supported"

    invoke-static {v2, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8e
    return-object v0

    .line 3219
    :cond_8f
    const-string p0, "Method getWpaDriverFeatureSet is not supported in existing HAL"

    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3220
    new-instance p0, Ljava/util/BitSet;

    invoke-direct {p0}, Ljava/util/BitSet;-><init>()V

    return-object p0
.end method

.method public initialize()Z
    .registers 10

    .line 259
    const-string v0, "Exception while trying to register a listener for ISupplicant service: "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 260
    :try_start_5
    iget-boolean v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz v2, :cond_13

    .line 261
    const-string v2, "SupplicantStaIfaceHalHidlImpl"

    const-string v3, "Registering ISupplicant service ready callback."

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_13

    :catchall_11
    move-exception p0

    goto :goto_6f

    :cond_13
    :goto_13
    const/4 v2, 0x0

    .line 263
    iput-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;

    .line 264
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mISupplicantStaIfaces:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->clear()V

    .line 265
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mIServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    const/4 v4, 0x1

    if-eqz v3, :cond_22

    .line 268
    monitor-exit v1
    :try_end_21
    .catchall {:try_start_5 .. :try_end_21} :catchall_11

    return v4

    .line 271
    :cond_22
    :try_start_22
    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getServiceManagerMockable()Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    move-result-object v3

    iput-object v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mIServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    const/4 v5, 0x0

    if-nez v3, :cond_36

    .line 273
    const-string v2, "SupplicantStaIfaceHalHidlImpl"

    const-string v3, "Failed to get HIDL Service Manager"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_22 .. :try_end_32} :catch_34
    .catchall {:try_start_22 .. :try_end_32} :catchall_11

    .line 274
    :try_start_32
    monitor-exit v1
    :try_end_33
    .catchall {:try_start_32 .. :try_end_33} :catchall_11

    return v5

    :catch_34
    move-exception v2

    goto :goto_57

    .line 276
    :cond_36
    :try_start_36
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->linkToServiceManagerDeath()Z

    move-result v3
    :try_end_3a
    .catch Landroid/os/RemoteException; {:try_start_36 .. :try_end_3a} :catch_34
    .catchall {:try_start_36 .. :try_end_3a} :catchall_11

    if-nez v3, :cond_3e

    .line 277
    :try_start_3c
    monitor-exit v1
    :try_end_3d
    .catchall {:try_start_3c .. :try_end_3d} :catchall_11

    return v5

    .line 281
    :cond_3e
    :try_start_3e
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mIServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

    const-string v6, "android.hardware.wifi.supplicant@1.0::ISupplicant"

    const-string v7, ""

    iget-object v8, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mServiceNotificationCallback:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceNotification;

    invoke-interface {v3, v6, v7, v8}, Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;->registerForNotifications(Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceNotification;)Z

    move-result v3

    if-nez v3, :cond_6d

    .line 283
    const-string v3, "SupplicantStaIfaceHalHidlImpl"

    const-string v6, "Failed to register for notifications to android.hardware.wifi.supplicant@1.0::ISupplicant"

    invoke-static {v3, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 285
    iput-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mIServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;
    :try_end_55
    .catch Landroid/os/RemoteException; {:try_start_3e .. :try_end_55} :catch_34
    .catchall {:try_start_3e .. :try_end_55} :catchall_11

    .line 286
    :try_start_55
    monitor-exit v1

    return v5

    .line 289
    :goto_57
    const-string v3, "SupplicantStaIfaceHalHidlImpl"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 291
    iget-wide v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mDeathRecipientCookie:J

    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->supplicantServiceDiedHandler(J)V

    .line 293
    :cond_6d
    monitor-exit v1

    return v4

    .line 294
    :goto_6f
    monitor-exit v1
    :try_end_70
    .catchall {:try_start_55 .. :try_end_70} :catchall_11

    throw p0
.end method

.method public initiateAnqpQuery(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Ljava/util/ArrayList;)Z
    .registers 8

    .line 2024
    const-string v0, "Illegal argument "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2028
    :try_start_5
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object v2

    .line 2026
    invoke-direct {p0, p1, v2, p3, p4}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->initiateAnqpQuery(Ljava/lang/String;[BLjava/util/ArrayList;Ljava/util/ArrayList;)Z

    move-result p0
    :try_end_d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_d} :catch_11
    .catchall {:try_start_5 .. :try_end_d} :catchall_f

    :try_start_d
    monitor-exit v1

    return p0

    :catchall_f
    move-exception p0

    goto :goto_26

    :catch_11
    move-exception p0

    .line 2030
    const-string p1, "SupplicantStaIfaceHalHidlImpl"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2031
    monitor-exit v1

    const/4 p0, 0x0

    return p0

    .line 2033
    :goto_26
    monitor-exit v1
    :try_end_27
    .catchall {:try_start_d .. :try_end_27} :catchall_f

    throw p0
.end method

.method public initiateHs20IconQuery(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7

    .line 2112
    const-string v0, "Illegal argument "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2115
    :try_start_5
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object v2

    .line 2114
    invoke-direct {p0, p1, v2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->initiateHs20IconQuery(Ljava/lang/String;[BLjava/lang/String;)Z

    move-result p0
    :try_end_d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_d} :catch_11
    .catchall {:try_start_5 .. :try_end_d} :catchall_f

    :try_start_d
    monitor-exit v1

    return p0

    :catchall_f
    move-exception p0

    goto :goto_26

    :catch_11
    move-exception p0

    .line 2117
    const-string p1, "SupplicantStaIfaceHalHidlImpl"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2118
    monitor-exit v1

    const/4 p0, 0x0

    return p0

    .line 2120
    :goto_26
    monitor-exit v1
    :try_end_27
    .catchall {:try_start_d .. :try_end_27} :catchall_f

    throw p0
.end method

.method public initiateTdlsDiscover(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 1919
    const-string v0, "Illegal argument "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1922
    :try_start_5
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object v2

    .line 1921
    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->initiateTdlsDiscover(Ljava/lang/String;[B)Z

    move-result p0
    :try_end_d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_d} :catch_11
    .catchall {:try_start_5 .. :try_end_d} :catchall_f

    :try_start_d
    monitor-exit v1

    return p0

    :catchall_f
    move-exception p0

    goto :goto_26

    :catch_11
    move-exception p0

    .line 1924
    const-string p1, "SupplicantStaIfaceHalHidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1925
    monitor-exit v1

    const/4 p0, 0x0

    return p0

    .line 1927
    :goto_26
    monitor-exit v1
    :try_end_27
    .catchall {:try_start_d .. :try_end_27} :catchall_f

    throw p0
.end method

.method public initiateTdlsSetup(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 1953
    const-string v0, "Illegal argument "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1955
    :try_start_5
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object v2

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->initiateTdlsSetup(Ljava/lang/String;[B)Z

    move-result p0
    :try_end_d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_d} :catch_11
    .catchall {:try_start_5 .. :try_end_d} :catchall_f

    :try_start_d
    monitor-exit v1

    return p0

    :catchall_f
    move-exception p0

    goto :goto_26

    :catch_11
    move-exception p0

    .line 1957
    const-string p1, "SupplicantStaIfaceHalHidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1958
    monitor-exit v1

    const/4 p0, 0x0

    return p0

    .line 1960
    :goto_26
    monitor-exit v1
    :try_end_27
    .catchall {:try_start_d .. :try_end_27} :catchall_f

    throw p0
.end method

.method public initiateTdlsTeardown(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 1985
    const-string v0, "Illegal argument "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1988
    :try_start_5
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object v2

    .line 1987
    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->initiateTdlsTeardown(Ljava/lang/String;[B)Z

    move-result p0
    :try_end_d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_d} :catch_11
    .catchall {:try_start_5 .. :try_end_d} :catchall_f

    :try_start_d
    monitor-exit v1

    return p0

    :catchall_f
    move-exception p0

    goto :goto_26

    :catch_11
    move-exception p0

    .line 1990
    const-string p1, "SupplicantStaIfaceHalHidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1991
    monitor-exit v1

    const/4 p0, 0x0

    return p0

    .line 1993
    :goto_26
    monitor-exit v1
    :try_end_27
    .catchall {:try_start_d .. :try_end_27} :catchall_f

    throw p0
.end method

.method public initiateVenueUrlAnqpQuery(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 2062
    const-string v0, "Illegal argument "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2065
    :try_start_5
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToByteArray(Ljava/lang/String;)[B

    move-result-object v2

    .line 2064
    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->initiateVenueUrlAnqpQuery(Ljava/lang/String;[B)Z

    move-result p0
    :try_end_d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_d} :catch_11
    .catchall {:try_start_5 .. :try_end_d} :catchall_f

    :try_start_d
    monitor-exit v1

    return p0

    :catchall_f
    move-exception p0

    goto :goto_26

    :catch_11
    move-exception p0

    .line 2067
    const-string p1, "SupplicantStaIfaceHalHidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2068
    monitor-exit v1

    const/4 p0, 0x0

    return p0

    .line 2070
    :goto_26
    monitor-exit v1
    :try_end_27
    .catchall {:try_start_d .. :try_end_27} :catchall_f

    throw p0
.end method

.method public isInitializationComplete()Z
    .registers 2

    .line 684
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 685
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;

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

    .line 686
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw p0
.end method

.method public isInitializationStarted()Z
    .registers 2

    .line 675
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 676
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mIServiceManager:Lcom/android/wifi/x/android/hidl/manager/V1_0/IServiceManager;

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

    .line 677
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw p0
.end method

.method protected isVerboseLoggingEnabled()Z
    .registers 1

    .line 232
    iget-boolean p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method protected logCallback(Ljava/lang/String;)V
    .registers 5

    .line 2838
    const-string v0, "ISupplicantStaIfaceCallback."

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2839
    :try_start_5
    iget-boolean p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_22

    .line 2840
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " received"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_22

    :catchall_20
    move-exception p0

    goto :goto_24

    .line 2842
    :cond_22
    :goto_22
    monitor-exit v1

    return-void

    :goto_24
    monitor-exit v1
    :try_end_25
    .catchall {:try_start_5 .. :try_end_25} :catchall_20

    throw p0
.end method

.method public reassociate(Ljava/lang/String;)Z
    .registers 5

    .line 1833
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1835
    :try_start_3
    const-string v1, "reassociate"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 1836
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_24

    .line 1838
    :cond_10
    :try_start_10
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;->reassociate()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 1839
    const-string v2, "reassociate"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_1c
    .catchall {:try_start_10 .. :try_end_1a} :catchall_e

    :try_start_1a
    monitor-exit v0

    return p0

    :catch_1c
    move-exception p1

    .line 1841
    const-string v2, "reassociate"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1842
    monitor-exit v0

    return v1

    .line 1844
    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_1a .. :try_end_25} :catchall_e

    throw p0
.end method

.method public reconnect(Ljava/lang/String;)Z
    .registers 5

    .line 1854
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1856
    :try_start_3
    const-string v1, "reconnect"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 1857
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_24

    .line 1859
    :cond_10
    :try_start_10
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;->reconnect()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 1860
    const-string v2, "reconnect"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_1c
    .catchall {:try_start_10 .. :try_end_1a} :catchall_e

    :try_start_1a
    monitor-exit v0

    return p0

    :catch_1c
    move-exception p1

    .line 1862
    const-string v2, "reconnect"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1863
    monitor-exit v0

    return v1

    .line 1865
    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_1a .. :try_end_25} :catchall_e

    throw p0
.end method

.method public registerDeathHandler(Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;)Z
    .registers 4

    .line 624
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mDeathEventHandler:Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;

    if-eqz v0, :cond_b

    .line 625
    const-string v0, "SupplicantStaIfaceHalHidlImpl"

    const-string v1, "Death handler already present"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 627
    :cond_b
    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mDeathEventHandler:Lcom/android/server/wifi/WifiNative$SupplicantDeathEventHandler;

    const/4 p0, 0x1

    return p0
.end method

.method public registerDppCallback(Lcom/android/server/wifi/WifiNative$DppEventCallback;)V
    .registers 2

    .line 3801
    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mDppCallback:Lcom/android/server/wifi/WifiNative$DppEventCallback;

    return-void
.end method

.method public removeAllNetworks(Ljava/lang/String;)Z
    .registers 9

    .line 1236
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1237
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->listNetworks(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_15

    .line 1239
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string p1, "removeAllNetworks failed, got null networks"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1240
    monitor-exit v0

    return v2

    :catchall_13
    move-exception p0

    goto :goto_58

    .line 1242
    :cond_15
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    move v4, v2

    :cond_1a
    if-ge v4, v3, :cond_46

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 1243
    invoke-direct {p0, p1, v5}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->removeNetwork(Ljava/lang/String;I)Z

    move-result v6

    if-nez v6, :cond_1a

    .line 1244
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "removeAllNetworks failed to remove network: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1245
    monitor-exit v0

    return v2

    .line 1249
    :cond_46
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mCurrentNetworkRemoteHandles:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1250
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mCurrentNetworkLocalConfigs:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1251
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLinkedNetworkLocalAndRemoteConfigs:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x1

    .line 1252
    monitor-exit v0

    return p0

    .line 1253
    :goto_58
    monitor-exit v0
    :try_end_59
    .catchall {:try_start_3 .. :try_end_59} :catchall_13

    throw p0
.end method

.method public removeDppUri(Ljava/lang/String;I)Z
    .registers 6

    .line 3509
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->isV1_2()Z

    move-result v0

    const-string v1, "SupplicantStaIfaceHalHidlImpl"

    const/4 v2, 0x0

    if-nez v0, :cond_f

    .line 3510
    const-string p0, "Method removeDppUri is not supported in existing HAL"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 3514
    :cond_f
    const-string v0, "removeDppUri"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_18

    return v2

    .line 3521
    :cond_18
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getStaIfaceMockableV1_2(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_24

    .line 3524
    const-string p0, "removeDppUri: ISupplicantStaIface is null"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 3531
    :cond_24
    :try_start_24
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaIface;->removeDppUri(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 3532
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_2c
    .catch Landroid/os/RemoteException; {:try_start_24 .. :try_end_2c} :catch_2d

    return p0

    :catch_2d
    move-exception p1

    .line 3534
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v2
.end method

.method public removeNetworkCachedData(I)V
    .registers 5

    .line 1212
    const-string v0, "Remove cached HAL data for config id "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1213
    :try_start_5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logd(Ljava/lang/String;)V

    .line 1214
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->removePmkCacheEntry(I)V

    .line 1215
    monitor-exit v1

    return-void

    :catchall_19
    move-exception p0

    monitor-exit v1
    :try_end_1b
    .catchall {:try_start_5 .. :try_end_1b} :catchall_19

    throw p0
.end method

.method public removeNetworkCachedDataIfNeeded(ILandroid/net/MacAddress;)V
    .registers 4

    .line 1225
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1226
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mPmkCacheManager:Lcom/android/server/wifi/PmkCacheManager;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/PmkCacheManager;->remove(ILandroid/net/MacAddress;)Z

    .line 1227
    monitor-exit v0

    return-void

    :catchall_a
    move-exception p0

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw p0
.end method

.method protected removePmkCacheEntry(I)V
    .registers 2

    .line 2956
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mPmkCacheManager:Lcom/android/server/wifi/PmkCacheManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/PmkCacheManager;->remove(I)Z

    return-void
.end method

.method public removeRxFilter(Ljava/lang/String;I)Z
    .registers 7

    .line 2258
    const-string v0, "Invalid Rx Filter type: "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x0

    if-eqz p2, :cond_21

    const/4 v3, 0x1

    if-eq p2, v3, :cond_20

    .line 2268
    :try_start_b
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2269
    monitor-exit v1

    return v2

    :catchall_1e
    move-exception p0

    goto :goto_27

    :cond_20
    move v2, v3

    .line 2271
    :cond_21
    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->removeRxFilter(Ljava/lang/String;B)Z

    move-result p0

    monitor-exit v1

    return p0

    .line 2272
    :goto_27
    monitor-exit v1
    :try_end_28
    .catchall {:try_start_b .. :try_end_28} :catchall_1e

    throw p0
.end method

.method public roamToNetwork(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;)Z
    .registers 11

    .line 1173
    const-string v0, "Failed to set new bssid on network: "

    const-string v1, "roamToNetwork"

    const-string v2, "Cannot roam to a different network, initiate new connection. Current network ID: "

    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 1174
    :try_start_9
    iget v4, p2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    const/4 v5, 0x1

    invoke-virtual {p0, p1, v4, v5}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->updateOnLinkedNetworkRoaming(Ljava/lang/String;IZ)Z

    move-result v4

    const/4 v6, 0x0

    if-eqz v4, :cond_29

    .line 1176
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getCurrentNetworkRemoteHandle(Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;

    move-result-object p0

    if-nez p0, :cond_23

    .line 1178
    const-string p0, "Roaming config matches a linked config, but a linked network handle was not found."

    invoke-static {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->loge(Ljava/lang/String;)V

    .line 1180
    monitor-exit v3

    return v6

    :catchall_20
    move-exception p0

    goto/16 :goto_a7

    .line 1182
    :cond_23
    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->select()Z

    move-result p0

    monitor-exit v3

    return p0

    .line 1184
    :cond_29
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getCurrentNetworkId(Ljava/lang/String;)I

    move-result v4

    iget v7, p2, Landroid/net/wifi/WifiConfiguration;->networkId:I

    if-eq v4, v7, :cond_4c

    .line 1185
    const-string v0, "SupplicantStaIfaceHalHidlImpl"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1186
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getCurrentNetworkId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1185
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1187
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->connectToNetwork(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;)Z

    move-result p0

    monitor-exit v3

    return p0

    .line 1189
    :cond_4c
    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkSelectionBSSID()Ljava/lang/String;

    move-result-object v2

    .line 1190
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " (bssid "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logd(Ljava/lang/String;)V

    .line 1192
    const-string v1, "roamToNetwork"

    .line 1193
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaNetworkAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;

    move-result-object v1

    if-eqz v1, :cond_92

    .line 1194
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setBssid(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_83

    goto :goto_92

    .line 1198
    :cond_83
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->reassociate(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_90

    .line 1199
    const-string p0, "Failed to trigger reassociate"

    invoke-static {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->loge(Ljava/lang/String;)V

    .line 1200
    monitor-exit v3

    return v6

    .line 1202
    :cond_90
    monitor-exit v3

    return v5

    .line 1195
    :cond_92
    :goto_92
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/net/wifi/WifiConfiguration;->getProfileKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->loge(Ljava/lang/String;)V

    .line 1196
    monitor-exit v3

    return v6

    .line 1203
    :goto_a7
    monitor-exit v3
    :try_end_a8
    .catchall {:try_start_9 .. :try_end_a8} :catchall_20

    throw p0
.end method

.method public sendCurrentNetworkEapIdentityResponse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 1331
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1332
    :try_start_3
    const-string v1, "sendCurrentNetworkEapIdentityResponse"

    .line 1333
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaNetworkAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;

    move-result-object p0

    if-nez p0, :cond_10

    const/4 p0, 0x0

    .line 1335
    monitor-exit v0

    return p0

    :catchall_e
    move-exception p0

    goto :goto_16

    .line 1336
    :cond_10
    invoke-virtual {p0, p2, p3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->sendNetworkEapIdentityResponse(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1337
    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_e

    throw p0
.end method

.method public sendCurrentNetworkEapSimGsmAuthFailure(Ljava/lang/String;)Z
    .registers 4

    .line 1365
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1366
    :try_start_3
    const-string v1, "sendCurrentNetworkEapSimGsmAuthFailure"

    .line 1367
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaNetworkAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;

    move-result-object p0

    if-nez p0, :cond_10

    const/4 p0, 0x0

    .line 1369
    monitor-exit v0

    return p0

    :catchall_e
    move-exception p0

    goto :goto_16

    .line 1370
    :cond_10
    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->sendNetworkEapSimGsmAuthFailure()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1371
    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_e

    throw p0
.end method

.method public sendCurrentNetworkEapSimGsmAuthResponse(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 1349
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1350
    :try_start_3
    const-string v1, "sendCurrentNetworkEapSimGsmAuthResponse"

    .line 1351
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaNetworkAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;

    move-result-object p0

    if-nez p0, :cond_10

    const/4 p0, 0x0

    .line 1353
    monitor-exit v0

    return p0

    :catchall_e
    move-exception p0

    goto :goto_16

    .line 1354
    :cond_10
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->sendNetworkEapSimGsmAuthResponse(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1355
    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_e

    throw p0
.end method

.method public sendCurrentNetworkEapSimUmtsAuthFailure(Ljava/lang/String;)Z
    .registers 4

    .line 1417
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1418
    :try_start_3
    const-string v1, "sendCurrentNetworkEapSimUmtsAuthFailure"

    .line 1419
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaNetworkAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;

    move-result-object p0

    if-nez p0, :cond_10

    const/4 p0, 0x0

    .line 1421
    monitor-exit v0

    return p0

    :catchall_e
    move-exception p0

    goto :goto_16

    .line 1422
    :cond_10
    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->sendNetworkEapSimUmtsAuthFailure()Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1423
    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_e

    throw p0
.end method

.method public sendCurrentNetworkEapSimUmtsAuthResponse(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 1383
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1384
    :try_start_3
    const-string v1, "sendCurrentNetworkEapSimUmtsAuthResponse"

    .line 1385
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaNetworkAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;

    move-result-object p0

    if-nez p0, :cond_10

    const/4 p0, 0x0

    .line 1387
    monitor-exit v0

    return p0

    :catchall_e
    move-exception p0

    goto :goto_16

    .line 1388
    :cond_10
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->sendNetworkEapSimUmtsAuthResponse(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1389
    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_e

    throw p0
.end method

.method public sendCurrentNetworkEapSimUmtsAutsResponse(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 1401
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1402
    :try_start_3
    const-string v1, "sendCurrentNetworkEapSimUmtsAutsResponse"

    .line 1403
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaNetworkAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;

    move-result-object p0

    if-nez p0, :cond_10

    const/4 p0, 0x0

    .line 1405
    monitor-exit v0

    return p0

    :catchall_e
    move-exception p0

    goto :goto_16

    .line 1406
    :cond_10
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->sendNetworkEapSimUmtsAutsResponse(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1407
    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_e

    throw p0
.end method

.method public setBtCoexistenceMode(Ljava/lang/String;I)Z
    .registers 7

    .line 2300
    const-string v0, "Invalid Bt Coex mode: "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x0

    if-eqz p2, :cond_24

    const/4 v3, 0x1

    if-eq p2, v3, :cond_23

    const/4 v3, 0x2

    if-eq p2, v3, :cond_23

    .line 2313
    :try_start_e
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2314
    monitor-exit v1

    return v2

    :catchall_21
    move-exception p0

    goto :goto_2a

    :cond_23
    move v2, v3

    .line 2316
    :cond_24
    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->setBtCoexistenceMode(Ljava/lang/String;B)Z

    move-result p0

    monitor-exit v1

    return p0

    .line 2317
    :goto_2a
    monitor-exit v1
    :try_end_2b
    .catchall {:try_start_e .. :try_end_2b} :catchall_21

    throw p0
.end method

.method public setBtCoexistenceScanModeEnabled(Ljava/lang/String;Z)Z
    .registers 5

    .line 2342
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2344
    :try_start_3
    const-string v1, "setBtCoexistenceScanModeEnabled"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 2345
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_24

    .line 2348
    :cond_10
    :try_start_10
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;->setBtCoexistenceScanModeEnabled(Z)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 2349
    const-string p2, "setBtCoexistenceScanModeEnabled"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_1c
    .catchall {:try_start_10 .. :try_end_1a} :catchall_e

    :try_start_1a
    monitor-exit v0

    return p0

    :catch_1c
    move-exception p1

    .line 2351
    const-string p2, "setBtCoexistenceScanModeEnabled"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2352
    monitor-exit v0

    return v1

    .line 2354
    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_1a .. :try_end_25} :catchall_e

    throw p0
.end method

.method public setConcurrencyPriority(Z)Z
    .registers 3

    .line 2725
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    if-eqz p1, :cond_e

    const/4 p1, 0x0

    .line 2727
    :try_start_6
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->setConcurrencyPriority(I)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_c
    move-exception p0

    goto :goto_15

    :cond_e
    const/4 p1, 0x1

    .line 2729
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->setConcurrencyPriority(I)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 2731
    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_6 .. :try_end_16} :catchall_c

    throw p0
.end method

.method public setCountryCode(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7

    .line 2387
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2388
    :try_start_3
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_e

    monitor-exit v0

    return v2

    :catchall_c
    move-exception p0

    goto :goto_1e

    .line 2389
    :cond_e
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->stringToByteArray(Ljava/lang/String;)[B

    move-result-object p2

    .line 2390
    array-length v1, p2

    const/4 v3, 0x2

    if-eq v1, v3, :cond_18

    monitor-exit v0

    return v2

    .line 2391
    :cond_18
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->setCountryCode(Ljava/lang/String;[B)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 2392
    :goto_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_3 .. :try_end_1f} :catchall_c

    throw p0
.end method

.method public setCurrentNetworkBssid(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 1281
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1282
    :try_start_3
    const-string v1, "setCurrentNetworkBssid"

    .line 1283
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaNetworkAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;

    move-result-object p0

    if-nez p0, :cond_10

    const/4 p0, 0x0

    .line 1284
    monitor-exit v0

    return p0

    :catchall_e
    move-exception p0

    goto :goto_16

    .line 1285
    :cond_10
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->setBssid(Ljava/lang/String;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 1286
    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_e

    throw p0
.end method

.method public setExternalSim(Ljava/lang/String;Z)Z
    .registers 5

    .line 2655
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2657
    :try_start_3
    const-string v1, "setExternalSim"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 2658
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_24

    .line 2660
    :cond_10
    :try_start_10
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;->setExternalSim(Z)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 2661
    const-string p2, "setExternalSim"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_1c
    .catchall {:try_start_10 .. :try_end_1a} :catchall_e

    :try_start_1a
    monitor-exit v0

    return p0

    :catch_1c
    move-exception p1

    .line 2663
    const-string p2, "setExternalSim"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2664
    monitor-exit v0

    return v1

    .line 2666
    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_1a .. :try_end_25} :catchall_e

    throw p0
.end method

.method public setLogLevel(Z)Z
    .registers 5

    .line 2692
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    if-eqz p1, :cond_7

    const/4 v1, 0x2

    goto :goto_8

    :cond_7
    const/4 v1, 0x3

    :goto_8
    const/4 v2, 0x0

    if-eqz p1, :cond_17

    .line 2696
    :try_start_b
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 2697
    invoke-virtual {p1}, Lcom/android/server/wifi/WifiGlobals;->getShowKeyVerboseLoggingModeEnabled()Z

    move-result p1

    if-eqz p1, :cond_17

    const/4 p1, 0x1

    goto :goto_18

    :catchall_15
    move-exception p0

    goto :goto_1e

    :cond_17
    move p1, v2

    .line 2696
    :goto_18
    invoke-direct {p0, v1, v2, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->setDebugParams(IZZ)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 2698
    :goto_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_b .. :try_end_1f} :catchall_15

    throw p0
.end method

.method public setMboCellularDataStatus(Ljava/lang/String;Z)Z
    .registers 6

    .line 3818
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->isV1_3()Z

    move-result v0

    const-string v1, "SupplicantStaIfaceHalHidlImpl"

    const/4 v2, 0x0

    if-eqz v0, :cond_2c

    .line 3819
    const-string v0, "setMboCellularDataStatus"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_12

    return v2

    .line 3826
    :cond_12
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getStaIfaceMockableV1_3(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_1e

    .line 3828
    const-string p0, "setMboCellularDataStatus: SupplicantStaIface is null, cannot update cell status"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 3834
    :cond_1e
    :try_start_1e
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIface;->setMboCellularDataStatus(Z)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 3835
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_1e .. :try_end_26} :catch_27

    return p0

    :catch_27
    move-exception p1

    .line 3837
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v2

    .line 3840
    :cond_2c
    const-string p0, "Method setMboCellularDataStatus is not supported in existing HAL"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2
.end method

.method public setPowerSave(Ljava/lang/String;Z)Z
    .registers 5

    .line 1897
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1899
    :try_start_3
    const-string v1, "setPowerSave"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 1900
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_24

    .line 1902
    :cond_10
    :try_start_10
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;->setPowerSave(Z)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 1903
    const-string p2, "setPowerSave"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_1c
    .catchall {:try_start_10 .. :try_end_1a} :catchall_e

    :try_start_1a
    monitor-exit v0

    return p0

    :catch_1c
    move-exception p1

    .line 1905
    const-string p2, "setPowerSave"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1906
    monitor-exit v0

    return v1

    .line 1908
    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_1a .. :try_end_25} :catchall_e

    throw p0
.end method

.method public setSuspendModeEnabled(Ljava/lang/String;Z)Z
    .registers 5

    .line 2365
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2367
    :try_start_3
    const-string v1, "setSuspendModeEnabled"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 2368
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_24

    .line 2370
    :cond_10
    :try_start_10
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;->setSuspendModeEnabled(Z)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 2371
    const-string p2, "setSuspendModeEnabled"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_1c
    .catchall {:try_start_10 .. :try_end_1a} :catchall_e

    :try_start_1a
    monitor-exit v0

    return p0

    :catch_1c
    move-exception p1

    .line 2373
    const-string p2, "setSuspendModeEnabled"

    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2374
    monitor-exit v0

    return v1

    .line 2376
    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_1a .. :try_end_25} :catchall_e

    throw p0
.end method

.method public setupIface(Ljava/lang/String;)Z
    .registers 4

    .line 440
    const-string v0, "setupIface"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    return v1

    .line 443
    :cond_a
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->isV1_1()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 444
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->addIfaceV1_1(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;

    move-result-object v0

    goto :goto_19

    .line 446
    :cond_15
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getIfaceV1_0(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;

    move-result-object v0

    :goto_19
    if-nez v0, :cond_23

    .line 449
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string p1, "setupIface got null iface"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 454
    :cond_23
    :try_start_23
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->setupStaIface(Ljava/lang/String;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object v0

    .line 455
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mISupplicantStaIfaces:Ljava/util/Map;

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2c
    .catch Landroid/os/RemoteException; {:try_start_23 .. :try_end_2c} :catch_2e

    const/4 p0, 0x1

    return p0

    :catch_2e
    move-exception p0

    .line 457
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "setup StaIface failed: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->loge(Ljava/lang/String;)V

    return v1
.end method

.method public shouldIgnoreNetworkNotFound(Ljava/lang/String;)Z
    .registers 7

    .line 1002
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1003
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mCurrentNetworkConnectTimestamp:Ljava/util/Map;

    const-wide/16 v3, -0x1

    .line 1005
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    .line 1004
    invoke-interface {p0, p1, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    sub-long/2addr v1, p0

    const-wide/16 p0, 0x3e8

    cmp-long p0, v1, p0

    if-gez p0, :cond_24

    const/4 p0, 0x1

    goto :goto_25

    :cond_24
    const/4 p0, 0x0

    :goto_25
    monitor-exit v0

    return p0

    :catchall_27
    move-exception p0

    .line 1007
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_3 .. :try_end_29} :catchall_27

    throw p0
.end method

.method public startDaemon()Z
    .registers 9

    .line 695
    const-string v0, "Exception while trying to start supplicant: "

    const-string v1, "Service version: "

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v2

    const/4 v3, 0x0

    .line 697
    :try_start_8
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->isV1_1()Z

    move-result v4

    if-eqz v4, :cond_20

    .line 698
    const-string v4, "SupplicantStaIfaceHalHidlImpl"

    const-string v5, "Starting supplicant using HIDL 1.1"

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 699
    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getSupplicantMockableV1_1()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicant;

    move-result-object v4

    iput-object v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;

    goto :goto_37

    :catchall_1c
    move-exception p0

    goto :goto_6c

    :catch_1e
    move-exception v1

    goto :goto_54

    .line 701
    :cond_20
    const-string v4, "SupplicantStaIfaceHalHidlImpl"

    const-string v5, "Starting supplicant using init"

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 702
    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    invoke-virtual {v4}, Lcom/android/server/wifi/FrameworkFacade;->startSupplicant()Z

    move-result v4
    :try_end_2d
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_2d} :catch_1e
    .catch Ljava/util/NoSuchElementException; {:try_start_8 .. :try_end_2d} :catch_1e
    .catchall {:try_start_8 .. :try_end_2d} :catchall_1c

    if-nez v4, :cond_31

    .line 703
    :try_start_2f
    monitor-exit v2
    :try_end_30
    .catchall {:try_start_2f .. :try_end_30} :catchall_1c

    return v3

    .line 705
    :cond_31
    :try_start_31
    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getSupplicantMockable()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;

    move-result-object v4

    iput-object v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mISupplicant:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicant;

    .line 707
    :goto_37
    iget-boolean v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mVerboseHalLoggingEnabled:Z

    invoke-virtual {p0, v4}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->setLogLevel(Z)Z

    .line 708
    const-string v4, "SupplicantStaIfaceHalHidlImpl"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getServiceVersion()D

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_51
    .catch Landroid/os/RemoteException; {:try_start_31 .. :try_end_51} :catch_1e
    .catch Ljava/util/NoSuchElementException; {:try_start_31 .. :try_end_51} :catch_1e
    .catchall {:try_start_31 .. :try_end_51} :catchall_1c

    .line 714
    :try_start_51
    monitor-exit v2

    const/4 p0, 0x1

    return p0

    .line 710
    :goto_54
    const-string v4, "SupplicantStaIfaceHalHidlImpl"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 711
    iget-wide v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mDeathRecipientCookie:J

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->supplicantServiceDiedHandler(J)V

    .line 712
    monitor-exit v2

    return v3

    .line 714
    :goto_6c
    monitor-exit v2
    :try_end_6d
    .catchall {:try_start_51 .. :try_end_6d} :catchall_1c

    throw p0
.end method

.method public startDppConfiguratorInitiator(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II[B)Z
    .registers 22

    .line 3592
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->isV1_2()Z

    move-result v0

    const-string v1, "SupplicantStaIfaceHalHidlImpl"

    const/4 v2, 0x0

    if-nez v0, :cond_f

    .line 3593
    const-string p0, "Method startDppConfiguratorInitiator is not supported in existing HAL"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 3597
    :cond_f
    const-string v3, "startDppConfiguratorInitiator"

    invoke-direct {p0, p1, v3}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_18

    return v2

    .line 3604
    :cond_18
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getStaIfaceMockableV1_2(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaIface;

    move-result-object v4

    if-nez v4, :cond_24

    .line 3607
    const-string p0, "startDppConfiguratorInitiator: ISupplicantStaIface is null"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 3615
    :cond_24
    const-string p1, ""

    if-eqz p5, :cond_2b

    move-object/from16 v8, p5

    goto :goto_2c

    :cond_2b
    move-object v8, p1

    :goto_2c
    if-eqz p6, :cond_33

    move-object/from16 v9, p6

    :goto_30
    move/from16 p1, p7

    goto :goto_35

    :cond_33
    move-object v9, p1

    goto :goto_30

    .line 3616
    :goto_35
    :try_start_35
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->frameworkToHidlDppNetRole(I)I

    move-result v10

    move/from16 p1, p8

    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->frameworkToHidlDppAkm(I)I

    move-result v11

    move v5, p2

    move v6, p3

    move-object/from16 v7, p4

    .line 3614
    invoke-interface/range {v4 .. v11}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaIface;->startDppConfiguratorInitiator(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 3617
    invoke-direct {p0, p1, v3}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_4b
    .catch Landroid/os/RemoteException; {:try_start_35 .. :try_end_4b} :catch_4c

    return p0

    :catch_4c
    move-exception v0

    move-object p1, v0

    .line 3619
    invoke-direct {p0, p1, v3}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v2
.end method

.method public startDppEnrolleeInitiator(Ljava/lang/String;II)Z
    .registers 7

    .line 3636
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->isV1_2()Z

    move-result v0

    const-string v1, "SupplicantStaIfaceHalHidlImpl"

    const/4 v2, 0x0

    if-nez v0, :cond_f

    .line 3637
    const-string p0, "Method startDppEnrolleeInitiator is not supported in existing HAL"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 3641
    :cond_f
    const-string v0, "startDppEnrolleeInitiator"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_18

    return v2

    .line 3648
    :cond_18
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getStaIfaceMockableV1_2(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_24

    .line 3651
    const-string p0, "startDppEnrolleeInitiator: ISupplicantStaIface is null"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 3658
    :cond_24
    :try_start_24
    invoke-interface {p1, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaIface;->startDppEnrolleeInitiator(II)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 3660
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_2c
    .catch Landroid/os/RemoteException; {:try_start_24 .. :try_end_2c} :catch_2d

    return p0

    :catch_2d
    move-exception p1

    .line 3662
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v2
.end method

.method public startDppEnrolleeResponder(Ljava/lang/String;I)Z
    .registers 5

    .line 3730
    const-string v0, "startDppEnrolleeResponder"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_a

    return v1

    .line 3737
    :cond_a
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getStaIfaceMockableV1_4(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_18

    .line 3740
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string p1, "startDppEnrolleeResponder: ISupplicantStaIface V1.4 is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 3748
    :cond_18
    :try_start_18
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIface;->startDppEnrolleeResponder(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;

    move-result-object p1

    .line 3749
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_20} :catch_21

    return p0

    :catch_21
    move-exception p1

    .line 3751
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v1
.end method

.method public startRxFilter(Ljava/lang/String;)Z
    .registers 5

    .line 2173
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2175
    :try_start_3
    const-string v1, "startRxFilter"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 2176
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_24

    .line 2178
    :cond_10
    :try_start_10
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;->startRxFilter()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 2179
    const-string v2, "startRxFilter"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_1c
    .catchall {:try_start_10 .. :try_end_1a} :catchall_e

    :try_start_1a
    monitor-exit v0

    return p0

    :catch_1c
    move-exception p1

    .line 2181
    const-string v2, "startRxFilter"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2182
    monitor-exit v0

    return v1

    .line 2184
    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_1a .. :try_end_25} :catchall_e

    throw p0
.end method

.method public stopDppInitiator(Ljava/lang/String;)Z
    .registers 4

    .line 3550
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->isV1_2()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 3554
    :cond_8
    const-string v0, "stopDppInitiator"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_11

    return v1

    .line 3561
    :cond_11
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getStaIfaceMockableV1_2(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_1f

    .line 3564
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string p1, "stopDppInitiator: ISupplicantStaIface is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 3571
    :cond_1f
    :try_start_1f
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_2/ISupplicantStaIface;->stopDppInitiator()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 3572
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_27
    .catch Landroid/os/RemoteException; {:try_start_1f .. :try_end_27} :catch_28

    return p0

    :catch_28
    move-exception p1

    .line 3574
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v1
.end method

.method public stopDppResponder(Ljava/lang/String;I)Z
    .registers 5

    .line 3767
    const-string v0, "stopDppResponder"

    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_a

    return v1

    .line 3774
    :cond_a
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getStaIfaceMockableV1_4(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantIface;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIface;

    move-result-object p1

    if-nez p1, :cond_18

    .line 3777
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string p1, "stopDppResponder: ISupplicantStaIface V1.4 is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 3785
    :cond_18
    :try_start_18
    invoke-interface {p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIface;->stopDppResponder(I)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;

    move-result-object p1

    .line 3786
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_18 .. :try_end_20} :catch_21

    return p0

    :catch_21
    move-exception p1

    .line 3788
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v1
.end method

.method public stopRxFilter(Ljava/lang/String;)Z
    .registers 5

    .line 2194
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2196
    :try_start_3
    const-string v1, "stopRxFilter"

    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    .line 2197
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    return v1

    :catchall_e
    move-exception p0

    goto :goto_24

    .line 2199
    :cond_10
    :try_start_10
    invoke-interface {p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;->stopRxFilter()Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;

    move-result-object p1

    .line 2200
    const-string v2, "stopRxFilter"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkStatusAndLogFailure(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/SupplicantStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_1a} :catch_1c
    .catchall {:try_start_10 .. :try_end_1a} :catchall_e

    :try_start_1a
    monitor-exit v0

    return p0

    :catch_1c
    move-exception p1

    .line 2202
    const-string v2, "stopRxFilter"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 2203
    monitor-exit v0

    return v1

    .line 2205
    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_1a .. :try_end_25} :catchall_e

    throw p0
.end method

.method public teardownIface(Ljava/lang/String;)Z
    .registers 6

    .line 567
    const-string v0, "Failed to remove iface = "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 569
    :try_start_5
    const-string v2, "teardownIface"

    invoke-direct {p0, p1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->checkSupplicantStaIfaceAndLogFailure(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIface;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_12

    monitor-exit v1

    return v3

    :catchall_10
    move-exception p0

    goto :goto_4a

    .line 570
    :cond_12
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->isV1_1()Z

    move-result v2

    if-eqz v2, :cond_31

    .line 571
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->removeIfaceV1_1(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_31

    .line 572
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 573
    monitor-exit v1

    return v3

    .line 576
    :cond_31
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mISupplicantStaIfaces:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_42

    .line 577
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string p1, "Trying to teardown unknown interface"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 578
    monitor-exit v1

    return v3

    .line 580
    :cond_42
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mISupplicantStaIfaceCallbacks:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x1

    .line 581
    monitor-exit v1

    return p0

    .line 582
    :goto_4a
    monitor-exit v1
    :try_end_4b
    .catchall {:try_start_5 .. :try_end_4b} :catchall_10

    throw p0
.end method

.method public terminate()V
    .registers 4

    .line 739
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 740
    :try_start_3
    new-instance v1, Ljava/util/concurrent/CountDownLatch;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mWaitForDeathLatch:Ljava/util/concurrent/CountDownLatch;

    .line 741
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->isV1_1()Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 742
    const-string v1, "SupplicantStaIfaceHalHidlImpl"

    const-string v2, "Terminating supplicant using HIDL"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 743
    invoke-direct {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->terminate_V1_1()V

    goto :goto_2a

    :catchall_1c
    move-exception p0

    goto :goto_47

    .line 745
    :cond_1e
    const-string v1, "SupplicantStaIfaceHalHidlImpl"

    const-string v2, "Terminating supplicant using init"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 746
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    invoke-virtual {v1}, Lcom/android/server/wifi/FrameworkFacade;->stopSupplicant()V

    .line 748
    :goto_2a
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_3 .. :try_end_2b} :catchall_1c

    .line 752
    :try_start_2b
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mWaitForDeathLatch:Ljava/util/concurrent/CountDownLatch;

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x32

    invoke-virtual {p0, v1, v2, v0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result p0

    if-nez p0, :cond_3e

    .line 753
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string v0, "Timed out waiting for confirmation of supplicant death"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3e
    .catch Ljava/lang/InterruptedException; {:try_start_2b .. :try_end_3e} :catch_3f

    :cond_3e
    return-void

    .line 756
    :catch_3f
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string v0, "Failed to wait for supplicant death"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 748
    :goto_47
    :try_start_47
    monitor-exit v0
    :try_end_48
    .catchall {:try_start_47 .. :try_end_48} :catchall_1c

    throw p0
.end method

.method public updateLinkedNetworks(Ljava/lang/String;ILjava/util/Map;)Z
    .registers 12

    .line 3899
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3900
    :try_start_3
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getCurrentNetworkLocalConfig(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    .line 3902
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getCurrentNetworkRemoteHandle(Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v1, :cond_c6

    if-nez v2, :cond_12

    goto/16 :goto_c6

    .line 3909
    :cond_12
    iget v4, v1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    if-eq p2, v4, :cond_22

    .line 3910
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string p1, "current config network id is not matching"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3911
    monitor-exit v0

    return v3

    :catchall_1f
    move-exception p0

    goto/16 :goto_cf

    .line 3914
    :cond_22
    invoke-virtual {v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getNetworkId()I

    move-result p2

    const/4 v4, -0x1

    if-ne p2, v4, :cond_32

    .line 3916
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string p1, "current handle getNetworkId failed"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3917
    monitor-exit v0

    return v3

    .line 3920
    :cond_32
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->removeAllNetworksExcept(Ljava/lang/String;I)Z

    move-result p2

    if-nez p2, :cond_41

    .line 3921
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string p1, "couldn\'t remove non-current supplicant networks"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3922
    monitor-exit v0

    return v3

    .line 3925
    :cond_41
    iget-object p2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLinkedNetworkLocalAndRemoteConfigs:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p2, 0x1

    if-eqz p3, :cond_bd

    .line 3927
    invoke-interface {p3}, Ljava/util/Map;->size()I

    move-result v4

    if-nez v4, :cond_50

    goto :goto_bd

    .line 3932
    :cond_50
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 3934
    new-instance v5, Landroid/util/Pair;

    invoke-direct {v5, v2, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3935
    invoke-interface {p3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_65
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 3936
    const-string v5, "SupplicantStaIfaceHalHidlImpl"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "add linked network: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3938
    invoke-interface {p3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {p0, p1, v5}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->addNetworkAndSaveConfig(Ljava/lang/String;Landroid/net/wifi/WifiConfiguration;)Landroid/util/Pair;

    move-result-object v5

    if-nez v5, :cond_ab

    .line 3940
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "failed to add/save linked network: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3941
    monitor-exit v0

    return v3

    .line 3943
    :cond_ab
    iget-object v2, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;

    invoke-virtual {v2, p2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->enable(Z)Z

    .line 3944
    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_65

    .line 3947
    :cond_b6
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLinkedNetworkLocalAndRemoteConfigs:Ljava/util/Map;

    invoke-interface {p0, p1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3949
    monitor-exit v0

    return p2

    .line 3928
    :cond_bd
    :goto_bd
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string p1, "cleared linked networks"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3929
    monitor-exit v0

    return p2

    .line 3905
    :cond_c6
    :goto_c6
    const-string p0, "SupplicantStaIfaceHalHidlImpl"

    const-string p1, "current network not configured yet."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3906
    monitor-exit v0

    return v3

    .line 3950
    :goto_cf
    monitor-exit v0
    :try_end_d0
    .catchall {:try_start_3 .. :try_end_d0} :catchall_1f

    throw p0
.end method

.method public updateOnLinkedNetworkRoaming(Ljava/lang/String;IZ)Z
    .registers 9

    .line 3861
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3862
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mLinkedNetworkLocalAndRemoteConfigs:Ljava/util/Map;

    .line 3863
    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 3865
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getCurrentNetworkRemoteHandle(Ljava/lang/String;)Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;

    move-result-object v2

    .line 3866
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getCurrentNetworkLocalConfig(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v1, :cond_6f

    if-eqz v2, :cond_6f

    if-nez v3, :cond_1b

    goto :goto_6f

    :cond_1b
    if-eqz p3, :cond_24

    .line 3870
    iget v2, v3, Landroid/net/wifi/WifiConfiguration;->networkId:I

    if-ne v2, p2, :cond_2c

    goto :goto_2a

    :catchall_22
    move-exception p0

    goto :goto_71

    .line 3871
    :cond_24
    invoke-virtual {v2}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getNetworkId()I

    move-result v2

    if-ne v2, p2, :cond_2c

    .line 3872
    :goto_2a
    monitor-exit v0

    return v4

    .line 3875
    :cond_2c
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_30
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Pair;

    if-eqz p3, :cond_47

    .line 3876
    iget-object v3, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Landroid/net/wifi/WifiConfiguration;

    iget v3, v3, Landroid/net/wifi/WifiConfiguration;->networkId:I

    if-ne v3, p2, :cond_30

    goto :goto_51

    :cond_47
    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;

    .line 3877
    invoke-virtual {v3}, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;->getNetworkId()I

    move-result v3

    if-ne v3, p2, :cond_30

    .line 3878
    :goto_51
    const-string p2, "SupplicantStaIfaceHalHidlImpl"

    const-string p3, "Roamed to linked network, make linked network as current network"

    invoke-static {p2, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3880
    iget-object p2, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mCurrentNetworkRemoteHandles:Ljava/util/Map;

    iget-object p3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p3, Lcom/android/server/wifi/SupplicantStaNetworkHalHidlImpl;

    invoke-interface {p2, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3881
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->mCurrentNetworkLocalConfigs:Ljava/util/Map;

    iget-object p2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p2, Landroid/net/wifi/WifiConfiguration;

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x1

    .line 3882
    monitor-exit v0

    return p0

    .line 3885
    :cond_6d
    monitor-exit v0

    return v4

    .line 3868
    :cond_6f
    :goto_6f
    monitor-exit v0

    return v4

    .line 3886
    :goto_71
    monitor-exit v0
    :try_end_72
    .catchall {:try_start_3 .. :try_end_72} :catchall_22

    throw p0
.end method
