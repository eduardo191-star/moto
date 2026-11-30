.class public Lcom/android/server/thread/ThreadNetworkCountryCode;
.super Ljava/lang/Object;
.source "ThreadNetworkCountryCode.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;,
        Lcom/android/server/thread/ThreadNetworkCountryCode$WifiCountryCodeCallback;,
        Lcom/android/server/thread/ThreadNetworkCountryCode$TelephonyCountryCodeSlotInfo;
    }
.end annotation


# static fields
.field public static final DEFAULT_COUNTRY_CODE:Ljava/lang/String; = "WW"

.field private static final DEFAULT_COUNTRY_CODE_INFO:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

.field private static final LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mCurrentCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

.field private final mGeocoder:Landroid/location/Geocoder;

.field private mIsCpSettingCountryCodeSupported:Z

.field private mLocationCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

.field private mLocationListener:Landroid/location/LocationListener;

.field private final mLocationManager:Landroid/location/LocationManager;

.field private mOemCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

.field private mOverrideCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

.field private final mPersistentSettings:Lcom/android/server/thread/ThreadPersistentSettings;

.field private final mResources:Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

.field private final mSubscriptionManager:Landroid/telephony/SubscriptionManager;

.field private mTelephonyBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private mTelephonyCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

.field private final mTelephonyCountryCodeSlotInfoMap:Ljava/util/Map;

.field private mTelephonyLastCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

.field private final mTelephonyManager:Landroid/telephony/TelephonyManager;

.field private final mThreadNetworkControllerService:Lcom/android/server/thread/ThreadNetworkControllerService;

.field private mWifiCountryCodeCallback:Lcom/android/server/thread/ThreadNetworkCountryCode$WifiCountryCodeCallback;

.field private mWifiCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

.field private final mWifiManager:Landroid/net/wifi/WifiManager;


