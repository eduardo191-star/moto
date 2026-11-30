.class public Lcom/android/server/wifi/AfcManager;
.super Ljava/lang/Object;
.source "AfcManager.java"


# instance fields
.field private final mAfcClient:Lcom/android/server/wifi/AfcClient;

.field private final mAfcLocationUtil:Lcom/android/server/wifi/AfcLocationUtil;

.field private mAfcServerUrl:Ljava/lang/String;

.field private final mCallback:Lcom/android/server/wifi/AfcClient$Callback;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mContext:Landroid/net/wifi/WifiContext;

.field private mIsAfcSupportedForCurrentCountry:Z

.field private mLastAfcLocationInSuccessfulQuery:Lcom/android/server/wifi/AfcLocation;

.field private mLastAfcServerQueryTime:J

.field private mLastKnownCountryCode:Ljava/lang/String;

.field private mLastKnownLocation:Landroid/location/Location;

.field private mLatestAfcServerResponse:Lcom/android/server/wifi/AfcServerResponse;

.field private final mLocationListener:Landroid/location/LocationListener;

.field private mLocationManager:Landroid/location/LocationManager;

.field private mProviderForLocationRequest:Ljava/lang/String;

.field private mServerRequestPropertiesSetFromShellCommand:Ljava/util/Map;

.field private mServerUrlSetFromShellCommand:Ljava/lang/String;

.field private mVerboseLoggingEnabled:Z

.field private final mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

.field private final mWifiHandlerThread:Landroid/os/HandlerThread;

.field private final mWifiNative:Lcom/android/server/wifi/WifiNative;


