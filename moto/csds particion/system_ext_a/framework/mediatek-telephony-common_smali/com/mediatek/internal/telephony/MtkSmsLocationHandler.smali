.class public Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;
.super Landroid/os/Handler;
.source "MtkSmsLocationHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationListenerImp;,
        Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;
    }
.end annotation


# static fields
.field private static final blacklist BASE:I = 0xbb8

.field private static final blacklist BROADCAST_FLAG_ENABLE:I = 0x1

.field private static final blacklist COUNTRY_CODE_HK:Ljava/lang/String; = "HK"

.field private static final blacklist DEFAULT_CONFIDENCE_LEVEL:I = 0x44

.field private static final blacklist ENGLOAD:Z

.field private static final blacklist EVENT_GET_LAST_KNOWN_LOCATION:I = 0xbb9

.field private static final blacklist EVENT_HANDLE_LAST_KNOWN_LOCATION_RESPONSE:I = 0xbbb

.field private static final blacklist EVENT_HANDLE_LOCATION_RESPONSE:I = 0xbba

.field private static final blacklist EVENT_SET_LOCATION_INFO:I = 0xbbc

.field private static blacklist LOCATION_UPDATE_TIME:I = 0x0

.field public static final blacklist MTK_KEY_SMS_SUPPORTS_T911_LOCATION:Ljava/lang/String; = "mtk_carrier_sms_supports_t911_location_bool"

.field public static final blacklist MTK_KEY_SMS_TEST_EMERGENCY_NUMBER:Ljava/lang/String; = "mtk_carrier_sms_test_emergency_number_string"

.field public static final blacklist MTK_KEY_WFC_GET_CONFIDENCE_LEVEL:Ljava/lang/String; = "mtk_carrier_wfc_get_confidence_level"

.field private static final blacklist NA_CONFIDENCE_LEVEL:I = 0x5a

.field private static blacklist REQUEST_GEOLOCATION_TIMEOUT:I = 0x0

