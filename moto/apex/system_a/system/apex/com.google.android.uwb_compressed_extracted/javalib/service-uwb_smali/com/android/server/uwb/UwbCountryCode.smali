.class public Lcom/android/server/uwb/UwbCountryCode;
.super Ljava/lang/Object;
.source "UwbCountryCode.java"


# static fields
.field public static final DEFAULT_COUNTRY_CODE:Ljava/lang/String; = "00"

.field public static final EXTRA_LAST_KNOWN_NETWORK_COUNTRY:Ljava/lang/String; = "android.telephony.extra.LAST_KNOWN_NETWORK_COUNTRY"

.field private static final FORMATTER:Ljava/time/format/DateTimeFormatter;


# instance fields
.field private mCachedCountryCode:Ljava/lang/String;

.field private final mContext:Landroid/content/Context;

.field private mCountryCode:Ljava/lang/String;

.field private mCountryCodeStatus:Ljava/util/Optional;

.field private mCountryCodeUpdatedTimestamp:Ljava/lang/String;

.field private final mFusedLocationListener:Landroid/location/LocationListener;

.field private mFusedLocationProviderActive:Z

.field private mGeocodeRetryTimer:Landroid/app/AlarmManager;

.field private final mGeocoder:Landroid/location/Geocoder;

.field private mGeocoderRetryTimerActive:Z

.field private final mHandler:Landroid/os/Handler;

.field private mIsMccMncOemOverrideEnabled:Z

.field private final mListeners:Ljava/util/Set;

.field private mLocationCountryCode:Ljava/lang/String;

.field private mLocationCountryTimestamp:Ljava/lang/String;

.field private final mLocationManager:Landroid/location/LocationManager;

.field private final mMccMncOemOverrideList:Ljava/util/List;

.field private final mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

.field private mOverrideCountryCode:Ljava/lang/String;

.field private mRetryTimeoutReceiver:Landroid/content/BroadcastReceiver;

.field private mRetryTimerIntent:Landroid/content/Intent;

.field private final mSubscriptionManager:Landroid/telephony/SubscriptionManager;

.field private mTelephonyCountryCodeInfoPerSlot:Ljava/util/Map;

.field private final mTelephonyManager:Landroid/telephony/TelephonyManager;

.field private final mUwbInjector:Lcom/android/server/uwb/UwbInjector;

.field private mWifiCountryCode:Ljava/lang/String;