# direct methods
.method public static synthetic $r8$lambda$3oQeq3q-r7bXQcSdj956Ug66BzE(Lcom/android/server/thread/ThreadNetworkCountryCode;Ljava/util/List;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkCountryCode;->geocodeListener(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic $r8$lambda$JWCKCiyhADQ6bSf6uNKGl3jIqks(Ljava/lang/Runnable;)V
    .registers 1

    .line 365
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method public static synthetic $r8$lambda$qXj9e4dDCPoyDLE-os9UeP1B30U(Ljava/lang/Integer;)Lcom/android/server/thread/ThreadNetworkCountryCode$TelephonyCountryCodeSlotInfo;
    .registers 2

    .line 486
    new-instance p0, Lcom/android/server/thread/ThreadNetworkCountryCode$TelephonyCountryCodeSlotInfo;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/server/thread/ThreadNetworkCountryCode$TelephonyCountryCodeSlotInfo;-><init>(Lcom/android/server/thread/ThreadNetworkCountryCode-IA;)V

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPersistentSettings(Lcom/android/server/thread/ThreadNetworkCountryCode;)Lcom/android/server/thread/ThreadPersistentSettings;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mPersistentSettings:Lcom/android/server/thread/ThreadPersistentSettings;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmCurrentCountryCodeInfo(Lcom/android/server/thread/ThreadNetworkCountryCode;Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mCurrentCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsCpSettingCountryCodeSupported(Lcom/android/server/thread/ThreadNetworkCountryCode;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mIsCpSettingCountryCodeSupported:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmWifiCountryCodeInfo(Lcom/android/server/thread/ThreadNetworkCountryCode;Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mWifiCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    return-void
.end method

.method static bridge synthetic -$$Nest$msetCountryCodeFromGeocodingLocation(Lcom/android/server/thread/ThreadNetworkCountryCode;Landroid/location/Location;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/thread/ThreadNetworkCountryCode;->setCountryCodeFromGeocodingLocation(Landroid/location/Location;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetTelephonyCountryCodeAndLastKnownCountryCode(Lcom/android/server/thread/ThreadNetworkCountryCode;ILjava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/thread/ThreadNetworkCountryCode;->setTelephonyCountryCodeAndLastKnownCountryCode(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$munregisterAllCountryCodeCallbacks(Lcom/android/server/thread/ThreadNetworkCountryCode;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkCountryCode;->unregisterAllCountryCodeCallbacks()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/thread/ThreadNetworkCountryCode;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 71
    const-string v0, "CountryCode"

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkLogger;->forSubComponent(Ljava/lang/String;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v0

    sput-object v0, Lcom/android/server/thread/ThreadNetworkCountryCode;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    .line 107
    new-instance v0, Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    const-string v1, "WW"

    const-string v2, "Default"

    invoke-direct {v0, v1, v2}, Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/android/server/thread/ThreadNetworkCountryCode;->DEFAULT_COUNTRY_CODE_INFO:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    return-void
.end method

.method public constructor <init>(Landroid/location/LocationManager;Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/location/Geocoder;Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;Landroid/net/wifi/WifiManager;Landroid/content/Context;Landroid/telephony/TelephonyManager;Landroid/telephony/SubscriptionManager;Ljava/lang/String;Lcom/android/server/thread/ThreadPersistentSettings;)V
    .registers 12

    .line 241
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 118
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mTelephonyCountryCodeSlotInfoMap:Ljava/util/Map;

    const/4 v0, 0x1

    .line 127
    iput-boolean v0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mIsCpSettingCountryCodeSupported:Z

    .line 242
    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mLocationManager:Landroid/location/LocationManager;

    .line 243
    iput-object p2, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mThreadNetworkControllerService:Lcom/android/server/thread/ThreadNetworkControllerService;

    .line 244
    iput-object p3, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mGeocoder:Landroid/location/Geocoder;

    .line 245
    iput-object p4, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mResources:Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    .line 246
    iput-object p5, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mWifiManager:Landroid/net/wifi/WifiManager;

    .line 247
    iput-object p6, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mContext:Landroid/content/Context;

    .line 248
    iput-object p7, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 249
    iput-object p8, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    .line 250
    iput-object p10, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mPersistentSettings:Lcom/android/server/thread/ThreadPersistentSettings;

    if-eqz p9, :cond_2a

    .line 253
    new-instance p1, Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    const-string p2, "Oem"

    invoke-direct {p1, p9, p2}, Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mOemCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    .line 256
    :cond_2a
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkCountryCode;->pickCountryCode()Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mCurrentCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    return-void
.end method

.method private declared-synchronized geocodeListener(Ljava/util/List;)V
    .registers 6

    const-string v0, "Set location country code to: "

    monitor-enter p0

    if-eqz p1, :cond_49

    .line 328
    :try_start_5
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_49

    const/4 v1, 0x0

    .line 329
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/location/Address;

    invoke-virtual {p1}, Landroid/location/Address;->getCountryCode()Ljava/lang/String;

    move-result-object p1

    .line 331
    invoke-static {p1}, Lcom/android/server/thread/ThreadNetworkCountryCode;->isValidCountryCode(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_39

    .line 332
    sget-object v2, Lcom/android/server/thread/ThreadNetworkCountryCode;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->v(Ljava/lang/String;)V

    .line 333
    new-instance v0, Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    const-string v2, "Location"

    invoke-direct {v0, p1, v2}, Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mLocationCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    goto :goto_43

    :catchall_37
    move-exception p1

    goto :goto_47

    .line 336
    :cond_39
    sget-object p1, Lcom/android/server/thread/ThreadNetworkCountryCode;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v0, "Received invalid location country code"

    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->v(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 337
    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mLocationCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    .line 340
    :goto_43
    invoke-virtual {p0, v1}, Lcom/android/server/thread/ThreadNetworkCountryCode;->updateCountryCode(Z)V

    goto :goto_49

    .line 328
    :goto_47
    monitor-exit p0
    :try_end_48
    .catchall {:try_start_5 .. :try_end_48} :catchall_37

    throw p1

    .line 342
    :cond_49
    :goto_49
    monitor-exit p0

    return-void
.end method

.method private isCountryCodeEnabled()Z
    .registers 2

    .line 228
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mResources:Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->get()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f050009

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method private isLocationUseForCountryCodeEnabled()Z
    .registers 2

    .line 222
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mResources:Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    .line 223
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->get()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f05000b

    .line 224
    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    return p0
.end method

.method public static isValidCountryCode(Ljava/lang/String;)Z
    .registers 3

    if-eqz p0, :cond_1a

    .line 639
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1a

    .line 640
    invoke-virtual {p0}, Ljava/lang/String;->chars()Ljava/util/stream/IntStream;

    move-result-object p0

    new-instance v0, Lcom/android/server/thread/ThreadNetworkCountryCode$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/server/thread/ThreadNetworkCountryCode$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/stream/IntStream;->allMatch(Ljava/util/function/IntPredicate;)Z

    move-result p0

    if-eqz p0, :cond_1a

    const/4 p0, 0x1

    return p0

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method

.method public static newInstance(Landroid/content/Context;Lcom/android/server/thread/ThreadNetworkControllerService;Lcom/android/server/thread/ThreadPersistentSettings;)Lcom/android/server/thread/ThreadNetworkCountryCode;
    .registers 14

    .line 263
    new-instance v0, Lcom/android/server/thread/ThreadNetworkCountryCode;

    const-class v1, Landroid/location/LocationManager;

    .line 264
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/location/LocationManager;

    .line 266
    invoke-static {}, Landroid/location/Geocoder;->isPresent()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_17

    new-instance v2, Landroid/location/Geocoder;

    invoke-direct {v2, p0}, Landroid/location/Geocoder;-><init>(Landroid/content/Context;)V

    goto :goto_18

    :cond_17
    move-object v2, v3

    :goto_18
    new-instance v4, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    invoke-direct {v4, p0}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;-><init>(Landroid/content/Context;)V

    const-class v5, Landroid/net/wifi/WifiManager;

    .line 268
    invoke-virtual {p0, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/wifi/WifiManager;

    const-class v6, Landroid/telephony/TelephonyManager;

    .line 270
    invoke-virtual {p0, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Landroid/telephony/TelephonyManager;

    const-class v6, Landroid/telephony/SubscriptionManager;

    .line 271
    invoke-virtual {p0, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v6

    move-object v8, v6

    check-cast v8, Landroid/telephony/SubscriptionManager;

    .line 272
    invoke-static {}, Landroid/net/connectivity/android/sysprop/ThreadNetworkProperties;->country_code()Ljava/util/Optional;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v9, v3

    check-cast v9, Ljava/lang/String;

    move-object v6, p0

    move-object v10, p2

    move-object v3, v2

    move-object v2, p1

    invoke-direct/range {v0 .. v10}, Lcom/android/server/thread/ThreadNetworkCountryCode;-><init>(Landroid/location/LocationManager;Lcom/android/server/thread/ThreadNetworkControllerService;Landroid/location/Geocoder;Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;Landroid/net/wifi/WifiManager;Landroid/content/Context;Landroid/telephony/TelephonyManager;Landroid/telephony/SubscriptionManager;Ljava/lang/String;Lcom/android/server/thread/ThreadPersistentSettings;)V

    return-object v0
.end method

.method private newOperationReceiver(Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;)Landroid/net/connectivity/android/net/thread/IOperationReceiver;
    .registers 3

    .line 574
    new-instance v0, Lcom/android/server/thread/ThreadNetworkCountryCode$3;

    invoke-direct {v0, p0, p1}, Lcom/android/server/thread/ThreadNetworkCountryCode$3;-><init>(Lcom/android/server/thread/ThreadNetworkCountryCode;Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;)V

    return-object v0
.end method

.method private pickCountryCode()Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;
    .registers 3

    .line 541
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mOverrideCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    if-eqz v0, :cond_5

    return-object v0

    .line 545
    :cond_5
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mTelephonyCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    if-eqz v0, :cond_a

    return-object v0

    .line 549
    :cond_a
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mWifiCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    if-eqz v0, :cond_f

    return-object v0

    .line 553
    :cond_f
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mTelephonyLastCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    if-eqz v0, :cond_14

    return-object v0

    .line 557
    :cond_14
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mLocationCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    if-eqz v0, :cond_19

    return-object v0

    .line 561
    :cond_19
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mPersistentSettings:Lcom/android/server/thread/ThreadPersistentSettings;

    sget-object v1, Lcom/android/server/thread/ThreadPersistentSettings;->KEY_COUNTRY_CODE:Lcom/android/server/thread/ThreadPersistentSettings$Key;

    invoke-virtual {v0, v1}, Lcom/android/server/thread/ThreadPersistentSettings;->get(Lcom/android/server/thread/ThreadPersistentSettings$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_2d

    .line 563
    new-instance p0, Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    const-string v1, "Settings"

    invoke-direct {p0, v0, v1}, Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0

    .line 566
    :cond_2d
    iget-object p0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mOemCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    if-eqz p0, :cond_32

    return-object p0

    .line 570
    :cond_32
    sget-object p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->DEFAULT_COUNTRY_CODE_INFO:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    return-object p0
.end method

.method private declared-synchronized registerGeocoderCountryCodeCallback()V
    .registers 8

    monitor-enter p0

    .line 297
    :try_start_1
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mGeocoder:Landroid/location/Geocoder;

    if-eqz v0, :cond_22

    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkCountryCode;->isLocationUseForCountryCodeEnabled()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 298
    new-instance v6, Lcom/android/server/thread/ThreadNetworkCountryCode$1;

    invoke-direct {v6, p0}, Lcom/android/server/thread/ThreadNetworkCountryCode$1;-><init>(Lcom/android/server/thread/ThreadNetworkCountryCode;)V

    iput-object v6, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mLocationListener:Landroid/location/LocationListener;

    .line 312
    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mLocationManager:Landroid/location/LocationManager;

    const-string v2, "passive"

    const-wide/32 v3, 0x36ee80

    const v5, 0x459c4000    # 5000.0f

    invoke-virtual/range {v1 .. v6}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;)V
    :try_end_1f
    .catchall {:try_start_1 .. :try_end_1f} :catchall_20

    goto :goto_22

    :catchall_20
    move-exception v0

    goto :goto_24

    .line 318
    :cond_22
    :goto_22
    monitor-exit p0

    return-void

    :goto_24
    :try_start_24
    monitor-exit p0
    :try_end_25
    .catchall {:try_start_24 .. :try_end_25} :catchall_20

    throw v0
.end method

.method private declared-synchronized registerTelephonyCountryCodeCallback()V
    .registers 5

    monitor-enter p0

    .line 404
    :try_start_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-ge v0, v1, :cond_12

    .line 405
    sget-object v0, Lcom/android/server/thread/ThreadNetworkCountryCode;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v1, "Unexpected call to register the telephony country code changed callback, Thread code never runs under T or lower."

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->wtf(Ljava/lang/String;)V
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_10

    .line 408
    monitor-exit p0

    return-void

    :catchall_10
    move-exception v0

    goto :goto_28

    .line 411
    :cond_12
    :try_start_12
    new-instance v0, Lcom/android/server/thread/ThreadNetworkCountryCode$2;

    invoke-direct {v0, p0}, Lcom/android/server/thread/ThreadNetworkCountryCode$2;-><init>(Lcom/android/server/thread/ThreadNetworkCountryCode;)V

    iput-object v0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mTelephonyBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 434
    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mContext:Landroid/content/Context;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.telephony.action.NETWORK_COUNTRY_CHANGED"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x2

    invoke-virtual {v1, v0, v2, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;
    :try_end_26
    .catchall {:try_start_12 .. :try_end_26} :catchall_10

    .line 438
    monitor-exit p0

    return-void

    :goto_28
    :try_start_28
    monitor-exit p0
    :try_end_29
    .catchall {:try_start_28 .. :try_end_29} :catchall_10

    throw v0
.end method

.method private declared-synchronized registerWifiCountryCodeCallback()V
    .registers 4

    monitor-enter p0

    .line 362
    :try_start_1
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mWifiManager:Landroid/net/wifi/WifiManager;

    if-eqz v0, :cond_1c

    .line 363
    new-instance v0, Lcom/android/server/thread/ThreadNetworkCountryCode$WifiCountryCodeCallback;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/thread/ThreadNetworkCountryCode$WifiCountryCodeCallback;-><init>(Lcom/android/server/thread/ThreadNetworkCountryCode;Lcom/android/server/thread/ThreadNetworkCountryCode-IA;)V

    iput-object v0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mWifiCountryCodeCallback:Lcom/android/server/thread/ThreadNetworkCountryCode$WifiCountryCodeCallback;

    .line 364
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mWifiManager:Landroid/net/wifi/WifiManager;

    new-instance v1, Lcom/android/server/thread/ThreadNetworkCountryCode$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lcom/android/server/thread/ThreadNetworkCountryCode$$ExternalSyntheticLambda2;-><init>()V

    iget-object v2, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mWifiCountryCodeCallback:Lcom/android/server/thread/ThreadNetworkCountryCode$WifiCountryCodeCallback;

    invoke-virtual {v0, v1, v2}, Landroid/net/wifi/WifiManager;->registerActiveCountryCodeChangedCallback(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$ActiveCountryCodeChangedCallback;)V
    :try_end_19
    .catchall {:try_start_1 .. :try_end_19} :catchall_1a

    goto :goto_1c

    :catchall_1a
    move-exception v0

    goto :goto_1e

    .line 367
    :cond_1c
    :goto_1c
    monitor-exit p0

    return-void

    :goto_1e
    :try_start_1e
    monitor-exit p0
    :try_end_1f
    .catchall {:try_start_1e .. :try_end_1f} :catchall_1a

    throw v0
.end method

.method private declared-synchronized setCountryCodeFromGeocodingLocation(Landroid/location/Location;)V
    .registers 9

    monitor-enter p0

    if-eqz p1, :cond_2f

    .line 345
    :try_start_3
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mGeocoder:Landroid/location/Geocoder;

    if-nez v0, :cond_8

    goto :goto_2f

    .line 347
    :cond_8
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-gt v1, v2, :cond_1a

    .line 348
    sget-object p1, Lcom/android/server/thread/ThreadNetworkCountryCode;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v0, "Unexpected call to set country code from the Geocoding location, Thread code never runs under T or lower."

    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->wtf(Ljava/lang/String;)V
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_17

    .line 351
    monitor-exit p0

    return-void

    :catchall_17
    move-exception v0

    move-object p1, v0

    goto :goto_2d

    .line 355
    :cond_1a
    :try_start_1a
    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v1

    .line 356
    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v3

    new-instance v6, Lcom/android/server/thread/ThreadNetworkCountryCode$$ExternalSyntheticLambda3;

    invoke-direct {v6, p0}, Lcom/android/server/thread/ThreadNetworkCountryCode$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/thread/ThreadNetworkCountryCode;)V

    const/4 v5, 0x1

    .line 354
    invoke-virtual/range {v0 .. v6}, Landroid/location/Geocoder;->getFromLocation(DDILandroid/location/Geocoder$GeocodeListener;)V
    :try_end_2b
    .catchall {:try_start_1a .. :try_end_2b} :catchall_17

    .line 359
    monitor-exit p0

    return-void

    :goto_2d
    :try_start_2d
    monitor-exit p0
    :try_end_2e
    .catchall {:try_start_2d .. :try_end_2e} :catchall_17

    throw p1

    .line 345
    :cond_2f
    :goto_2f
    monitor-exit p0

    return-void
.end method

.method private declared-synchronized setTelephonyCountryCodeAndLastKnownCountryCode(ILjava/lang/String;Ljava/lang/String;)V
    .registers 7

    const-string v0, "Set telephony country code to: "

    monitor-enter p0

    .line 476
    :try_start_3
    sget-object v1, Lcom/android/server/thread/ThreadNetworkCountryCode;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", last country code to: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " for slotIndex: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->v(Ljava/lang/String;)V

    .line 484
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mTelephonyCountryCodeSlotInfoMap:Ljava/util/Map;

    .line 486
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lcom/android/server/thread/ThreadNetworkCountryCode$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lcom/android/server/thread/ThreadNetworkCountryCode$$ExternalSyntheticLambda1;-><init>()V

    .line 485
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/thread/ThreadNetworkCountryCode$TelephonyCountryCodeSlotInfo;

    .line 487
    iput p1, v0, Lcom/android/server/thread/ThreadNetworkCountryCode$TelephonyCountryCodeSlotInfo;->slotIndex:I

    .line 488
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object p1

    iput-object p1, v0, Lcom/android/server/thread/ThreadNetworkCountryCode$TelephonyCountryCodeSlotInfo;->timestamp:Ljava/time/Instant;

    .line 489
    iput-object p2, v0, Lcom/android/server/thread/ThreadNetworkCountryCode$TelephonyCountryCodeSlotInfo;->countryCode:Ljava/lang/String;

    .line 490
    iput-object p3, v0, Lcom/android/server/thread/ThreadNetworkCountryCode$TelephonyCountryCodeSlotInfo;->lastKnownCountryCode:Ljava/lang/String;

    const/4 p1, 0x0

    .line 492
    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mTelephonyCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    .line 493
    iput-object p1, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mTelephonyLastCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    .line 495
    iget-object p1, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mTelephonyCountryCodeSlotInfoMap:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_50
    :goto_50
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_92

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/server/thread/ThreadNetworkCountryCode$TelephonyCountryCodeSlotInfo;

    .line 496
    iget-object p3, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mTelephonyCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    if-nez p3, :cond_78

    iget-object p3, p2, Lcom/android/server/thread/ThreadNetworkCountryCode$TelephonyCountryCodeSlotInfo;->countryCode:Ljava/lang/String;

    invoke-static {p3}, Lcom/android/server/thread/ThreadNetworkCountryCode;->isValidCountryCode(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_78

    .line 497
    new-instance p3, Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    iget-object v0, p2, Lcom/android/server/thread/ThreadNetworkCountryCode$TelephonyCountryCodeSlotInfo;->countryCode:Ljava/lang/String;

    const-string v1, "Telephony"

    iget-object v2, p2, Lcom/android/server/thread/ThreadNetworkCountryCode$TelephonyCountryCodeSlotInfo;->timestamp:Ljava/time/Instant;

    invoke-direct {p3, v0, v1, v2}, Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/time/Instant;)V

    iput-object p3, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mTelephonyCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    goto :goto_78

    :catchall_76
    move-exception p1

    goto :goto_98

    .line 504
    :cond_78
    :goto_78
    iget-object p3, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mTelephonyLastCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    if-nez p3, :cond_50

    iget-object p3, p2, Lcom/android/server/thread/ThreadNetworkCountryCode$TelephonyCountryCodeSlotInfo;->lastKnownCountryCode:Ljava/lang/String;

    .line 505
    invoke-static {p3}, Lcom/android/server/thread/ThreadNetworkCountryCode;->isValidCountryCode(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_50

    .line 506
    new-instance p3, Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    iget-object v0, p2, Lcom/android/server/thread/ThreadNetworkCountryCode$TelephonyCountryCodeSlotInfo;->lastKnownCountryCode:Ljava/lang/String;

    const-string v1, "TelephonyLast"

    iget-object p2, p2, Lcom/android/server/thread/ThreadNetworkCountryCode$TelephonyCountryCodeSlotInfo;->timestamp:Ljava/time/Instant;

    invoke-direct {p3, v0, v1, p2}, Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/time/Instant;)V

    iput-object p3, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mTelephonyLastCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    goto :goto_50

    :cond_92
    const/4 p1, 0x0

    .line 514
    invoke-virtual {p0, p1}, Lcom/android/server/thread/ThreadNetworkCountryCode;->updateCountryCode(Z)V
    :try_end_96
    .catchall {:try_start_3 .. :try_end_96} :catchall_76

    .line 515
    monitor-exit p0

    return-void

    :goto_98
    :try_start_98
    monitor-exit p0
    :try_end_99
    .catchall {:try_start_98 .. :try_end_99} :catchall_76

    throw p1
.end method

.method private declared-synchronized unregisterAllCountryCodeCallbacks()V
    .registers 2

    monitor-enter p0

    .line 291
    :try_start_1
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkCountryCode;->unregisterGeocoderCountryCodeCallback()V

    .line 292
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkCountryCode;->unregisterWifiCountryCodeCallback()V

    .line 293
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkCountryCode;->unregisterTelephonyCountryCodeCallback()V
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_c

    .line 294
    monitor-exit p0

    return-void

    :catchall_c
    move-exception v0

    :try_start_d
    monitor-exit p0
    :try_end_e
    .catchall {:try_start_d .. :try_end_e} :catchall_c

    throw v0
.end method

.method private declared-synchronized unregisterGeocoderCountryCodeCallback()V
    .registers 3

    monitor-enter p0

    .line 321
    :try_start_1
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mLocationListener:Landroid/location/LocationListener;

    if-eqz v0, :cond_10

    .line 322
    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mLocationManager:Landroid/location/LocationManager;

    invoke-virtual {v1, v0}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V

    const/4 v0, 0x0

    .line 323
    iput-object v0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mLocationListener:Landroid/location/LocationListener;
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_e

    goto :goto_10

    :catchall_e
    move-exception v0

    goto :goto_12

    .line 325
    :cond_10
    :goto_10
    monitor-exit p0

    return-void

    :goto_12
    :try_start_12
    monitor-exit p0
    :try_end_13
    .catchall {:try_start_12 .. :try_end_13} :catchall_e

    throw v0
.end method

.method private declared-synchronized unregisterTelephonyCountryCodeCallback()V
    .registers 3

    monitor-enter p0

    .line 441
    :try_start_1
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mTelephonyBroadcastReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_10

    .line 442
    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    .line 443
    iput-object v0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mTelephonyBroadcastReceiver:Landroid/content/BroadcastReceiver;
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_e

    goto :goto_10

    :catchall_e
    move-exception v0

    goto :goto_12

    .line 445
    :cond_10
    :goto_10
    monitor-exit p0

    return-void

    :goto_12
    :try_start_12
    monitor-exit p0
    :try_end_13
    .catchall {:try_start_12 .. :try_end_13} :catchall_e

    throw v0
.end method

.method private declared-synchronized unregisterWifiCountryCodeCallback()V
    .registers 3

    monitor-enter p0

    .line 370
    :try_start_1
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mWifiManager:Landroid/net/wifi/WifiManager;

    if-eqz v0, :cond_12

    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mWifiCountryCodeCallback:Lcom/android/server/thread/ThreadNetworkCountryCode$WifiCountryCodeCallback;

    if-eqz v1, :cond_12

    .line 371
    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiManager;->unregisterActiveCountryCodeChangedCallback(Landroid/net/wifi/WifiManager$ActiveCountryCodeChangedCallback;)V

    const/4 v0, 0x0

    .line 372
    iput-object v0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mWifiCountryCodeCallback:Lcom/android/server/thread/ThreadNetworkCountryCode$WifiCountryCodeCallback;
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_10

    goto :goto_12

    :catchall_10
    move-exception v0

    goto :goto_14

    .line 374
    :cond_12
    :goto_12
    monitor-exit p0

    return-void

    :goto_14
    :try_start_14
    monitor-exit p0
    :try_end_15
    .catchall {:try_start_14 .. :try_end_15} :catchall_10

    throw v0
.end method

.method private declared-synchronized updateTelephonyCountryCodeFromSimCard()V
    .registers 7

    monitor-enter p0

    .line 448
    :try_start_1
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    .line 449
    invoke-virtual {v0}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfoList()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_14

    .line 452
    sget-object v0, Lcom/android/server/thread/ThreadNetworkCountryCode;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v1, "No SIM card is found"

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->v(Ljava/lang/String;)V
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_12

    .line 453
    monitor-exit p0

    return-void

    :catchall_12
    move-exception v0

    goto :goto_6b

    .line 456
    :cond_14
    :try_start_14
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_18
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_69

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/SubscriptionInfo;

    .line 460
    invoke-virtual {v1}, Landroid/telephony/SubscriptionInfo;->getSimSlotIndex()I

    move-result v1
    :try_end_28
    .catchall {:try_start_14 .. :try_end_28} :catchall_12

    .line 462
    :try_start_28
    iget-object v2, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v2, v1}, Landroid/telephony/TelephonyManager;->getNetworkCountryIso(I)Ljava/lang/String;

    move-result-object v2
    :try_end_2e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_28 .. :try_end_2e} :catch_51
    .catchall {:try_start_28 .. :try_end_2e} :catchall_12

    .line 468
    :try_start_2e
    sget-object v3, Lcom/android/server/thread/ThreadNetworkCountryCode;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Telephony slot "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " country code is "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->v(Ljava/lang/String;)V

    const/4 v3, 0x0

    .line 469
    invoke-direct {p0, v1, v2, v3}, Lcom/android/server/thread/ThreadNetworkCountryCode;->setTelephonyCountryCodeAndLastKnownCountryCode(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_18

    :catch_51
    move-exception v2

    .line 464
    sget-object v3, Lcom/android/server/thread/ThreadNetworkCountryCode;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to get country code for slot index:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_68
    .catchall {:try_start_2e .. :try_end_68} :catchall_12

    goto :goto_18

    .line 472
    :cond_69
    monitor-exit p0

    return-void

    :goto_6b
    :try_start_6b
    monitor-exit p0
    :try_end_6c
    .catchall {:try_start_6b .. :try_end_6c} :catchall_12

    throw v0
.end method


# virtual methods
.method public declared-synchronized clearOverrideCountryCode()V
    .registers 2

    monitor-enter p0

    const/4 v0, 0x0

    .line 660
    :try_start_2
    iput-object v0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mOverrideCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    const/4 v0, 0x1

    .line 661
    invoke-virtual {p0, v0}, Lcom/android/server/thread/ThreadNetworkCountryCode;->updateCountryCode(Z)V
    :try_end_8
    .catchall {:try_start_2 .. :try_end_8} :catchall_a

    .line 662
    monitor-exit p0

    return-void

    :catchall_a
    move-exception v0

    :try_start_b
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_a

    throw v0
.end method

.method public declared-synchronized dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 13

    const-string p1, "mCurrentCountryCodeInfo         : "

    const-string p3, "mOemCountryCodeInfo             : "

    const-string v0, "mLocationCountryCodeInfo        : "

    const-string v1, "mTelephonyLastCountryCodeInfo   : "

    const-string v2, "mWifiCountryCodeInfo            : "

    const-string v3, "mTelephonyCountryCodeInfo       : "

    const-string v4, "mTelephonyCountryCodeSlotInfoMap: "

    const-string v5, "mOverrideCountryCodeInfo        : "

    const-string v6, "mIsCpSettingCountryCodeSupported: "

    const-string v7, "isCountryCodeEnabled            : "

    monitor-enter p0

    .line 666
    :try_start_15
    const-string v8, "---- Dump of ThreadNetworkCountryCode begin ----"

    invoke-virtual {p2, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 667
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkCountryCode;->isCountryCodeEnabled()Z

    move-result v7

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p2, v7}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 668
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v6, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mIsCpSettingCountryCodeSupported:Z

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p2, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 669
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mOverrideCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 670
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mTelephonyCountryCodeSlotInfoMap:Ljava/util/Map;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 671
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mTelephonyCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 672
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mWifiCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 673
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mTelephonyLastCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 674
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mLocationCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 675
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mOemCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 676
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mCurrentCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 677
    const-string p1, "---- Dump of ThreadNetworkCountryCode end ------"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_cb
    .catchall {:try_start_15 .. :try_end_cb} :catchall_cd

    .line 678
    monitor-exit p0

    return-void

    :catchall_cd
    move-exception p1

    :try_start_ce
    monitor-exit p0
    :try_end_cf
    .catchall {:try_start_ce .. :try_end_cf} :catchall_cd

    throw p1
.end method

.method public declared-synchronized getCountryCode()Ljava/lang/String;
    .registers 2

    monitor-enter p0

    .line 629
    :try_start_1
    iget-object v0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mCurrentCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    invoke-virtual {v0}, Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;->getCountryCode()Ljava/lang/String;

    move-result-object v0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    monitor-exit p0

    return-object v0

    :catchall_9
    move-exception v0

    :try_start_a
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_9

    throw v0
.end method

.method public declared-synchronized initialize()V
    .registers 3

    monitor-enter p0

    .line 278
    :try_start_1
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkCountryCode;->isCountryCodeEnabled()Z

    move-result v0

    if-nez v0, :cond_12

    .line 279
    sget-object v0, Lcom/android/server/thread/ThreadNetworkCountryCode;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v1, "Thread country code is disabled"

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_10

    .line 280
    monitor-exit p0

    return-void

    :catchall_10
    move-exception v0

    goto :goto_24

    .line 283
    :cond_12
    :try_start_12
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkCountryCode;->registerGeocoderCountryCodeCallback()V

    .line 284
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkCountryCode;->registerWifiCountryCodeCallback()V

    .line 285
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkCountryCode;->registerTelephonyCountryCodeCallback()V

    .line 286
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkCountryCode;->updateTelephonyCountryCodeFromSimCard()V

    const/4 v0, 0x0

    .line 287
    invoke-virtual {p0, v0}, Lcom/android/server/thread/ThreadNetworkCountryCode;->updateCountryCode(Z)V
    :try_end_22
    .catchall {:try_start_12 .. :try_end_22} :catchall_10

    .line 288
    monitor-exit p0

    return-void

    :goto_24
    :try_start_24
    monitor-exit p0
    :try_end_25
    .catchall {:try_start_24 .. :try_end_25} :catchall_10

    throw v0
.end method

.method public declared-synchronized setOverrideCountryCode(Ljava/lang/String;)V
    .registers 4

    monitor-enter p0

    .line 650
    :try_start_1
    invoke-static {p1}, Lcom/android/server/thread/ThreadNetworkCountryCode;->isValidCountryCode(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 654
    new-instance v0, Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    const-string v1, "Override"

    invoke-direct {v0, p1, v1}, Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mOverrideCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    const/4 p1, 0x1

    .line 655
    invoke-virtual {p0, p1}, Lcom/android/server/thread/ThreadNetworkCountryCode;->updateCountryCode(Z)V
    :try_end_14
    .catchall {:try_start_1 .. :try_end_14} :catchall_16

    .line 656
    monitor-exit p0

    return-void

    :catchall_16
    move-exception p1

    goto :goto_20

    .line 651
    :cond_18
    :try_start_18
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "The override country code is invalid"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 656
    :goto_20
    monitor-exit p0
    :try_end_21
    .catchall {:try_start_18 .. :try_end_21} :catchall_16

    throw p1
.end method

.method public declared-synchronized updateCountryCode(Z)V
    .registers 5

    const-string v0, "Set country code: "

    const-string v1, "Ignoring already set country code "

    monitor-enter p0

    .line 609
    :try_start_5
    invoke-direct {p0}, Lcom/android/server/thread/ThreadNetworkCountryCode;->pickCountryCode()Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    move-result-object v2

    if-nez p1, :cond_2c

    .line 611
    iget-object p1, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mCurrentCountryCodeInfo:Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;

    invoke-virtual {v2, p1}, Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;->isCountryCodeMatch(Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;)Z

    move-result p1

    if-eqz p1, :cond_2c

    .line 612
    sget-object p1, Lcom/android/server/thread/ThreadNetworkCountryCode;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;->getCountryCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V
    :try_end_28
    .catchall {:try_start_5 .. :try_end_28} :catchall_2a

    .line 613
    monitor-exit p0

    return-void

    :catchall_2a
    move-exception p1

    goto :goto_5f

    .line 616
    :cond_2c
    :try_start_2c
    iget-boolean p1, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mIsCpSettingCountryCodeSupported:Z

    if-nez p1, :cond_39

    .line 617
    sget-object p1, Lcom/android/server/thread/ThreadNetworkCountryCode;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v0, "Thread co-processor doesn\'t support setting the country code"

    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V
    :try_end_37
    .catchall {:try_start_2c .. :try_end_37} :catchall_2a

    .line 618
    monitor-exit p0

    return-void

    .line 621
    :cond_39
    :try_start_39
    sget-object p1, Lcom/android/server/thread/ThreadNetworkCountryCode;->LOG:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 622
    iget-object p1, p0, Lcom/android/server/thread/ThreadNetworkCountryCode;->mThreadNetworkControllerService:Lcom/android/server/thread/ThreadNetworkControllerService;

    .line 623
    invoke-virtual {v2}, Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;->getCountryCode()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 624
    invoke-direct {p0, v2}, Lcom/android/server/thread/ThreadNetworkCountryCode;->newOperationReceiver(Lcom/android/server/thread/ThreadNetworkCountryCode$CountryCodeInfo;)Landroid/net/connectivity/android/net/thread/IOperationReceiver;

    move-result-object v1

    .line 622
    invoke-virtual {p1, v0, v1}, Lcom/android/server/thread/ThreadNetworkControllerService;->setCountryCode(Ljava/lang/String;Landroid/net/connectivity/android/net/thread/IOperationReceiver;)V
    :try_end_5d
    .catchall {:try_start_39 .. :try_end_5d} :catchall_2a

    .line 625
    monitor-exit p0

    return-void

    :goto_5f
    :try_start_5f
    monitor-exit p0
    :try_end_60
    .catchall {:try_start_5f .. :try_end_60} :catchall_2a

    throw p1
.end method
