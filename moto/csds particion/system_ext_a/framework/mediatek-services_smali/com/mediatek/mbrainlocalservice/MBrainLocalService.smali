.class public Lcom/mediatek/mbrainlocalservice/MBrainLocalService;
.super Lcom/android/server/SystemService;
.source "MBrainLocalService.java"

# interfaces
.implements Lcom/mediatek/mbrainlocalservice/MBrainInfoCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/mbrainlocalservice/MBrainLocalService$SignalStrengthsListener;,
        Lcom/mediatek/mbrainlocalservice/MBrainLocalService$DataConnectionStateListener;,
        Lcom/mediatek/mbrainlocalservice/MBrainLocalService$ServiceStateListener;,
        Lcom/mediatek/mbrainlocalservice/MBrainLocalService$UserMobileDataStateListener;,
        Lcom/mediatek/mbrainlocalservice/MBrainLocalService$ActiveDataSubscriptionIdListener;,
        Lcom/mediatek/mbrainlocalservice/MBrainLocalService$MBrainJava;
    }
.end annotation


# instance fields
.field private final APP_SWITCH_MIN_INTERVAL:I

.field private final DEFAULT_SIGNAL_LEVEL:I

.field private final DEFAULT_SIGNAL_STRENGTH:I

.field private final SIGNAL_COMBO_MULTIPLIER:I

.field private final TAG:Ljava/lang/String;

.field private final TELEPHONY_NOTIFY_COOL_TIME:I

.field private final TEST_BROWSER_PACKAGENAME:Ljava/lang/String;

.field private final TEST_BROWSER_UID:I

.field private activeSubId:I

.field private apiSeq:Ljava/util/concurrent/atomic/AtomicInteger;

.field private countDownLatch:Ljava/util/concurrent/CountDownLatch;

.field private curWifiNetwork:Landroid/net/Network;

.field private dataConnectionState:I

.field private dataEnableForApn:Z

.field private isFirstTimeFromScreenOff:Z

.field private isLaucherCheckerEnabled:Z

.field isMBrainJavaLaunched:Z

.field private isUserMobileDataEnabled:Z

.field private mActiveDataSubScriptionIdListener:Lcom/mediatek/mbrainlocalservice/MBrainLocalService$ActiveDataSubscriptionIdListener;

.field private mActivityManager:Landroid/app/ActivityManager;

.field private mAndroidId:Ljava/lang/String;

.field private mAudioManager:Landroid/media/AudioManager;

.field private mBrainServiceWrapper:Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;

.field private mConnectivityManager:Landroid/net/ConnectivityManager;

.field private mContext:Landroid/content/Context;

.field private mDataConnectionStateListener:Lcom/mediatek/mbrainlocalservice/MBrainLocalService$DataConnectionStateListener;

.field private mIsCellularNetwork:Z

.field private mIsUsingAMSChange:Z

.field private mIsWifiNetwork:Z

.field private mMBrainNotifyWrapper:Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;

.field private mNetStatsManager:Landroid/app/usage/NetworkStatsManager;

.field private mRouteDeviceType:I

.field private mRoutePlaybackType:I

.field private mRouteVolume:I

.field private mRouteVolumeMax:I

.field private mRouter:Landroid/media/MediaRouter;

.field private mRunningAppProcesslist:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/app/ActivityManager$RunningAppProcessInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mScreenHeight:I

.field private mScreenRefreshRate:F

.field private mScreenWidth:I

.field private mServiceStateListener:Lcom/mediatek/mbrainlocalservice/MBrainLocalService$ServiceStateListener;

.field private mSignalStrengthListener:Lcom/mediatek/mbrainlocalservice/MBrainLocalService$SignalStrengthsListener;

.field private mTelephonyManager:Landroid/telephony/TelephonyManager;

.field private final mUidObserver:Landroid/app/IUidObserver;

.field private mUserMobileDataStateListener:Lcom/mediatek/mbrainlocalservice/MBrainLocalService$UserMobileDataStateListener;

.field private mWifiManager:Landroid/net/wifi/WifiManager;

.field private mobileSignalLevel:I

.field private mobileSignalStrength:I

.field private preForegroundAppSwitchNotifyTimeStamp:J

.field reportTelephonyChange:Ljava/lang/Runnable;

.field private serviceState:I

.field shutDownReceiver:Landroid/content/BroadcastReceiver;

.field private telephonyCountDownHandler:Landroid/os/Handler;

.field private telephonyRecord:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private wifiSignalLevel:I

.field private wifiSignalStrength:I