.field private mWifiCountryTimestamp:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$LUghsGJtgL6CNdmdjrlzHlvsJyE(Lcom/android/server/uwb/UwbCountryCode;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbCountryCode;->lambda$setCountryCodeFromGeocodingLocation$0(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$aV4KD4omkN2dk8ElUDsinn8547A(Lcom/android/server/uwb/UwbCountryCode;Ljava/util/List;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbCountryCode;->lambda$setCountryCodeFromGeocodingLocation$1(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic $r8$lambda$iL8q-0k-XF75i6qSnOwm4oUyZog(Ljava/lang/Integer;)Lcom/android/server/uwb/UwbCountryCode$TelephonyCountryCodeSlotInfo;
    .registers 1

    .line 482
    new-instance p0, Lcom/android/server/uwb/UwbCountryCode$TelephonyCountryCodeSlotInfo;

    invoke-direct {p0}, Lcom/android/server/uwb/UwbCountryCode$TelephonyCountryCodeSlotInfo;-><init>()V

    return-object p0
.end method

.method public static synthetic $r8$lambda$j2efOkFjd2jeRxeWj6ehrGXuW1U(Lcom/android/server/uwb/UwbCountryCode;Landroid/location/Location;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbCountryCode;->lambda$initialize$2(Landroid/location/Location;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmIsMccMncOemOverrideEnabled(Lcom/android/server/uwb/UwbCountryCode;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/uwb/UwbCountryCode;->mIsMccMncOemOverrideEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLocationManager(Lcom/android/server/uwb/UwbCountryCode;)Landroid/location/LocationManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbCountryCode;->mLocationManager:Landroid/location/LocationManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMccMncOemOverrideList(Lcom/android/server/uwb/UwbCountryCode;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/UwbCountryCode;->mMccMncOemOverrideList:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmIsMccMncOemOverrideEnabled(Lcom/android/server/uwb/UwbCountryCode;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/uwb/UwbCountryCode;->mIsMccMncOemOverrideEnabled:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$msetCountryCodeFromGeocodingLocation(Lcom/android/server/uwb/UwbCountryCode;Landroid/location/Location;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbCountryCode;->setCountryCodeFromGeocodingLocation(Landroid/location/Location;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetTelephonyCountryCodeAndLastKnownCountryCode(Lcom/android/server/uwb/UwbCountryCode;ILjava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/uwb/UwbCountryCode;->setTelephonyCountryCodeAndLastKnownCountryCode(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetWifiCountryCode(Lcom/android/server/uwb/UwbCountryCode;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbCountryCode;->setWifiCountryCode(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshouldOverrideCountryCodeForMccMncs(Lcom/android/server/uwb/UwbCountryCode;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/uwb/UwbCountryCode;->shouldOverrideCountryCodeForMccMncs()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mstartRetryRequest(Lcom/android/server/uwb/UwbCountryCode;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/uwb/UwbCountryCode;->startRetryRequest()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstopFusedLocationManager(Lcom/android/server/uwb/UwbCountryCode;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/uwb/UwbCountryCode;->stopFusedLocationManager()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 79
    const-string v0, "yyyy-MM-dd HH:mm:ss.SSS"

    .line 80
    invoke-static {v0}, Ljava/time/format/DateTimeFormatter;->ofPattern(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    sput-object v0, Lcom/android/server/uwb/UwbCountryCode;->FORMATTER:Ljava/time/format/DateTimeFormatter;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/uwb/jni/NativeUwbManager;Landroid/os/Handler;Lcom/android/server/uwb/UwbInjector;)V
    .registers 8

    .line 171
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 117
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mListeners:Ljava/util/Set;

    const/4 v0, 0x0

    .line 119
    iput-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mGeocodeRetryTimer:Landroid/app/AlarmManager;

    .line 120
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.android.uwb.uwbcountrycode.GEOCODE_RETRY"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/android/server/uwb/UwbCountryCode;->mRetryTimerIntent:Landroid/content/Intent;

    const/4 v1, 0x0

    .line 122
    iput-boolean v1, p0, Lcom/android/server/uwb/UwbCountryCode;->mGeocoderRetryTimerActive:Z

    .line 123
    iput-boolean v1, p0, Lcom/android/server/uwb/UwbCountryCode;->mFusedLocationProviderActive:Z

    .line 124
    new-instance v2, Ljava/util/concurrent/ConcurrentSkipListMap;

    invoke-direct {v2}, Ljava/util/concurrent/ConcurrentSkipListMap;-><init>()V

    iput-object v2, p0, Lcom/android/server/uwb/UwbCountryCode;->mTelephonyCountryCodeInfoPerSlot:Ljava/util/Map;

    .line 126
    iput-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mWifiCountryCode:Ljava/lang/String;

    .line 127
    iput-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mLocationCountryCode:Ljava/lang/String;

    .line 128
    iput-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mCachedCountryCode:Ljava/lang/String;

    .line 129
    iput-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mOverrideCountryCode:Ljava/lang/String;

    .line 130
    iput-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mCountryCode:Ljava/lang/String;

    .line 131
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/uwb/UwbCountryCode;->mCountryCodeStatus:Ljava/util/Optional;

    .line 132
    iput-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mCountryCodeUpdatedTimestamp:Ljava/lang/String;

    .line 133
    iput-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mWifiCountryTimestamp:Ljava/lang/String;

    .line 134
    iput-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mLocationCountryTimestamp:Ljava/lang/String;

    .line 135
    iput-boolean v1, p0, Lcom/android/server/uwb/UwbCountryCode;->mIsMccMncOemOverrideEnabled:Z

    .line 136
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mMccMncOemOverrideList:Ljava/util/List;

    .line 427
    new-instance v0, Lcom/android/server/uwb/UwbCountryCode$2;

    invoke-direct {v0, p0}, Lcom/android/server/uwb/UwbCountryCode$2;-><init>(Lcom/android/server/uwb/UwbCountryCode;)V

    iput-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mFusedLocationListener:Landroid/location/LocationListener;

    .line 172
    new-instance v0, Landroid/content/ContextParams$Builder;

    invoke-direct {v0}, Landroid/content/ContextParams$Builder;-><init>()V

    const-string v1, "UwbCountryCode"

    .line 173
    invoke-virtual {v0, v1}, Landroid/content/ContextParams$Builder;->setAttributionTag(Ljava/lang/String;)Landroid/content/ContextParams$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ContextParams$Builder;->build()Landroid/content/ContextParams;

    move-result-object v0

    .line 172
    invoke-virtual {p1, v0}, Landroid/content/Context;->createContext(Landroid/content/ContextParams;)Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/UwbCountryCode;->mContext:Landroid/content/Context;

    .line 174
    const-class v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    iput-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 175
    const-class v0, Landroid/telephony/SubscriptionManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/SubscriptionManager;

    iput-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    .line 176
    const-class v0, Landroid/location/LocationManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/LocationManager;

    iput-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mLocationManager:Landroid/location/LocationManager;

    .line 177
    invoke-virtual {p4}, Lcom/android/server/uwb/UwbInjector;->makeGeocoder()Landroid/location/Geocoder;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mGeocoder:Landroid/location/Geocoder;

    .line 178
    iput-object p2, p0, Lcom/android/server/uwb/UwbCountryCode;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    .line 179
    iput-object p3, p0, Lcom/android/server/uwb/UwbCountryCode;->mHandler:Landroid/os/Handler;

    .line 180
    iput-object p4, p0, Lcom/android/server/uwb/UwbCountryCode;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 181
    const-class p2, Landroid/app/AlarmManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/AlarmManager;

    iput-object p1, p0, Lcom/android/server/uwb/UwbCountryCode;->mGeocodeRetryTimer:Landroid/app/AlarmManager;

    return-void
.end method

.method private generateOemOverrideMccMncList()V
    .registers 10

    .line 211
    const-string v0, "UwbCountryCode"

    iget-object v1, p0, Lcom/android/server/uwb/UwbCountryCode;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 212
    invoke-virtual {v1}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/uwb/DeviceConfigFacade;->getMccMncOemOverrideList()[Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_f

    goto :goto_4b

    .line 214
    :cond_f
    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_12
    if-ge v4, v2, :cond_4b

    aget-object v5, v1, v4

    const/4 v6, 0x3

    .line 218
    :try_start_17
    invoke-virtual {v5, v3, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_23} :catch_42

    .line 224
    :try_start_23
    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_2f} :catch_30

    goto :goto_37

    :catch_30
    move-exception v5

    .line 226
    const-string v6, "No mnc set"

    invoke-static {v0, v6, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v5, -0x1

    .line 228
    :goto_37
    iget-object v6, p0, Lcom/android/server/uwb/UwbCountryCode;->mMccMncOemOverrideList:Ljava/util/List;

    new-instance v8, Lcom/android/server/uwb/UwbCountryCode$MccMnc;

    invoke-direct {v8, p0, v7, v5}, Lcom/android/server/uwb/UwbCountryCode$MccMnc;-><init>(Lcom/android/server/uwb/UwbCountryCode;II)V

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_48

    :catch_42
    move-exception v5

    .line 220
    const-string v6, "No mcc set"

    invoke-static {v0, v6, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_48
    add-int/lit8 v4, v4, 0x1

    goto :goto_12

    :cond_4b
    :goto_4b
    return-void
.end method

.method private getRetryTimerBroadcast()Landroid/app/PendingIntent;
    .registers 4

    .line 472
    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/android/server/uwb/UwbCountryCode;->mRetryTimerIntent:Landroid/content/Intent;

    const/high16 v1, 0x4000000

    const/4 v2, 0x0

    invoke-static {v0, v2, p0, v1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method public static isValid(Ljava/lang/String;)Z
    .registers 3

    if-eqz p0, :cond_22

    .line 652
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_22

    const-string v0, "00"

    .line 653
    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_22

    .line 654
    invoke-virtual {p0}, Ljava/lang/String;->chars()Ljava/util/stream/IntStream;

    move-result-object p0

    new-instance v0, Lcom/android/server/uwb/UwbCountryCode$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/android/server/uwb/UwbCountryCode$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/stream/IntStream;->allMatch(Ljava/util/function/IntPredicate;)Z

    move-result p0

    if-eqz p0, :cond_22

    const/4 p0, 0x1

    return p0

    :cond_22
    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$initialize$2(Landroid/location/Location;)V
    .registers 2

    .line 355
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbCountryCode;->setCountryCodeFromGeocodingLocation(Landroid/location/Location;)V

    return-void
.end method

.method private synthetic lambda$setCountryCodeFromGeocodingLocation$0(Ljava/lang/String;)V
    .registers 2

    .line 274
    invoke-direct {p0, p1}, Lcom/android/server/uwb/UwbCountryCode;->setLocationCountryCode(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$setCountryCodeFromGeocodingLocation$1(Ljava/util/List;)V
    .registers 4

    if-eqz p1, :cond_1d

    .line 272
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1d

    const/4 v0, 0x0

    .line 273
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/location/Address;

    invoke-virtual {p1}, Landroid/location/Address;->getCountryCode()Ljava/lang/String;

    move-result-object p1

    .line 274
    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/uwb/UwbCountryCode$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lcom/android/server/uwb/UwbCountryCode$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/uwb/UwbCountryCode;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1d
    return-void
.end method

.method private pickCountryCode()Ljava/lang/String;
    .registers 3

    .line 546
    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mOverrideCountryCode:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object v0

    .line 549
    :cond_5
    iget-boolean v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mIsMccMncOemOverrideEnabled:Z

    if-eqz v0, :cond_10

    .line 550
    iget-object p0, p0, Lcom/android/server/uwb/UwbCountryCode;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbInjector;->getOemDefaultCountryCode()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 552
    :cond_10
    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mTelephonyCountryCodeInfoPerSlot:Ljava/util/Map;

    if-eqz v0, :cond_2f

    .line 554
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/uwb/UwbCountryCode$TelephonyCountryCodeSlotInfo;

    if-eqz v1, :cond_1c

    .line 555
    iget-object v1, v1, Lcom/android/server/uwb/UwbCountryCode$TelephonyCountryCodeSlotInfo;->countryCode:Ljava/lang/String;

    if-eqz v1, :cond_1c

    return-object v1

    .line 561
    :cond_2f
    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mWifiCountryCode:Ljava/lang/String;

    if-eqz v0, :cond_34

    return-object v0

    .line 564
    :cond_34
    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mTelephonyCountryCodeInfoPerSlot:Ljava/util/Map;

    if-eqz v0, :cond_53

    .line 566
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_40
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_53

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/uwb/UwbCountryCode$TelephonyCountryCodeSlotInfo;

    if-eqz v1, :cond_40

    .line 567
    iget-object v1, v1, Lcom/android/server/uwb/UwbCountryCode$TelephonyCountryCodeSlotInfo;->lastKnownCountryCode:Ljava/lang/String;

    if-eqz v1, :cond_40

    return-object v1

    .line 573
    :cond_53
    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mLocationCountryCode:Ljava/lang/String;

    if-eqz v0, :cond_58

    return-object v0

    .line 576
    :cond_58
    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/DeviceConfigFacade;->isPersistentCacheUseForCountryCodeEnabled()Z

    move-result v0

    if-eqz v0, :cond_72

    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mCachedCountryCode:Ljava/lang/String;

    if-eqz v0, :cond_72

    .line 578
    const-string v0, "UwbCountryCode"

    const-string v1, "Using cached country code"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 579
    iget-object p0, p0, Lcom/android/server/uwb/UwbCountryCode;->mCachedCountryCode:Ljava/lang/String;

    return-object p0

    .line 581
    :cond_72
    iget-object p0, p0, Lcom/android/server/uwb/UwbCountryCode;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {p0}, Lcom/android/server/uwb/UwbInjector;->getOemDefaultCountryCode()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private setCountryCodeFromGeocodingLocation(Landroid/location/Location;)V
    .registers 9

    if-nez p1, :cond_3

    return-void

    .line 271
    :cond_3
    new-instance v6, Lcom/android/server/uwb/UwbCountryCode$$ExternalSyntheticLambda4;

    invoke-direct {v6, p0}, Lcom/android/server/uwb/UwbCountryCode$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/uwb/UwbCountryCode;)V

    .line 278
    :try_start_8
    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mGeocoder:Landroid/location/Geocoder;

    .line 279
    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v1

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v3

    const/4 v5, 0x1

    .line 278
    invoke-virtual/range {v0 .. v6}, Landroid/location/Geocoder;->getFromLocation(DDILandroid/location/Geocoder$GeocodeListener;)V
    :try_end_16
    .catch Ljava/lang/IllegalArgumentException; {:try_start_8 .. :try_end_16} :catch_17

    return-void

    :catch_17
    move-exception v0

    move-object p1, v0

    .line 282
    const-string v0, "UwbCountryCode"

    const-string v1, "Exception while fetching latitude/longitude from location"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p1, 0x0

    .line 285
    iput-object p1, p0, Lcom/android/server/uwb/UwbCountryCode;->mLocationCountryCode:Ljava/lang/String;

    const/4 p1, 0x0

    .line 286
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbCountryCode;->setCountryCode(Z)Landroid/util/Pair;

    return-void
.end method

.method private setLocationCountryCode(Ljava/lang/String;)V
    .registers 5

    .line 516
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Set location country code to: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UwbCountryCode"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 517
    invoke-static {}, Ljava/time/LocalDateTime;->now()Ljava/time/LocalDateTime;

    move-result-object v0

    sget-object v2, Lcom/android/server/uwb/UwbCountryCode;->FORMATTER:Ljava/time/format/DateTimeFormatter;

    invoke-virtual {v0, v2}, Ljava/time/LocalDateTime;->format(Ljava/time/format/DateTimeFormatter;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mLocationCountryTimestamp:Ljava/lang/String;

    .line 519
    invoke-static {p1}, Lcom/android/server/uwb/UwbCountryCode;->isValid(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2e

    .line 520
    const-string p1, "Received empty location country code"

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    .line 521
    iput-object p1, p0, Lcom/android/server/uwb/UwbCountryCode;->mLocationCountryCode:Ljava/lang/String;

    goto :goto_36

    .line 523
    :cond_2e
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/UwbCountryCode;->mLocationCountryCode:Ljava/lang/String;

    :goto_36
    const/4 p1, 0x0

    .line 525
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbCountryCode;->setCountryCode(Z)Landroid/util/Pair;

    return-void
.end method

.method private setTelephonyCountryCodeAndLastKnownCountryCode(ILjava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 478
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Set telephony country code to: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", last country code to: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " for slotIdx: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UwbCountryCode"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 480
    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mTelephonyCountryCodeInfoPerSlot:Ljava/util/Map;

    .line 482
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v3, Lcom/android/server/uwb/UwbCountryCode$$ExternalSyntheticLambda3;

    invoke-direct {v3}, Lcom/android/server/uwb/UwbCountryCode$$ExternalSyntheticLambda3;-><init>()V

    .line 481
    invoke-interface {v0, v2, v3}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/uwb/UwbCountryCode$TelephonyCountryCodeSlotInfo;

    .line 483
    iput p1, v0, Lcom/android/server/uwb/UwbCountryCode$TelephonyCountryCodeSlotInfo;->slotIdx:I

    .line 484
    invoke-static {}, Ljava/time/LocalDateTime;->now()Ljava/time/LocalDateTime;

    move-result-object p1

    sget-object v2, Lcom/android/server/uwb/UwbCountryCode;->FORMATTER:Ljava/time/format/DateTimeFormatter;

    invoke-virtual {p1, v2}, Ljava/time/LocalDateTime;->format(Ljava/time/format/DateTimeFormatter;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/android/server/uwb/UwbCountryCode$TelephonyCountryCodeSlotInfo;->timestamp:Ljava/lang/String;

    .line 486
    invoke-static {p2}, Lcom/android/server/uwb/UwbCountryCode;->isValid(Ljava/lang/String;)Z

    move-result p1

    const/4 v2, 0x0

    if-nez p1, :cond_51

    .line 487
    const-string p1, "Received empty telephony country code"

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 488
    iput-object v2, v0, Lcom/android/server/uwb/UwbCountryCode$TelephonyCountryCodeSlotInfo;->countryCode:Ljava/lang/String;

    goto :goto_59

    .line 490
    :cond_51
    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, p1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/android/server/uwb/UwbCountryCode$TelephonyCountryCodeSlotInfo;->countryCode:Ljava/lang/String;

    .line 492
    :goto_59
    invoke-static {p3}, Lcom/android/server/uwb/UwbCountryCode;->isValid(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_67

    .line 493
    const-string p1, "Received empty telephony last known country code"

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 494
    iput-object v2, v0, Lcom/android/server/uwb/UwbCountryCode$TelephonyCountryCodeSlotInfo;->lastKnownCountryCode:Ljava/lang/String;

    goto :goto_6f

    .line 496
    :cond_67
    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 497
    invoke-virtual {p3, p1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/android/server/uwb/UwbCountryCode$TelephonyCountryCodeSlotInfo;->lastKnownCountryCode:Ljava/lang/String;

    :goto_6f
    const/4 p1, 0x0

    .line 499
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbCountryCode;->setCountryCode(Z)Landroid/util/Pair;

    return-void
.end method

.method private setWifiCountryCode(Ljava/lang/String;)V
    .registers 5

    .line 503
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Set wifi country code to: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UwbCountryCode"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 504
    invoke-static {}, Ljava/time/LocalDateTime;->now()Ljava/time/LocalDateTime;

    move-result-object v0

    sget-object v2, Lcom/android/server/uwb/UwbCountryCode;->FORMATTER:Ljava/time/format/DateTimeFormatter;

    invoke-virtual {v0, v2}, Ljava/time/LocalDateTime;->format(Ljava/time/format/DateTimeFormatter;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mWifiCountryTimestamp:Ljava/lang/String;

    .line 506
    invoke-static {p1}, Lcom/android/server/uwb/UwbCountryCode;->isValid(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2e

    .line 507
    const-string p1, "Received empty wifi country code"

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    .line 508
    iput-object p1, p0, Lcom/android/server/uwb/UwbCountryCode;->mWifiCountryCode:Ljava/lang/String;

    goto :goto_36

    .line 510
    :cond_2e
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/UwbCountryCode;->mWifiCountryCode:Ljava/lang/String;

    :goto_36
    const/4 p1, 0x0

    .line 512
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbCountryCode;->setCountryCode(Z)Landroid/util/Pair;

    return-void
.end method

.method private shouldOverrideCountryCodeForMccMnc(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 9

    .line 247
    const-string v0, "UwbCountryCode"

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_8c

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_11

    goto/16 :goto_8c

    .line 249
    :cond_11
    :try_start_11
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 250
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 251
    iget-object p0, p0, Lcom/android/server/uwb/UwbCountryCode;->mMccMncOemOverrideList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_27
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/uwb/UwbCountryCode$MccMnc;

    .line 252
    invoke-virtual {v1}, Lcom/android/server/uwb/UwbCountryCode$MccMnc;->getMcc()I

    move-result v3

    if-ne v3, p1, :cond_27

    .line 253
    invoke-virtual {v1}, Lcom/android/server/uwb/UwbCountryCode$MccMnc;->getMnc()I

    move-result v3

    const/4 v4, -0x1

    const/4 v5, 0x1

    if-ne v3, v4, :cond_5c

    .line 254
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Override MCC meets "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/android/server/uwb/UwbCountryCode$MccMnc;->getMcc()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v5

    :catch_5a
    move-exception p0

    goto :goto_87

    .line 256
    :cond_5c
    invoke-virtual {v1}, Lcom/android/server/uwb/UwbCountryCode$MccMnc;->getMnc()I

    move-result v3

    if-ne v3, p2, :cond_27

    .line 257
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Override MCC MNC meets "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 258
    invoke-virtual {v1}, Lcom/android/server/uwb/UwbCountryCode$MccMnc;->getMcc()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ":"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/android/server/uwb/UwbCountryCode$MccMnc;->getMnc()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 257
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_86
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_86} :catch_5a

    return v5

    .line 264
    :goto_87
    const-string p1, "failed in shouldOverrideCountryCodeForMccMnc"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_8c
    :goto_8c
    return v2
.end method

.method private shouldOverrideCountryCodeForMccMncs()Z
    .registers 4

    .line 233
    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    .line 234
    invoke-virtual {v0}, Landroid/telephony/SubscriptionManager;->getCompleteActiveSubscriptionInfoList()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_2e

    .line 235
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2e

    .line 236
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/SubscriptionInfo;

    .line 238
    invoke-virtual {v1}, Landroid/telephony/SubscriptionInfo;->getMccString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Landroid/telephony/SubscriptionInfo;->getMncString()Ljava/lang/String;

    move-result-object v1

    .line 237
    invoke-direct {p0, v2, v1}, Lcom/android/server/uwb/UwbCountryCode;->shouldOverrideCountryCodeForMccMnc(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_2e
    const/4 p0, 0x0

    return p0
.end method

.method private startFusedLocationManager()V
    .registers 10

    .line 407
    iget-boolean v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mFusedLocationProviderActive:Z

    if-nez v0, :cond_30

    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 408
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/DeviceConfigFacade;->isFusedCountryCodeProviderEnabled()Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_30

    .line 411
    :cond_11
    const-string v0, "UwbCountryCode"

    const-string v1, "Start Fused Country Code Resolver"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 412
    iget-object v2, p0, Lcom/android/server/uwb/UwbCountryCode;->mLocationManager:Landroid/location/LocationManager;

    iget-object v7, p0, Lcom/android/server/uwb/UwbCountryCode;->mFusedLocationListener:Landroid/location/LocationListener;

    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 414
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getUwbServiceLooper()Landroid/os/Looper;

    move-result-object v8

    .line 412
    const-string v3, "fused"

    const-wide/32 v4, 0xea60

    const v6, 0x459c4000    # 5000.0f

    invoke-virtual/range {v2 .. v8}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;Landroid/os/Looper;)V

    const/4 v0, 0x1

    .line 415
    iput-boolean v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mFusedLocationProviderActive:Z

    :cond_30
    :goto_30
    return-void
.end method

.method private startRetryRequest()V
    .registers 12

    .line 443
    iget-boolean v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mGeocoderRetryTimerActive:Z

    if-eqz v0, :cond_5

    return-void

    .line 445
    :cond_5
    const-string v0, "UwbCountryCode"

    const-string v1, "Starting Geocode Resolver Timer"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 446
    new-instance v0, Lcom/android/server/uwb/UwbCountryCode$3;

    invoke-direct {v0, p0}, Lcom/android/server/uwb/UwbCountryCode$3;-><init>(Lcom/android/server/uwb/UwbCountryCode;)V

    iput-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mRetryTimeoutReceiver:Landroid/content/BroadcastReceiver;

    .line 453
    iget-object v1, p0, Lcom/android/server/uwb/UwbCountryCode;->mContext:Landroid/content/Context;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "com.android.uwb.uwbcountrycode.GEOCODE_RETRY"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 455
    iget-object v4, p0, Lcom/android/server/uwb/UwbCountryCode;->mGeocodeRetryTimer:Landroid/app/AlarmManager;

    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 456
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getElapsedSinceBootMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x1388

    add-long v6, v0, v2

    const-wide/32 v8, 0xea60

    .line 457
    invoke-direct {p0}, Lcom/android/server/uwb/UwbCountryCode;->getRetryTimerBroadcast()Landroid/app/PendingIntent;

    move-result-object v10

    const/4 v5, 0x3

    .line 455
    invoke-virtual/range {v4 .. v10}, Landroid/app/AlarmManager;->setInexactRepeating(IJJLandroid/app/PendingIntent;)V

    const/4 v0, 0x1

    .line 458
    iput-boolean v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mGeocoderRetryTimerActive:Z

    return-void
.end method

.method private stopFusedLocationManager()V
    .registers 3

    .line 420
    iget-boolean v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mFusedLocationProviderActive:Z

    if-eqz v0, :cond_15

    .line 421
    const-string v0, "UwbCountryCode"

    const-string v1, "Stopping Fused Country Code Resolver"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 422
    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mLocationManager:Landroid/location/LocationManager;

    iget-object v1, p0, Lcom/android/server/uwb/UwbCountryCode;->mFusedLocationListener:Landroid/location/LocationListener;

    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V

    const/4 v0, 0x0

    .line 423
    iput-boolean v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mFusedLocationProviderActive:Z

    :cond_15
    return-void
.end method

.method private stopRetryRequest()V
    .registers 3

    .line 463
    iget-boolean v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mGeocoderRetryTimerActive:Z

    if-eqz v0, :cond_1e

    .line 464
    const-string v0, "UwbCountryCode"

    const-string v1, "Stop Geocode Resolver timer"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 465
    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mGeocodeRetryTimer:Landroid/app/AlarmManager;

    invoke-direct {p0}, Lcom/android/server/uwb/UwbCountryCode;->getRetryTimerBroadcast()Landroid/app/PendingIntent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    .line 466
    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/server/uwb/UwbCountryCode;->mRetryTimeoutReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    .line 467
    iput-boolean v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mGeocoderRetryTimerActive:Z

    :cond_1e
    return-void
.end method


# virtual methods
.method public addListener(Lcom/android/server/uwb/UwbCountryCode$CountryCodeChangedListener;)V
    .registers 2

    .line 402
    iget-object p0, p0, Lcom/android/server/uwb/UwbCountryCode;->mListeners:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public declared-synchronized clearCachedCountryCode()V
    .registers 4

    monitor-enter p0

    .line 685
    :try_start_1
    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/DeviceConfigFacade;->isPersistentCacheUseForCountryCodeEnabled()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 686
    const-string v0, "UwbCountryCode"

    const-string v1, "Clearing cached country code"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 687
    iput-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mCachedCountryCode:Ljava/lang/String;

    .line 688
    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getUwbSettingsStore()Lcom/android/server/uwb/UwbSettingsStore;

    move-result-object v0

    sget-object v1, Lcom/android/server/uwb/UwbSettingsStore;->SETTINGS_CACHED_COUNTRY_CODE:Lcom/android/server/uwb/UwbSettingsStore$Key;

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/android/server/uwb/UwbSettingsStore;->put(Lcom/android/server/uwb/UwbSettingsStore$Key;Ljava/lang/Object;)V

    goto :goto_27

    :catchall_25
    move-exception v0

    goto :goto_3c

    .line 691
    :cond_27
    :goto_27
    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    const-string v1, "airplane_mode_on"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/android/server/uwb/UwbInjector;->getGlobalSettingsInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_37

    .line 692
    invoke-direct {p0}, Lcom/android/server/uwb/UwbCountryCode;->stopFusedLocationManager()V

    goto :goto_3a

    .line 694
    :cond_37
    invoke-direct {p0}, Lcom/android/server/uwb/UwbCountryCode;->startFusedLocationManager()V
    :try_end_3a
    .catchall {:try_start_1 .. :try_end_3a} :catchall_25

    .line 696
    :goto_3a
    monitor-exit p0

    return-void

    :goto_3c
    :try_start_3c
    monitor-exit p0
    :try_end_3d
    .catchall {:try_start_3c .. :try_end_3d} :catchall_25

    throw v0
.end method

.method public declared-synchronized clearOverrideCountryCode()V
    .registers 2

    monitor-enter p0

    const/4 v0, 0x0

    .line 677
    :try_start_2
    iput-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mOverrideCountryCode:Ljava/lang/String;

    const/4 v0, 0x1

    .line 678
    invoke-virtual {p0, v0}, Lcom/android/server/uwb/UwbCountryCode;->setCountryCode(Z)Landroid/util/Pair;
    :try_end_8
    .catchall {:try_start_2 .. :try_end_8} :catchall_a

    .line 679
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
    .registers 14

    const-string p1, "mCachedCountryCode: "

    const-string p3, "mCountryCodeUpdatedTimestamp: "

    const-string v0, "mCountryCodeStatus: "

    const-string v1, "mCountryCode: "

    const-string v2, "mLocationCountryTimestamp: "

    const-string v3, "mLocationCountryCode: "

    const-string v4, "mWifiCountryTimestamp: "

    const-string v5, "mWifiCountryCode: "

    const-string v6, "mTelephonyCountryCodeInfoSlot: "

    const-string v7, "mOverrideCountryCode: "

    const-string v8, "DefaultCountryCode(system property): "

    monitor-enter p0

    .line 702
    :try_start_17
    const-string v9, "---- Dump of UwbCountryCode ----"

    invoke-virtual {p2, v9}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 703
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v8, p0, Lcom/android/server/uwb/UwbCountryCode;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 704
    invoke-virtual {v8}, Lcom/android/server/uwb/UwbInjector;->getOemDefaultCountryCode()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 703
    invoke-virtual {p2, v8}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 705
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, p0, Lcom/android/server/uwb/UwbCountryCode;->mOverrideCountryCode:Ljava/lang/String;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p2, v7}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 706
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lcom/android/server/uwb/UwbCountryCode;->mTelephonyCountryCodeInfoPerSlot:Ljava/util/Map;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p2, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 707
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/android/server/uwb/UwbCountryCode;->mWifiCountryCode:Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 708
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/android/server/uwb/UwbCountryCode;->mWifiCountryTimestamp:Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 709
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/android/server/uwb/UwbCountryCode;->mLocationCountryCode:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 710
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/uwb/UwbCountryCode;->mLocationCountryTimestamp:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 711
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/uwb/UwbCountryCode;->mCountryCode:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 712
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 713
    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mCountryCodeStatus:Ljava/util/Optional;

    invoke-virtual {v0}, Ljava/util/Optional;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_ba

    const-string v0, "none"

    goto :goto_c2

    :catchall_b8
    move-exception p1

    goto :goto_f5

    :cond_ba
    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mCountryCodeStatus:Ljava/util/Optional;

    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/Serializable;

    :goto_c2
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 712
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 714
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/uwb/UwbCountryCode;->mCountryCodeUpdatedTimestamp:Ljava/lang/String;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 715
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/android/server/uwb/UwbCountryCode;->mCachedCountryCode:Ljava/lang/String;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 716
    const-string p1, "---- Dump of UwbCountryCode ----"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_f3
    .catchall {:try_start_17 .. :try_end_f3} :catchall_b8

    .line 717
    monitor-exit p0

    return-void

    :goto_f5
    :try_start_f5
    monitor-exit p0
    :try_end_f6
    .catchall {:try_start_f5 .. :try_end_f6} :catchall_b8

    throw p1
.end method

.method public getCountryCode()Ljava/lang/String;
    .registers 1

    .line 634
    iget-object p0, p0, Lcom/android/server/uwb/UwbCountryCode;->mCountryCode:Ljava/lang/String;

    return-object p0
.end method

.method public getCountryCodeStatus()Ljava/util/Optional;
    .registers 1

    .line 643
    iget-object p0, p0, Lcom/android/server/uwb/UwbCountryCode;->mCountryCodeStatus:Ljava/util/Optional;

    return-object p0
.end method

.method public initialize()V
    .registers 13

    .line 295
    const-string v1, "UwbCountryCode"

    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/DeviceConfigFacade;->isPersistentCacheUseForCountryCodeEnabled()Z

    move-result v0

    if-eqz v0, :cond_24

    .line 296
    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getUwbSettingsStore()Lcom/android/server/uwb/UwbSettingsStore;

    move-result-object v0

    sget-object v2, Lcom/android/server/uwb/UwbSettingsStore;->SETTINGS_CACHED_COUNTRY_CODE:Lcom/android/server/uwb/UwbSettingsStore$Key;

    invoke-virtual {v0, v2}, Lcom/android/server/uwb/UwbSettingsStore;->get(Lcom/android/server/uwb/UwbSettingsStore$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 298
    invoke-static {v0}, Lcom/android/server/uwb/UwbCountryCode;->isValid(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_24

    iput-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mCachedCountryCode:Ljava/lang/String;

    .line 300
    :cond_24
    new-instance v0, Landroid/content/IntentFilter;

    const-string v2, "android.telephony.action.NETWORK_COUNTRY_CHANGED"

    invoke-direct {v0, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 301
    invoke-direct {p0}, Lcom/android/server/uwb/UwbCountryCode;->generateOemOverrideMccMncList()V

    .line 302
    iget-object v2, p0, Lcom/android/server/uwb/UwbCountryCode;->mMccMncOemOverrideList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3b

    .line 303
    const-string v2, "android.telephony.action.SIM_CARD_STATE_CHANGED"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 305
    :cond_3b
    iget-object v2, p0, Lcom/android/server/uwb/UwbCountryCode;->mContext:Landroid/content/Context;

    new-instance v3, Lcom/android/server/uwb/UwbCountryCode$1;

    invoke-direct {v3, p0}, Lcom/android/server/uwb/UwbCountryCode$1;-><init>(Lcom/android/server/uwb/UwbCountryCode;)V

    iget-object v4, p0, Lcom/android/server/uwb/UwbCountryCode;->mHandler:Landroid/os/Handler;

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v0, v5, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 339
    :try_start_48
    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v2, "android.hardware.wifi"

    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_78

    .line 340
    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mContext:Landroid/content/Context;

    const-class v2, Landroid/net/wifi/WifiManager;

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    new-instance v2, Lcom/android/x/uwb/com/android/modules/utils/HandlerExecutor;

    iget-object v3, p0, Lcom/android/server/uwb/UwbCountryCode;->mHandler:Landroid/os/Handler;

    invoke-direct {v2, v3}, Lcom/android/x/uwb/com/android/modules/utils/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    new-instance v3, Lcom/android/server/uwb/UwbCountryCode$WifiCountryCodeCallback;

    invoke-direct {v3, p0, v5}, Lcom/android/server/uwb/UwbCountryCode$WifiCountryCodeCallback;-><init>(Lcom/android/server/uwb/UwbCountryCode;Lcom/android/server/uwb/UwbCountryCode-IA;)V

    .line 341
    invoke-virtual {v0, v2, v3}, Landroid/net/wifi/WifiManager;->registerActiveCountryCodeChangedCallback(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$ActiveCountryCodeChangedCallback;)V
    :try_end_6f
    .catch Ljava/lang/SecurityException; {:try_start_48 .. :try_end_6f} :catch_70

    goto :goto_78

    :catch_70
    move-exception v0

    .line 346
    const-string v2, "failed to register WifiCountryCodeCallback"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 347
    iput-object v5, p0, Lcom/android/server/uwb/UwbCountryCode;->mWifiCountryCode:Ljava/lang/String;

    .line 349
    :cond_78
    :goto_78
    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/DeviceConfigFacade;->isLocationUseForCountryCodeEnabled()Z

    move-result v0

    if-eqz v0, :cond_9e

    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 350
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->isGeocoderPresent()Z

    move-result v0

    if-eqz v0, :cond_9e

    .line 351
    iget-object v6, p0, Lcom/android/server/uwb/UwbCountryCode;->mLocationManager:Landroid/location/LocationManager;

    new-instance v11, Lcom/android/server/uwb/UwbCountryCode$$ExternalSyntheticLambda0;

    invoke-direct {v11, p0}, Lcom/android/server/uwb/UwbCountryCode$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/uwb/UwbCountryCode;)V

    const-string v7, "passive"

    const-wide/32 v8, 0x36ee80

    const v10, 0x459c4000    # 5000.0f

    invoke-virtual/range {v6 .. v11}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;)V

    .line 358
    :cond_9e
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Default country code from system property is "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/uwb/UwbCountryCode;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 359
    invoke-virtual {v2}, Lcom/android/server/uwb/UwbInjector;->getOemDefaultCountryCode()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 358
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 360
    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    .line 361
    invoke-virtual {v0}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfoList()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_110

    .line 362
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_110

    .line 364
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v2, Lcom/android/server/uwb/UwbCountryCode$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lcom/android/server/uwb/UwbCountryCode$$ExternalSyntheticLambda1;-><init>()V

    .line 365
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 366
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    .line 367
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_de
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_122

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/lang/Integer;

    .line 370
    :try_start_eb
    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/telephony/TelephonyManager;->getNetworkCountryIso(I)Ljava/lang/String;

    move-result-object v0
    :try_end_f5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_eb .. :try_end_f5} :catch_fd

    .line 375
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-direct {p0, v3, v0, v5}, Lcom/android/server/uwb/UwbCountryCode;->setTelephonyCountryCodeAndLastKnownCountryCode(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_de

    :catch_fd
    move-exception v0

    .line 372
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "Failed to get country code for slot id:"

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_de

    .line 380
    :cond_110
    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getNetworkCountryIso()Ljava/lang/String;

    move-result-object v0

    .line 381
    invoke-static {v0}, Lcom/android/server/uwb/UwbCountryCode;->isValid(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_122

    const v1, 0x7fffffff

    .line 382
    invoke-direct {p0, v1, v0, v5}, Lcom/android/server/uwb/UwbCountryCode;->setTelephonyCountryCodeAndLastKnownCountryCode(ILjava/lang/String;Ljava/lang/String;)V

    .line 386
    :cond_122
    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/DeviceConfigFacade;->isLocationUseForCountryCodeEnabled()Z

    move-result v0

    if-eqz v0, :cond_141

    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 387
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->isGeocoderPresent()Z

    move-result v0

    if-eqz v0, :cond_141

    .line 388
    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mLocationManager:Landroid/location/LocationManager;

    const-string v1, "fused"

    .line 389
    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;

    move-result-object v0

    .line 388
    invoke-direct {p0, v0}, Lcom/android/server/uwb/UwbCountryCode;->setCountryCodeFromGeocodingLocation(Landroid/location/Location;)V

    .line 391
    :cond_141
    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/DeviceConfigFacade;->isLocationUseForCountryCodeEnabled()Z

    move-result v0

    if-eqz v0, :cond_177

    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 392
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->isGeocoderPresent()Z

    move-result v0

    if-eqz v0, :cond_177

    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mCachedCountryCode:Ljava/lang/String;

    invoke-static {v0}, Lcom/android/server/uwb/UwbCountryCode;->isValid(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_177

    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 393
    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/uwb/DeviceConfigFacade;->isPersistentCacheUseForCountryCodeEnabled()Z

    move-result v0

    if-eqz v0, :cond_177

    iget-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    const-string v1, "airplane_mode_on"

    const/4 v2, 0x0

    .line 394
    invoke-virtual {v0, v1, v2}, Lcom/android/server/uwb/UwbInjector;->getGlobalSettingsInt(Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_177

    .line 396
    invoke-direct {p0}, Lcom/android/server/uwb/UwbCountryCode;->startFusedLocationManager()V

    :cond_177
    return-void
.end method

.method public setCountryCode(Z)Landroid/util/Pair;
    .registers 6

    .line 593
    invoke-direct {p0}, Lcom/android/server/uwb/UwbCountryCode;->pickCountryCode()Ljava/lang/String;

    move-result-object v0

    .line 594
    const-string v1, "UwbCountryCode"

    if-nez v0, :cond_f

    .line 595
    const-string v0, "No valid country code, reset to 00"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 596
    const-string v0, "00"

    .line 598
    :cond_f
    invoke-static {v0}, Lcom/android/server/uwb/UwbCountryCode;->isValid(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1b

    .line 599
    invoke-direct {p0}, Lcom/android/server/uwb/UwbCountryCode;->stopFusedLocationManager()V

    .line 600
    invoke-direct {p0}, Lcom/android/server/uwb/UwbCountryCode;->stopRetryRequest()V

    :cond_1b
    if-nez p1, :cond_3b

    .line 602
    iget-object p1, p0, Lcom/android/server/uwb/UwbCountryCode;->mCountryCode:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3b

    .line 603
    const-string p1, "Ignoring already set country code: "

    invoke-virtual {p1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 604
    new-instance p1, Landroid/util/Pair;

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/uwb/UwbCountryCode;->mCountryCode:Ljava/lang/String;

    invoke-direct {p1, v0, p0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1

    .line 606
    :cond_3b
    const-string p1, "setCountryCode to "

    invoke-virtual {p1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 607
    iput-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mCountryCode:Ljava/lang/String;

    .line 608
    iget-object p1, p0, Lcom/android/server/uwb/UwbCountryCode;->mNativeUwbManager:Lcom/android/server/uwb/jni/NativeUwbManager;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/android/server/uwb/jni/NativeUwbManager;->setCountryCode([B)B

    move-result p1

    if-eqz p1, :cond_65

    .line 610
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed to set country code, with status code: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 612
    :cond_65
    invoke-static {}, Ljava/time/LocalDateTime;->now()Ljava/time/LocalDateTime;

    move-result-object v1

    sget-object v2, Lcom/android/server/uwb/UwbCountryCode;->FORMATTER:Ljava/time/format/DateTimeFormatter;

    invoke-virtual {v1, v2}, Ljava/time/LocalDateTime;->format(Ljava/time/format/DateTimeFormatter;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/uwb/UwbCountryCode;->mCountryCodeUpdatedTimestamp:Ljava/lang/String;

    .line 613
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/uwb/UwbCountryCode;->mCountryCodeStatus:Ljava/util/Optional;

    .line 615
    iget-object v1, p0, Lcom/android/server/uwb/UwbCountryCode;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v1}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/uwb/DeviceConfigFacade;->isPersistentCacheUseForCountryCodeEnabled()Z

    move-result v1

    if-eqz v1, :cond_9a

    .line 616
    invoke-static {v0}, Lcom/android/server/uwb/UwbCountryCode;->isValid(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9a

    .line 617
    iput-object v0, p0, Lcom/android/server/uwb/UwbCountryCode;->mCachedCountryCode:Ljava/lang/String;

    .line 618
    iget-object v1, p0, Lcom/android/server/uwb/UwbCountryCode;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v1}, Lcom/android/server/uwb/UwbInjector;->getUwbSettingsStore()Lcom/android/server/uwb/UwbSettingsStore;

    move-result-object v1

    sget-object v2, Lcom/android/server/uwb/UwbSettingsStore;->SETTINGS_CACHED_COUNTRY_CODE:Lcom/android/server/uwb/UwbSettingsStore$Key;

    invoke-virtual {v1, v2, v0}, Lcom/android/server/uwb/UwbSettingsStore;->put(Lcom/android/server/uwb/UwbSettingsStore$Key;Ljava/lang/Object;)V

    .line 622
    :cond_9a
    iget-object p0, p0, Lcom/android/server/uwb/UwbCountryCode;->mListeners:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_a0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/uwb/UwbCountryCode$CountryCodeChangedListener;

    .line 623
    invoke-interface {v1, p1, v0}, Lcom/android/server/uwb/UwbCountryCode$CountryCodeChangedListener;->onCountryCodeChanged(ILjava/lang/String;)V

    goto :goto_a0

    .line 625
    :cond_b0
    new-instance p0, Landroid/util/Pair;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {p0, p1, v0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0
.end method

.method public declared-synchronized setOverrideCountryCode(Ljava/lang/String;)V
    .registers 3

    monitor-enter p0

    .line 664
    :try_start_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 665
    const-string p1, "UwbCountryCode"

    const-string v0, "Fail to override country code becausethe received country code is empty"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_10

    .line 667
    monitor-exit p0

    return-void

    :catchall_10
    move-exception p1

    goto :goto_20

    .line 669
    :cond_12
    :try_start_12
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/UwbCountryCode;->mOverrideCountryCode:Ljava/lang/String;

    const/4 p1, 0x1

    .line 670
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbCountryCode;->setCountryCode(Z)Landroid/util/Pair;
    :try_end_1e
    .catchall {:try_start_12 .. :try_end_1e} :catchall_10

    .line 671
    monitor-exit p0

    return-void

    :goto_20
    :try_start_20
    monitor-exit p0
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_10

    throw p1
.end method