.field private static final blacklist STANDARD_NORMAL_DISTRIBUTION_TABLE:[F

.field private static final blacklist TAG:Ljava/lang/String; = "MtkSmsLocationHandler"

.field private static blacklist sInstance:Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;


# instance fields
.field private blacklist mConfigManager:Landroid/telephony/CarrierConfigManager;

.field private blacklist mContext:Landroid/content/Context;

.field private final blacklist mExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

.field private blacklist mGeoCoder:Landroid/location/Geocoder;

.field private blacklist mLocationInfoQueue:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mLocationListener:Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationListenerImp;

.field private blacklist mLocationManager:Landroid/location/LocationManager;

.field private blacklist mLocationRequestRegistered:Z

.field private blacklist mLocationTasks:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mLocationTimeout:Z

.field private blacklist mLocationTimeoutLock:Ljava/lang/Object;

.field private blacklist mNumber:Ljava/util/concurrent/atomic/AtomicInteger;

.field private blacklist mPlmnCountryCode:Ljava/lang/String;

.field private blacklist mSimCount:I

.field private blacklist mSmsRil:[Lcom/mediatek/internal/telephony/SmsRIL;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmLocationInfoQueue(Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;)Ljava/util/ArrayList;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationInfoQueue:Ljava/util/ArrayList;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmLocationTimeoutLock(Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;)Ljava/lang/Object;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationTimeoutLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNumber(Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;)Ljava/util/concurrent/atomic/AtomicInteger;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mNumber:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmLocationTimeout(Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationTimeout:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mcancelLocationRequest(Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->cancelLocationRequest()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mgetGeoLocationFromLatLong(Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;)Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->getGeoLocationFromLatLong(Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;)Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$mmaskString(Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->maskString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 85
    const-string v0, "eng"

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->ENGLOAD:Z

    .line 87
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->sInstance:Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;

    .line 98
    const/16 v0, 0x20

    new-array v0, v0, [F

    fill-array-data v0, :array_20

    sput-object v0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->STANDARD_NORMAL_DISTRIBUTION_TABLE:[F

    .line 115
    const v0, 0xd6d8

    sput v0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->REQUEST_GEOLOCATION_TIMEOUT:I

    .line 116
    const/16 v0, 0x3e8

    sput v0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->LOCATION_UPDATE_TIME:I

    return-void

    :array_20
    .array-data 4
        0x3f000000    # 0.5f
        0x3f0a3055    # 0.5398f
        0x3f144d01    # 0.5793f
        0x3f1e2eb2    # 0.6179f
        0x3f27c84b    # 0.6554f
        0x3f310625    # 0.6915f
        0x3f39c77a    # 0.7257f
        0x3f420c4a    # 0.758f
        0x3f49c0ec    # 0.7881f
        0x3f50ded3    # 0.8159f
        0x3f575f70    # 0.8413f
        0x3f5d42c4    # 0.8643f
        0x3f6288ce    # 0.8849f
        0x3f67381d    # 0.9032f
        0x3f6b50b1    # 0.9192f
        0x3f6ee632    # 0.9332f
        0x3f71f8a1    # 0.9452f
        0x3f749518    # 0.9554f
        0x3f76cf42    # 0.9641f
        0x3f78a71e    # 0.9713f
        0x3f7a29c7    # 0.9772f
        0x3f7b6ae8    # 0.9821f
        0x3f7c710d    # 0.9861f
        0x3f7d42c4    # 0.9893f
        0x3f7de69b    # 0.9918f
        0x3f7e69ad    # 0.9938f
        0x3f7ecbfb    # 0.9953f
        0x3f7f1aa0    # 0.9965f
        0x3f7f559b    # 0.9974f
        0x3f7f837b    # 0.9981f
        0x3f7faace    # 0.9987f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor blacklist <init>(Landroid/content/Context;)V
    .registers 11
    .param p1, "context"    # Landroid/content/Context;

    .line 194
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 127
    new-instance v0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationListenerImp;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationListenerImp;-><init>(Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationListenerImp-IA;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationListener:Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationListenerImp;

    .line 128
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationRequestRegistered:Z

    .line 129
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationInfoQueue:Ljava/util/ArrayList;

    .line 131
    const-string v1, ""

    iput-object v1, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mPlmnCountryCode:Ljava/lang/String;

    .line 137
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationTimeout:Z

    .line 138
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationTimeoutLock:Ljava/lang/Object;

    .line 140
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationTasks:Ljava/util/ArrayList;

    .line 143
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mNumber:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 144
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/LinkedBlockingQueue;

    const/16 v1, 0xa

    invoke-direct {v7, v1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    new-instance v8, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$1;

    invoke-direct {v8, p0}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$1;-><init>(Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;)V

    const/4 v2, 0x1

    const/4 v3, 0x2

    const-wide/16 v4, 0xf

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 195
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mContext:Landroid/content/Context;

    .line 196
    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Landroid/os/Looper;)V
    .registers 12
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "looper"    # Landroid/os/Looper;

    .line 173
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 127
    new-instance v0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationListenerImp;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationListenerImp;-><init>(Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationListenerImp-IA;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationListener:Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationListenerImp;

    .line 128
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationRequestRegistered:Z

    .line 129
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationInfoQueue:Ljava/util/ArrayList;

    .line 131
    const-string v1, ""

    iput-object v1, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mPlmnCountryCode:Ljava/lang/String;

    .line 137
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationTimeout:Z

    .line 138
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationTimeoutLock:Ljava/lang/Object;

    .line 140
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationTasks:Ljava/util/ArrayList;

    .line 143
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mNumber:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 144
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/LinkedBlockingQueue;

    const/16 v1, 0xa

    invoke-direct {v7, v1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    new-instance v8, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$1;

    invoke-direct {v8, p0}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$1;-><init>(Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;)V

    const/4 v2, 0x1

    const/4 v3, 0x2

    const-wide/16 v4, 0xf

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 174
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mContext:Landroid/content/Context;

    .line 176
    new-instance v0, Landroid/location/Geocoder;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mContext:Landroid/content/Context;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Landroid/location/Geocoder;-><init>(Landroid/content/Context;Ljava/util/Locale;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mGeoCoder:Landroid/location/Geocoder;

    .line 177
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mContext:Landroid/content/Context;

    const-string v1, "location"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/LocationManager;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationManager:Landroid/location/LocationManager;

    .line 179
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSimCount()I

    move-result v0

    iput v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mSimCount:I

    .line 180
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MtkSmsLocationHandler mSimCount = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mSimCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkSmsLocationHandler"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 182
    iget v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mSimCount:I

    new-array v0, v0, [Lcom/mediatek/internal/telephony/SmsRIL;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mSmsRil:[Lcom/mediatek/internal/telephony/SmsRIL;

    .line 183
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_8e
    iget v1, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mSimCount:I

    if-ge v0, v1, :cond_9e

    .line 184
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mSmsRil:[Lcom/mediatek/internal/telephony/SmsRIL;

    new-instance v2, Lcom/mediatek/internal/telephony/SmsRIL;

    invoke-direct {v2, p1, v0}, Lcom/mediatek/internal/telephony/SmsRIL;-><init>(Landroid/content/Context;I)V

    aput-object v2, v1, v0

    .line 183
    add-int/lit8 v0, v0, 0x1

    goto :goto_8e

    .line 187
    .end local v0    # "i":I
    :cond_9e
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mContext:Landroid/content/Context;

    .line 188
    const-string v1, "carrier_config"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/CarrierConfigManager;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mConfigManager:Landroid/telephony/CarrierConfigManager;

    .line 189
    return-void
.end method

.method private blacklist adjustAccuracyForConfidence(FFF)F
    .registers 6
    .param p1, "srcAccuracy"    # F
    .param p2, "srcConf"    # F
    .param p3, "destConf"    # F

    .line 703
    invoke-direct {p0, p3}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->getSigmaFromConf(F)F

    move-result v0

    invoke-direct {p0, p2}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->getSigmaFromConf(F)F

    move-result v1

    div-float/2addr v0, v1

    mul-float/2addr v0, p1

    return v0
.end method

.method private blacklist cancelLocationRequest()V
    .registers 5

    .line 654
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationManager:Landroid/location/LocationManager;

    const-string v1, "MtkSmsLocationHandler"

    const/4 v2, 0x0

    if-nez v0, :cond_f

    .line 655
    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationRequestRegistered:Z

    .line 656
    const-string v0, "cancelLocationRequest: empty locationManager, return"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 657
    return-void

    .line 659
    :cond_f
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationManager:Landroid/location/LocationManager;

    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationListener:Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationListenerImp;

    invoke-virtual {v0, v3}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V

    .line 660
    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationRequestRegistered:Z

    .line 661
    const-string v0, "cancelLocationRequest"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 662
    return-void
.end method

.method private blacklist getGeoLocationFromLatLong(Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;)Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;
    .registers 14
    .param p1, "location"    # Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;

    .line 424
    const-string v0, "MtkSmsLocationHandler"

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mGeoCoder:Landroid/location/Geocoder;

    if-nez v1, :cond_c

    .line 425
    const-string v0, "getGeoLocationFromLatLong: empty geoCoder, return an empty location"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->log(Ljava/lang/String;)V

    .line 426
    return-object p1

    .line 429
    :cond_c
    invoke-static {}, Landroid/location/Geocoder;->isPresent()Z

    move-result v1

    if-nez v1, :cond_18

    .line 430
    const-string v0, "getGeoLocationFromLatLong: this system has no GeoCoder implementation!!"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->log(Ljava/lang/String;)V

    .line 431
    return-object p1

    .line 434
    :cond_18
    iget-wide v7, p1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mLatitude:D

    .line 435
    .local v7, "lat":D
    iget-wide v9, p1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mLongitude:D

    .line 437
    .local v9, "lng":D
    const/4 v11, 0x0

    .line 439
    .local v11, "lstAddress":Ljava/util/List;, "Ljava/util/List<Landroid/location/Address;>;"
    :try_start_1d
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mGeoCoder:Landroid/location/Geocoder;

    const/4 v6, 0x1

    move-wide v2, v7

    move-wide v4, v9

    invoke-virtual/range {v1 .. v6}, Landroid/location/Geocoder;->getFromLocation(DDI)Ljava/util/List;

    move-result-object v1
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_26} :catch_2f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1d .. :try_end_26} :catch_28

    move-object v11, v1

    .line 444
    :goto_27
    goto :goto_47

    .line 442
    :catch_28
    move-exception v1

    .line 443
    .local v1, "e2":Ljava/lang/IllegalArgumentException;
    const-string v2, "mGeoCoder.getFromLocation throw IllegalArgumentException"

    invoke-static {v0, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_47

    .line 440
    .end local v1    # "e2":Ljava/lang/IllegalArgumentException;
    :catch_2f
    move-exception v1

    .line 441
    .local v1, "e":Ljava/io/IOException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mGeoCoder.getFromLocation throw IOException:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .end local v1    # "e":Ljava/io/IOException;
    goto :goto_27

    .line 446
    :goto_47
    if-eqz v11, :cond_c0

    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_50

    goto :goto_c0

    .line 452
    :cond_50
    const/4 v0, 0x0

    invoke-interface {v11, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/location/Address;

    invoke-virtual {v1}, Landroid/location/Address;->getLocality()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mCity:Ljava/lang/String;

    .line 453
    iget-object v1, p1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mCity:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_71

    .line 454
    invoke-interface {v11, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/location/Address;

    invoke-virtual {v1}, Landroid/location/Address;->getSubAdminArea()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mCity:Ljava/lang/String;

    .line 456
    :cond_71
    invoke-interface {v11, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/location/Address;

    invoke-virtual {v1}, Landroid/location/Address;->getAdminArea()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mState:Ljava/lang/String;

    .line 457
    iget-object v1, p1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mState:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_91

    .line 458
    invoke-interface {v11, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/location/Address;

    invoke-virtual {v1}, Landroid/location/Address;->getCountryName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mState:Ljava/lang/String;

    .line 460
    :cond_91
    invoke-interface {v11, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/location/Address;

    invoke-virtual {v1}, Landroid/location/Address;->getPostalCode()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mZip:Ljava/lang/String;

    .line 461
    invoke-interface {v11, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/Address;

    invoke-virtual {v0}, Landroid/location/Address;->getCountryCode()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mCountryCode:Ljava/lang/String;

    .line 463
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getGeoLocationFromLatLong: location="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->log(Ljava/lang/String;)V

    .line 465
    return-object p1

    .line 447
    :cond_c0
    :goto_c0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getGeoLocationFromLatLong: get empty address, time = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mTime:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 449
    return-object p1
.end method

.method public static blacklist getInstance()Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;
    .registers 2

    .line 159
    const-class v0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;

    monitor-enter v0

    .line 160
    :try_start_3
    sget-object v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->sInstance:Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;

    monitor-exit v0

    return-object v1

    .line 161
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method private blacklist getIntCarrierConfigEx(Ljava/lang/String;II)I
    .registers 12
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "def"    # I
    .param p3, "phoneId"    # I

    .line 860
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mContext:Landroid/content/Context;

    .line 861
    const-string v1, "carrier_config"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/CarrierConfigManager;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mConfigManager:Landroid/telephony/CarrierConfigManager;

    .line 862
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mConfigManager:Landroid/telephony/CarrierConfigManager;

    const-string v1, "MtkSmsLocationHandler"

    if-nez v0, :cond_18

    .line 863
    const-string v0, "getIntCarrierConfigEx: Carrier Config service is NOT ready"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 864
    return p2

    .line 867
    :cond_18
    move v0, p2

    .line 868
    .local v0, "ret":I
    invoke-static {p3}, Landroid/telephony/TelephonyManager;->getSimStateForSlotIndex(I)I

    move-result v2

    .line 869
    .local v2, "simState":I
    const/4 v3, 0x1

    if-eq v2, v3, :cond_51

    .line 870
    invoke-static {p3}, Landroid/telephony/SubscriptionManager;->getSubscriptionId(I)I

    move-result v3

    .line 871
    .local v3, "subId":I
    const/4 v4, 0x0

    .line 872
    .local v4, "configs":Landroid/os/PersistableBundle;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v5

    .line 874
    .local v5, "token":J
    :try_start_29
    invoke-static {v3}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v7

    if-eqz v7, :cond_36

    .line 875
    iget-object v7, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mConfigManager:Landroid/telephony/CarrierConfigManager;

    invoke-virtual {v7, v3}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v7
    :try_end_35
    .catchall {:try_start_29 .. :try_end_35} :catchall_4c

    goto :goto_37

    :cond_36
    const/4 v7, 0x0

    :goto_37
    move-object v4, v7

    .line 877
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 878
    nop

    .line 879
    if-nez v4, :cond_47

    .line 880
    const-string v7, "getIntCarrierConfigEx: SIM not ready, use default carrier config"

    invoke-static {v1, v7}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 881
    invoke-static {}, Landroid/telephony/CarrierConfigManager;->getDefaultConfig()Landroid/os/PersistableBundle;

    move-result-object v4

    .line 883
    :cond_47
    invoke-virtual {v4, p1, p2}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    goto :goto_51

    .line 877
    :catchall_4c
    move-exception v1

    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 878
    throw v1

    .line 886
    .end local v3    # "subId":I
    .end local v4    # "configs":Landroid/os/PersistableBundle;
    .end local v5    # "token":J
    :cond_51
    :goto_51
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getIntCarrierConfigEx phoneId: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " key: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " ret: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " simState: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->log(Ljava/lang/String;)V

    .line 888
    return v0
.end method

.method private blacklist getLastKnownLocation()Z
    .registers 13

    .line 469
    const-string v0, "getLastKnownLocation"

    const-string v1, "MtkSmsLocationHandler"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 471
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationManager:Landroid/location/LocationManager;

    const/4 v2, 0x0

    if-nez v0, :cond_12

    .line 472
    const-string v0, "getLastKnownLocation: empty locationManager, return"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 473
    return v2

    .line 476
    :cond_12
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->isCtaNotAllow()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 477
    const-string v0, "getLastKnownLocation: CTA not allow"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 478
    return v2

    .line 482
    :cond_1e
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationManager:Landroid/location/LocationManager;

    const-string v3, "fused"

    invoke-virtual {v0, v3}, Landroid/location/LocationManager;->getProvider(Ljava/lang/String;)Landroid/location/LocationProvider;

    move-result-object v0

    if-nez v0, :cond_2e

    .line 483
    const-string v0, "getLastKnownLocation: FUSED_PROVIDER doesn\'t exist or not ready"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 484
    return v2

    .line 489
    :cond_2e
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationManager:Landroid/location/LocationManager;

    new-instance v4, Landroid/location/LastLocationRequest$Builder;

    invoke-direct {v4}, Landroid/location/LastLocationRequest$Builder;-><init>()V

    .line 491
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/location/LastLocationRequest$Builder;->setLocationSettingsIgnored(Z)Landroid/location/LastLocationRequest$Builder;

    move-result-object v4

    invoke-virtual {v4}, Landroid/location/LastLocationRequest$Builder;->build()Landroid/location/LastLocationRequest;

    move-result-object v4

    .line 490
    invoke-virtual {v0, v3, v4}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;Landroid/location/LastLocationRequest;)Landroid/location/Location;

    move-result-object v0

    .line 493
    .local v0, "flpLocation":Landroid/location/Location;
    const/16 v3, 0xbbb

    const-wide/32 v6, 0x1b7740

    if-eqz v0, :cond_74

    .line 494
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "FLP location: "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->log(Ljava/lang/String;)V

    .line 495
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-virtual {v0}, Landroid/location/Location;->getTime()J

    move-result-wide v10

    sub-long/2addr v8, v10

    cmp-long v4, v8, v6

    if-gez v4, :cond_74

    .line 496
    invoke-virtual {p0, v3, v2, v2, v0}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 498
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 499
    return v5

    .line 504
    :cond_74
    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationManager:Landroid/location/LocationManager;

    const-string v8, "gps"

    invoke-virtual {v4, v8}, Landroid/location/LocationManager;->getProvider(Ljava/lang/String;)Landroid/location/LocationProvider;

    move-result-object v4

    if-nez v4, :cond_84

    .line 505
    const-string v3, "getLastKnownLocation: GPS_PROVIDER doesn\'t exist or not ready"

    invoke-static {v1, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 506
    return v2

    .line 510
    :cond_84
    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationManager:Landroid/location/LocationManager;

    new-instance v9, Landroid/location/LastLocationRequest$Builder;

    invoke-direct {v9}, Landroid/location/LastLocationRequest$Builder;-><init>()V

    .line 512
    invoke-virtual {v9, v5}, Landroid/location/LastLocationRequest$Builder;->setLocationSettingsIgnored(Z)Landroid/location/LastLocationRequest$Builder;

    move-result-object v9

    invoke-virtual {v9}, Landroid/location/LastLocationRequest$Builder;->build()Landroid/location/LastLocationRequest;

    move-result-object v9

    .line 511
    invoke-virtual {v4, v8, v9}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;Landroid/location/LastLocationRequest;)Landroid/location/Location;

    move-result-object v4

    .line 514
    .local v4, "gpsLocation":Landroid/location/Location;
    if-eqz v4, :cond_c4

    .line 515
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "GPS location: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v8}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->log(Ljava/lang/String;)V

    .line 516
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-virtual {v4}, Landroid/location/Location;->getTime()J

    move-result-wide v10

    sub-long/2addr v8, v10

    cmp-long v6, v8, v6

    if-gez v6, :cond_c4

    .line 517
    invoke-virtual {p0, v3, v2, v2, v4}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 519
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 520
    return v5

    .line 523
    :cond_c4
    const-string v3, "getLastKnownLocation: no last known location"

    invoke-static {v1, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 524
    return v2
.end method

.method private blacklist getSigmaFromConf(F)F
    .registers 12
    .param p1, "conf"    # F

    .line 665
    const/4 v0, 0x0

    .line 668
    .local v0, "index":I
    const/high16 v1, 0x42c80000    # 100.0f

    cmpl-float v1, p1, v1

    if-ltz v1, :cond_a

    .line 670
    const/high16 v1, 0x40c00000    # 6.0f

    return v1

    .line 673
    :cond_a
    const/4 v1, 0x0

    cmpg-float v2, p1, v1

    const/high16 v3, 0x3f800000    # 1.0f

    if-gtz v2, :cond_12

    .line 675
    return v3

    .line 678
    :cond_12
    const/high16 v2, 0x42860000    # 67.0f

    cmpl-float v2, p1, v2

    if-nez v2, :cond_19

    .line 679
    return v3

    .line 680
    :cond_19
    const/high16 v2, 0x42880000    # 68.0f

    cmpl-float v2, p1, v2

    if-nez v2, :cond_20

    .line 681
    return v3

    .line 682
    :cond_20
    const/high16 v2, 0x42b40000    # 90.0f

    cmpl-float v2, p1, v2

    if-nez v2, :cond_2a

    .line 683
    const v1, 0x3fd33333    # 1.65f

    return v1

    .line 684
    :cond_2a
    const/high16 v2, 0x42be0000    # 95.0f

    cmpl-float v2, p1, v2

    if-nez v2, :cond_34

    .line 685
    const v1, 0x3ffae148    # 1.96f

    return v1

    .line 687
    :cond_34
    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    float-to-double v4, p1

    add-double/2addr v4, v2

    const-wide/high16 v2, 0x4069000000000000L    # 200.0

    div-double/2addr v4, v2

    double-to-float v2, v4

    .line 688
    .local v2, "distribution":F
    const/4 v0, 0x0

    :goto_3d
    sget-object v3, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->STANDARD_NORMAL_DISTRIBUTION_TABLE:[F

    array-length v3, v3

    if-ge v0, v3, :cond_7f

    .line 689
    sget-object v3, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->STANDARD_NORMAL_DISTRIBUTION_TABLE:[F

    aget v3, v3, v0

    cmpl-float v3, v3, v2

    const-wide v4, 0x3fb999999999999aL    # 0.1

    if-nez v3, :cond_53

    .line 690
    int-to-double v6, v0

    mul-double/2addr v6, v4

    double-to-float v1, v6

    return v1

    .line 692
    :cond_53
    const/4 v3, 0x1

    if-lt v0, v3, :cond_7c

    sget-object v3, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->STANDARD_NORMAL_DISTRIBUTION_TABLE:[F

    aget v3, v3, v0

    cmpl-float v3, v3, v2

    if-lez v3, :cond_7c

    .line 693
    add-int/lit8 v1, v0, -0x1

    int-to-double v6, v1

    mul-double/2addr v6, v4

    sget-object v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->STANDARD_NORMAL_DISTRIBUTION_TABLE:[F

    add-int/lit8 v3, v0, -0x1

    aget v1, v1, v3

    sub-float v1, v2, v1

    float-to-double v8, v1

    mul-double/2addr v8, v4

    sget-object v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->STANDARD_NORMAL_DISTRIBUTION_TABLE:[F

    aget v1, v1, v0

    sget-object v3, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->STANDARD_NORMAL_DISTRIBUTION_TABLE:[F

    add-int/lit8 v4, v0, -0x1

    aget v3, v3, v4

    sub-float/2addr v1, v3

    float-to-double v3, v1

    div-double/2addr v8, v3

    add-double/2addr v6, v8

    double-to-float v1, v6

    .line 695
    .local v1, "RetVal":F
    return v1

    .line 688
    .end local v1    # "RetVal":F
    :cond_7c
    add-int/lit8 v0, v0, 0x1

    goto :goto_3d

    .line 699
    :cond_7f
    return v1
.end method

.method private blacklist getSimCountryCode()Ljava/lang/String;
    .registers 4

    .line 785
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSimCountryIso()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 787
    .local v0, "simCountryCode":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getSimCountryCode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->log(Ljava/lang/String;)V

    .line 788
    return-object v0
.end method

.method private blacklist getSmsRIL(I)Lcom/mediatek/internal/telephony/SmsRIL;
    .registers 3
    .param p1, "phoneId"    # I

    .line 757
    if-ltz p1, :cond_c

    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v0

    if-lt p1, v0, :cond_d

    .line 758
    :cond_c
    const/4 p1, 0x0

    .line 760
    :cond_d
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mSmsRil:[Lcom/mediatek/internal/telephony/SmsRIL;

    aget-object v0, v0, p1

    return-object v0
.end method

.method private blacklist handleLocationUpdate(Landroid/location/Location;)V
    .registers 20
    .param p1, "location"    # Landroid/location/Location;

    .line 344
    move-object/from16 v0, p0

    if-nez p1, :cond_c

    .line 345
    const-string v1, "MtkSmsLocationHandler"

    const-string v2, "location get null, unexpected result"

    invoke-static {v1, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 346
    return-void

    .line 349
    :cond_c
    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v1

    .line 350
    .local v1, "latitude":D
    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v3

    .line 351
    .local v3, "longitude":D
    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getAltitude()D

    move-result-wide v5

    .line 352
    .local v5, "altitude":D
    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getAccuracy()F

    move-result v7

    .line 353
    .local v7, "accuracy":F
    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getVerticalAccuracyMeters()F

    move-result v8

    .line 354
    .local v8, "verticalAccuracy":F
    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getTime()J

    move-result-wide v9

    .line 355
    .local v9, "time":J
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "update all LocationInfo with  time: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " accuracy: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " altitude: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v5, v6}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " verticalAccuracy: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->log(Ljava/lang/String;)V

    .line 362
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 363
    .local v11, "duplicatedInfo":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;>;"
    iget-object v12, v0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationTasks:Ljava/util/ArrayList;

    invoke-virtual {v12}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_63
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_c2

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;

    .line 364
    .local v13, "locationInfo":Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;
    iput-wide v1, v13, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mLatitude:D

    .line 365
    iput-wide v3, v13, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mLongitude:D

    .line 366
    iput-wide v5, v13, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mAltitude:D

    .line 367
    iput v7, v13, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mAccuracy:F

    .line 370
    iput v7, v13, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mMajorAxisAccuracy:F

    .line 371
    iput v7, v13, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mMinorAxisAccuracy:F

    .line 372
    iput v8, v13, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mVericalAxisAccuracy:F

    .line 373
    iput-wide v9, v13, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mTime:J

    .line 374
    invoke-virtual {v11}, Ljava/util/ArrayList;->clear()V

    .line 376
    iget-object v14, v0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationInfoQueue:Ljava/util/ArrayList;

    invoke-virtual {v14}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_88
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_a2

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;

    .line 377
    .local v15, "gpsLocationInfo":Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;
    move-wide/from16 v16, v1

    .end local v1    # "latitude":D
    .local v16, "latitude":D
    iget v1, v15, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mAccountId:I

    iget v2, v13, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mAccountId:I

    if-ne v1, v2, :cond_9f

    .line 378
    invoke-virtual {v11, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 380
    .end local v15    # "gpsLocationInfo":Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;
    :cond_9f
    move-wide/from16 v1, v16

    goto :goto_88

    .line 381
    .end local v16    # "latitude":D
    .restart local v1    # "latitude":D
    :cond_a2
    move-wide/from16 v16, v1

    .end local v1    # "latitude":D
    .restart local v16    # "latitude":D
    invoke-virtual {v11}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_a8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_ba

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;

    .line 382
    .local v2, "gpsLocationInfo":Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;
    iget-object v14, v0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationInfoQueue:Ljava/util/ArrayList;

    invoke-virtual {v14, v2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 383
    .end local v2    # "gpsLocationInfo":Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;
    goto :goto_a8

    .line 384
    :cond_ba
    iget-object v1, v0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationInfoQueue:Ljava/util/ArrayList;

    invoke-virtual {v1, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 385
    .end local v13    # "locationInfo":Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;
    move-wide/from16 v1, v16

    goto :goto_63

    .line 387
    .end local v16    # "latitude":D
    .restart local v1    # "latitude":D
    :cond_c2
    move-wide/from16 v16, v1

    .end local v1    # "latitude":D
    .restart local v16    # "latitude":D
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->pollLocationInfo()V

    .line 388
    iget-object v1, v0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationTasks:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 389
    return-void
.end method

.method public static blacklist init(Landroid/content/Context;Landroid/os/Looper;)Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "looper"    # Landroid/os/Looper;

    .line 165
    const-class v0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;

    monitor-enter v0

    .line 166
    :try_start_3
    sget-object v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->sInstance:Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;

    if-nez v1, :cond_e

    .line 167
    new-instance v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;

    invoke-direct {v1, p0, p1}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;-><init>(Landroid/content/Context;Landroid/os/Looper;)V

    sput-object v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->sInstance:Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;

    .line 169
    :cond_e
    sget-object v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->sInstance:Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;

    monitor-exit v0

    return-object v1

    .line 170
    :catchall_12
    move-exception v1

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_12

    throw v1
.end method

.method private blacklist isCtaNotAllow()Z
    .registers 8

    .line 532
    const/4 v0, 0x0

    .line 535
    .local v0, "isCtaNotAllow":Z
    const-string v1, "ro.vendor.mtk_cta_set"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_d

    move v1, v3

    goto :goto_e

    :cond_d
    move v1, v2

    .line 537
    .local v1, "isCtaSet":Z
    :goto_e
    const-string v4, "ro.vendor.mtk_mobile_management"

    invoke-static {v4, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v4

    if-ne v4, v3, :cond_17

    move v2, v3

    .line 539
    .local v2, "isCtaSecurity":Z
    :cond_17
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationManager:Landroid/location/LocationManager;

    .line 540
    const-string v4, "fused"

    invoke-virtual {v3, v4}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v3

    .line 541
    .local v3, "isFlpEnabled":Z
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isCtaNotAllow: isCtaSet:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", isCtaSecurity:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", isFlpEnabled:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "MtkSmsLocationHandler"

    invoke-static {v5, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 544
    if-eqz v1, :cond_68

    if-eqz v2, :cond_68

    if-nez v3, :cond_68

    .line 545
    const/4 v0, 0x1

    .line 546
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "isCtaNotAllow: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 548
    :cond_68
    return v0
.end method

.method private blacklist isPackageInLocationSettingsWhitelist()Z
    .registers 6

    .line 792
    const/4 v0, 0x0

    .line 793
    .local v0, "result":Z
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 794
    .local v1, "packageName":Ljava/lang/String;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationManager:Landroid/location/LocationManager;

    invoke-virtual {v2}, Landroid/location/LocationManager;->getIgnoreSettingsAllowlist()Landroid/os/PackageTagsList;

    move-result-object v2

    .line 795
    .local v2, "whitelist":Landroid/os/PackageTagsList;
    invoke-virtual {v2, v1}, Landroid/os/PackageTagsList;->includes(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_14

    .line 796
    const/4 v0, 0x1

    .line 799
    :cond_14
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "location setting whitelist:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", result:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->log(Ljava/lang/String;)V

    .line 801
    return v0
.end method

.method private blacklist maskString(Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .param p1, "s"    # Ljava/lang/String;

    .line 769
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 770
    .local v0, "sb":Ljava/lang/StringBuilder;
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 771
    return-object p1

    .line 773
    :cond_c
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    .line 774
    .local v1, "maskLength":I
    const-string v2, "*"

    const/4 v3, 0x1

    if-ge v1, v3, :cond_1f

    .line 775
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 776
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 778
    :cond_1f
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_20
    if-ge v3, v1, :cond_28

    .line 779
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 778
    add-int/lit8 v3, v3, 0x1

    goto :goto_20

    .line 781
    .end local v3    # "i":I
    :cond_28
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method private blacklist messageToString(Landroid/os/Message;)Ljava/lang/String;
    .registers 3
    .param p1, "msg"    # Landroid/os/Message;

    .line 329
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_14

    .line 339
    const-string v0, "UNKNOWN"

    return-object v0

    .line 333
    :pswitch_8
    const-string v0, "EVENT_SET_LOCATION_INFO"

    return-object v0

    .line 337
    :pswitch_b
    const-string v0, "EVENT_HANDLE_LAST_KNOWN_LOCATION_RESPONSE"

    return-object v0

    .line 331
    :pswitch_e
    const-string v0, "EVENT_HANDLE_LOCATION_RESPONSE"

    return-object v0

    .line 335
    :pswitch_11
    const-string v0, "EVENT_GET_LAST_KNOWN_LOCATION"

    return-object v0

    :pswitch_data_14
    .packed-switch 0xbb9
        :pswitch_11
        :pswitch_e
        :pswitch_b
        :pswitch_8
    .end packed-switch
.end method

.method private blacklist pollLocationInfo()V
    .registers 6

    .line 392
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationInfoQueue:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const-string v1, "MtkSmsLocationHandler"

    if-eqz v0, :cond_10

    .line 393
    const-string v0, "No GeoLocation task"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 394
    return-void

    .line 398
    :cond_10
    new-instance v0, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationInfoQueue:Ljava/util/ArrayList;

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 399
    .local v0, "LocationInfoQueueCopy":Ljava/util/List;, "Ljava/util/List<Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;>;"
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationInfoQueue:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 402
    :try_start_1c
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v3, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$2;

    invoke-direct {v3, p0, v0}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$2;-><init>(Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;Ljava/util/List;)V

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_26
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_1c .. :try_end_26} :catch_27

    .line 417
    goto :goto_42

    .line 415
    :catch_27
    move-exception v2

    .line 416
    .local v2, "e":Ljava/util/concurrent/RejectedExecutionException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "pollLocationInfo: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 418
    .end local v2    # "e":Ljava/util/concurrent/RejectedExecutionException;
    :goto_42
    return-void
.end method

.method private blacklist requestLocationFromFLP()Z
    .registers 8

    .line 577
    const-string v0, "requestLocationFromFLP"

    const-string v1, "MtkSmsLocationHandler"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 578
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationManager:Landroid/location/LocationManager;

    const/4 v2, 0x0

    if-nez v0, :cond_12

    .line 579
    const-string v0, "requestLocationFromFLP failed: empty locationManager"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 580
    return v2

    .line 584
    :cond_12
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationManager:Landroid/location/LocationManager;

    const-string v3, "fused"

    invoke-virtual {v0, v3}, Landroid/location/LocationManager;->getProvider(Ljava/lang/String;)Landroid/location/LocationProvider;

    move-result-object v0

    if-nez v0, :cond_22

    .line 585
    const-string v0, "requestLocationFromFLP failed: FUSED_PROVIDER not ready"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 587
    return v2

    .line 590
    :cond_22
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->isCtaNotAllow()Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 591
    const-string v0, "requestLocationFromFLP failed: CTA not allow"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 592
    return v2

    .line 596
    :cond_2e
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->isPackageInLocationSettingsWhitelist()Z

    .line 598
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationRequestRegistered:Z

    const/4 v3, 0x1

    if-nez v0, :cond_5d

    .line 599
    const-string v0, "fused"

    .line 600
    .local v0, "method":Ljava/lang/String;
    sget v4, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->LOCATION_UPDATE_TIME:I

    int-to-long v4, v4

    const/4 v6, 0x0

    invoke-static {v0, v4, v5, v6, v2}, Landroid/location/LocationRequest;->createFromDeprecatedProvider(Ljava/lang/String;JFZ)Landroid/location/LocationRequest;

    move-result-object v2

    .line 603
    .local v2, "request":Landroid/location/LocationRequest;
    invoke-virtual {v2, v3}, Landroid/location/LocationRequest;->setHideFromAppOps(Z)V

    .line 604
    const/16 v4, 0x64

    invoke-virtual {v2, v4}, Landroid/location/LocationRequest;->setQuality(I)Landroid/location/LocationRequest;

    .line 605
    invoke-virtual {v2, v3}, Landroid/location/LocationRequest;->setLocationSettingsIgnored(Z)Landroid/location/LocationRequest;

    .line 606
    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationManager:Landroid/location/LocationManager;

    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationListener:Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationListenerImp;

    .line 607
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->getLooper()Landroid/os/Looper;

    move-result-object v6

    .line 606
    invoke-virtual {v4, v2, v5, v6}, Landroid/location/LocationManager;->requestLocationUpdates(Landroid/location/LocationRequest;Landroid/location/LocationListener;Landroid/os/Looper;)V

    .line 608
    iput-boolean v3, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationRequestRegistered:Z

    .line 609
    const-string v4, "requestLocationFromFLP: success"

    invoke-static {v1, v4}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 611
    .end local v0    # "method":Ljava/lang/String;
    .end local v2    # "request":Landroid/location/LocationRequest;
    :cond_5d
    return v3
.end method

.method private blacklist requestLocationFromGPS()Z
    .registers 8

    .line 615
    const-string v0, "requestLocationFromGPS"

    const-string v1, "MtkSmsLocationHandler"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 616
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationManager:Landroid/location/LocationManager;

    const/4 v2, 0x0

    if-nez v0, :cond_12

    .line 617
    const-string v0, "requestLocationFromGPS failed: empty locationManager"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 618
    return v2

    .line 622
    :cond_12
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationManager:Landroid/location/LocationManager;

    const-string v3, "gps"

    invoke-virtual {v0, v3}, Landroid/location/LocationManager;->getProvider(Ljava/lang/String;)Landroid/location/LocationProvider;

    move-result-object v0

    if-nez v0, :cond_22

    .line 623
    const-string v0, "requestLocationFromGPS failed: GPS_PROVIDER not ready"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 625
    return v2

    .line 628
    :cond_22
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->isCtaNotAllow()Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 629
    const-string v0, "requestLocationFromGPS failed: CTA not allow"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 630
    return v2

    .line 634
    :cond_2e
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->isPackageInLocationSettingsWhitelist()Z

    .line 636
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationRequestRegistered:Z

    const/4 v3, 0x1

    if-nez v0, :cond_5d

    .line 637
    const-string v0, "gps"

    .line 638
    .local v0, "method":Ljava/lang/String;
    sget v4, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->LOCATION_UPDATE_TIME:I

    int-to-long v4, v4

    const/4 v6, 0x0

    invoke-static {v0, v4, v5, v6, v2}, Landroid/location/LocationRequest;->createFromDeprecatedProvider(Ljava/lang/String;JFZ)Landroid/location/LocationRequest;

    move-result-object v2

    .line 641
    .local v2, "request":Landroid/location/LocationRequest;
    invoke-virtual {v2, v3}, Landroid/location/LocationRequest;->setHideFromAppOps(Z)V

    .line 642
    const/16 v4, 0x64

    invoke-virtual {v2, v4}, Landroid/location/LocationRequest;->setQuality(I)Landroid/location/LocationRequest;

    .line 643
    invoke-virtual {v2, v3}, Landroid/location/LocationRequest;->setLocationSettingsIgnored(Z)Landroid/location/LocationRequest;

    .line 644
    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationManager:Landroid/location/LocationManager;

    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationListener:Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationListenerImp;

    .line 645
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->getLooper()Landroid/os/Looper;

    move-result-object v6

    .line 644
    invoke-virtual {v4, v2, v5, v6}, Landroid/location/LocationManager;->requestLocationUpdates(Landroid/location/LocationRequest;Landroid/location/LocationListener;Landroid/os/Looper;)V

    .line 646
    iput-boolean v3, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationRequestRegistered:Z

    .line 647
    const-string v4, "requestLocationFromGPS: success"

    invoke-static {v1, v4}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 649
    .end local v0    # "method":Ljava/lang/String;
    .end local v2    # "request":Landroid/location/LocationRequest;
    :cond_5d
    return v3
.end method

.method private blacklist setLocationInfo(Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;)V
    .registers 26
    .param p1, "info"    # Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;

    .line 707
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mState:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 708
    const-string v2, "Unknown"

    iput-object v2, v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mState:Ljava/lang/String;

    .line 711
    :cond_10
    iget-object v2, v0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mPlmnCountryCode:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x2

    if-nez v2, :cond_21

    iget-object v2, v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mCountryCode:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->length(Ljava/lang/String;)I

    move-result v2

    if-ne v2, v3, :cond_2b

    :cond_21
    iget-object v2, v0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mPlmnCountryCode:Ljava/lang/String;

    .line 712
    const-string v4, "HK"

    invoke-virtual {v4, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_30

    .line 713
    :cond_2b
    iget-object v2, v0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mPlmnCountryCode:Ljava/lang/String;

    iput-object v2, v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mCountryCode:Ljava/lang/String;

    goto :goto_53

    .line 714
    :cond_30
    iget-object v2, v0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mPlmnCountryCode:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_47

    iget-object v2, v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mCountryCode:Ljava/lang/String;

    .line 715
    invoke-static {v2}, Landroid/text/TextUtils;->length(Ljava/lang/String;)I

    move-result v2

    if-eq v2, v3, :cond_47

    .line 717
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->getSimCountryCode()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mCountryCode:Ljava/lang/String;

    goto :goto_53

    .line 718
    :cond_47
    iget-object v2, v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mCountryCode:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->length(Ljava/lang/String;)I

    move-result v2

    if-ne v2, v3, :cond_53

    .line 720
    iget-object v2, v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mCountryCode:Ljava/lang/String;

    iput-object v2, v0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mPlmnCountryCode:Ljava/lang/String;

    .line 723
    :cond_53
    :goto_53
    iget v2, v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mConfidence:I

    .line 724
    .local v2, "destConf":I
    if-nez v2, :cond_61

    .line 725
    const/16 v3, 0x5a

    iget v4, v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mSimIdx:I

    const-string v5, "mtk_carrier_wfc_get_confidence_level"

    invoke-direct {v0, v5, v3, v4}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->getIntCarrierConfigEx(Ljava/lang/String;II)I

    move-result v2

    .line 728
    :cond_61
    iget v3, v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mAccuracy:F

    const/high16 v4, 0x42880000    # 68.0f

    int-to-float v5, v2

    invoke-direct {v0, v3, v4, v5}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->adjustAccuracyForConfidence(FFF)F

    move-result v3

    .line 729
    .local v3, "destAccuracy":F
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "setGeoLocation new accuracy:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", new confidence:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->log(Ljava/lang/String;)V

    .line 731
    iput v3, v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mAccuracy:F

    .line 733
    iget v4, v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mAccuracy:F

    iput v4, v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mMajorAxisAccuracy:F

    .line 734
    iget v4, v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mAccuracy:F

    iput v4, v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mMinorAxisAccuracy:F

    .line 736
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "setLocationInfo info="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", mPlmnCountryCode:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mPlmnCountryCode:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "MtkSmsLocationHandler"

    invoke-static {v5, v4}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 737
    iget v4, v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mSimIdx:I

    invoke-direct {v0, v4}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->getSmsRIL(I)Lcom/mediatek/internal/telephony/SmsRIL;

    move-result-object v5

    iget v4, v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mAccountId:I

    .line 738
    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    iget v4, v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mBroadcastFlag:I

    .line 739
    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    iget-wide v8, v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mLatitude:D

    .line 740
    invoke-static {v8, v9}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v8

    iget-wide v9, v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mLongitude:D

    .line 741
    invoke-static {v9, v10}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v9

    iget v4, v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mAccuracy:F

    .line 742
    invoke-static {v4}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v10

    iget-object v11, v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mMethod:Ljava/lang/String;

    iget-object v12, v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mCity:Ljava/lang/String;

    iget-object v13, v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mState:Ljava/lang/String;

    iget-object v14, v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mZip:Ljava/lang/String;

    iget-object v15, v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mCountryCode:Ljava/lang/String;

    .line 749
    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v17

    move v4, v2

    move/from16 v23, v3

    .end local v2    # "destConf":I
    .end local v3    # "destAccuracy":F
    .local v4, "destConf":I
    .local v23, "destAccuracy":F
    iget-wide v2, v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mAltitude:D

    .line 750
    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v18

    iget v2, v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mMajorAxisAccuracy:F

    .line 751
    invoke-static {v2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v19

    iget v2, v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mMinorAxisAccuracy:F

    .line 752
    invoke-static {v2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v20

    iget v2, v1, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mVericalAxisAccuracy:F

    .line 753
    invoke-static {v2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v21

    .line 737
    const/16 v16, 0x0

    const/16 v22, 0x0

    invoke-virtual/range {v5 .. v22}, Lcom/mediatek/internal/telephony/SmsRIL;->setLocationInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Message;)V

    .line 754
    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 303
    const-string v0, "MtkSmsLocationHandler"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleMessage: msg= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->messageToString(Landroid/os/Message;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 304
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_44

    goto :goto_43

    .line 312
    :pswitch_22
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;

    .line 313
    .local v0, "locationInfo":Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->setLocationInfo(Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;)V

    .line 314
    goto :goto_43

    .line 307
    .end local v0    # "locationInfo":Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;
    :pswitch_2a
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/location/Location;

    .line 308
    .local v0, "location":Landroid/location/Location;
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->handleLocationUpdate(Landroid/location/Location;)V

    .line 309
    goto :goto_43

    .line 317
    .end local v0    # "location":Landroid/location/Location;
    :pswitch_32
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationTimeoutLock:Ljava/lang/Object;

    monitor-enter v0

    .line 318
    const/4 v1, 0x1

    :try_start_36
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationTimeout:Z

    .line 319
    monitor-exit v0
    :try_end_39
    .catchall {:try_start_36 .. :try_end_39} :catchall_40

    .line 320
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->getLastKnownLocation()Z

    .line 321
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->cancelLocationRequest()V

    .line 322
    goto :goto_43

    .line 319
    :catchall_40
    move-exception v1

    :try_start_41
    monitor-exit v0
    :try_end_42
    .catchall {:try_start_41 .. :try_end_42} :catchall_40

    throw v1

    .line 326
    :goto_43
    return-void

    :pswitch_data_44
    .packed-switch 0xbb9
        :pswitch_32
        :pswitch_2a
        :pswitch_2a
        :pswitch_22
    .end packed-switch
.end method

.method public blacklist isSupportT911Location(I)Z
    .registers 10
    .param p1, "phoneId"    # I

    .line 805
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mContext:Landroid/content/Context;

    .line 806
    const-string v1, "carrier_config"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/CarrierConfigManager;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mConfigManager:Landroid/telephony/CarrierConfigManager;

    .line 807
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mConfigManager:Landroid/telephony/CarrierConfigManager;

    const-string v1, "MtkSmsLocationHandler"

    if-nez v0, :cond_19

    .line 808
    const-string v0, "isSupportT911Location: Carrier Config service is NOT ready"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 809
    const/4 v0, 0x0

    return v0

    .line 811
    :cond_19
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->getSubscriptionId(I)I

    move-result v0

    .line 812
    .local v0, "subId":I
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 813
    .local v2, "token":J
    const/4 v4, 0x0

    .line 815
    .local v4, "configs":Landroid/os/PersistableBundle;
    :try_start_22
    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v5

    if-eqz v5, :cond_2f

    .line 816
    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mConfigManager:Landroid/telephony/CarrierConfigManager;

    invoke-virtual {v5, v0}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v5
    :try_end_2e
    .catchall {:try_start_22 .. :try_end_2e} :catchall_5e

    goto :goto_30

    :cond_2f
    const/4 v5, 0x0

    :goto_30
    move-object v4, v5

    .line 818
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 819
    nop

    .line 820
    if-nez v4, :cond_40

    .line 821
    const-string v5, "isSupportT911Location: SIM not ready, use default carrier config"

    invoke-static {v1, v5}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 822
    invoke-static {}, Landroid/telephony/CarrierConfigManager;->getDefaultConfig()Landroid/os/PersistableBundle;

    move-result-object v4

    .line 824
    :cond_40
    nop

    .line 825
    const-string v5, "mtk_carrier_sms_supports_t911_location_bool"

    invoke-virtual {v4, v5}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v5

    .line 826
    .local v5, "supportT911Location":Z
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "supportT911Location: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 827
    return v5

    .line 818
    .end local v5    # "supportT911Location":Z
    :catchall_5e
    move-exception v1

    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 819
    throw v1
.end method

.method public blacklist isTestEmergencyNumber(ILjava/lang/String;)Z
    .registers 12
    .param p1, "phoneId"    # I
    .param p2, "destAddress"    # Ljava/lang/String;

    .line 832
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->isSupportT911Location(I)Z

    move-result v0

    if-nez v0, :cond_8

    .line 833
    const/4 v0, 0x0

    return v0

    .line 835
    :cond_8
    const-string v0, ""

    .line 836
    .local v0, "testEmergencyNumber":Ljava/lang/String;
    const/4 v1, 0x0

    .line 837
    .local v1, "isTestEmergencyNumber":Z
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->getSubscriptionId(I)I

    move-result v2

    .line 838
    .local v2, "subId":I
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3

    .line 839
    .local v3, "token":J
    const/4 v5, 0x0

    .line 841
    .local v5, "configs":Landroid/os/PersistableBundle;
    :try_start_14
    invoke-static {v2}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v6

    if-eqz v6, :cond_21

    .line 842
    iget-object v6, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mConfigManager:Landroid/telephony/CarrierConfigManager;

    invoke-virtual {v6, v2}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v6
    :try_end_20
    .catchall {:try_start_14 .. :try_end_20} :catchall_5f

    goto :goto_22

    :cond_21
    const/4 v6, 0x0

    :goto_22
    move-object v5, v6

    .line 844
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 845
    nop

    .line 846
    const-string v6, "MtkSmsLocationHandler"

    if-nez v5, :cond_34

    .line 847
    const-string v7, "isTestEmergencyNumber: SIM not ready, use default carrier config"

    invoke-static {v6, v7}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 848
    invoke-static {}, Landroid/telephony/CarrierConfigManager;->getDefaultConfig()Landroid/os/PersistableBundle;

    move-result-object v5

    .line 850
    :cond_34
    const-string v7, "mtk_carrier_sms_test_emergency_number_string"

    invoke-virtual {v5, v7}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 851
    if-eqz v0, :cond_48

    const-string v7, ""

    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_48

    .line 852
    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 854
    :cond_48
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "isTestEmergencyNumber: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 855
    return v1

    .line 844
    :catchall_5f
    move-exception v6

    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 845
    throw v6
.end method

.method protected blacklist log(Ljava/lang/String;)V
    .registers 3
    .param p1, "s"    # Ljava/lang/String;

    .line 764
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->ENGLOAD:Z

    if-eqz v0, :cond_9

    .line 765
    const-string v0, "MtkSmsLocationHandler"

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 767
    :cond_9
    return-void
.end method

.method public blacklist requestLocation(I)V
    .registers 14
    .param p1, "phoneId"    # I

    .line 552
    const-string v0, "requestLocation"

    const-string v1, "MtkSmsLocationHandler"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 553
    new-instance v0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    const-wide/16 v7, 0x0

    move-object v2, v0

    move-object v3, p0

    move v4, p1

    invoke-direct/range {v2 .. v11}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;-><init>(Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;IIIDDF)V

    .line 555
    .local v0, "info":Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;
    const-string v2, "FLP"

    iput-object v2, v0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mMethod:Ljava/lang/String;

    .line 556
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationTasks:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 557
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->requestLocationFromFLP()Z

    move-result v2

    if-nez v2, :cond_48

    .line 558
    const-string v2, "requestLocationFromFLP failed"

    invoke-static {v1, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 559
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationTasks:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 560
    const-string v2, "GPS"

    iput-object v2, v0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler$LocationInfo;->mMethod:Ljava/lang/String;

    .line 561
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationTasks:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 562
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->requestLocationFromGPS()Z

    move-result v2

    if-nez v2, :cond_48

    .line 563
    const-string v2, "requestLocationFromGPS failed"

    invoke-static {v1, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 564
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->mLocationTasks:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 568
    :cond_48
    const/16 v2, 0xbb9

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->hasMessages(I)Z

    move-result v3

    if-nez v3, :cond_71

    .line 570
    sget v3, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->REQUEST_GEOLOCATION_TIMEOUT:I

    .line 571
    .local v3, "timeout":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Add delayed message: EVENT_GET_LAST_KNOWN_LOCATION: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 572
    const/4 v1, 0x0

    invoke-virtual {p0, v2, v1, v1, v0}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    int-to-long v4, v3

    invoke-virtual {p0, v1, v4, v5}, Lcom/mediatek/internal/telephony/MtkSmsLocationHandler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 574
    .end local v3    # "timeout":I
    :cond_71
    return-void
.end method