.field wifiSignalStrengthReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method public static synthetic $r8$lambda$B7jha2GDX1vNXjobFiRK4ORGyDI(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)Ljava/lang/String;
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->lambda$handleComingTask$1()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$DL2oeBn3T6TBa5nOlqi7XaWIOkA(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;I)Ljava/lang/String;
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->lambda$handleComingTask$0(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$_8tQvnUkar7ZiweIV7zv3CAYrDs(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getMBrainServiceWrapper()Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$j_ZZDG6cYXKXha58dLxLYTH3Y5A(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)Z
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isMBrainServiceWrapperInitialized()Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$vJl0P1hPynlKyhr9o-eU7dJbArU(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;ILjava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->lambda$handleMTkDBGRequest$3(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$zamF-wYkF3Tsl9lGkwZQQNIATR0(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;[IZ)Ljava/lang/String;
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->lambda$handleComingTask$2([IZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetactiveSubId(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->activeSubId:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetdataConnectionState(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->dataConnectionState:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetisFirstTimeFromScreenOff(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isFirstTimeFromScreenOff:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetisLaucherCheckerEnabled(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isLaucherCheckerEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetisUserMobileDataEnabled(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isUserMobileDataEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmBrainServiceWrapper(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mBrainServiceWrapper:Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiManager(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)Landroid/net/wifi/WifiManager;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mWifiManager:Landroid/net/wifi/WifiManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmobileSignalLevel(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mobileSignalLevel:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetserviceState(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->serviceState:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetwifiSignalLevel(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->wifiSignalLevel:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetwifiSignalStrength(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->wifiSignalStrength:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputactiveSubId(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->activeSubId:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputcurWifiNetwork(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Landroid/net/Network;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->curWifiNetwork:Landroid/net/Network;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputdataConnectionState(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->dataConnectionState:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputisFirstTimeFromScreenOff(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isFirstTimeFromScreenOff:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputisLaucherCheckerEnabled(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isLaucherCheckerEnabled:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputisUserMobileDataEnabled(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isUserMobileDataEnabled:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmBrainServiceWrapper(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mBrainServiceWrapper:Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsCellularNetwork(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mIsCellularNetwork:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsUsingAMSChange(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mIsUsingAMSChange:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsWifiNetwork(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mIsWifiNetwork:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmobileSignalLevel(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mobileSignalLevel:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmobileSignalStrength(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mobileSignalStrength:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputserviceState(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->serviceState:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputwifiSignalLevel(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->wifiSignalLevel:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputwifiSignalStrength(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->wifiSignalStrength:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetRunningAppProcessByUid(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;I)Ljava/util/List;
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getRunningAppProcessByUid(I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetRunningPid(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)[I
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getRunningPid()[I

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhandleComingTask(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->handleComingTask(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$minitializeAfterMBrainCallbackEstablished(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->initializeAfterMBrainCallbackEstablished()V

    return-void
.end method

.method static bridge synthetic -$$Nest$misMBrainServiceWrapperInitialized(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)Z
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isMBrainServiceWrapperInitialized()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misWifiManagerInitialized(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)Z
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isWifiManagerInitialized()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mnotifyAppSwitch(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;ZI)Z
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->notifyAppSwitch(ZI)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mnotifyAppSwitch(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;ZILjava/lang/String;I)Z
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->notifyAppSwitch(ZILjava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mnotifyAudioRouteChange(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->notifyAudioRouteChange()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnotifyNetworkChange(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;ZZ)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->notifyNetworkChange(ZZ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnotifyTelephonyStateChange(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->notifyTelephonyStateChange()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpublishMBrainJava(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->publishMBrainJava()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrecordTelephonyState(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->recordTelephonyState()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateRouteInfo(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Landroid/media/MediaRouter$RouteInfo;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->updateRouteInfo(Landroid/media/MediaRouter$RouteInfo;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 8
    .param p1, "context"    # Landroid/content/Context;

    .line 159
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 110
    const-string v0, "MBrainLocalService"

    iput-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->TAG:Ljava/lang/String;

    .line 127
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mIsWifiNetwork:Z

    .line 128
    iput-boolean v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mIsCellularNetwork:Z

    .line 129
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->curWifiNetwork:Landroid/net/Network;

    .line 131
    const/16 v2, 0x32

    iput v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->APP_SWITCH_MIN_INTERVAL:I

    .line 132
    iput-boolean v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isLaucherCheckerEnabled:Z

    .line 133
    iput-boolean v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isFirstTimeFromScreenOff:Z

    .line 134
    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->preForegroundAppSwitchNotifyTimeStamp:J

    .line 136
    new-instance v2, Ljava/util/concurrent/CountDownLatch;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->countDownLatch:Ljava/util/concurrent/CountDownLatch;

    .line 138
    iput-object v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mMBrainNotifyWrapper:Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;

    .line 139
    iput-boolean v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mIsUsingAMSChange:Z

    .line 141
    const/16 v2, 0x64

    iput v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->DEFAULT_SIGNAL_STRENGTH:I

    .line 142
    const/4 v4, -0x1

    iput v4, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->DEFAULT_SIGNAL_LEVEL:I

    .line 145
    const/16 v5, -0x3e8

    iput v5, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->SIGNAL_COMBO_MULTIPLIER:I

    .line 148
    iput v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->wifiSignalStrength:I

    .line 149
    iput v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mobileSignalStrength:I

    .line 151
    iput v4, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->wifiSignalLevel:I

    .line 152
    iput v4, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mobileSignalLevel:I

    .line 155
    const/16 v2, 0x277b

    iput v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->TEST_BROWSER_UID:I

    .line 156
    const-string v2, "com.android.browser"

    iput-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->TEST_BROWSER_PACKAGENAME:Ljava/lang/String;

    .line 248
    iput-boolean v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isMBrainJavaLaunched:Z

    .line 271
    new-instance v2, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$3;

    invoke-direct {v2, p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$3;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    iput-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mUidObserver:Landroid/app/IUidObserver;

    .line 867
    new-instance v2, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$7;

    invoke-direct {v2, p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$7;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    iput-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->shutDownReceiver:Landroid/content/BroadcastReceiver;

    .line 1019
    new-instance v2, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$10;

    invoke-direct {v2, p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$10;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    iput-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->wifiSignalStrengthReceiver:Landroid/content/BroadcastReceiver;

    .line 1139
    iput v4, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->dataConnectionState:I

    .line 1140
    iput v3, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->serviceState:I

    .line 1141
    iput-boolean v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isUserMobileDataEnabled:Z

    .line 1142
    iput-boolean v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->dataEnableForApn:Z

    .line 1143
    iput v4, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->activeSubId:I

    .line 1144
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->telephonyRecord:Ljava/util/List;

    .line 1147
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->telephonyCountDownHandler:Landroid/os/Handler;

    .line 1149
    const/16 v0, 0x7530

    iput v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->TELEPHONY_NOTIFY_COOL_TIME:I

    .line 1151
    new-instance v0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$SignalStrengthsListener;

    invoke-direct {v0, p0, v1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$SignalStrengthsListener;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Lcom/mediatek/mbrainlocalservice/MBrainLocalService$SignalStrengthsListener-IA;)V

    iput-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mSignalStrengthListener:Lcom/mediatek/mbrainlocalservice/MBrainLocalService$SignalStrengthsListener;

    .line 1152
    new-instance v0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$DataConnectionStateListener;

    invoke-direct {v0, p0, v1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$DataConnectionStateListener;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Lcom/mediatek/mbrainlocalservice/MBrainLocalService$DataConnectionStateListener-IA;)V

    iput-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mDataConnectionStateListener:Lcom/mediatek/mbrainlocalservice/MBrainLocalService$DataConnectionStateListener;

    .line 1154
    new-instance v0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$ServiceStateListener;

    invoke-direct {v0, p0, v1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$ServiceStateListener;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Lcom/mediatek/mbrainlocalservice/MBrainLocalService$ServiceStateListener-IA;)V

    iput-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mServiceStateListener:Lcom/mediatek/mbrainlocalservice/MBrainLocalService$ServiceStateListener;

    .line 1155
    new-instance v0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$UserMobileDataStateListener;

    invoke-direct {v0, p0, v1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$UserMobileDataStateListener;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Lcom/mediatek/mbrainlocalservice/MBrainLocalService$UserMobileDataStateListener-IA;)V

    iput-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mUserMobileDataStateListener:Lcom/mediatek/mbrainlocalservice/MBrainLocalService$UserMobileDataStateListener;

    .line 1157
    new-instance v0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$ActiveDataSubscriptionIdListener;

    invoke-direct {v0, p0, v1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$ActiveDataSubscriptionIdListener;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;Lcom/mediatek/mbrainlocalservice/MBrainLocalService$ActiveDataSubscriptionIdListener-IA;)V

    iput-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mActiveDataSubScriptionIdListener:Lcom/mediatek/mbrainlocalservice/MBrainLocalService$ActiveDataSubscriptionIdListener;

    .line 1177
    new-instance v0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$11;

    invoke-direct {v0, p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$11;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    iput-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->reportTelephonyChange:Ljava/lang/Runnable;

    .line 1276
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->apiSeq:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 160
    iput-object p1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mContext:Landroid/content/Context;

    .line 161
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;->getInstance()Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mMBrainNotifyWrapper:Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;

    .line 162
    return-void
.end method

.method private getAndroidId()Ljava/lang/String;
    .registers 2

    .line 837
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mAndroidId:Ljava/lang/String;

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/helper/Utils;->isValidString(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 838
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mAndroidId:Ljava/lang/String;

    return-object v0

    .line 840
    :cond_b
    const-string v0, ""

    return-object v0
.end method

.method private getAudioStatusInfo()Ljava/lang/String;
    .registers 5

    .line 1408
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isMediaRouterInitialized()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 1409
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mRouter:Landroid/media/MediaRouter;

    invoke-virtual {v0}, Landroid/media/MediaRouter;->getDefaultRoute()Landroid/media/MediaRouter$RouteInfo;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->updateRouteInfo(Landroid/media/MediaRouter$RouteInfo;)V

    .line 1411
    :cond_f
    iget v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mRouteDeviceType:I

    iget v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mRouteVolume:I

    iget v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mRouteVolumeMax:I

    iget v3, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mRoutePlaybackType:I

    .line 1412
    invoke-static {v0, v1, v2, v3}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getAudioStatusInfo(IIII)Ljava/lang/String;

    move-result-object v0

    .line 1411
    return-object v0
.end method

.method private getBatteryStatusInfo()Ljava/lang/String;
    .registers 5

    .line 1401
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper;->getLevel()I

    move-result v0

    .line 1402
    .local v0, "batteryLevel":I
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper;->getStatus()I

    move-result v1

    .line 1403
    .local v1, "chargeStatus":I
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper;->getApproach()I

    move-result v2

    .line 1404
    .local v2, "chargeApproach":I
    invoke-static {v0, v1, v2}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getBatteryStatusInfo(III)Ljava/lang/String;

    move-result-object v3

    return-object v3
.end method

.method private getBuildInfo()V
    .registers 1

    .line 718
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->initAndroidId()V

    .line 719
    return-void
.end method

.method private getCellularStatsbyUid(I)Landroid/app/usage/NetworkStats;
    .registers 12
    .param p1, "uid"    # I

    .line 818
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isNetworkStatsManagerInitialized()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_24

    .line 820
    :try_start_7
    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mNetStatsManager:Landroid/app/usage/NetworkStatsManager;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getSubscriberId(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    const/4 v3, 0x0

    const-wide/16 v5, 0x0

    move v9, p1

    invoke-virtual/range {v2 .. v9}, Landroid/app/usage/NetworkStatsManager;->queryDetailsForUid(ILjava/lang/String;JJI)Landroid/app/usage/NetworkStats;

    move-result-object v0
    :try_end_1a
    .catch Ljava/lang/SecurityException; {:try_start_7 .. :try_end_1a} :catch_1b

    return-object v0

    .line 821
    :catch_1b
    move-exception v0

    .line 822
    .local v0, "e":Ljava/lang/SecurityException;
    const-string v2, "MBrainLocalService"

    const-string v3, "getCellularStatsbyUid SecurityException"

    invoke-static {v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 823
    return-object v1

    .line 826
    .end local v0    # "e":Ljava/lang/SecurityException;
    :cond_24
    return-object v1
.end method

.method private getChargeInfo()Ljava/lang/String;
    .registers 4

    .line 1635
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper;->getStatus()I

    move-result v0

    invoke-static {}, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper;->getApproach()I

    move-result v1

    invoke-static {}, Lcom/mediatek/mbrainlocalservice/charge/ChargeHelper;->getLevel()I

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getChargeInfo(III)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getConnectivityInfo()Ljava/lang/String;
    .registers 3

    .line 1528
    iget-boolean v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mIsWifiNetwork:Z

    if-eqz v0, :cond_15

    iget-boolean v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mIsCellularNetwork:Z

    if-eqz v0, :cond_15

    .line 1529
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getWifiResponse()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getTelephonyResponse()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getWifiCellularNetworkResponse(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .local v0, "response":Ljava/lang/String;
    goto :goto_2b

    .line 1530
    .end local v0    # "response":Ljava/lang/String;
    :cond_15
    iget-boolean v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mIsWifiNetwork:Z

    if-eqz v0, :cond_1e

    .line 1531
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getWifiResponse()Ljava/lang/String;

    move-result-object v0

    .restart local v0    # "response":Ljava/lang/String;
    goto :goto_2b

    .line 1532
    .end local v0    # "response":Ljava/lang/String;
    :cond_1e
    iget-boolean v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mIsCellularNetwork:Z

    if-eqz v0, :cond_27

    .line 1533
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getTelephonyResponse()Ljava/lang/String;

    move-result-object v0

    .restart local v0    # "response":Ljava/lang/String;
    goto :goto_2b

    .line 1535
    .end local v0    # "response":Ljava/lang/String;
    :cond_27
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getNoWifiCellularNetworkResponse()Ljava/lang/String;

    move-result-object v0

    .line 1537
    .restart local v0    # "response":Ljava/lang/String;
    :goto_2b
    iget-object v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/mediatek/mbrainlocalservice/helper/Utils;->isAirplaneModeOn(Landroid/content/Context;)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->addAirplaneMode(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private getDataUsageFromNetworkStats(Landroid/app/usage/NetworkStats;)J
    .registers 9
    .param p1, "stats"    # Landroid/app/usage/NetworkStats;

    .line 844
    const-wide/16 v0, 0x0

    .line 845
    .local v0, "totalDataByte":J
    new-instance v2, Landroid/app/usage/NetworkStats$Bucket;

    invoke-direct {v2}, Landroid/app/usage/NetworkStats$Bucket;-><init>()V

    .line 846
    .local v2, "bucket":Landroid/app/usage/NetworkStats$Bucket;
    :goto_7
    invoke-virtual {p1}, Landroid/app/usage/NetworkStats;->hasNextBucket()Z

    move-result v3

    if-eqz v3, :cond_1e

    invoke-virtual {p1, v2}, Landroid/app/usage/NetworkStats;->getNextBucket(Landroid/app/usage/NetworkStats$Bucket;)Z

    move-result v3

    if-eqz v3, :cond_1e

    .line 847
    invoke-virtual {v2}, Landroid/app/usage/NetworkStats$Bucket;->getTxBytes()J

    move-result-wide v3

    invoke-virtual {v2}, Landroid/app/usage/NetworkStats$Bucket;->getRxBytes()J

    move-result-wide v5

    add-long/2addr v3, v5

    add-long/2addr v0, v3

    goto :goto_7

    .line 849
    :cond_1e
    invoke-virtual {p1}, Landroid/app/usage/NetworkStats;->close()V

    .line 850
    return-wide v0
.end method

.method private getJSONFromMemoryInfo(ILandroid/os/Debug$MemoryInfo;)Ljava/lang/String;
    .registers 16
    .param p1, "pid"    # I
    .param p2, "info"    # Landroid/os/Debug$MemoryInfo;

    .line 1449
    if-eqz p2, :cond_30

    .line 1450
    invoke-virtual {p2}, Landroid/os/Debug$MemoryInfo;->getTotalPss()I

    move-result v7

    .line 1451
    .local v7, "pss":I
    invoke-virtual {p2}, Landroid/os/Debug$MemoryInfo;->getTotalPrivateClean()I

    move-result v0

    invoke-virtual {p2}, Landroid/os/Debug$MemoryInfo;->getTotalPrivateDirty()I

    move-result v1

    add-int v8, v0, v1

    .line 1452
    .local v8, "uss":I
    invoke-virtual {p2}, Landroid/os/Debug$MemoryInfo;->getTotalSharedClean()I

    move-result v0

    add-int/2addr v0, v8

    invoke-virtual {p2}, Landroid/os/Debug$MemoryInfo;->getTotalSharedDirty()I

    move-result v1

    add-int v9, v0, v1

    .line 1453
    .local v9, "rss":I
    invoke-virtual {p2}, Landroid/os/Debug$MemoryInfo;->getTotalSwappablePss()I

    move-result v10

    .line 1454
    .local v10, "swap":I
    iget v11, p2, Landroid/os/Debug$MemoryInfo;->dalvikPss:I

    .line 1455
    .local v11, "javaHeap":I
    iget v12, p2, Landroid/os/Debug$MemoryInfo;->nativePss:I

    .line 1456
    .local v12, "nativeHeap":I
    nop

    .line 1457
    move v0, p1

    move v1, v7

    move v2, v8

    move v3, v9

    move v4, v10

    move v5, v11

    move v6, v12

    invoke-static/range {v0 .. v6}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getProcessMemoryJSON(IIIIIII)Ljava/lang/String;

    move-result-object v0

    .line 1456
    return-object v0

    .line 1459
    .end local v7    # "pss":I
    .end local v8    # "uss":I
    .end local v9    # "rss":I
    .end local v10    # "swap":I
    .end local v11    # "javaHeap":I
    .end local v12    # "nativeHeap":I
    :cond_30
    const/4 v0, 0x0

    return-object v0
.end method

.method private getMBrainServiceWrapper()Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;
    .registers 2

    .line 937
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mBrainServiceWrapper:Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;

    return-object v0
.end method

.method private getNetworkSignalCombo(Z)I
    .registers 5
    .param p1, "isWifi"    # Z

    .line 1617
    const/4 v0, 0x0

    if-eqz p1, :cond_14

    .line 1618
    iget v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->wifiSignalStrength:I

    if-lez v1, :cond_8

    .line 1619
    return v0

    .line 1621
    :cond_8
    iget v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->wifiSignalStrength:I

    .line 1622
    iget v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->wifiSignalLevel:I

    if-lez v2, :cond_12

    iget v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->wifiSignalLevel:I

    mul-int/lit16 v0, v0, -0x3e8

    :cond_12
    add-int/2addr v1, v0

    .line 1621
    return v1

    .line 1625
    :cond_14
    iget v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mobileSignalStrength:I

    if-lez v1, :cond_19

    .line 1626
    return v0

    .line 1628
    :cond_19
    iget v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mobileSignalStrength:I

    .line 1629
    iget v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mobileSignalLevel:I

    if-lez v2, :cond_23

    iget v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mobileSignalLevel:I

    mul-int/lit16 v0, v0, -0x3e8

    :cond_23
    add-int/2addr v1, v0

    .line 1628
    return v1
.end method

.method private getNetworkUsagebyUid(I)V
    .registers 14
    .param p1, "uid"    # I

    .line 782
    invoke-direct {p0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getWifiStatsbyUid(I)Landroid/app/usage/NetworkStats;

    move-result-object v0

    .line 783
    .local v0, "wifiNetStats":Landroid/app/usage/NetworkStats;
    invoke-direct {p0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getCellularStatsbyUid(I)Landroid/app/usage/NetworkStats;

    move-result-object v1

    .line 784
    .local v1, "cellularNetStats":Landroid/app/usage/NetworkStats;
    const-wide/16 v2, 0x0

    .line 785
    .local v2, "totalWifiByte":J
    const-wide/16 v4, 0x0

    .line 787
    .local v4, "totalCellularByte":J
    const-string v6, "MBrainLocalService"

    if-nez v0, :cond_16

    .line 788
    const-string v7, "wifiNetStats cannot be retrieved"

    invoke-static {v6, v7}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1a

    .line 790
    :cond_16
    invoke-direct {p0, v0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getDataUsageFromNetworkStats(Landroid/app/usage/NetworkStats;)J

    move-result-wide v2

    .line 793
    :goto_1a
    if-nez v1, :cond_22

    .line 794
    const-string v7, "cellularNetStats cannot be retrieved"

    invoke-static {v6, v7}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_26

    .line 796
    :cond_22
    invoke-direct {p0, v1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getDataUsageFromNetworkStats(Landroid/app/usage/NetworkStats;)J

    move-result-wide v4

    .line 798
    :goto_26
    add-long v7, v2, v4

    .line 799
    .local v7, "totalDataByte":J
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "getNetworkUsagebyUid: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", totalWifiByte: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 800
    invoke-static {v2, v3}, Lcom/mediatek/mbrainlocalservice/helper/Utils;->convertByteToMByte(J)J

    move-result-wide v10

    invoke-virtual {v9, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "MB, totalCellularByte: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 801
    invoke-static {v4, v5}, Lcom/mediatek/mbrainlocalservice/helper/Utils;->convertByteToMByte(J)J

    move-result-wide v10

    invoke-virtual {v9, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", totalData: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 802
    invoke-static {v7, v8}, Lcom/mediatek/mbrainlocalservice/helper/Utils;->convertByteToMByte(J)J

    move-result-wide v10

    invoke-virtual {v9, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "MB"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 799
    invoke-static {v6, v9}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 803
    return-void
.end method

.method private getNotifyCellularInfo()Ljava/lang/String;
    .registers 7

    .line 1583
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isTelephonyManagerInitialized()Z

    move-result v0

    if-eqz v0, :cond_3d

    .line 1584
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getDataNetworkType()I

    move-result v0

    .line 1585
    .local v0, "networkType":I
    iget-object v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getSimOperator()Ljava/lang/String;

    move-result-object v1

    .line 1586
    .local v1, "operator":Ljava/lang/String;
    const/4 v2, 0x0

    .line 1588
    .local v2, "simOperator":I
    :try_start_13
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_17
    .catch Ljava/lang/NumberFormatException; {:try_start_13 .. :try_end_17} :catch_19

    move v2, v3

    .line 1591
    goto :goto_32

    .line 1589
    :catch_19
    move-exception v3

    .line 1590
    .local v3, "e":Ljava/lang/NumberFormatException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "sim operator failed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "MBrainLocalService"

    invoke-static {v5, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1592
    .end local v3    # "e":Ljava/lang/NumberFormatException;
    :goto_32
    const/4 v3, 0x0

    invoke-direct {p0, v3}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getNetworkSignalCombo(Z)I

    move-result v3

    .line 1593
    .local v3, "signalCombo":I
    nop

    .line 1594
    invoke-static {v0, v2, v3}, Lcom/mediatek/mbrainlocalservice/helper/NotifyMessageHelper;->generateCellularInfoNotifyMsg(III)Ljava/lang/String;

    move-result-object v4

    .line 1593
    return-object v4

    .line 1596
    .end local v0    # "networkType":I
    .end local v1    # "operator":Ljava/lang/String;
    .end local v2    # "simOperator":I
    .end local v3    # "signalCombo":I
    :cond_3d
    const-string v0, ""

    return-object v0
.end method

.method private getNotifyWifiInfo()Ljava/lang/String;
    .registers 7

    .line 1600
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->curWifiNetwork:Landroid/net/Network;

    if-eqz v0, :cond_35

    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isConnectivityManagerInitialized()Z

    move-result v0

    if-eqz v0, :cond_35

    .line 1601
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mConnectivityManager:Landroid/net/ConnectivityManager;

    iget-object v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->curWifiNetwork:Landroid/net/Network;

    invoke-virtual {v0, v1}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v0

    .line 1602
    .local v0, "networkcapability":Landroid/net/NetworkCapabilities;
    if-eqz v0, :cond_35

    .line 1603
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities;->getTransportInfo()Landroid/net/TransportInfo;

    move-result-object v1

    .line 1604
    .local v1, "transportInfo":Landroid/net/TransportInfo;
    instance-of v2, v1, Landroid/net/wifi/WifiInfo;

    if-eqz v2, :cond_35

    .line 1605
    move-object v2, v1

    check-cast v2, Landroid/net/wifi/WifiInfo;

    invoke-virtual {v2}, Landroid/net/wifi/WifiInfo;->getWifiStandard()I

    move-result v2

    .line 1606
    .local v2, "wifiStandard":I
    move-object v3, v1

    check-cast v3, Landroid/net/wifi/WifiInfo;

    invoke-virtual {v3}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result v3

    .line 1607
    .local v3, "frequency":I
    const/4 v4, 0x1

    invoke-direct {p0, v4}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getNetworkSignalCombo(Z)I

    move-result v4

    .line 1608
    .local v4, "signalCombo":I
    nop

    .line 1609
    invoke-static {v2, v3, v4}, Lcom/mediatek/mbrainlocalservice/helper/NotifyMessageHelper;->generateWifiInfoNotifyMsg(III)Ljava/lang/String;

    move-result-object v5

    .line 1608
    return-object v5

    .line 1613
    .end local v0    # "networkcapability":Landroid/net/NetworkCapabilities;
    .end local v1    # "transportInfo":Landroid/net/TransportInfo;
    .end local v2    # "wifiStandard":I
    .end local v3    # "frequency":I
    .end local v4    # "signalCombo":I
    :cond_35
    const-string v0, ""

    return-object v0
.end method

.method private getPidFromPackageName(Ljava/lang/String;)Ljava/util/List;
    .registers 7
    .param p1, "packageName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 707
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mActivityManager:Landroid/app/ActivityManager;

    invoke-virtual {v0}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object v0

    .line 708
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Landroid/app/ActivityManager$RunningAppProcessInfo;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 709
    .local v1, "pids":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 710
    .local v3, "info":Landroid/app/ActivityManager$RunningAppProcessInfo;
    iget-object v4, v3, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    invoke-virtual {v4, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2c

    .line 711
    iget v4, v3, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 713
    .end local v3    # "info":Landroid/app/ActivityManager$RunningAppProcessInfo;
    :cond_2c
    goto :goto_f

    .line 714
    :cond_2d
    return-object v1
.end method

.method private getProcessMemoryInfo([IZ)Ljava/lang/String;
    .registers 8
    .param p1, "pids"    # [I
    .param p2, "isAMSMode"    # Z

    .line 1423
    const/4 v0, 0x0

    .line 1424
    .local v0, "processes":[Ljava/lang/String;
    if-eqz p2, :cond_34

    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isActivityManagerInitialized()Z

    move-result v1

    if-eqz v1, :cond_34

    .line 1425
    iget-object v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mActivityManager:Landroid/app/ActivityManager;

    invoke-virtual {v1, p1}, Landroid/app/ActivityManager;->getProcessMemoryInfo([I)[Landroid/os/Debug$MemoryInfo;

    move-result-object v1

    .line 1426
    .local v1, "memoryInfo":[Landroid/os/Debug$MemoryInfo;
    if-eqz v1, :cond_2d

    array-length v2, v1

    if-lez v2, :cond_2d

    .line 1427
    array-length v2, v1

    new-array v0, v2, [Ljava/lang/String;

    .line 1428
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_18
    array-length v3, v1

    if-ge v2, v3, :cond_28

    .line 1429
    aget v3, p1, v2

    aget-object v4, v1, v2

    invoke-direct {p0, v3, v4}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getJSONFromMemoryInfo(ILandroid/os/Debug$MemoryInfo;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v2

    .line 1428
    add-int/lit8 v2, v2, 0x1

    goto :goto_18

    .line 1431
    .end local v2    # "i":I
    :cond_28
    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getProcessMemory([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 1433
    :cond_2d
    const-string v2, "MemoryInfo is empty"

    invoke-static {v2}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getFailTaskResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 1435
    .end local v1    # "memoryInfo":[Landroid/os/Debug$MemoryInfo;
    :cond_34
    if-nez p2, :cond_57

    .line 1436
    array-length v1, p1

    new-array v0, v1, [Ljava/lang/String;

    .line 1437
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_3a
    array-length v2, p1

    if-ge v1, v2, :cond_52

    .line 1438
    new-instance v2, Landroid/os/Debug$MemoryInfo;

    invoke-direct {v2}, Landroid/os/Debug$MemoryInfo;-><init>()V

    .line 1439
    .local v2, "memoryInfo":Landroid/os/Debug$MemoryInfo;
    aget v3, p1, v1

    invoke-static {v3, v2}, Landroid/os/Debug;->getMemoryInfo(ILandroid/os/Debug$MemoryInfo;)Z

    .line 1440
    aget v3, p1, v1

    invoke-direct {p0, v3, v2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getJSONFromMemoryInfo(ILandroid/os/Debug$MemoryInfo;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v1

    .line 1437
    .end local v2    # "memoryInfo":Landroid/os/Debug$MemoryInfo;
    add-int/lit8 v1, v1, 0x1

    goto :goto_3a

    .line 1442
    .end local v1    # "i":I
    :cond_52
    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getProcessMemory([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 1445
    :cond_57
    const-string v1, "no ActivityManager"

    invoke-static {v1}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getFailTaskResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private getRunningAppProcessByUid(I)Ljava/util/List;
    .registers 6
    .param p1, "uid"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Landroid/app/ActivityManager$RunningAppProcessInfo;",
            ">;"
        }
    .end annotation

    .line 693
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->refreshRunningAppPrecessesInfo()V

    .line 694
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mRunningAppProcesslist:Ljava/util/List;

    if-nez v0, :cond_9

    .line 695
    const/4 v0, 0x0

    return-object v0

    .line 697
    :cond_9
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 698
    .local v0, "processesInfo":Ljava/util/List;, "Ljava/util/List<Landroid/app/ActivityManager$RunningAppProcessInfo;>;"
    iget-object v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mRunningAppProcesslist:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_14
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 699
    .local v2, "info":Landroid/app/ActivityManager$RunningAppProcessInfo;
    if-eqz p1, :cond_29

    iget v3, v2, Landroid/app/ActivityManager$RunningAppProcessInfo;->uid:I

    if-ne p1, v3, :cond_29

    .line 700
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 702
    .end local v2    # "info":Landroid/app/ActivityManager$RunningAppProcessInfo;
    :cond_29
    goto :goto_14

    .line 703
    :cond_2a
    return-object v0
.end method

.method private getRunningPid()[I
    .registers 6

    .line 1692
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isActivityManagerInitialized()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 1693
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mActivityManager:Landroid/app/ActivityManager;

    invoke-virtual {v0}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object v0

    .line 1694
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Landroid/app/ActivityManager$RunningAppProcessInfo;>;"
    const/16 v1, 0xa

    new-array v2, v1, [I

    .line 1695
    .local v2, "pids":[I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_11
    if-ge v3, v1, :cond_20

    .line 1696
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/ActivityManager$RunningAppProcessInfo;

    iget v4, v4, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    aput v4, v2, v3

    .line 1695
    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    .line 1698
    .end local v3    # "i":I
    :cond_20
    return-object v2

    .line 1700
    .end local v0    # "list":Ljava/util/List;, "Ljava/util/List<Landroid/app/ActivityManager$RunningAppProcessInfo;>;"
    .end local v2    # "pids":[I
    :cond_21
    const/4 v0, 0x0

    return-object v0
.end method

.method private getScreenBrightness()I
    .registers 4

    .line 1523
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "screen_brightness"

    const/4 v2, -0x1

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method private getSlotId(I)I
    .registers 8
    .param p1, "activeSubId"    # I

    .line 1203
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mContext:Landroid/content/Context;

    .line 1204
    const-string v1, "telephony_subscription_service"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/SubscriptionManager;

    .line 1205
    .local v0, "subScriptionManager":Landroid/telephony/SubscriptionManager;
    const/4 v1, -0x1

    if-eqz v0, :cond_37

    .line 1206
    invoke-virtual {v0}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfoList()Ljava/util/List;

    move-result-object v2

    .line 1207
    .local v2, "list":Ljava/util/List;, "Ljava/util/List<Landroid/telephony/SubscriptionInfo;>;"
    if-eqz v2, :cond_36

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_36

    .line 1208
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_35

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/telephony/SubscriptionInfo;

    .line 1209
    .local v4, "info":Landroid/telephony/SubscriptionInfo;
    invoke-virtual {v4}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v5

    if-ne v5, p1, :cond_34

    .line 1210
    invoke-virtual {v4}, Landroid/telephony/SubscriptionInfo;->getSimSlotIndex()I

    move-result v1

    return v1

    .line 1212
    .end local v4    # "info":Landroid/telephony/SubscriptionInfo;
    :cond_34
    goto :goto_1d

    :cond_35
    goto :goto_37

    .line 1214
    :cond_36
    return v1

    .line 1217
    .end local v2    # "list":Ljava/util/List;, "Ljava/util/List<Landroid/telephony/SubscriptionInfo;>;"
    :cond_37
    :goto_37
    return v1
.end method

.method private getSubscriberId(I)Ljava/lang/String;
    .registers 3
    .param p1, "networkType"    # I

    .line 830
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isTelephonyManagerInitialized()Z

    move-result v0

    if-eqz v0, :cond_f

    if-nez p1, :cond_f

    .line 831
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSubscriberId()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 833
    :cond_f
    const-string v0, ""

    return-object v0
.end method

.method private getSystemMobileUsage()Ljava/lang/String;
    .registers 2

    .line 774
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getSystemNetworkUsage(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getSystemNetworkUsage()Ljava/lang/String;
    .registers 3

    .line 778
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getSystemWifiUsage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getSystemMobileUsage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getSystemNetworkUsageResponse(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getSystemNetworkUsage(I)Ljava/lang/String;
    .registers 33
    .param p1, "networkType"    # I

    .line 738
    move/from16 v8, p1

    const-wide/16 v9, 0x0

    .line 739
    .local v9, "totalTxByte":J
    const-wide/16 v11, 0x0

    .line 740
    .local v11, "totalTxPacket":J
    const-wide/16 v13, 0x0

    .line 741
    .local v13, "totalRxByte":J
    const-wide/16 v15, 0x0

    .line 742
    .local v15, "totalRxPacket":J
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v17

    .line 743
    .local v17, "endTime":J
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long v19, v0, v2

    .line 745
    .local v19, "startTime":J
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isNetworkStatsManagerInitialized()Z

    move-result v0

    const-string v6, "MBrainLocalService"

    if-eqz v0, :cond_5c

    .line 747
    move-object/from16 v7, p0

    :try_start_22
    iget-object v1, v7, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mNetStatsManager:Landroid/app/usage/NetworkStatsManager;

    .line 748
    invoke-direct/range {p0 .. p1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getSubscriberId(I)Ljava/lang/String;

    move-result-object v3
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_22 .. :try_end_28} :catch_50
    .catch Ljava/lang/SecurityException; {:try_start_22 .. :try_end_28} :catch_50

    .line 747
    move/from16 v2, p1

    move-wide/from16 v4, v19

    move-wide/from16 v21, v9

    move-object v9, v6

    .end local v9    # "totalTxByte":J
    .local v21, "totalTxByte":J
    move-wide/from16 v6, v17

    :try_start_31
    invoke-virtual/range {v1 .. v7}, Landroid/app/usage/NetworkStatsManager;->querySummaryForDevice(ILjava/lang/String;JJ)Landroid/app/usage/NetworkStats$Bucket;

    move-result-object v0

    .line 749
    .local v0, "bucket":Landroid/app/usage/NetworkStats$Bucket;
    invoke-virtual {v0}, Landroid/app/usage/NetworkStats$Bucket;->getTxBytes()J

    move-result-wide v1
    :try_end_39
    .catch Landroid/os/RemoteException; {:try_start_31 .. :try_end_39} :catch_4e
    .catch Ljava/lang/SecurityException; {:try_start_31 .. :try_end_39} :catch_4e

    .line 750
    .end local v21    # "totalTxByte":J
    .local v1, "totalTxByte":J
    :try_start_39
    invoke-virtual {v0}, Landroid/app/usage/NetworkStats$Bucket;->getTxPackets()J

    move-result-wide v3

    move-wide v11, v3

    .line 751
    invoke-virtual {v0}, Landroid/app/usage/NetworkStats$Bucket;->getRxBytes()J

    move-result-wide v3

    move-wide v13, v3

    .line 752
    invoke-virtual {v0}, Landroid/app/usage/NetworkStats$Bucket;->getRxPackets()J

    move-result-wide v3
    :try_end_47
    .catch Landroid/os/RemoteException; {:try_start_39 .. :try_end_47} :catch_4a
    .catch Ljava/lang/SecurityException; {:try_start_39 .. :try_end_47} :catch_4a

    move-wide v15, v3

    .line 755
    .end local v0    # "bucket":Landroid/app/usage/NetworkStats$Bucket;
    move-wide v9, v1

    goto :goto_66

    .line 753
    :catch_4a
    move-exception v0

    move-wide/from16 v21, v1

    goto :goto_54

    .end local v1    # "totalTxByte":J
    .restart local v21    # "totalTxByte":J
    :catch_4e
    move-exception v0

    goto :goto_54

    .end local v21    # "totalTxByte":J
    .restart local v9    # "totalTxByte":J
    :catch_50
    move-exception v0

    move-wide/from16 v21, v9

    move-object v9, v6

    .line 754
    .end local v9    # "totalTxByte":J
    .local v0, "e":Ljava/lang/Exception;
    .restart local v21    # "totalTxByte":J
    :goto_54
    const-string v1, "getSystemNetworkUsage exception"

    invoke-static {v9, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 755
    .end local v0    # "e":Ljava/lang/Exception;
    move-wide/from16 v9, v21

    goto :goto_66

    .line 757
    .end local v21    # "totalTxByte":J
    .restart local v9    # "totalTxByte":J
    :cond_5c
    move-wide/from16 v21, v9

    move-object v9, v6

    .end local v9    # "totalTxByte":J
    .restart local v21    # "totalTxByte":J
    const-string v0, "getSystemNetworkUsage isNetworkStatsManagerInitialized failed"

    invoke-static {v9, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    move-wide/from16 v9, v21

    .line 760
    .end local v21    # "totalTxByte":J
    .restart local v9    # "totalTxByte":J
    :goto_66
    const/4 v0, 0x1

    if-ne v8, v0, :cond_76

    .line 761
    move-wide/from16 v23, v9

    move-wide/from16 v25, v11

    move-wide/from16 v27, v13

    move-wide/from16 v29, v15

    invoke-static/range {v23 .. v30}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getSystemWifiUsageResponse(JJJJ)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 762
    :cond_76
    if-nez v8, :cond_85

    .line 763
    move-wide/from16 v23, v9

    move-wide/from16 v25, v11

    move-wide/from16 v27, v13

    move-wide/from16 v29, v15

    invoke-static/range {v23 .. v30}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getSystemMobileUsageResponse(JJJJ)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 765
    :cond_85
    const-string v0, ""

    return-object v0
.end method

.method private getSystemStatusInfo()Ljava/lang/String;
    .registers 6

    .line 1392
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getBatteryStatusInfo()Ljava/lang/String;

    move-result-object v0

    .line 1393
    .local v0, "batteryInfo":Ljava/lang/String;
    iget-boolean v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mIsWifiNetwork:Z

    iget-boolean v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mIsCellularNetwork:Z

    .line 1394
    invoke-static {v1, v2}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getNetworkStatusInfo(ZZ)Ljava/lang/String;

    move-result-object v1

    .line 1395
    .local v1, "networkInfo":Ljava/lang/String;
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getAudioStatusInfo()Ljava/lang/String;

    move-result-object v2

    .line 1396
    .local v2, "audioInfo":Ljava/lang/String;
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getUsbStatusInfo()Ljava/lang/String;

    move-result-object v3

    .line 1397
    .local v3, "usbInfo":Ljava/lang/String;
    invoke-static {v0, v1, v2, v3}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getSystemStatusInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    return-object v4
.end method

.method private getSystemWifiUsage()Ljava/lang/String;
    .registers 2

    .line 770
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getSystemNetworkUsage(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getTaskAppInfo(Ljava/lang/String;)Ljava/lang/String;
    .registers 16
    .param p1, "identity"    # Ljava/lang/String;

    .line 1463
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->isPackageManagerInitialized()Z

    move-result v0

    if-nez v0, :cond_b

    .line 1464
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->initPackageManager(Landroid/content/Context;)V

    .line 1466
    :cond_b
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1467
    .local v0, "processesInfo":Ljava/util/List;, "Ljava/util/List<Landroid/app/ActivityManager$RunningAppProcessInfo;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1468
    .local v1, "appsInfo":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ApplicationInfo;>;"
    const/4 v2, -0x1

    .line 1469
    .local v2, "uid":I
    invoke-static {p1}, Landroid/text/TextUtils;->isDigitsOnly(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_4e

    .line 1470
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 1471
    invoke-static {v2}, Landroid/os/Process;->isApplicationUid(I)Z

    move-result v3

    if-eqz v3, :cond_30

    .line 1472
    invoke-static {v2}, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->getAppInfoByUid(I)Ljava/util/List;

    move-result-object v1

    .line 1473
    invoke-direct {p0, v2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getRunningAppProcessByUid(I)Ljava/util/List;

    move-result-object v0

    move v9, v2

    goto :goto_60

    .line 1475
    :cond_30
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ACTION_GET_APP_INFO "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " is not application uid"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getFailTaskResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 1478
    :cond_4e
    invoke-static {p1}, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->getAppInfoByPackageName(Ljava/lang/String;)Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    .line 1479
    .local v3, "appInfo":Landroid/content/pm/ApplicationInfo;
    if-eqz v3, :cond_5f

    .line 1480
    iget v2, v3, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 1481
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1482
    invoke-direct {p0, v2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getRunningAppProcessByUid(I)Ljava/util/List;

    move-result-object v0

    move v9, v2

    goto :goto_60

    .line 1479
    :cond_5f
    move v9, v2

    .line 1486
    .end local v2    # "uid":I
    .end local v3    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .local v9, "uid":I
    :goto_60
    if-lez v9, :cond_104

    if-nez v0, :cond_66

    goto/16 :goto_104

    .line 1490
    :cond_66
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    move-object v10, v2

    .line 1491
    .local v10, "appsList":Ljava/util/List;, "Ljava/util/List<Lorg/json/JSONObject;>;"
    if-eqz v1, :cond_fd

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_fd

    .line 1492
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_78
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9e

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v12, v2

    check-cast v12, Landroid/content/pm/ApplicationInfo;

    .line 1493
    .local v12, "info":Landroid/content/pm/ApplicationInfo;
    iget-object v2, v12, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-static {v2}, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->getPackageInfoByPackageName(Ljava/lang/String;)Landroid/content/pm/PackageInfo;

    move-result-object v13

    .line 1494
    .local v13, "packageInfo":Landroid/content/pm/PackageInfo;
    if-eqz v13, :cond_9d

    .line 1495
    iget-object v3, v13, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    iget-object v4, v13, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    iget-wide v5, v13, Landroid/content/pm/PackageInfo;->firstInstallTime:J

    iget-wide v7, v13, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    move v2, v9

    invoke-static/range {v2 .. v8}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getAppInfoObject(ILjava/lang/String;Ljava/lang/String;JJ)Lorg/json/JSONObject;

    move-result-object v2

    invoke-interface {v10, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1497
    .end local v12    # "info":Landroid/content/pm/ApplicationInfo;
    .end local v13    # "packageInfo":Landroid/content/pm/PackageInfo;
    :cond_9d
    goto :goto_78

    :cond_9e
    nop

    .line 1502
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 1503
    .local v2, "appsArray":Lorg/json/JSONArray;
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_a8
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/json/JSONObject;

    .line 1504
    .local v4, "obj":Lorg/json/JSONObject;
    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 1505
    .end local v4    # "obj":Lorg/json/JSONObject;
    goto :goto_a8

    .line 1507
    :cond_b8
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1508
    .local v3, "processesList":Ljava/util/List;, "Ljava/util/List<Lorg/json/JSONObject;>;"
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_df

    .line 1509
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_c7
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_df

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 1510
    .local v5, "processInfo":Landroid/app/ActivityManager$RunningAppProcessInfo;
    iget v6, v5, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    iget-object v7, v5, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    invoke-static {v6, v7}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getProcessInfoObject(ILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1511
    .end local v5    # "processInfo":Landroid/app/ActivityManager$RunningAppProcessInfo;
    goto :goto_c7

    .line 1514
    :cond_df
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    .line 1515
    .local v4, "processesArray":Lorg/json/JSONArray;
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_e8
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_f8

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/json/JSONObject;

    .line 1516
    .local v6, "obj":Lorg/json/JSONObject;
    invoke-virtual {v4, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 1517
    .end local v6    # "obj":Lorg/json/JSONObject;
    goto :goto_e8

    .line 1519
    :cond_f8
    invoke-static {v9, v2, v4}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getAppResponse(ILorg/json/JSONArray;Lorg/json/JSONArray;)Ljava/lang/String;

    move-result-object v5

    return-object v5

    .line 1499
    .end local v2    # "appsArray":Lorg/json/JSONArray;
    .end local v3    # "processesList":Ljava/util/List;, "Ljava/util/List<Lorg/json/JSONObject;>;"
    .end local v4    # "processesArray":Lorg/json/JSONArray;
    :cond_fd
    const-string v2, "ACTION_GET_APP_INFO task cannot get apps"

    invoke-static {v2}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getFailTaskResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 1487
    .end local v10    # "appsList":Ljava/util/List;, "Ljava/util/List<Lorg/json/JSONObject;>;"
    :cond_104
    :goto_104
    const-string v2, "ACTION_GET_APP_INFO task cannot get uid"

    invoke-static {v2}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getFailTaskResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method private getTelephonyResponse()Ljava/lang/String;
    .registers 7

    .line 1541
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isTelephonyManagerInitialized()Z

    move-result v0

    if-eqz v0, :cond_44

    .line 1542
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getDataNetworkType()I

    move-result v0

    .line 1543
    .local v0, "networkType":I
    iget-object v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getSimOperator()Ljava/lang/String;

    move-result-object v1

    .line 1544
    .local v1, "operator":Ljava/lang/String;
    const/4 v2, 0x0

    .line 1546
    .local v2, "simOperator":I
    :try_start_13
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_17
    .catch Ljava/lang/NumberFormatException; {:try_start_13 .. :try_end_17} :catch_19

    move v2, v3

    .line 1549
    goto :goto_32

    .line 1547
    :catch_19
    move-exception v3

    .line 1548
    .local v3, "e":Ljava/lang/NumberFormatException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "sim operator failed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "MBrainLocalService"

    invoke-static {v5, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1551
    .end local v3    # "e":Ljava/lang/NumberFormatException;
    :goto_32
    iget-object v3, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v3}, Landroid/telephony/TelephonyManager;->getSignalStrength()Landroid/telephony/SignalStrength;

    move-result-object v3

    .line 1552
    .local v3, "signalStrength":Landroid/telephony/SignalStrength;
    const/4 v4, -0x1

    .line 1553
    .local v4, "signalStrengthLevel":I
    if-eqz v3, :cond_3f

    .line 1554
    invoke-virtual {v3}, Landroid/telephony/SignalStrength;->getLevel()I

    move-result v4

    .line 1556
    :cond_3f
    invoke-static {v0, v4, v2}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getCellularNetworkResponse(III)Ljava/lang/String;

    move-result-object v5

    return-object v5

    .line 1558
    .end local v0    # "networkType":I
    .end local v1    # "operator":Ljava/lang/String;
    .end local v2    # "simOperator":I
    .end local v3    # "signalStrength":Landroid/telephony/SignalStrength;
    .end local v4    # "signalStrengthLevel":I
    :cond_44
    const-string v0, "getTelephonyInfo failed"

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getWifiCellularNetworkFailResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getTrafficStats(I)Ljava/lang/String;
    .registers 18
    .param p1, "uid"    # I

    .line 236
    invoke-static/range {p1 .. p1}, Landroid/net/TrafficStats;->getUidTxBytes(I)J

    move-result-wide v0

    .line 237
    .local v0, "txBytes":J
    invoke-static/range {p1 .. p1}, Landroid/net/TrafficStats;->getUidTxPackets(I)J

    move-result-wide v2

    .line 238
    .local v2, "txPackets":J
    invoke-static/range {p1 .. p1}, Landroid/net/TrafficStats;->getUidRxBytes(I)J

    move-result-wide v4

    .line 239
    .local v4, "rxBytes":J
    invoke-static/range {p1 .. p1}, Landroid/net/TrafficStats;->getUidRxPackets(I)J

    move-result-wide v6

    .line 241
    .local v6, "rxPackets":J
    nop

    .line 242
    invoke-static/range {p1 .. p1}, Landroid/net/TrafficStats;->getUidTxBytes(I)J

    move-result-wide v8

    .line 243
    invoke-static/range {p1 .. p1}, Landroid/net/TrafficStats;->getUidTxPackets(I)J

    move-result-wide v10

    .line 244
    invoke-static/range {p1 .. p1}, Landroid/net/TrafficStats;->getUidRxBytes(I)J

    move-result-wide v12

    .line 245
    invoke-static/range {p1 .. p1}, Landroid/net/TrafficStats;->getUidRxPackets(I)J

    move-result-wide v14

    .line 241
    invoke-static/range {v8 .. v15}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getTrafficStatResponse(JJJJ)Ljava/lang/String;

    move-result-object v8

    return-object v8
.end method

.method private getUsbStatusInfo()Ljava/lang/String;
    .registers 5

    .line 1416
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/usb/UsbHelper;->getConnect()I

    move-result v0

    .line 1417
    .local v0, "connect":I
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/usb/UsbHelper;->getHost()I

    move-result v1

    .line 1418
    .local v1, "host":I
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/usb/UsbHelper;->getFunction()Ljava/lang/String;

    move-result-object v2

    .line 1419
    .local v2, "function":Ljava/lang/String;
    invoke-static {v0, v1, v2}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getUsbStatusInfo(IILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    return-object v3
.end method

.method private getWifiResponse()Ljava/lang/String;
    .registers 6

    .line 1563
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->curWifiNetwork:Landroid/net/Network;

    if-eqz v0, :cond_3d

    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isConnectivityManagerInitialized()Z

    move-result v0

    if-eqz v0, :cond_3d

    .line 1564
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mConnectivityManager:Landroid/net/ConnectivityManager;

    iget-object v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->curWifiNetwork:Landroid/net/Network;

    invoke-virtual {v0, v1}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v0

    .line 1565
    .local v0, "networkcapability":Landroid/net/NetworkCapabilities;
    if-eqz v0, :cond_36

    .line 1566
    invoke-virtual {v0}, Landroid/net/NetworkCapabilities;->getTransportInfo()Landroid/net/TransportInfo;

    move-result-object v1

    .line 1567
    .local v1, "transportInfo":Landroid/net/TransportInfo;
    instance-of v2, v1, Landroid/net/wifi/WifiInfo;

    if-eqz v2, :cond_2f

    .line 1568
    move-object v2, v1

    check-cast v2, Landroid/net/wifi/WifiInfo;

    invoke-virtual {v2}, Landroid/net/wifi/WifiInfo;->getWifiStandard()I

    move-result v2

    .line 1569
    .local v2, "wifiStandard":I
    move-object v3, v1

    check-cast v3, Landroid/net/wifi/WifiInfo;

    invoke-virtual {v3}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result v3

    .line 1570
    .local v3, "frequency":I
    invoke-static {v2, v3}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getWifiNetworkResponse(II)Ljava/lang/String;

    move-result-object v4

    return-object v4

    .line 1572
    .end local v2    # "wifiStandard":I
    .end local v3    # "frequency":I
    :cond_2f
    const-string v2, "not wifi, cannot not get protocol"

    invoke-static {v2}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getWifiCellularNetworkFailResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 1575
    .end local v1    # "transportInfo":Landroid/net/TransportInfo;
    :cond_36
    const-string v1, "networkcapability is null"

    invoke-static {v1}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getWifiCellularNetworkFailResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 1578
    .end local v0    # "networkcapability":Landroid/net/NetworkCapabilities;
    :cond_3d
    const-string v0, "getConnectivityInfo failed"

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getWifiCellularNetworkFailResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getWifiStatsbyUid(I)Landroid/app/usage/NetworkStats;
    .registers 12
    .param p1, "uid"    # I

    .line 806
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isNetworkStatsManagerInitialized()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_24

    .line 808
    :try_start_7
    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mNetStatsManager:Landroid/app/usage/NetworkStatsManager;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getSubscriberId(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    const/4 v3, 0x1

    const-wide/16 v5, 0x0

    move v9, p1

    invoke-virtual/range {v2 .. v9}, Landroid/app/usage/NetworkStatsManager;->queryDetailsForUid(ILjava/lang/String;JJI)Landroid/app/usage/NetworkStats;

    move-result-object v0
    :try_end_1a
    .catch Ljava/lang/SecurityException; {:try_start_7 .. :try_end_1a} :catch_1b

    return-object v0

    .line 809
    :catch_1b
    move-exception v0

    .line 810
    .local v0, "e":Ljava/lang/SecurityException;
    const-string v2, "MBrainLocalService"

    const-string v3, "getWifiStatsbyUid SecurityException"

    invoke-static {v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 811
    return-object v1

    .line 814
    .end local v0    # "e":Ljava/lang/SecurityException;
    :cond_24
    return-object v1
.end method

.method private handleComingTask(Ljava/lang/String;)Ljava/lang/String;
    .registers 9
    .param p1, "request"    # Ljava/lang/String;

    .line 1278
    const-string v0, "ACTION_GET_SYSTEM_NETWORK_USAGE task "

    invoke-static {p1}, Lcom/mediatek/mbrainlocalservice/helper/TaskHelper;->getTaskType(Ljava/lang/String;)I

    move-result v1

    .line 1279
    .local v1, "taskType":I
    const-string v2, " is invalid task"

    if-eqz v1, :cond_1ab

    .line 1280
    const-string v3, " with interrupt error"

    const-string v4, " with execution error"

    const/4 v5, 0x1

    sparse-switch v1, :sswitch_data_1c8

    .line 1380
    goto/16 :goto_1a4

    :sswitch_14
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->apiSeq:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    invoke-direct {p0, v0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->handleMTkDBGRequest(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1373
    :sswitch_1f
    invoke-static {p1}, Lcom/mediatek/mbrainlocalservice/helper/VendorRequestHelper;->handleApiDataBack(Ljava/lang/String;)V

    .line 1374
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->countDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 1375
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v0, v5}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->countDownLatch:Ljava/util/concurrent/CountDownLatch;

    .line 1376
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getSucceesTaskResponse()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1369
    :sswitch_33
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mContext:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/mediatek/mbrainlocalservice/helper/MtkLoggerHelper;->notifyMtkLogger(Landroid/content/Context;Z)V

    .line 1370
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getSucceesTaskResponse()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1366
    :sswitch_3e
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mContext:Landroid/content/Context;

    invoke-static {v0, v5}, Lcom/mediatek/mbrainlocalservice/helper/MtkLoggerHelper;->notifyMtkLogger(Landroid/content/Context;Z)V

    .line 1367
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getSucceesTaskResponse()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1314
    :sswitch_48
    goto/16 :goto_1a4

    .line 1349
    :sswitch_4a
    :try_start_4a
    invoke-static {p1}, Lcom/mediatek/mbrainlocalservice/helper/TaskHelper;->getTaskPids(Ljava/lang/String;)[I

    move-result-object v0

    .line 1350
    .local v0, "pid":[I
    invoke-static {p1}, Lcom/mediatek/mbrainlocalservice/helper/TaskHelper;->isAMSMode(Ljava/lang/String;)Z

    move-result v2

    .line 1351
    .local v2, "isAMSMode":Z
    if-nez v0, :cond_5b

    .line 1352
    const-string v3, "ACTION_GET_PROCESS_MEMORY with no process array"

    .line 1353
    invoke-static {v3}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getFailTaskResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1352
    return-object v3

    .line 1354
    :cond_5b
    new-instance v3, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda4;

    invoke-direct {v3, p0, v0, v2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda4;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;[IZ)V

    .line 1355
    invoke-static {v3}, Ljava/util/concurrent/CompletableFuture;->supplyAsync(Ljava/util/function/Supplier;)Ljava/util/concurrent/CompletableFuture;

    move-result-object v3

    .line 1356
    .local v3, "getProcessMemoryFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/String;>;"
    invoke-virtual {v3}, Ljava/util/concurrent/CompletableFuture;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;
    :try_end_6a
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_4a .. :try_end_6a} :catch_74
    .catch Ljava/lang/InterruptedException; {:try_start_4a .. :try_end_6a} :catch_6b

    return-object v4

    .line 1361
    .end local v0    # "pid":[I
    .end local v2    # "isAMSMode":Z
    .end local v3    # "getProcessMemoryFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/String;>;"
    :catch_6b
    move-exception v0

    .line 1362
    .local v0, "ex":Ljava/lang/InterruptedException;
    nop

    .line 1363
    const-string v2, "ACTION_GET_PROCESS_MEMORY with interrupt error"

    invoke-static {v2}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getFailTaskResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1362
    return-object v2

    .line 1357
    .end local v0    # "ex":Ljava/lang/InterruptedException;
    :catch_74
    move-exception v0

    .line 1358
    .local v0, "e":Ljava/util/concurrent/ExecutionException;
    const-string v2, "MBrainLocalService"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1359
    nop

    .line 1360
    const-string v2, "ACTION_GET_PROCESS_MEMORY  with execution error"

    invoke-static {v2}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getFailTaskResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1359
    return-object v2

    .line 1346
    .end local v0    # "e":Ljava/util/concurrent/ExecutionException;
    :sswitch_86
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getSystemStatusInfo()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1331
    :sswitch_8b
    :try_start_8b
    new-instance v2, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda3;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    .line 1332
    invoke-static {v2}, Ljava/util/concurrent/CompletableFuture;->supplyAsync(Ljava/util/function/Supplier;)Ljava/util/concurrent/CompletableFuture;

    move-result-object v2

    .line 1333
    .local v2, "getTrafficStatFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/String;>;"
    invoke-virtual {v2}, Ljava/util/concurrent/CompletableFuture;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;
    :try_end_9a
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_8b .. :try_end_9a} :catch_b6
    .catch Ljava/lang/InterruptedException; {:try_start_8b .. :try_end_9a} :catch_9b

    return-object v5

    .line 1339
    .end local v2    # "getTrafficStatFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/String;>;"
    :catch_9b
    move-exception v2

    .line 1340
    .local v2, "ex":Ljava/lang/InterruptedException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1341
    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getFailTaskResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1340
    return-object v0

    .line 1334
    .end local v2    # "ex":Ljava/lang/InterruptedException;
    :catch_b6
    move-exception v2

    .line 1335
    .local v2, "e":Ljava/util/concurrent/ExecutionException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1336
    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getFailTaskResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1335
    return-object v0

    .line 1327
    .end local v2    # "e":Ljava/util/concurrent/ExecutionException;
    :sswitch_d1
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getConnectivityInfo()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1323
    :sswitch_d6
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->updateDisplayInfo()V

    .line 1324
    iget v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mScreenRefreshRate:F

    iget v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mScreenWidth:I

    iget v3, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mScreenHeight:I

    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getScreenBrightness()I

    move-result v4

    invoke-static {v0, v2, v3, v4}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getDisplayInfoResponse(FIII)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1317
    :sswitch_e8
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->isPackageManagerInitialized()Z

    move-result v0

    if-nez v0, :cond_f3

    .line 1318
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->initPackageManager(Landroid/content/Context;)V

    .line 1320
    :cond_f3
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->getAllUids()Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getUidInfoResponse(Lorg/json/JSONArray;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1299
    :sswitch_fc
    invoke-static {p1}, Lcom/mediatek/mbrainlocalservice/helper/TaskHelper;->getTaskUid(Ljava/lang/String;)I

    move-result v0

    .line 1300
    .local v0, "uid":I
    const/4 v5, -0x1

    const-string v6, "ACTION_GET_ACCU_TRAFFIC_INFO task "

    if-ne v0, v5, :cond_11f

    .line 1301
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getFailTaskResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 1305
    :cond_11f
    :try_start_11f
    new-instance v2, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda2;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;I)V

    invoke-static {v2}, Ljava/util/concurrent/CompletableFuture;->supplyAsync(Ljava/util/function/Supplier;)Ljava/util/concurrent/CompletableFuture;

    move-result-object v2

    .line 1306
    .local v2, "getTrafficStatFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/String;>;"
    invoke-virtual {v2}, Ljava/util/concurrent/CompletableFuture;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;
    :try_end_12e
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_11f .. :try_end_12e} :catch_14a
    .catch Ljava/lang/InterruptedException; {:try_start_11f .. :try_end_12e} :catch_12f

    return-object v5

    .line 1309
    .end local v2    # "getTrafficStatFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/String;>;"
    :catch_12f
    move-exception v2

    .line 1310
    .local v2, "ex":Ljava/lang/InterruptedException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getFailTaskResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 1307
    .end local v2    # "ex":Ljava/lang/InterruptedException;
    :catch_14a
    move-exception v2

    .line 1308
    .local v2, "e":Ljava/util/concurrent/ExecutionException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getFailTaskResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    return-object v3

    .line 1297
    .end local v0    # "uid":I
    .end local v2    # "e":Ljava/util/concurrent/ExecutionException;
    :sswitch_165
    goto :goto_1a4

    .line 1294
    :sswitch_166
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getChargeInfo()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1291
    :sswitch_16b
    goto :goto_1a4

    .line 1284
    :sswitch_16c
    invoke-static {p1}, Lcom/mediatek/mbrainlocalservice/helper/TaskHelper;->getTaskUidOrPackageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1285
    .local v0, "identity":Ljava/lang/String;
    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/helper/Utils;->isValidString(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_192

    .line 1286
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ACTION_GET_APP_INFO task "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getFailTaskResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 1288
    :cond_192
    invoke-direct {p0, v0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getTaskAppInfo(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 1282
    .end local v0    # "identity":Ljava/lang/String;
    :sswitch_197
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getAndroidId()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeHelper;->getTimeZoneId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getOSCommonResponse(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1388
    :goto_1a4
    const-string v0, "End of Task"

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getFailTaskResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1385
    :cond_1ab
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "this task "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getFailTaskResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    nop

    :sswitch_data_1c8
    .sparse-switch
        0x3e9 -> :sswitch_197
        0x3ea -> :sswitch_16c
        0x3eb -> :sswitch_16b
        0x3ec -> :sswitch_166
        0x3ed -> :sswitch_165
        0x3ee -> :sswitch_fc
        0x3ef -> :sswitch_e8
        0x3f0 -> :sswitch_d6
        0x3f1 -> :sswitch_d1
        0x3f2 -> :sswitch_8b
        0x3f3 -> :sswitch_86
        0x3f4 -> :sswitch_4a
        0x7d1 -> :sswitch_48
        0x1f41 -> :sswitch_3e
        0x1f42 -> :sswitch_33
        0x2329 -> :sswitch_1f
        0x1869f -> :sswitch_14
    .end sparse-switch
.end method

.method private handleMTkDBGRequest(ILjava/lang/String;)Ljava/lang/String;
    .registers 12
    .param p1, "seq"    # I
    .param p2, "request"    # Ljava/lang/String;

    .line 1642
    const-string v0, "GETDATA task "

    const-string v1, "request parse error"

    const-string v2, ""

    :try_start_6
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1643
    .local v3, "requestObj":Lorg/json/JSONObject;
    const-string v4, "vendor"

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/mbrainlocalservice/helper/VendorRequestHelper;->getVendorData(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1644
    .local v4, "vendortype":Ljava/lang/String;
    if-nez v4, :cond_18

    .line 1646
    return-object v1

    .line 1648
    :cond_18
    const-string v5, "method"

    invoke-virtual {v3, v5, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1649
    .local v5, "method":Ljava/lang/String;
    const-string v6, "licenseData"

    invoke-virtual {v3, v6, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1650
    .local v6, "licenseData":Ljava/lang/String;
    const-string v7, "version"

    invoke-virtual {v3, v7, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2, v5}, Lcom/mediatek/mbrainlocalservice/helper/VendorRequestHelper;->getVendorMethod(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1651
    .local v2, "passedMethod":Ljava/lang/String;
    invoke-static {v2}, Lcom/mediatek/mbrainlocalservice/helper/Utils;->isValidString(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_35

    .line 1653
    return-object v1

    .line 1656
    :cond_35
    invoke-static {v2}, Lcom/mediatek/mbrainlocalservice/helper/VendorRequestHelper;->getApiData(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1657
    .local v7, "localCache":Ljava/lang/String;
    invoke-static {v7}, Lcom/mediatek/mbrainlocalservice/helper/Utils;->isValidString(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_40

    .line 1658
    return-object v7

    .line 1660
    :cond_40
    invoke-direct {p0, p1, v4, v6, v2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->notifyAPIGetDataToService(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_43
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_43} :catch_8e

    .line 1665
    .end local v3    # "requestObj":Lorg/json/JSONObject;
    .end local v4    # "vendortype":Ljava/lang/String;
    .end local v5    # "method":Ljava/lang/String;
    .end local v6    # "licenseData":Ljava/lang/String;
    .end local v7    # "localCache":Ljava/lang/String;
    nop

    .line 1669
    :try_start_44
    new-instance v1, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1, v2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda5;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;ILjava/lang/String;)V

    invoke-static {v1}, Ljava/util/concurrent/CompletableFuture;->supplyAsync(Ljava/util/function/Supplier;)Ljava/util/concurrent/CompletableFuture;

    move-result-object v1

    .line 1670
    .local v1, "waitApiDataFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/String;>;"
    invoke-virtual {v1}, Ljava/util/concurrent/CompletableFuture;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;
    :try_end_53
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_44 .. :try_end_53} :catch_71
    .catch Ljava/lang/InterruptedException; {:try_start_44 .. :try_end_53} :catch_54

    return-object v3

    .line 1673
    .end local v1    # "waitApiDataFuture":Ljava/util/concurrent/CompletableFuture;, "Ljava/util/concurrent/CompletableFuture<Ljava/lang/String;>;"
    :catch_54
    move-exception v1

    .line 1674
    .local v1, "ex":Ljava/lang/InterruptedException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " with interrupt error"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getFailTaskResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1671
    .end local v1    # "ex":Ljava/lang/InterruptedException;
    :catch_71
    move-exception v1

    .line 1672
    .local v1, "e":Ljava/util/concurrent/ExecutionException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " with execution error"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/helper/TaskResponseHelper;->getFailTaskResponse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1662
    .end local v1    # "e":Ljava/util/concurrent/ExecutionException;
    .end local v2    # "passedMethod":Ljava/lang/String;
    :catch_8e
    move-exception v0

    .line 1664
    .local v0, "e":Lorg/json/JSONException;
    return-object v1
.end method

.method private initAndroidId()V
    .registers 1

    .line 220
    return-void
.end method

.method private initializeAfterMBrainCallbackEstablished()V
    .registers 1

    .line 211
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->publishMBrainJava()V

    .line 213
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getBuildInfo()V

    .line 214
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->updateDisplayInfo()V

    .line 215
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->refreshInstalledPackageInfo()V

    .line 216
    return-void
.end method

.method private isActivityManagerInitialized()Z
    .registers 3

    .line 428
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mActivityManager:Landroid/app/ActivityManager;

    if-nez v0, :cond_10

    .line 429
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mContext:Landroid/content/Context;

    const-string v1, "activity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    iput-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mActivityManager:Landroid/app/ActivityManager;

    .line 431
    :cond_10
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mActivityManager:Landroid/app/ActivityManager;

    if-nez v0, :cond_1d

    .line 432
    const-string v0, "MBrainLocalService"

    const-string v1, "Fail to get ActivityManager"

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 433
    const/4 v0, 0x0

    return v0

    .line 435
    :cond_1d
    const/4 v0, 0x1

    return v0
.end method

.method private isAudioManagerInitialized()Z
    .registers 3

    .line 450
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mAudioManager:Landroid/media/AudioManager;

    if-nez v0, :cond_10

    .line 451
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mContext:Landroid/content/Context;

    const-string v1, "audio"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mAudioManager:Landroid/media/AudioManager;

    .line 453
    :cond_10
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mAudioManager:Landroid/media/AudioManager;

    if-nez v0, :cond_1d

    .line 454
    const-string v0, "MBrainLocalService"

    const-string v1, "Fail to get mAudioManager"

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 455
    const/4 v0, 0x0

    return v0

    .line 457
    :cond_1d
    const/4 v0, 0x1

    return v0
.end method

.method private isConnectivityManagerInitialized()Z
    .registers 3

    .line 439
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mConnectivityManager:Landroid/net/ConnectivityManager;

    if-nez v0, :cond_10

    .line 440
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mContext:Landroid/content/Context;

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iput-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mConnectivityManager:Landroid/net/ConnectivityManager;

    .line 442
    :cond_10
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mConnectivityManager:Landroid/net/ConnectivityManager;

    if-nez v0, :cond_1d

    .line 443
    const-string v0, "MBrainLocalService"

    const-string v1, "Fail to get ConnectivityManager"

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 444
    const/4 v0, 0x0

    return v0

    .line 446
    :cond_1d
    const/4 v0, 0x1

    return v0
.end method

.method private isMBrainServiceWrapperInitialized()Z
    .registers 2

    .line 472
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mBrainServiceWrapper:Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;

    if-nez v0, :cond_9

    .line 473
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->registerMBrainCallback()V

    .line 474
    const/4 v0, 0x0

    return v0

    .line 476
    :cond_9
    const/4 v0, 0x1

    return v0
.end method

.method private isMediaRouterInitialized()Z
    .registers 3

    .line 461
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mRouter:Landroid/media/MediaRouter;

    if-nez v0, :cond_10

    .line 462
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mContext:Landroid/content/Context;

    const-string v1, "media_router"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/MediaRouter;

    iput-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mRouter:Landroid/media/MediaRouter;

    .line 464
    :cond_10
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mRouter:Landroid/media/MediaRouter;

    if-nez v0, :cond_1d

    .line 465
    const-string v0, "MBrainLocalService"

    const-string v1, "Fail to get mRouter"

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 466
    const/4 v0, 0x0

    return v0

    .line 468
    :cond_1d
    const/4 v0, 0x1

    return v0
.end method

.method private isNetworkStatsManagerInitialized()Z
    .registers 3

    .line 395
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mNetStatsManager:Landroid/app/usage/NetworkStatsManager;

    if-nez v0, :cond_10

    .line 396
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mContext:Landroid/content/Context;

    const-string v1, "netstats"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/usage/NetworkStatsManager;

    iput-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mNetStatsManager:Landroid/app/usage/NetworkStatsManager;

    .line 398
    :cond_10
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mNetStatsManager:Landroid/app/usage/NetworkStatsManager;

    if-nez v0, :cond_1d

    .line 399
    const-string v0, "MBrainLocalService"

    const-string v1, "Fail to get NetworkStatsManager"

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 400
    const/4 v0, 0x0

    return v0

    .line 402
    :cond_1d
    const/4 v0, 0x1

    return v0
.end method

.method private isTelephonyManagerInitialized()Z
    .registers 3

    .line 406
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    if-nez v0, :cond_10

    .line 407
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mContext:Landroid/content/Context;

    const-string v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    iput-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 409
    :cond_10
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    if-nez v0, :cond_1d

    .line 410
    const-string v0, "MBrainLocalService"

    const-string v1, "Fail to get TelephonyManager"

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 411
    const/4 v0, 0x0

    return v0

    .line 413
    :cond_1d
    const/4 v0, 0x1

    return v0
.end method

.method private isWifiManagerInitialized()Z
    .registers 3

    .line 417
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mWifiManager:Landroid/net/wifi/WifiManager;

    if-nez v0, :cond_10

    .line 418
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mContext:Landroid/content/Context;

    const-string v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    iput-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mWifiManager:Landroid/net/wifi/WifiManager;

    .line 420
    :cond_10
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mWifiManager:Landroid/net/wifi/WifiManager;

    if-nez v0, :cond_1d

    .line 421
    const-string v0, "MBrainLocalService"

    const-string v1, "Fail to get WifiManager"

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 422
    const/4 v0, 0x0

    return v0

    .line 424
    :cond_1d
    const/4 v0, 0x1

    return v0
.end method

.method private synthetic lambda$handleComingTask$0(I)Ljava/lang/String;
    .registers 3
    .param p1, "uid"    # I

    .line 1305
    invoke-direct {p0, p1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getTrafficStats(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lambda$handleComingTask$1()Ljava/lang/String;
    .registers 2

    .line 1332
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getSystemNetworkUsage()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lambda$handleComingTask$2([IZ)Ljava/lang/String;
    .registers 4
    .param p1, "pid"    # [I
    .param p2, "isAMSMode"    # Z

    .line 1355
    invoke-direct {p0, p1, p2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getProcessMemoryInfo([IZ)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lambda$handleMTkDBGRequest$3(ILjava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p1, "seq"    # I
    .param p2, "passedMethod"    # Ljava/lang/String;

    .line 1669
    invoke-direct {p0, p1, p2}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->waitApiData(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private notifyAPIGetDataToService(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8
    .param p1, "seq"    # I
    .param p2, "vendorType"    # Ljava/lang/String;
    .param p3, "licenseData"    # Ljava/lang/String;
    .param p4, "method"    # Ljava/lang/String;

    .line 671
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isMBrainServiceWrapperInitialized()Z

    move-result v0

    const-string v1, "MBrainLocalService"

    if-eqz v0, :cond_1f

    .line 673
    :try_start_8
    invoke-static {p1, p2, p3, p4}, Lcom/mediatek/mbrainlocalservice/helper/NotifyMessageHelper;->generateMtkDbgNotifyMsg(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 674
    .local v0, "notifyMsg":Ljava/lang/String;
    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/helper/Utils;->isValidString(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1e

    .line 676
    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mBrainServiceWrapper:Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;

    invoke-virtual {v2, v0}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->notifyAPIGetDataToService(Ljava/lang/String;)V
    :try_end_17
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_17} :catch_18

    goto :goto_1e

    .line 678
    .end local v0    # "notifyMsg":Ljava/lang/String;
    :catch_18
    move-exception v0

    .line 679
    .local v0, "e":Landroid/os/RemoteException;
    const-string v2, "notifyAPIGetDataToService RemoteException"

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 680
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_1e
    :goto_1e
    goto :goto_24

    .line 682
    :cond_1f
    const-string v0, "notifyAPIGetDataToService failed"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 684
    :goto_24
    return-void
.end method

.method private notifyAppSwitch(ZI)Z
    .registers 5
    .param p1, "isForeground"    # Z
    .param p2, "uid"    # I

    .line 351
    iget-boolean v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mIsUsingAMSChange:Z

    const/4 v1, 0x0

    if-nez v0, :cond_b

    .line 352
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->notifyAppSwitch(ZILjava/lang/String;I)Z

    move-result v0

    return v0

    .line 354
    :cond_b
    return v1
.end method

.method private notifyAppSwitch(ZILjava/lang/String;I)Z
    .registers 12
    .param p1, "isForeground"    # Z
    .param p2, "uid"    # I
    .param p3, "packageName"    # Ljava/lang/String;
    .param p4, "pid"    # I

    .line 363
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 364
    .local v0, "curTimeStamp":J
    const/4 v2, 0x0

    if-eqz p1, :cond_12

    iget-wide v3, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->preForegroundAppSwitchNotifyTimeStamp:J

    sub-long v3, v0, v3

    const-wide/16 v5, 0x32

    cmp-long v3, v3, v5

    if-gez v3, :cond_12

    .line 366
    return v2

    .line 368
    :cond_12
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isMBrainServiceWrapperInitialized()Z

    move-result v3

    const-string v4, "MBrainLocalService"

    if-eqz v3, :cond_3e

    .line 370
    if-nez p3, :cond_21

    .line 371
    :try_start_1c
    invoke-static {p2}, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->getPackageNameFromUid(I)Ljava/lang/String;

    move-result-object v3

    move-object p3, v3

    .line 374
    :cond_21
    nop

    .line 375
    invoke-static {p1, p2, p3, p4}, Lcom/mediatek/mbrainlocalservice/helper/NotifyMessageHelper;->generateAppSwitchNotifyMsg(ZILjava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    .line 376
    .local v3, "notifyInfo":Ljava/lang/String;
    invoke-static {v3}, Lcom/mediatek/mbrainlocalservice/helper/Utils;->isValidString(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_35

    .line 378
    if-eqz p1, :cond_30

    .line 379
    iput-wide v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->preForegroundAppSwitchNotifyTimeStamp:J

    .line 381
    :cond_30
    iget-object v5, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mBrainServiceWrapper:Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;

    invoke-virtual {v5, v3}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->notifyAppSwitchToService(Ljava/lang/String;)V
    :try_end_35
    .catch Landroid/os/RemoteException; {:try_start_1c .. :try_end_35} :catch_37

    .line 383
    :cond_35
    const/4 v2, 0x1

    return v2

    .line 384
    .end local v3    # "notifyInfo":Ljava/lang/String;
    :catch_37
    move-exception v3

    .line 385
    .local v3, "e":Landroid/os/RemoteException;
    const-string v5, "notifyAppSwitch RemoteException"

    invoke-static {v4, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 386
    .end local v3    # "e":Landroid/os/RemoteException;
    goto :goto_43

    .line 388
    :cond_3e
    const-string v3, "notifyAppSwitch failed"

    invoke-static {v4, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 390
    :goto_43
    return v2
.end method

.method private notifyAudioRouteChange()V
    .registers 8

    .line 649
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isMBrainServiceWrapperInitialized()Z

    move-result v0

    const-string v1, "MBrainLocalService"

    if-eqz v0, :cond_28

    .line 651
    :try_start_8
    iget v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mRouteDeviceType:I

    .line 652
    .local v0, "dt":I
    iget v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mRouteVolume:I

    .line 653
    .local v2, "rv":I
    iget v3, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mRouteVolumeMax:I

    .line 654
    .local v3, "rvMax":I
    iget v4, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mRoutePlaybackType:I

    .line 655
    .local v4, "pt":I
    nop

    .line 656
    invoke-static {v0, v2, v3, v4}, Lcom/mediatek/mbrainlocalservice/helper/NotifyMessageHelper;->generateAudioRouteNotifyMsg(IIII)Ljava/lang/String;

    move-result-object v5

    .line 657
    .local v5, "notifyMsg":Ljava/lang/String;
    invoke-static {v5}, Lcom/mediatek/mbrainlocalservice/helper/Utils;->isValidString(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_27

    .line 659
    iget-object v6, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mBrainServiceWrapper:Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;

    invoke-virtual {v6, v5}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->notifyAudioRouteChangeToService(Ljava/lang/String;)V
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_20} :catch_21

    goto :goto_27

    .line 661
    .end local v0    # "dt":I
    .end local v2    # "rv":I
    .end local v3    # "rvMax":I
    .end local v4    # "pt":I
    .end local v5    # "notifyMsg":Ljava/lang/String;
    :catch_21
    move-exception v0

    .line 662
    .local v0, "e":Landroid/os/RemoteException;
    const-string v2, "notifyAudioRouteChange RemoteException"

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 663
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_27
    :goto_27
    goto :goto_2d

    .line 665
    :cond_28
    const-string v0, "notifyAudioRouteChange failed"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 667
    :goto_2d
    return-void
.end method

.method private notifyNetworkChange(ZZ)V
    .registers 9
    .param p1, "isWifiOn"    # Z
    .param p2, "isCellularOn"    # Z

    .line 994
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isMBrainServiceWrapperInitialized()Z

    move-result v0

    const-string v1, "MBrainLocalService"

    if-eqz v0, :cond_6e

    .line 996
    :try_start_8
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mContext:Landroid/content/Context;

    .line 997
    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/helper/Utils;->isAirplaneModeOn(Landroid/content/Context;)Z

    move-result v0

    invoke-static {p1, p2, v0}, Lcom/mediatek/mbrainlocalservice/helper/NotifyMessageHelper;->generateNetworkChangeNotifyMsg(ZZZ)Ljava/lang/String;

    move-result-object v0

    .line 998
    .local v0, "notifyMsg":Ljava/lang/String;
    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x2

    if-eqz p1, :cond_35

    .line 999
    new-array v4, v4, [Lorg/json/JSONObject;

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    aput-object v5, v4, v3

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getNotifyWifiInfo()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    aput-object v3, v4, v2

    invoke-static {v4}, Lcom/mediatek/mbrainlocalservice/helper/Utils;->mergeJSONObject([Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v0, v2

    goto :goto_54

    .line 1000
    :cond_35
    if-eqz p2, :cond_54

    .line 1001
    new-array v4, v4, [Lorg/json/JSONObject;

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    aput-object v5, v4, v3

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getNotifyCellularInfo()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    aput-object v3, v4, v2

    invoke-static {v4}, Lcom/mediatek/mbrainlocalservice/helper/Utils;->mergeJSONObject([Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v0, v2

    .line 1004
    :cond_54
    :goto_54
    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/helper/Utils;->isValidString(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6d

    .line 1007
    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mBrainServiceWrapper:Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;

    invoke-virtual {v2, v0}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->notifyNetworkChangeToService(Ljava/lang/String;)V
    :try_end_5f
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_5f} :catch_67
    .catch Lorg/json/JSONException; {:try_start_8 .. :try_end_5f} :catch_60

    goto :goto_6d

    .line 1011
    .end local v0    # "notifyMsg":Ljava/lang/String;
    :catch_60
    move-exception v0

    .line 1012
    .local v0, "e":Lorg/json/JSONException;
    const-string v2, "notifyNetworkChange JSONException"

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .end local v0    # "e":Lorg/json/JSONException;
    goto :goto_6d

    .line 1009
    :catch_67
    move-exception v0

    .line 1010
    .local v0, "e":Landroid/os/RemoteException;
    const-string v2, "notifyNetworkChange RemoteException"

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1013
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_6d
    :goto_6d
    goto :goto_73

    .line 1015
    :cond_6e
    const-string v0, "notifyNetworkChange failed"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1017
    :goto_73
    return-void
.end method

.method private notifyTelephonyStateChange()V
    .registers 4

    .line 1221
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isMBrainServiceWrapperInitialized()Z

    move-result v0

    const-string v1, "MBrainLocalService"

    if-eqz v0, :cond_32

    .line 1223
    :try_start_8
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->telephonyRecord:Ljava/util/List;

    if-eqz v0, :cond_31

    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->telephonyRecord:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_31

    .line 1224
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->telephonyRecord:Ljava/util/List;

    .line 1225
    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/helper/NotifyMessageHelper;->generateTelephonyStateNotifyMessage(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    .line 1226
    .local v0, "notifyMsg":Ljava/lang/String;
    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->telephonyRecord:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 1227
    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/helper/Utils;->isValidString(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_31

    .line 1228
    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mBrainServiceWrapper:Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;

    invoke-virtual {v2, v0}, Lcom/mediatek/mbrainlocalservice/MBrainServiceWrapperAidl;->notifyTelephonyStateChangeToService(Ljava/lang/String;)V
    :try_end_2a
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_2a} :catch_2b

    goto :goto_31

    .line 1231
    .end local v0    # "notifyMsg":Ljava/lang/String;
    :catch_2b
    move-exception v0

    .line 1232
    .local v0, "e":Landroid/os/RemoteException;
    const-string v2, "notifyTelephonyStateChange RemoteException"

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1233
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_31
    :goto_31
    goto :goto_37

    .line 1235
    :cond_32
    const-string v0, "notifyTelephonyStateChange failed"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1237
    :goto_37
    return-void
.end method

.method private publishMBrainJava()V
    .registers 6

    .line 250
    const-string v0, "MBrainLocalService"

    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/Utils;->isVendorFreezeConditionPass()Z

    move-result v1

    if-eqz v1, :cond_52

    .line 251
    const-string v1, "ro.vendor.mbrain.mode"

    const-string v2, "none"

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 252
    .local v1, "mbrainMode":Ljava/lang/String;
    const-string v2, "mtk"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_51

    iget-boolean v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isMBrainJavaLaunched:Z

    if-eqz v2, :cond_1d

    goto :goto_51

    .line 257
    :cond_1d
    const/4 v2, 0x0

    :try_start_1e
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lvendor/mediatek/hardware/mbrainj/IMBrainJava;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/default"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 258
    .local v3, "serviceName":Ljava/lang/String;
    new-instance v4, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$MBrainJava;

    invoke-direct {v4, p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$MBrainJava;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    invoke-virtual {p0, v3, v4}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 259
    const/4 v4, 0x1

    iput-boolean v4, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isMBrainJavaLaunched:Z
    :try_end_3e
    .catch Ljava/lang/SecurityException; {:try_start_1e .. :try_end_3e} :catch_48
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1e .. :try_end_3e} :catch_3f

    .end local v3    # "serviceName":Ljava/lang/String;
    goto :goto_50

    .line 264
    :catch_3f
    move-exception v3

    .line 265
    .local v3, "e":Ljava/lang/IllegalArgumentException;
    iput-boolean v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isMBrainJavaLaunched:Z

    .line 266
    const-string v2, "MBrainJava launch failed: IllegalArgumentException"

    invoke-static {v0, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_52

    .line 261
    .end local v3    # "e":Ljava/lang/IllegalArgumentException;
    :catch_48
    move-exception v3

    .line 262
    .local v3, "e":Ljava/lang/SecurityException;
    iput-boolean v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isMBrainJavaLaunched:Z

    .line 263
    const-string v2, "MBrainJava launch failed: SecurityException"

    invoke-static {v0, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 267
    .end local v3    # "e":Ljava/lang/SecurityException;
    :goto_50
    goto :goto_52

    .line 253
    :cond_51
    :goto_51
    return-void

    .line 269
    .end local v1    # "mbrainMode":Ljava/lang/String;
    :cond_52
    :goto_52
    return-void
.end method

.method private recordTelephonyState()V
    .registers 9

    .line 1185
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isTelephonyManagerInitialized()Z

    move-result v0

    if-eqz v0, :cond_37

    .line 1186
    iget v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->activeSubId:I

    invoke-direct {p0, v0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->getSlotId(I)I

    move-result v0

    .line 1187
    .local v0, "slotId":I
    iget-object v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 1188
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/telephony/TelephonyManager;->isDataEnabledForApn(I)Z

    move-result v7

    .line 1189
    .local v7, "dataEnableForApn":Z
    iget v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->dataConnectionState:I

    iget v3, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->serviceState:I

    iget v4, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mobileSignalStrength:I

    iget-boolean v6, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isUserMobileDataEnabled:Z

    move v1, v0

    move v5, v7

    invoke-static/range {v1 .. v6}, Lcom/mediatek/mbrainlocalservice/helper/NotifyMessageHelper;->generateTelephonyRecord(IIIIZZ)Ljava/lang/String;

    move-result-object v1

    .line 1192
    .local v1, "record":Ljava/lang/String;
    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->telephonyRecord:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1194
    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->telephonyCountDownHandler:Landroid/os/Handler;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 1195
    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->telephonyCountDownHandler:Landroid/os/Handler;

    iget-object v3, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->reportTelephonyChange:Ljava/lang/Runnable;

    .line 1196
    const-wide/16 v4, 0x7530

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1197
    .end local v0    # "slotId":I
    .end local v1    # "record":Ljava/lang/String;
    .end local v7    # "dataEnableForApn":Z
    goto :goto_3e

    .line 1198
    :cond_37
    const-string v0, "MBrainLocalService"

    const-string v1, "recordTelephonyState isTelephonyManagerInitialized failed"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1200
    :goto_3e
    return-void
.end method

.method private refreshInstalledPackageInfo()V
    .registers 2

    .line 480
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->initPackageManager(Landroid/content/Context;)V

    .line 481
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->updateInstalledApplication()V

    .line 482
    return-void
.end method

.method private refreshRunningAppPrecessesInfo()V
    .registers 2

    .line 687
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isActivityManagerInitialized()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 688
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mActivityManager:Landroid/app/ActivityManager;

    invoke-virtual {v0}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mRunningAppProcesslist:Ljava/util/List;

    .line 690
    :cond_e
    return-void
.end method

.method private registerActivityManager()V
    .registers 7

    .line 536
    const-string v0, "MBrainLocalService"

    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isActivityManagerInitialized()Z

    move-result v1

    if-eqz v1, :cond_35

    .line 537
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->refreshRunningAppPrecessesInfo()V

    .line 539
    :try_start_b
    invoke-static {}, Landroid/app/ActivityManager;->getService()Landroid/app/IActivityManager;

    move-result-object v1

    .line 540
    .local v1, "service":Landroid/app/IActivityManager;
    if-eqz v1, :cond_1a

    .line 541
    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mUidObserver:Landroid/app/IUidObserver;

    const/4 v3, -0x1

    const/4 v4, 0x0

    const/16 v5, 0x4b

    invoke-interface {v1, v2, v5, v3, v4}, Landroid/app/IActivityManager;->registerUidObserver(Landroid/app/IUidObserver;IILjava/lang/String;)V

    .line 547
    :cond_1a
    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mActivityManager:Landroid/app/ActivityManager;

    new-instance v3, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$5;

    invoke-direct {v3, p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$5;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    const/16 v4, 0x64

    invoke-virtual {v2, v3, v4}, Landroid/app/ActivityManager;->addOnUidImportanceListener(Landroid/app/ActivityManager$OnUidImportanceListener;I)V
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_26} :catch_2e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_b .. :try_end_26} :catch_27

    .end local v1    # "service":Landroid/app/IActivityManager;
    goto :goto_34

    .line 559
    :catch_27
    move-exception v1

    .line 560
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    const-string v2, "addOnUidImportanceListener IllegalArgumentException"

    invoke-static {v0, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_35

    .line 557
    .end local v1    # "e":Ljava/lang/IllegalArgumentException;
    :catch_2e
    move-exception v1

    .line 558
    .local v1, "e":Landroid/os/RemoteException;
    const-string v2, "registerUidObserver exception"

    invoke-static {v0, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 561
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_34
    nop

    .line 563
    :cond_35
    :goto_35
    return-void
.end method

.method private registerAppStateReceiver()V
    .registers 6

    .line 928
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 929
    .local v0, "packageIntentFilter":Landroid/content/IntentFilter;
    const-string v1, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 930
    const-string v1, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 931
    const-string v1, "android.intent.action.PACKAGE_REPLACED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 932
    const-string v1, "package"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 933
    iget-object v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mContext:Landroid/content/Context;

    new-instance v2, Lcom/mediatek/mbrainlocalservice/appstate/AppStateIntentReceiver;

    new-instance v3, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda0;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    new-instance v4, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda1;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    invoke-direct {v2, v3, v4}, Lcom/mediatek/mbrainlocalservice/appstate/AppStateIntentReceiver;-><init>(Ljava/util/function/Supplier;Ljava/util/function/Supplier;)V

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 934
    return-void
.end method

.method private registerChargeReceiver()V
    .registers 6

    .line 923
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 924
    .local v0, "ifilter":Landroid/content/IntentFilter;
    iget-object v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mContext:Landroid/content/Context;

    new-instance v2, Lcom/mediatek/mbrainlocalservice/charge/ChargeIntentReceiver;

    new-instance v3, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda0;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    new-instance v4, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda1;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    invoke-direct {v2, v3, v4}, Lcom/mediatek/mbrainlocalservice/charge/ChargeIntentReceiver;-><init>(Ljava/util/function/Supplier;Ljava/util/function/Supplier;)V

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 925
    return-void
.end method

.method private registerMBrainCallback()V
    .registers 4

    .line 485
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/Utils;->isVendorFreezeConditionPass()Z

    move-result v0

    if-eqz v0, :cond_25

    .line 486
    const-string v0, "ro.vendor.mbrain.mode"

    const-string v1, "none"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 487
    .local v0, "mbrainMode":Ljava/lang/String;
    const-string v1, "mtk"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    .line 489
    return-void

    .line 491
    :cond_17
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    new-instance v2, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$4;

    invoke-direct {v2, p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$4;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 517
    .end local v0    # "mbrainMode":Ljava/lang/String;
    goto :goto_2c

    .line 518
    :cond_25
    const-string v0, "MBrainLocalService"

    const-string v1, "isVendorFreezeConditionPass is false"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 520
    :goto_2c
    return-void
.end method

.method private registerMediaRouter()V
    .registers 5

    .line 566
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isMediaRouterInitialized()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 567
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mRouter:Landroid/media/MediaRouter;

    new-instance v1, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$6;

    invoke-direct {v1, p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$6;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v0, v3, v1, v2}, Landroid/media/MediaRouter;->addCallback(ILandroid/media/MediaRouter$Callback;I)V

    .line 622
    :cond_12
    return-void
.end method

.method private registerScreenReceiver()V
    .registers 6

    .line 909
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 910
    .local v0, "ifilter":Landroid/content/IntentFilter;
    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 911
    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 912
    const-string v1, "android.intent.action.USER_PRESENT"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 913
    iget-object v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mContext:Landroid/content/Context;

    new-instance v2, Lcom/mediatek/mbrainlocalservice/screen/ScreenIntentReceiver;

    new-instance v3, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda0;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    new-instance v4, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda1;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    invoke-direct {v2, v3, v4}, Lcom/mediatek/mbrainlocalservice/screen/ScreenIntentReceiver;-><init>(Ljava/util/function/Supplier;Ljava/util/function/Supplier;)V

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 914
    return-void
.end method

.method private registerShutDownRebootReceiver()V
    .registers 4

    .line 861
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 862
    .local v0, "ifilter":Landroid/content/IntentFilter;
    const-string v1, "android.intent.action.ACTION_SHUTDOWN"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 863
    const-string v1, "android.intent.action.REBOOT"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 864
    iget-object v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->shutDownReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 865
    return-void
.end method

.method private registerTelephonyListener()V
    .registers 4

    .line 1161
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isTelephonyManagerInitialized()Z

    move-result v0

    if-eqz v0, :cond_48

    .line 1162
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    iget-object v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mSignalStrengthListener:Lcom/mediatek/mbrainlocalservice/MBrainLocalService$SignalStrengthsListener;

    invoke-virtual {v0, v1, v2}, Landroid/telephony/TelephonyManager;->registerTelephonyCallback(Ljava/util/concurrent/Executor;Landroid/telephony/TelephonyCallback;)V

    .line 1164
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    iget-object v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mDataConnectionStateListener:Lcom/mediatek/mbrainlocalservice/MBrainLocalService$DataConnectionStateListener;

    invoke-virtual {v0, v1, v2}, Landroid/telephony/TelephonyManager;->registerTelephonyCallback(Ljava/util/concurrent/Executor;Landroid/telephony/TelephonyCallback;)V

    .line 1166
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    iget-object v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mServiceStateListener:Lcom/mediatek/mbrainlocalservice/MBrainLocalService$ServiceStateListener;

    invoke-virtual {v0, v1, v2}, Landroid/telephony/TelephonyManager;->registerTelephonyCallback(Ljava/util/concurrent/Executor;Landroid/telephony/TelephonyCallback;)V

    .line 1168
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    iget-object v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mUserMobileDataStateListener:Lcom/mediatek/mbrainlocalservice/MBrainLocalService$UserMobileDataStateListener;

    invoke-virtual {v0, v1, v2}, Landroid/telephony/TelephonyManager;->registerTelephonyCallback(Ljava/util/concurrent/Executor;Landroid/telephony/TelephonyCallback;)V

    .line 1170
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    iget-object v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mActiveDataSubScriptionIdListener:Lcom/mediatek/mbrainlocalservice/MBrainLocalService$ActiveDataSubscriptionIdListener;

    invoke-virtual {v0, v1, v2}, Landroid/telephony/TelephonyManager;->registerTelephonyCallback(Ljava/util/concurrent/Executor;Landroid/telephony/TelephonyCallback;)V

    goto :goto_4f

    .line 1173
    :cond_48
    const-string v0, "MBrainLocalService"

    const-string v1, "registerTelephonyListener failed"

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1175
    :goto_4f
    return-void
.end method

.method private registerTimeChangeReceiver()V
    .registers 6

    .line 854
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 855
    .local v0, "ifilter":Landroid/content/IntentFilter;
    const-string v1, "android.intent.action.TIMEZONE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 856
    const-string v1, "android.intent.action.TIME_SET"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 857
    iget-object v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mContext:Landroid/content/Context;

    new-instance v2, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver;

    new-instance v3, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda0;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    new-instance v4, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda1;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    invoke-direct {v2, v3, v4}, Lcom/mediatek/mbrainlocalservice/timezone/TimeChangeIntentReceiver;-><init>(Ljava/util/function/Supplier;Ljava/util/function/Supplier;)V

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 858
    return-void
.end method

.method private registerUsbReceiver()V
    .registers 6

    .line 917
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 918
    .local v0, "ifilter":Landroid/content/IntentFilter;
    const-string v1, "android.hardware.usb.action.USB_STATE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 919
    iget-object v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mContext:Landroid/content/Context;

    new-instance v2, Lcom/mediatek/mbrainlocalservice/usb/UsbIntentReceiver;

    new-instance v3, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda0;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    new-instance v4, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$$ExternalSyntheticLambda1;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    invoke-direct {v2, v3, v4}, Lcom/mediatek/mbrainlocalservice/usb/UsbIntentReceiver;-><init>(Ljava/util/function/Supplier;Ljava/util/function/Supplier;)V

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 920
    return-void
.end method

.method private registerWifiCellularListener()V
    .registers 5

    .line 941
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->isConnectivityManagerInitialized()Z

    move-result v0

    if-eqz v0, :cond_37

    .line 942
    new-instance v0, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v0}, Landroid/net/NetworkRequest$Builder;-><init>()V

    .line 943
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v0

    .line 944
    invoke-virtual {v0}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v0

    .line 945
    .local v0, "wifiRequest":Landroid/net/NetworkRequest;
    iget-object v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mConnectivityManager:Landroid/net/ConnectivityManager;

    new-instance v2, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$8;

    invoke-direct {v2, p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$8;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    invoke-virtual {v1, v0, v2}, Landroid/net/ConnectivityManager;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V

    .line 967
    new-instance v1, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v1}, Landroid/net/NetworkRequest$Builder;-><init>()V

    .line 968
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v1

    .line 969
    invoke-virtual {v1}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v1

    .line 970
    .local v1, "cellularRequest":Landroid/net/NetworkRequest;
    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mConnectivityManager:Landroid/net/ConnectivityManager;

    new-instance v3, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$9;

    invoke-direct {v3, p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$9;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    invoke-virtual {v2, v1, v3}, Landroid/net/ConnectivityManager;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;)V

    .line 987
    .end local v0    # "wifiRequest":Landroid/net/NetworkRequest;
    .end local v1    # "cellularRequest":Landroid/net/NetworkRequest;
    goto :goto_3e

    .line 988
    :cond_37
    const-string v0, "MBrainLocalService"

    const-string v1, "registerWifiCellularListener failed"

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 990
    :goto_3e
    return-void
.end method

.method private registerWifiSignalStrengthListener()V
    .registers 4

    .line 1057
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 1058
    .local v0, "ifilter":Landroid/content/IntentFilter;
    const-string v1, "android.net.wifi.RSSI_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1059
    iget-object v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->wifiSignalStrengthReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 1060
    return-void
.end method

.method private testTask()V
    .registers 5

    .line 1704
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$12;

    invoke-direct {v1, p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$12;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    const-wide/16 v2, 0x61a8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1729
    return-void
.end method

.method private updateDisplayInfo()V
    .registers 4

    .line 722
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v0

    .line 723
    .local v0, "display":Landroid/view/Display;
    if-eqz v0, :cond_1f

    .line 724
    invoke-virtual {v0}, Landroid/view/Display;->getRefreshRate()F

    move-result v1

    iput v1, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mScreenRefreshRate:F

    .line 726
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 727
    .local v1, "metrics":Landroid/util/DisplayMetrics;
    invoke-virtual {v0, v1}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 728
    iget v2, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iput v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mScreenWidth:I

    .line 729
    iget v2, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    iput v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mScreenHeight:I

    .line 732
    .end local v1    # "metrics":Landroid/util/DisplayMetrics;
    goto :goto_26

    .line 733
    :cond_1f
    const-string v1, "MBrainLocalService"

    const-string v2, "get display failed"

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 735
    :goto_26
    return-void
.end method

.method private updateRouteInfo(Landroid/media/MediaRouter$RouteInfo;)V
    .registers 6
    .param p1, "routeInfo"    # Landroid/media/MediaRouter$RouteInfo;

    .line 629
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mRouteDeviceType:I

    .line 630
    invoke-virtual {p1}, Landroid/media/MediaRouter$RouteInfo;->getName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 631
    .local v0, "name":Ljava/lang/String;
    invoke-virtual {p1}, Landroid/media/MediaRouter$RouteInfo;->getDescription()Ljava/lang/CharSequence;

    move-result-object v1

    if-eqz v1, :cond_1a

    invoke-virtual {p1}, Landroid/media/MediaRouter$RouteInfo;->getDescription()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1b

    :cond_1a
    const/4 v1, 0x0

    .line 632
    .local v1, "description":Ljava/lang/String;
    :goto_1b
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const-string v3, "headphone"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2b

    .line 633
    const/4 v2, 0x4

    iput v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mRouteDeviceType:I

    goto :goto_5d

    .line 634
    :cond_2b
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const-string v3, "headset"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3b

    .line 635
    const/4 v2, 0x3

    iput v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mRouteDeviceType:I

    goto :goto_5d

    .line 636
    :cond_3b
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const-string v3, "phone"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4b

    .line 637
    const/4 v2, 0x2

    iput v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mRouteDeviceType:I

    goto :goto_5d

    .line 638
    :cond_4b
    if-eqz v1, :cond_5d

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const-string v3, "bluetooth"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_5d

    .line 639
    const/16 v2, 0x8

    iput v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mRouteDeviceType:I

    .line 642
    :cond_5d
    :goto_5d
    invoke-virtual {p1}, Landroid/media/MediaRouter$RouteInfo;->getVolume()I

    move-result v2

    iput v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mRouteVolume:I

    .line 643
    invoke-virtual {p1}, Landroid/media/MediaRouter$RouteInfo;->getVolumeMax()I

    move-result v2

    iput v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mRouteVolumeMax:I

    .line 644
    invoke-virtual {p1}, Landroid/media/MediaRouter$RouteInfo;->getPlaybackType()I

    move-result v2

    iput v2, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mRoutePlaybackType:I

    .line 645
    return-void
.end method

.method private waitApiData(ILjava/lang/String;)Ljava/lang/String;
    .registers 7
    .param p1, "seq"    # I
    .param p2, "method"    # Ljava/lang/String;

    .line 1681
    :try_start_0
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->countDownLatch:Ljava/util/concurrent/CountDownLatch;

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x3

    invoke-virtual {v0, v2, v3, v1}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    .line 1682
    invoke-static {p2}, Lcom/mediatek/mbrainlocalservice/helper/VendorRequestHelper;->getApiData(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_d} :catch_e

    .line 1684
    .local v0, "result":Ljava/lang/String;
    return-object v0

    .line 1685
    .end local v0    # "result":Ljava/lang/String;
    :catch_e
    move-exception v0

    .line 1687
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "waitApiData Exception "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method


# virtual methods
.method public getMessgeFromClient(Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;)Z
    .registers 3
    .param p1, "input"    # Lvendor/mediatek/hardware/mbrain/MBrain_Parcelable;

    .line 532
    const/4 v0, 0x1

    return v0
.end method

.method public notifyToClient(Ljava/lang/String;)Z
    .registers 3
    .param p1, "event"    # Ljava/lang/String;

    .line 526
    const/4 v0, 0x1

    return v0
.end method

.method public onBootPhase(I)V
    .registers 6
    .param p1, "phase"    # I

    .line 224
    const/16 v0, 0x3e8

    if-ne p1, v0, :cond_17

    .line 226
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$2;

    invoke-direct {v1, p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$2;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    const-wide/16 v2, 0x1388

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 233
    :cond_17
    return-void
.end method

.method public onStart()V
    .registers 3

    .line 166
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->registerMBrainCallback()V

    .line 167
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->registerScreenReceiver()V

    .line 168
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->registerUsbReceiver()V

    .line 169
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->registerChargeReceiver()V

    .line 170
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->registerAppStateReceiver()V

    .line 171
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->registerTimeChangeReceiver()V

    .line 172
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->registerShutDownRebootReceiver()V

    .line 173
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->registerWifiCellularListener()V

    .line 174
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->registerWifiSignalStrengthListener()V

    .line 175
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->registerTelephonyListener()V

    .line 176
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->registerActivityManager()V

    .line 177
    invoke-direct {p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->registerMediaRouter()V

    .line 178
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mMBrainNotifyWrapper:Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;

    if-eqz v0, :cond_32

    .line 179
    iget-object v0, p0, Lcom/mediatek/mbrainlocalservice/MBrainLocalService;->mMBrainNotifyWrapper:Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;

    new-instance v1, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1;

    invoke-direct {v1, p0}, Lcom/mediatek/mbrainlocalservice/MBrainLocalService$1;-><init>(Lcom/mediatek/mbrainlocalservice/MBrainLocalService;)V

    invoke-virtual {v0, v1}, Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper;->setAmsResumeListener(Lcom/mediatek/mbrainlocalservice/MBrainNotifyWrapper$AmsResumeListener;)V

    .line 208
    :cond_32
    return-void
.end method