# direct methods
.method public static synthetic $r8$lambda$ReodKV20A9B1hW0ADifwJFsGumY(Lcom/android/server/wifi/AfcManager;Landroid/location/Location;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/AfcManager;->lambda$onCountryCodeChange$0(Landroid/location/Location;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmLatestAfcServerResponse(Lcom/android/server/wifi/AfcManager;)Lcom/android/server/wifi/AfcServerResponse;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/AfcManager;->mLatestAfcServerResponse:Lcom/android/server/wifi/AfcServerResponse;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/AfcManager;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/AfcManager;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmLastAfcLocationInSuccessfulQuery(Lcom/android/server/wifi/AfcManager;Lcom/android/server/wifi/AfcLocation;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/AfcManager;->mLastAfcLocationInSuccessfulQuery:Lcom/android/server/wifi/AfcLocation;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmLatestAfcServerResponse(Lcom/android/server/wifi/AfcManager;Lcom/android/server/wifi/AfcServerResponse;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/AfcManager;->mLatestAfcServerResponse:Lcom/android/server/wifi/AfcServerResponse;

    return-void
.end method

.method static bridge synthetic -$$Nest$msetAfcChannelAllowance(Lcom/android/server/wifi/AfcManager;Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/AfcManager;->setAfcChannelAllowance(Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;)Z

    move-result p0

    return p0
.end method

.method public constructor <init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiInjector;)V
    .registers 4

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    const-string v0, ""

    iput-object v0, p0, Lcom/android/server/wifi/AfcManager;->mProviderForLocationRequest:Ljava/lang/String;

    const/4 v0, 0x0

    .line 62
    iput-boolean v0, p0, Lcom/android/server/wifi/AfcManager;->mIsAfcSupportedForCurrentCountry:Z

    .line 63
    iput-boolean v0, p0, Lcom/android/server/wifi/AfcManager;->mVerboseLoggingEnabled:Z

    .line 71
    iput-object p1, p0, Lcom/android/server/wifi/AfcManager;->mContext:Landroid/net/wifi/WifiContext;

    .line 72
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getClock()Lcom/android/server/wifi/Clock;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/AfcManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 74
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getWifiHandlerThread()Landroid/os/HandlerThread;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/AfcManager;->mWifiHandlerThread:Landroid/os/HandlerThread;

    .line 75
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getWifiGlobals()Lcom/android/server/wifi/WifiGlobals;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/AfcManager;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 76
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getWifiNative()Lcom/android/server/wifi/WifiNative;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/AfcManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 77
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getAfcLocationUtil()Lcom/android/server/wifi/AfcLocationUtil;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/AfcManager;->mAfcLocationUtil:Lcom/android/server/wifi/AfcLocationUtil;

    .line 78
    invoke-virtual {p2}, Lcom/android/server/wifi/WifiInjector;->getAfcClient()Lcom/android/server/wifi/AfcClient;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/AfcManager;->mAfcClient:Lcom/android/server/wifi/AfcClient;

    .line 80
    new-instance p1, Lcom/android/server/wifi/AfcManager$1;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/AfcManager$1;-><init>(Lcom/android/server/wifi/AfcManager;)V

    iput-object p1, p0, Lcom/android/server/wifi/AfcManager;->mLocationListener:Landroid/location/LocationListener;

    .line 87
    new-instance p1, Lcom/android/server/wifi/AfcManager$2;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/AfcManager$2;-><init>(Lcom/android/server/wifi/AfcManager;)V

    iput-object p1, p0, Lcom/android/server/wifi/AfcManager;->mCallback:Lcom/android/server/wifi/AfcClient$Callback;

    return-void
.end method

.method private getProviderForLocationRequest()Ljava/lang/String;
    .registers 8

    .line 328
    iget-object v0, p0, Lcom/android/server/wifi/AfcManager;->mProviderForLocationRequest:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_46

    iget-object v0, p0, Lcom/android/server/wifi/AfcManager;->mLocationManager:Landroid/location/LocationManager;

    if-nez v0, :cond_d

    goto :goto_46

    .line 335
    :cond_d
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    const-string v1, "gps"

    const/4 v2, 0x2

    const-string v3, "network"

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v0, :cond_26

    const/4 v0, 0x3

    .line 336
    new-array v0, v0, [Ljava/lang/String;

    const-string v6, "fused"

    aput-object v6, v0, v4

    aput-object v3, v0, v5

    aput-object v1, v0, v2

    goto :goto_2c

    .line 339
    :cond_26
    new-array v0, v2, [Ljava/lang/String;

    aput-object v3, v0, v4

    aput-object v1, v0, v5

    .line 343
    :goto_2c
    iget-object v1, p0, Lcom/android/server/wifi/AfcManager;->mLocationManager:Landroid/location/LocationManager;

    invoke-virtual {v1, v5}, Landroid/location/LocationManager;->getProviders(Z)Ljava/util/List;

    move-result-object v1

    .line 346
    array-length v2, v0

    :goto_33
    if-ge v4, v2, :cond_43

    aget-object v3, v0, v4

    .line 347
    invoke-interface {v1, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_40

    .line 348
    iput-object v3, p0, Lcom/android/server/wifi/AfcManager;->mProviderForLocationRequest:Ljava/lang/String;

    goto :goto_43

    :cond_40
    add-int/lit8 v4, v4, 0x1

    goto :goto_33

    .line 352
    :cond_43
    :goto_43
    iget-object p0, p0, Lcom/android/server/wifi/AfcManager;->mProviderForLocationRequest:Ljava/lang/String;

    return-object p0

    .line 329
    :cond_46
    :goto_46
    iget-object p0, p0, Lcom/android/server/wifi/AfcManager;->mProviderForLocationRequest:Ljava/lang/String;

    return-object p0
.end method

.method private isAcceptableProviderForLocationUpdates(Ljava/lang/String;)Z
    .registers 2

    .line 154
    const-string p0, "passive"

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private synthetic lambda$onCountryCodeChange$0(Landroid/location/Location;)V
    .registers 3

    .line 312
    iput-object p1, p0, Lcom/android/server/wifi/AfcManager;->mLastKnownLocation:Landroid/location/Location;

    if-nez p1, :cond_c

    .line 315
    const-string p0, "WifiAfcManager"

    const-string p1, "Current location is null."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_c
    const/4 v0, 0x0

    .line 319
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/AfcManager;->queryServerAndInformDriver(Landroid/location/Location;Z)V

    return-void
.end method

.method private listenForLocationChanges()V
    .registers 10

    .line 121
    iget-object v0, p0, Lcom/android/server/wifi/AfcManager;->mLocationManager:Landroid/location/LocationManager;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->getProviders(Z)Ljava/util/List;

    move-result-object v0

    .line 124
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Ljava/lang/String;

    .line 125
    invoke-direct {p0, v3}, Lcom/android/server/wifi/AfcManager;->isAcceptableProviderForLocationUpdates(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 127
    :try_start_1e
    iget-object v2, p0, Lcom/android/server/wifi/AfcManager;->mLocationManager:Landroid/location/LocationManager;

    iget-object v7, p0, Lcom/android/server/wifi/AfcManager;->mLocationListener:Landroid/location/LocationListener;

    iget-object p0, p0, Lcom/android/server/wifi/AfcManager;->mWifiHandlerThread:Landroid/os/HandlerThread;

    .line 132
    invoke-virtual {p0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v8

    const-wide/32 v4, 0xea60

    const/high16 v6, 0x43480000    # 200.0f

    .line 127
    invoke-virtual/range {v2 .. v8}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;Landroid/os/Looper;)V
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_30} :catch_31

    return-void

    :catch_31
    move-exception v0

    move-object p0, v0

    .line 135
    const-string v0, "WifiAfcManager"

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3c
    return-void
.end method

.method private queryServerAndInformDriver(Landroid/location/Location;Z)V
    .registers 5

    .line 240
    iget-object v0, p0, Lcom/android/server/wifi/AfcManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/wifi/AfcManager;->mLastAfcServerQueryTime:J

    if-eqz p2, :cond_23

    .line 243
    iget-object p2, p0, Lcom/android/server/wifi/AfcManager;->mServerUrlSetFromShellCommand:Ljava/lang/String;

    if-nez p2, :cond_16

    .line 244
    const-string p0, "WifiAfcManager"

    const-string p1, "The AFC server URL has not been set. Please use the configure-afc-server shell command to set the server URL before attempting to query the server from a shell command."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 250
    :cond_16
    iget-object v0, p0, Lcom/android/server/wifi/AfcManager;->mAfcClient:Lcom/android/server/wifi/AfcClient;

    invoke-virtual {v0, p2}, Lcom/android/server/wifi/AfcClient;->setServerURL(Ljava/lang/String;)V

    .line 251
    iget-object p2, p0, Lcom/android/server/wifi/AfcManager;->mAfcClient:Lcom/android/server/wifi/AfcClient;

    iget-object v0, p0, Lcom/android/server/wifi/AfcManager;->mServerRequestPropertiesSetFromShellCommand:Ljava/util/Map;

    invoke-virtual {p2, v0}, Lcom/android/server/wifi/AfcClient;->setRequestPropertyPairs(Ljava/util/Map;)V

    goto :goto_2a

    .line 253
    :cond_23
    iget-object p2, p0, Lcom/android/server/wifi/AfcManager;->mAfcClient:Lcom/android/server/wifi/AfcClient;

    iget-object v0, p0, Lcom/android/server/wifi/AfcManager;->mAfcServerUrl:Ljava/lang/String;

    invoke-virtual {p2, v0}, Lcom/android/server/wifi/AfcClient;->setServerURL(Ljava/lang/String;)V

    .line 257
    :goto_2a
    iget-object p2, p0, Lcom/android/server/wifi/AfcManager;->mAfcLocationUtil:Lcom/android/server/wifi/AfcLocationUtil;

    invoke-virtual {p2, p1}, Lcom/android/server/wifi/AfcLocationUtil;->createAfcLocation(Landroid/location/Location;)Lcom/android/server/wifi/AfcLocation;

    move-result-object p1

    .line 259
    iget-object p2, p0, Lcom/android/server/wifi/AfcManager;->mAfcClient:Lcom/android/server/wifi/AfcClient;

    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/server/wifi/AfcManager;->mWifiHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iget-object p0, p0, Lcom/android/server/wifi/AfcManager;->mCallback:Lcom/android/server/wifi/AfcClient$Callback;

    invoke-virtual {p2, p1, v0, p0}, Lcom/android/server/wifi/AfcClient;->queryAfcServer(Lcom/android/server/wifi/AfcLocation;Landroid/os/Handler;Lcom/android/server/wifi/AfcClient$Callback;)V

    return-void
.end method

.method private setAfcChannelAllowance(Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;)Z
    .registers 2

    .line 229
    iget-object p0, p0, Lcom/android/server/wifi/AfcManager;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNative;->setAfcChannelAllowance(Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;)Z

    move-result p0

    return p0
.end method

.method private stopListeningForLocationChanges()V
    .registers 2

    .line 146
    iget-object v0, p0, Lcom/android/server/wifi/AfcManager;->mLocationManager:Landroid/location/LocationManager;

    iget-object p0, p0, Lcom/android/server/wifi/AfcManager;->mLocationListener:Landroid/location/LocationListener;

    invoke-virtual {v0, p0}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V

    return-void
.end method


# virtual methods
.method public enableVerboseLogging(Z)V
    .registers 2

    .line 396
    iput-boolean p1, p0, Lcom/android/server/wifi/AfcManager;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method getAfcServerUrl()Ljava/lang/String;
    .registers 1

    .line 430
    iget-object p0, p0, Lcom/android/server/wifi/AfcManager;->mAfcServerUrl:Ljava/lang/String;

    return-object p0
.end method

.method getLastAfcLocationInSuccessfulQuery()Lcom/android/server/wifi/AfcLocation;
    .registers 1

    .line 419
    iget-object p0, p0, Lcom/android/server/wifi/AfcManager;->mLastAfcLocationInSuccessfulQuery:Lcom/android/server/wifi/AfcLocation;

    return-object p0
.end method

.method getLastAfcServerQueryTime()J
    .registers 3

    .line 414
    iget-wide v0, p0, Lcom/android/server/wifi/AfcManager;->mLastAfcServerQueryTime:J

    return-wide v0
.end method

.method getLastKnownLocation()Landroid/location/Location;
    .registers 1

    .line 409
    iget-object p0, p0, Lcom/android/server/wifi/AfcManager;->mLastKnownLocation:Landroid/location/Location;

    return-object p0
.end method

.method getLocationManager()Landroid/location/LocationManager;
    .registers 3

    .line 401
    iget-object v0, p0, Lcom/android/server/wifi/AfcManager;->mLocationManager:Landroid/location/LocationManager;

    if-nez v0, :cond_10

    .line 402
    iget-object v0, p0, Lcom/android/server/wifi/AfcManager;->mContext:Landroid/net/wifi/WifiContext;

    const-class v1, Landroid/location/LocationManager;

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/LocationManager;

    iput-object v0, p0, Lcom/android/server/wifi/AfcManager;->mLocationManager:Landroid/location/LocationManager;

    .line 404
    :cond_10
    iget-object p0, p0, Lcom/android/server/wifi/AfcManager;->mLocationManager:Landroid/location/LocationManager;

    return-object p0
.end method

.method public onCountryCodeChange(Ljava/lang/String;)V
    .registers 7

    .line 270
    iget-object v0, p0, Lcom/android/server/wifi/AfcManager;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->isAfcSupportedOnDevice()Z

    move-result v0

    if-eqz v0, :cond_95

    iget-object v0, p0, Lcom/android/server/wifi/AfcManager;->mLastKnownCountryCode:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    goto/16 :goto_95

    .line 273
    :cond_12
    iput-object p1, p0, Lcom/android/server/wifi/AfcManager;->mLastKnownCountryCode:Ljava/lang/String;

    .line 274
    iget-object v0, p0, Lcom/android/server/wifi/AfcManager;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiGlobals;->getAfcServerUrlsForCountry(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    if-eqz p1, :cond_2e

    .line 276
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_25

    goto :goto_2e

    .line 279
    :cond_25
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iput-object v2, p0, Lcom/android/server/wifi/AfcManager;->mAfcServerUrl:Ljava/lang/String;

    goto :goto_30

    .line 277
    :cond_2e
    :goto_2e
    iput-object v0, p0, Lcom/android/server/wifi/AfcManager;->mAfcServerUrl:Ljava/lang/String;

    .line 283
    :goto_30
    iget-boolean v2, p0, Lcom/android/server/wifi/AfcManager;->mIsAfcSupportedForCurrentCountry:Z

    const/4 v3, 0x1

    if-eqz p1, :cond_36

    move v1, v3

    :cond_36
    if-ne v2, v1, :cond_39

    goto :goto_95

    :cond_39
    xor-int/lit8 p1, v2, 0x1

    .line 285
    iput-boolean p1, p0, Lcom/android/server/wifi/AfcManager;->mIsAfcSupportedForCurrentCountry:Z

    .line 286
    invoke-virtual {p0}, Lcom/android/server/wifi/AfcManager;->getLocationManager()Landroid/location/LocationManager;

    .line 288
    iget-object p1, p0, Lcom/android/server/wifi/AfcManager;->mLocationManager:Landroid/location/LocationManager;

    if-nez p1, :cond_4c

    .line 289
    const-string p0, "WifiAfcManager"

    const-string p1, "Location Manager should not be null."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 293
    :cond_4c
    iget-boolean p1, p0, Lcom/android/server/wifi/AfcManager;->mIsAfcSupportedForCurrentCountry:Z

    if-nez p1, :cond_6a

    .line 294
    invoke-direct {p0}, Lcom/android/server/wifi/AfcManager;->stopListeningForLocationChanges()V

    .line 297
    new-instance p1, Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;

    invoke-direct {p1}, Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;-><init>()V

    .line 298
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p1, Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;->availableAfcFrequencyInfos:Ljava/util/List;

    .line 299
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p1, Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;->availableAfcChannelInfos:Ljava/util/List;

    .line 300
    invoke-direct {p0, p1}, Lcom/android/server/wifi/AfcManager;->setAfcChannelAllowance(Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;)Z

    return-void

    .line 304
    :cond_6a
    invoke-direct {p0}, Lcom/android/server/wifi/AfcManager;->listenForLocationChanges()V

    .line 305
    invoke-direct {p0}, Lcom/android/server/wifi/AfcManager;->getProviderForLocationRequest()Ljava/lang/String;

    .line 306
    iget-object p1, p0, Lcom/android/server/wifi/AfcManager;->mProviderForLocationRequest:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_79

    goto :goto_95

    .line 308
    :cond_79
    iget-object p1, p0, Lcom/android/server/wifi/AfcManager;->mLocationManager:Landroid/location/LocationManager;

    iget-object v1, p0, Lcom/android/server/wifi/AfcManager;->mProviderForLocationRequest:Ljava/lang/String;

    new-instance v2, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;

    new-instance v3, Landroid/os/Handler;

    iget-object v4, p0, Lcom/android/server/wifi/AfcManager;->mWifiHandlerThread:Landroid/os/HandlerThread;

    .line 310
    invoke-virtual {v4}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v2, v3}, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    new-instance v3, Lcom/android/server/wifi/AfcManager$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lcom/android/server/wifi/AfcManager$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/AfcManager;)V

    .line 308
    invoke-virtual {p1, v1, v0, v2, v3}, Landroid/location/LocationManager;->getCurrentLocation(Ljava/lang/String;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    :cond_95
    :goto_95
    return-void
.end method

.method public onLocationChange(Landroid/location/Location;Z)V
    .registers 8

    .line 168
    iput-object p1, p0, Lcom/android/server/wifi/AfcManager;->mLastKnownLocation:Landroid/location/Location;

    .line 170
    iget-boolean v0, p0, Lcom/android/server/wifi/AfcManager;->mIsAfcSupportedForCurrentCountry:Z

    if-nez v0, :cond_9

    if-nez p2, :cond_9

    goto :goto_7a

    .line 174
    :cond_9
    const-string v0, "WifiAfcManager"

    if-nez p1, :cond_17

    .line 175
    iget-boolean p0, p0, Lcom/android/server/wifi/AfcManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_7a

    .line 176
    const-string p0, "Location is null"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 182
    :cond_17
    iget-object v1, p0, Lcom/android/server/wifi/AfcManager;->mLastAfcLocationInSuccessfulQuery:Lcom/android/server/wifi/AfcLocation;

    if-nez v1, :cond_28

    .line 183
    iget-boolean v1, p0, Lcom/android/server/wifi/AfcManager;->mVerboseLoggingEnabled:Z

    if-eqz v1, :cond_24

    .line 184
    const-string v1, "There is no prior successful query so a new query of the server is executed."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 187
    :cond_24
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/AfcManager;->queryServerAndInformDriver(Landroid/location/Location;Z)V

    return-void

    .line 193
    :cond_28
    iget-object v1, p0, Lcom/android/server/wifi/AfcManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v1

    iget-object v3, p0, Lcom/android/server/wifi/AfcManager;->mLatestAfcServerResponse:Lcom/android/server/wifi/AfcServerResponse;

    invoke-virtual {v3}, Lcom/android/server/wifi/AfcServerResponse;->getAfcChannelAllowance()Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;

    move-result-object v3

    iget-wide v3, v3, Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;->availabilityExpireTimeMs:J

    cmp-long v1, v1, v3

    if-ltz v1, :cond_47

    .line 195
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/AfcManager;->queryServerAndInformDriver(Landroid/location/Location;Z)V

    .line 196
    iget-boolean p0, p0, Lcom/android/server/wifi/AfcManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_7a

    .line 197
    const-string p0, "The availability expiration time of the last query has expired so a new query of the AFC server is executed."

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 203
    :cond_47
    iget-object v1, p0, Lcom/android/server/wifi/AfcManager;->mAfcLocationUtil:Lcom/android/server/wifi/AfcLocationUtil;

    iget-object v2, p0, Lcom/android/server/wifi/AfcManager;->mLastAfcLocationInSuccessfulQuery:Lcom/android/server/wifi/AfcLocation;

    invoke-virtual {v1, v2, p1}, Lcom/android/server/wifi/AfcLocationUtil;->checkLocation(Lcom/android/server/wifi/AfcLocation;Landroid/location/Location;)Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;

    move-result-object v1

    .line 208
    sget-object v2, Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;->OUTSIDE_AFC_LOCATION:Lcom/android/server/wifi/AfcLocationUtil$InBoundsCheckResult;

    if-ne v1, v2, :cond_60

    .line 209
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/AfcManager;->queryServerAndInformDriver(Landroid/location/Location;Z)V

    .line 211
    iget-boolean p0, p0, Lcom/android/server/wifi/AfcManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_7a

    .line 212
    const-string p0, "The location is outside the bounds of the Afc location object so a query of the AFC server is executed with a new AfcLocation object."

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 218
    :cond_60
    iget-boolean p0, p0, Lcom/android/server/wifi/AfcManager;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_7a

    .line 219
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "The current location is "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " so a query will not be executed."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7a
    :goto_7a
    return-void
.end method

.method public setIsAfcSupportedInCurrentCountry(Z)V
    .registers 2

    .line 424
    iput-boolean p1, p0, Lcom/android/server/wifi/AfcManager;->mIsAfcSupportedForCurrentCountry:Z

    return-void
.end method

.method public setServerUrlAndRequestPropertyPairs(Ljava/lang/String;Ljava/util/Map;)V
    .registers 3

    .line 365
    iput-object p1, p0, Lcom/android/server/wifi/AfcManager;->mServerUrlSetFromShellCommand:Ljava/lang/String;

    .line 366
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/AfcManager;->mServerRequestPropertiesSetFromShellCommand:Ljava/util/Map;

    .line 367
    invoke-interface {p1, p2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    return-void
.end method
