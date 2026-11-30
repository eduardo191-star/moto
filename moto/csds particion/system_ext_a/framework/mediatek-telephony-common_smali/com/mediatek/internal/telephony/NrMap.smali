.class public Lcom/mediatek/internal/telephony/NrMap;
.super Ljava/lang/Object;
.source "NrMap.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/telephony/NrMap$MtkHandler;,
        Lcom/mediatek/internal/telephony/NrMap$CitySQL;,
        Lcom/mediatek/internal/telephony/NrMap$LoadCityFromXml;,
        Lcom/mediatek/internal/telephony/NrMap$Record;
    }
.end annotation


# static fields
.field protected static final blacklist EVENT_REQUEST_LISTENER_UPDATE:I = 0x2

.field protected static final blacklist EVENT_REQUEST_LOCATION_UPDATE:I = 0x1

.field protected static final blacklist EVENT_RESPONSE_SET_NR:I = 0x65

.field protected static final blacklist EVENT_SERVICE_STATE_CHANGE:I = 0xc9

.field private static final blacklist LOCATION_PERMISSION_NAME:Ljava/lang/String; = "android.permission.ACCESS_FINE_LOCATION"

.field private static blacklist NR_AT:Ljava/lang/String; = null

.field private static final blacklist NR_CITY_FILE:Ljava/lang/String; = "system_ext/etc/nr-city.xml"

.field private static final blacklist NR_CITY_SQL_NAME:Ljava/lang/String; = "mtk_nr_city_sql.db"

.field private static blacklist NR_SET_AVAILABLE:Ljava/lang/String;

.field private static blacklist NR_SET_UNAVAILABLE:Ljava/lang/String;

.field private static blacklist NR_SET_UNKNOWN:Ljava/lang/String;

.field private static blacklist loader:Lcom/mediatek/internal/telephony/NrMap$LoadCityFromXml;

.field private static blacklist lock:Ljava/lang/Object;

.field private static blacklist mLock:Ljava/lang/Object;

.field private static blacklist records:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mediatek/internal/telephony/NrMap$Record;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private blacklist LOG_TAG:Ljava/lang/String;

.field private final blacklist NR_MAP_SP_KEY:Ljava/lang/String;

.field private final blacklist NR_MAP_SW_KEY:Ljava/lang/String;

.field private blacklist camp_SA:Z

.field private blacklist city_sql:Lcom/mediatek/internal/telephony/NrMap$CitySQL;

.field private blacklist city_sql_data:Landroid/database/sqlite/SQLiteDatabase;

.field private blacklist current_city:Ljava/lang/String;

.field private blacklist interval_location_update:I

.field private blacklist is_nr_city:Ljava/lang/String;

.field private blacklist listening:Z

.field private final blacklist mCi:Lcom/android/internal/telephony/CommandsInterface;

.field private blacklist mGnssProxyPackageName:Ljava/lang/String;

.field private blacklist mId:I

.field private blacklist mLastPermission:Z

.field private blacklist mLocationListener:Landroid/location/LocationListener;

.field private blacklist mLocationManager:Landroid/location/LocationManager;

.field private blacklist mPackageManager:Landroid/content/pm/PackageManager;

.field private final blacklist mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

.field private blacklist mSS:Landroid/telephony/ServiceState;

.field private blacklist manually_config:I

.field private blacklist manually_set:Z

.field private blacklist min_distance_location_update:I

.field private blacklist min_time_location_update:I

.field private blacklist mtkHandler:Landroid/os/Handler;

.field private blacklist mtkHandlerThread:Landroid/os/HandlerThread;

.field private blacklist signal_update:Z

.field private blacklist started:Z


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetLOG_TAG(Lcom/mediatek/internal/telephony/NrMap;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/NrMap;->LOG_TAG:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetNR_MAP_SP_KEY(Lcom/mediatek/internal/telephony/NrMap;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/NrMap;->NR_MAP_SP_KEY:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetNR_MAP_SW_KEY(Lcom/mediatek/internal/telephony/NrMap;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/NrMap;->NR_MAP_SW_KEY:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetcamp_SA(Lcom/mediatek/internal/telephony/NrMap;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/mediatek/internal/telephony/NrMap;->camp_SA:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetcity_sql(Lcom/mediatek/internal/telephony/NrMap;)Lcom/mediatek/internal/telephony/NrMap$CitySQL;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/NrMap;->city_sql:Lcom/mediatek/internal/telephony/NrMap$CitySQL;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetcity_sql_data(Lcom/mediatek/internal/telephony/NrMap;)Landroid/database/sqlite/SQLiteDatabase;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/NrMap;->city_sql_data:Landroid/database/sqlite/SQLiteDatabase;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetinterval_location_update(Lcom/mediatek/internal/telephony/NrMap;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/internal/telephony/NrMap;->interval_location_update:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetlistening(Lcom/mediatek/internal/telephony/NrMap;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/mediatek/internal/telephony/NrMap;->listening:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmLocationListener(Lcom/mediatek/internal/telephony/NrMap;)Landroid/location/LocationListener;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/NrMap;->mLocationListener:Landroid/location/LocationListener;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmLocationManager(Lcom/mediatek/internal/telephony/NrMap;)Landroid/location/LocationManager;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/NrMap;->mLocationManager:Landroid/location/LocationManager;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPhone(Lcom/mediatek/internal/telephony/NrMap;)Lcom/android/internal/telephony/GsmCdmaPhone;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/NrMap;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSS(Lcom/mediatek/internal/telephony/NrMap;)Landroid/telephony/ServiceState;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/NrMap;->mSS:Landroid/telephony/ServiceState;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmanually_set(Lcom/mediatek/internal/telephony/NrMap;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/mediatek/internal/telephony/NrMap;->manually_set:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmtkHandler(Lcom/mediatek/internal/telephony/NrMap;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/NrMap;->mtkHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetsignal_update(Lcom/mediatek/internal/telephony/NrMap;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/mediatek/internal/telephony/NrMap;->signal_update:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetstarted(Lcom/mediatek/internal/telephony/NrMap;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/mediatek/internal/telephony/NrMap;->started:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputcamp_SA(Lcom/mediatek/internal/telephony/NrMap;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/NrMap;->camp_SA:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputcity_sql_data(Lcom/mediatek/internal/telephony/NrMap;Landroid/database/sqlite/SQLiteDatabase;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/internal/telephony/NrMap;->city_sql_data:Landroid/database/sqlite/SQLiteDatabase;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputcurrent_city(Lcom/mediatek/internal/telephony/NrMap;Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/internal/telephony/NrMap;->current_city:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputlistening(Lcom/mediatek/internal/telephony/NrMap;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/NrMap;->listening:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmSS(Lcom/mediatek/internal/telephony/NrMap;Landroid/telephony/ServiceState;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/internal/telephony/NrMap;->mSS:Landroid/telephony/ServiceState;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputsignal_update(Lcom/mediatek/internal/telephony/NrMap;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/NrMap;->signal_update:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mcheckLocationProxyAppPermission(Lcom/mediatek/internal/telephony/NrMap;)Z
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/NrMap;->checkLocationProxyAppPermission()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$mgetAddByLocation(Lcom/mediatek/internal/telephony/NrMap;DD)Landroid/location/Address;
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mediatek/internal/telephony/NrMap;->getAddByLocation(DD)Landroid/location/Address;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$msetNrCity(Lcom/mediatek/internal/telephony/NrMap;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/NrMap;->setNrCity(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mstartPassiveLocationListener(Lcom/mediatek/internal/telephony/NrMap;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/NrMap;->startPassiveLocationListener()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mstartSingleLocationUpdate(Lcom/mediatek/internal/telephony/NrMap;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/NrMap;->startSingleLocationUpdate()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetNR_SET_AVAILABLE()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/mediatek/internal/telephony/NrMap;->NR_SET_AVAILABLE:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetNR_SET_UNAVAILABLE()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/mediatek/internal/telephony/NrMap;->NR_SET_UNAVAILABLE:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetNR_SET_UNKNOWN()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/mediatek/internal/telephony/NrMap;->NR_SET_UNKNOWN:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetlock()Ljava/lang/Object;
    .registers 1

    sget-object v0, Lcom/mediatek/internal/telephony/NrMap;->lock:Ljava/lang/Object;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetmLock()Ljava/lang/Object;
    .registers 1

    sget-object v0, Lcom/mediatek/internal/telephony/NrMap;->mLock:Ljava/lang/Object;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetrecords()Ljava/util/ArrayList;
    .registers 1

    sget-object v0, Lcom/mediatek/internal/telephony/NrMap;->records:Ljava/util/ArrayList;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 104
    const-string v0, "AT+EGMC=1,\"5g_available\","

    sput-object v0, Lcom/mediatek/internal/telephony/NrMap;->NR_AT:Ljava/lang/String;

    .line 105
    const-string v0, "0"

    sput-object v0, Lcom/mediatek/internal/telephony/NrMap;->NR_SET_UNAVAILABLE:Ljava/lang/String;

    .line 106
    const-string v0, "1"

    sput-object v0, Lcom/mediatek/internal/telephony/NrMap;->NR_SET_AVAILABLE:Ljava/lang/String;

    .line 107
    const-string v0, "2"

    sput-object v0, Lcom/mediatek/internal/telephony/NrMap;->NR_SET_UNKNOWN:Ljava/lang/String;

    .line 112
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/internal/telephony/NrMap;->loader:Lcom/mediatek/internal/telephony/NrMap$LoadCityFromXml;

    .line 127
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/internal/telephony/NrMap;->mLock:Ljava/lang/Object;

    .line 178
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/mediatek/internal/telephony/NrMap;->records:Ljava/util/ArrayList;

    .line 253
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/internal/telephony/NrMap;->lock:Ljava/lang/Object;

    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/GsmCdmaPhone;Lcom/android/internal/telephony/CommandsInterface;)V
    .registers 10
    .param p1, "phone"    # Lcom/android/internal/telephony/GsmCdmaPhone;
    .param p2, "ci"    # Lcom/android/internal/telephony/CommandsInterface;

    .line 348
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 92
    const-string v0, "NrMap"

    iput-object v0, p0, Lcom/mediatek/internal/telephony/NrMap;->LOG_TAG:Ljava/lang/String;

    .line 122
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/NrMap;->started:Z

    .line 123
    const v1, 0x1b7740

    iput v1, p0, Lcom/mediatek/internal/telephony/NrMap;->interval_location_update:I

    .line 124
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/NrMap;->listening:Z

    .line 125
    iput v0, p0, Lcom/mediatek/internal/telephony/NrMap;->min_time_location_update:I

    .line 126
    iput v0, p0, Lcom/mediatek/internal/telephony/NrMap;->min_distance_location_update:I

    .line 132
    const-string v1, ""

    iput-object v1, p0, Lcom/mediatek/internal/telephony/NrMap;->is_nr_city:Ljava/lang/String;

    .line 133
    const-string v2, "n/a"

    iput-object v2, p0, Lcom/mediatek/internal/telephony/NrMap;->current_city:Ljava/lang/String;

    .line 135
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/mediatek/internal/telephony/NrMap;->mSS:Landroid/telephony/ServiceState;

    .line 136
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/NrMap;->camp_SA:Z

    .line 138
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/NrMap;->manually_set:Z

    .line 139
    const/4 v3, -0x1

    iput v3, p0, Lcom/mediatek/internal/telephony/NrMap;->manually_config:I

    .line 141
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/NrMap;->signal_update:Z

    .line 143
    iput v3, p0, Lcom/mediatek/internal/telephony/NrMap;->mId:I

    .line 149
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/NrMap;->mLastPermission:Z

    .line 580
    new-instance v3, Lcom/mediatek/internal/telephony/NrMap$1;

    invoke-direct {v3, p0}, Lcom/mediatek/internal/telephony/NrMap$1;-><init>(Lcom/mediatek/internal/telephony/NrMap;)V

    iput-object v3, p0, Lcom/mediatek/internal/telephony/NrMap;->mLocationListener:Landroid/location/LocationListener;

    .line 349
    iput-object p1, p0, Lcom/mediatek/internal/telephony/NrMap;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    .line 350
    iget-object v3, p0, Lcom/mediatek/internal/telephony/NrMap;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/GsmCdmaPhone;->getPhoneId()I

    move-result v3

    iput v3, p0, Lcom/mediatek/internal/telephony/NrMap;->mId:I

    .line 351
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/mediatek/internal/telephony/NrMap;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/mediatek/internal/telephony/NrMap;->mId:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/mediatek/internal/telephony/NrMap;->LOG_TAG:Ljava/lang/String;

    .line 352
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "nr_map_sp_key-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/mediatek/internal/telephony/NrMap;->mId:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/mediatek/internal/telephony/NrMap;->NR_MAP_SP_KEY:Ljava/lang/String;

    .line 353
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "nr_map_sw_key-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/mediatek/internal/telephony/NrMap;->mId:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/mediatek/internal/telephony/NrMap;->NR_MAP_SW_KEY:Ljava/lang/String;

    .line 354
    iput-object p2, p0, Lcom/mediatek/internal/telephony/NrMap;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    .line 356
    new-instance v3, Landroid/os/HandlerThread;

    const-string v4, "MtkNrMapThread"

    invoke-direct {v3, v4}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v3, p0, Lcom/mediatek/internal/telephony/NrMap;->mtkHandlerThread:Landroid/os/HandlerThread;

    .line 357
    iget-object v3, p0, Lcom/mediatek/internal/telephony/NrMap;->mtkHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v3}, Landroid/os/HandlerThread;->start()V

    .line 358
    new-instance v3, Lcom/mediatek/internal/telephony/NrMap$MtkHandler;

    iget-object v4, p0, Lcom/mediatek/internal/telephony/NrMap;->mtkHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v4}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, p0, v4}, Lcom/mediatek/internal/telephony/NrMap$MtkHandler;-><init>(Lcom/mediatek/internal/telephony/NrMap;Landroid/os/Looper;)V

    iput-object v3, p0, Lcom/mediatek/internal/telephony/NrMap;->mtkHandler:Landroid/os/Handler;

    .line 359
    iget-object v3, p0, Lcom/mediatek/internal/telephony/NrMap;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/GsmCdmaPhone;->getContext()Landroid/content/Context;

    move-result-object v3

    .line 360
    .local v3, "context":Landroid/content/Context;
    const-string v4, "location"

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/location/LocationManager;

    iput-object v4, p0, Lcom/mediatek/internal/telephony/NrMap;->mLocationManager:Landroid/location/LocationManager;

    .line 361
    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    iput-object v4, p0, Lcom/mediatek/internal/telephony/NrMap;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 362
    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/NrMap;->loadProxyNameFromCarrierConfig(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/mediatek/internal/telephony/NrMap;->mGnssProxyPackageName:Ljava/lang/String;

    .line 363
    iget-object v4, p0, Lcom/mediatek/internal/telephony/NrMap;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "mGnssProxyPackageName from carrierConfig: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/mediatek/internal/telephony/NrMap;->mGnssProxyPackageName:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 365
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/NrMap;->enableAggressiveUpdate(Z)V

    .line 366
    new-instance v4, Lcom/mediatek/internal/telephony/NrMap$CitySQL;

    invoke-direct {v4, p0, v3}, Lcom/mediatek/internal/telephony/NrMap$CitySQL;-><init>(Lcom/mediatek/internal/telephony/NrMap;Landroid/content/Context;)V

    iput-object v4, p0, Lcom/mediatek/internal/telephony/NrMap;->city_sql:Lcom/mediatek/internal/telephony/NrMap$CitySQL;

    .line 367
    sget-object v4, Lcom/mediatek/internal/telephony/NrMap;->loader:Lcom/mediatek/internal/telephony/NrMap$LoadCityFromXml;

    if-nez v4, :cond_fa

    .line 368
    new-instance v4, Lcom/mediatek/internal/telephony/NrMap$LoadCityFromXml;

    invoke-direct {v4, p0, v2}, Lcom/mediatek/internal/telephony/NrMap$LoadCityFromXml;-><init>(Lcom/mediatek/internal/telephony/NrMap;Lcom/mediatek/internal/telephony/NrMap$LoadCityFromXml-IA;)V

    sput-object v4, Lcom/mediatek/internal/telephony/NrMap;->loader:Lcom/mediatek/internal/telephony/NrMap$LoadCityFromXml;

    .line 369
    sget-object v4, Lcom/mediatek/internal/telephony/NrMap;->loader:Lcom/mediatek/internal/telephony/NrMap$LoadCityFromXml;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Lcom/mediatek/internal/telephony/NrMap$LoadCityFromXml;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 371
    :cond_fa
    sget-object v1, Lcom/mediatek/internal/telephony/NrMap;->NR_SET_UNKNOWN:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/NrMap;->setNrCity(Ljava/lang/String;)V

    .line 372
    iget-object v1, p0, Lcom/mediatek/internal/telephony/NrMap;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    iget-object v4, p0, Lcom/mediatek/internal/telephony/NrMap;->mtkHandler:Landroid/os/Handler;

    const/16 v5, 0xc9

    invoke-virtual {v1, v4, v5, v2}, Lcom/android/internal/telephony/GsmCdmaPhone;->registerForServiceStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 374
    iget-object v1, p0, Lcom/mediatek/internal/telephony/NrMap;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/GsmCdmaPhone;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/NrMap;->NR_MAP_SP_KEY:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/NrMap;->NR_MAP_SW_KEY:Ljava/lang/String;

    .line 375
    const-string v2, "0"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 376
    .local v0, "set":Ljava/lang/String;
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/NrMap;->checkLocationProxyAppPermission()Z

    move-result v1

    .line 377
    .local v1, "permission":Z
    iget-object v2, p0, Lcom/mediatek/internal/telephony/NrMap;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "NrMap set="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " permission="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 378
    const-string v2, "1"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_152

    if-eqz v1, :cond_152

    .line 379
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/NrMap;->listening:Z

    .line 380
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/NrMap;->startSingleLocationUpdate()V

    .line 382
    :cond_152
    return-void
.end method

.method private blacklist checkLocationProxyAppPermission()Z
    .registers 5

    .line 752
    iget-object v0, p0, Lcom/mediatek/internal/telephony/NrMap;->mGnssProxyPackageName:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/NrMap;->isPackageInstalled(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_35

    .line 753
    iget-object v0, p0, Lcom/mediatek/internal/telephony/NrMap;->mGnssProxyPackageName:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/NrMap;->hasLocationPermission(Ljava/lang/String;)Z

    move-result v0

    .line 754
    .local v0, "proxyAppLocationGranted":Z
    iget-object v1, p0, Lcom/mediatek/internal/telephony/NrMap;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "proxyApp = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/internal/telephony/NrMap;->mGnssProxyPackageName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " proxyAppLocationGranted = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 756
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/NrMap;->mLastPermission:Z

    .line 757
    return v0

    .line 759
    .end local v0    # "proxyAppLocationGranted":Z
    :cond_35
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/NrMap;->mLastPermission:Z

    .line 760
    return v0
.end method

.method private blacklist getAddByLocation(DD)Landroid/location/Address;
    .registers 12
    .param p1, "latitude"    # D
    .param p3, "longitude"    # D

    .line 546
    const/4 v0, 0x0

    .line 548
    .local v0, "lstAddress":Ljava/util/List;, "Ljava/util/List<Landroid/location/Address;>;"
    :try_start_1
    new-instance v1, Landroid/location/Geocoder;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/NrMap;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/GsmCdmaPhone;->getContext()Landroid/content/Context;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v1, v2, v3}, Landroid/location/Geocoder;-><init>(Landroid/content/Context;Ljava/util/Locale;)V

    .line 549
    .local v1, "geocoder":Landroid/location/Geocoder;
    const/4 v6, 0x1

    move-wide v2, p1

    move-wide v4, p3

    invoke-virtual/range {v1 .. v6}, Landroid/location/Geocoder;->getFromLocation(DDI)Ljava/util/List;

    move-result-object v2
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_15} :catch_17

    move-object v0, v2

    .line 552
    .end local v1    # "geocoder":Landroid/location/Geocoder;
    goto :goto_30

    .line 550
    :catch_17
    move-exception v1

    .line 551
    .local v1, "e":Ljava/lang/Exception;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/NrMap;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "geocoder.getFromLocation throw exception:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 554
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_30
    if-eqz v0, :cond_41

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_39

    goto :goto_41

    .line 559
    :cond_39
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/location/Address;

    .line 562
    .local v1, "address":Landroid/location/Address;
    return-object v1

    .line 555
    .end local v1    # "address":Landroid/location/Address;
    :cond_41
    :goto_41
    iget-object v1, p0, Lcom/mediatek/internal/telephony/NrMap;->LOG_TAG:Ljava/lang/String;

    const-string v2, "getGeoLocationFromLatLong: get empty address"

    invoke-static {v1, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 556
    const/4 v1, 0x0

    return-object v1
.end method

.method private blacklist getDoubleFromProperty(Ljava/lang/String;)D
    .registers 5
    .param p1, "s"    # Ljava/lang/String;

    .line 539
    :try_start_0
    invoke-static {p1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_8} :catch_9

    return-wide v0

    .line 540
    :catch_9
    move-exception v0

    .line 541
    .local v0, "e":Ljava/lang/Exception;
    const-wide/16 v1, 0x0

    return-wide v1
.end method

.method private blacklist hasLocationPermission(Ljava/lang/String;)Z
    .registers 4
    .param p1, "pkgName"    # Ljava/lang/String;

    .line 747
    iget-object v0, p0, Lcom/mediatek/internal/telephony/NrMap;->mPackageManager:Landroid/content/pm/PackageManager;

    const-string v1, "android.permission.ACCESS_FINE_LOCATION"

    invoke-virtual {v0, v1, p1}, Landroid/content/pm/PackageManager;->checkPermission(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method private blacklist isPackageInstalled(Ljava/lang/String;)Z
    .registers 4
    .param p1, "packagename"    # Ljava/lang/String;

    .line 739
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lcom/mediatek/internal/telephony/NrMap;->mPackageManager:Landroid/content/pm/PackageManager;

    invoke-virtual {v1, p1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_6
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_6} :catch_8

    .line 740
    const/4 v0, 0x1

    return v0

    .line 741
    :catch_8
    move-exception v1

    .line 742
    .local v1, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    return v0
.end method

.method private blacklist loadProxyNameFromCarrierConfig(Landroid/content/Context;)Ljava/lang/String;
    .registers 10
    .param p1, "sContext"    # Landroid/content/Context;

    .line 765
    nop

    .line 766
    const-string v0, "carrier_config"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/CarrierConfigManager;

    .line 767
    .local v0, "configManager":Landroid/telephony/CarrierConfigManager;
    const-string v1, ""

    if-nez v0, :cond_e

    .line 768
    return-object v1

    .line 771
    :cond_e
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v2

    .line 772
    .local v2, "ddSubId":I
    invoke-static {v2}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v3

    if-eqz v3, :cond_1d

    .line 773
    invoke-virtual {v0, v2}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v3

    goto :goto_1e

    :cond_1d
    const/4 v3, 0x0

    .line 774
    .local v3, "configs":Landroid/os/PersistableBundle;
    :goto_1e
    if-nez v3, :cond_2b

    .line 775
    iget-object v4, p0, Lcom/mediatek/internal/telephony/NrMap;->LOG_TAG:Ljava/lang/String;

    const-string v5, "SIM not ready, use default carrier config."

    invoke-static {v4, v5}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 776
    invoke-static {}, Landroid/telephony/CarrierConfigManager;->getDefaultConfig()Landroid/os/PersistableBundle;

    move-result-object v3

    .line 779
    :cond_2b
    const-string v4, "gps.nfw_proxy_apps"

    invoke-virtual {v3, v4}, Landroid/os/PersistableBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 780
    .local v4, "value":Ljava/lang/String;
    iget-object v5, p0, Lcom/mediatek/internal/telephony/NrMap;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "gps.nfw_proxy_apps: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 781
    if-eqz v4, :cond_5b

    .line 782
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v5, " "

    invoke-virtual {v1, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 784
    .local v1, "strings":[Ljava/lang/String;
    const/4 v5, 0x0

    aget-object v5, v1, v5

    return-object v5

    .line 786
    .end local v1    # "strings":[Ljava/lang/String;
    :cond_5b
    return-object v1
.end method

.method private blacklist nrSetToString(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .param p1, "setting"    # Ljava/lang/String;

    .line 385
    const-string v0, "0"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string v0, "NR_SET_UNAVAILABLE"

    return-object v0

    .line 386
    :cond_b
    const-string v0, "1"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    const-string v0, "NR_SET_AVAILABLE"

    return-object v0

    .line 387
    :cond_16
    const-string v0, "NR_SET_UNKNOWN"

    return-object v0
.end method

.method private blacklist setNrCity(Ljava/lang/String;)V
    .registers 7
    .param p1, "setting"    # Ljava/lang/String;

    .line 391
    const/4 v0, 0x0

    .line 392
    .local v0, "isNrCity":Ljava/lang/String;
    sget-object v1, Lcom/mediatek/internal/telephony/NrMap;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 393
    :try_start_4
    new-instance v2, Ljava/lang/String;

    iget-object v3, p0, Lcom/mediatek/internal/telephony/NrMap;->is_nr_city:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    move-object v0, v2

    .line 394
    monitor-exit v1
    :try_end_d
    .catchall {:try_start_4 .. :try_end_d} :catchall_5b

    .line 395
    iget-object v1, p0, Lcom/mediatek/internal/telephony/NrMap;->mtkHandler:Landroid/os/Handler;

    const/16 v2, 0x65

    invoke-virtual {v1, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    .line 397
    .local v2, "result":Landroid/os/Message;
    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_51

    .line 398
    iget-object v1, p0, Lcom/mediatek/internal/telephony/NrMap;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "notify MD about NR city "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 399
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/mediatek/internal/telephony/NrMap;->NR_AT:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 400
    .local v1, "at":Ljava/lang/String;
    iget-object v3, p0, Lcom/mediatek/internal/telephony/NrMap;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v3, Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->invokeOemRilRequestRaw([BLandroid/os/Message;)V

    .line 402
    .end local v1    # "at":Ljava/lang/String;
    :cond_51
    sget-object v3, Lcom/mediatek/internal/telephony/NrMap;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 403
    :try_start_54
    iput-object v0, p0, Lcom/mediatek/internal/telephony/NrMap;->is_nr_city:Ljava/lang/String;

    .line 404
    monitor-exit v3

    .line 405
    return-void

    .line 404
    :catchall_58
    move-exception v1

    monitor-exit v3
    :try_end_5a
    .catchall {:try_start_54 .. :try_end_5a} :catchall_58

    throw v1

    .line 394
    .end local v2    # "result":Landroid/os/Message;
    :catchall_5b
    move-exception v2

    :try_start_5c
    monitor-exit v1
    :try_end_5d
    .catchall {:try_start_5c .. :try_end_5d} :catchall_5b

    throw v2
.end method

.method private blacklist startPassiveLocationListener()V
    .registers 9

    .line 573
    iget-object v0, p0, Lcom/mediatek/internal/telephony/NrMap;->LOG_TAG:Ljava/lang/String;

    const-string v1, "startPassiveLocationListener"

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 574
    iget-object v2, p0, Lcom/mediatek/internal/telephony/NrMap;->mLocationManager:Landroid/location/LocationManager;

    iget v0, p0, Lcom/mediatek/internal/telephony/NrMap;->min_time_location_update:I

    int-to-long v4, v0

    iget v0, p0, Lcom/mediatek/internal/telephony/NrMap;->min_distance_location_update:I

    int-to-float v6, v0

    iget-object v7, p0, Lcom/mediatek/internal/telephony/NrMap;->mLocationListener:Landroid/location/LocationListener;

    const-string v3, "passive"

    invoke-virtual/range {v2 .. v7}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;)V

    .line 578
    return-void
.end method

.method private blacklist startSingleLocationUpdate()V
    .registers 5

    .line 566
    iget-object v0, p0, Lcom/mediatek/internal/telephony/NrMap;->LOG_TAG:Ljava/lang/String;

    const-string v1, "startSingleLocationUpdate"

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 567
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/NrMap;->signal_update:Z

    .line 568
    iget-object v0, p0, Lcom/mediatek/internal/telephony/NrMap;->mLocationManager:Landroid/location/LocationManager;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/NrMap;->mLocationListener:Landroid/location/LocationListener;

    const/4 v2, 0x0

    const-string v3, "network"

    invoke-virtual {v0, v3, v1, v2}, Landroid/location/LocationManager;->requestSingleUpdate(Ljava/lang/String;Landroid/location/LocationListener;Landroid/os/Looper;)V

    .line 570
    return-void
.end method


# virtual methods
.method public blacklist enableAggressiveUpdate(Z)V
    .registers 8
    .param p1, "sw"    # Z

    .line 435
    const/4 v0, 0x0

    .line 436
    .local v0, "start":Z
    const/4 v1, 0x0

    .line 437
    .local v1, "interval":I
    sget-object v2, Lcom/mediatek/internal/telephony/NrMap;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 438
    :try_start_5
    iget-boolean v3, p0, Lcom/mediatek/internal/telephony/NrMap;->started:Z

    move v0, v3

    .line 439
    iget v3, p0, Lcom/mediatek/internal/telephony/NrMap;->interval_location_update:I

    move v1, v3

    .line 440
    monitor-exit v2
    :try_end_c
    .catchall {:try_start_5 .. :try_end_c} :catchall_57

    .line 441
    iget-object v2, p0, Lcom/mediatek/internal/telephony/NrMap;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "swtichNrMap="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " listening="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 442
    if-eqz p1, :cond_49

    .line 443
    if-nez v0, :cond_56

    .line 444
    sget-object v2, Lcom/mediatek/internal/telephony/NrMap;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 445
    const/4 v3, 0x1

    :try_start_36
    iput-boolean v3, p0, Lcom/mediatek/internal/telephony/NrMap;->started:Z

    .line 446
    monitor-exit v2
    :try_end_39
    .catchall {:try_start_36 .. :try_end_39} :catchall_46

    .line 447
    iget-object v2, p0, Lcom/mediatek/internal/telephony/NrMap;->mtkHandler:Landroid/os/Handler;

    iget-object v4, p0, Lcom/mediatek/internal/telephony/NrMap;->mtkHandler:Landroid/os/Handler;

    .line 448
    invoke-virtual {v4, v3}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v3

    int-to-long v4, v1

    .line 447
    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_56

    .line 446
    :catchall_46
    move-exception v3

    :try_start_47
    monitor-exit v2
    :try_end_48
    .catchall {:try_start_47 .. :try_end_48} :catchall_46

    throw v3

    .line 452
    :cond_49
    if-eqz v0, :cond_56

    .line 453
    sget-object v2, Lcom/mediatek/internal/telephony/NrMap;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 454
    const/4 v3, 0x0

    :try_start_4f
    iput-boolean v3, p0, Lcom/mediatek/internal/telephony/NrMap;->started:Z

    .line 455
    monitor-exit v2

    goto :goto_56

    :catchall_53
    move-exception v3

    monitor-exit v2
    :try_end_55
    .catchall {:try_start_4f .. :try_end_55} :catchall_53

    throw v3

    .line 458
    :cond_56
    :goto_56
    return-void

    .line 440
    :catchall_57
    move-exception v3

    :try_start_58
    monitor-exit v2
    :try_end_59
    .catchall {:try_start_58 .. :try_end_59} :catchall_57

    throw v3
.end method

.method public blacklist getNrMapStatus()Ljava/lang/String;
    .registers 6

    .line 707
    const/4 v0, 0x0

    .line 708
    .local v0, "isNrCity":Ljava/lang/String;
    const/4 v1, 0x0

    .line 709
    .local v1, "currentCity":Ljava/lang/String;
    sget-object v2, Lcom/mediatek/internal/telephony/NrMap;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 710
    :try_start_5
    new-instance v3, Ljava/lang/String;

    iget-object v4, p0, Lcom/mediatek/internal/telephony/NrMap;->is_nr_city:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    move-object v0, v3

    .line 711
    new-instance v3, Ljava/lang/String;

    iget-object v4, p0, Lcom/mediatek/internal/telephony/NrMap;->current_city:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    move-object v1, v3

    .line 712
    monitor-exit v2
    :try_end_16
    .catchall {:try_start_5 .. :try_end_16} :catchall_61

    .line 713
    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/NrMap;->manually_set:Z

    if-eqz v2, :cond_2b

    .line 714
    iget v2, p0, Lcom/mediatek/internal/telephony/NrMap;->manually_config:I

    packed-switch v2, :pswitch_data_64

    .line 722
    const-string v2, "Unknown manually setting"

    return-object v2

    .line 720
    :pswitch_22
    const-string v2, "Manually_UNKNOWN"

    return-object v2

    .line 718
    :pswitch_25
    const-string v2, "Manually_AVAILABLE"

    return-object v2

    .line 716
    :pswitch_28
    const-string v2, "Manually_UNAVAILABLE"

    return-object v2

    .line 724
    :cond_2b
    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/NrMap;->mLastPermission:Z

    if-nez v2, :cond_32

    .line 725
    const-string v2, "NEED PERMISSION"

    return-object v2

    .line 727
    :cond_32
    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/NrMap;->listening:Z

    if-eqz v2, :cond_5e

    .line 728
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "NR MAP is ON, city="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 729
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/NrMap;->nrSetToString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 728
    return-object v2

    .line 731
    :cond_5e
    const-string v2, "NR MAP is OFF"

    return-object v2

    .line 712
    :catchall_61
    move-exception v3

    :try_start_62
    monitor-exit v2
    :try_end_63
    .catchall {:try_start_62 .. :try_end_63} :catchall_61

    throw v3

    :pswitch_data_64
    .packed-switch 0x0
        :pswitch_28
        :pswitch_25
        :pswitch_22
    .end packed-switch
.end method

.method public blacklist isNrMapEnabled()Z
    .registers 2

    .line 703
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/NrMap;->listening:Z

    return v0
.end method

.method public blacklist manuallySetNrMap(I)V
    .registers 5
    .param p1, "i"    # I

    .line 678
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/NrMap;->manually_set:Z

    .line 679
    iget-object v0, p0, Lcom/mediatek/internal/telephony/NrMap;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "manuallySetNrMap "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " listening="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/NrMap;->listening:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 680
    iput p1, p0, Lcom/mediatek/internal/telephony/NrMap;->manually_config:I

    .line 681
    packed-switch p1, :pswitch_data_4e

    .line 693
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/NrMap;->manually_set:Z

    .line 694
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/internal/telephony/NrMap;->manually_config:I

    .line 695
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/NrMap;->listening:Z

    if-eqz v0, :cond_4c

    .line 696
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/NrMap;->startSingleLocationUpdate()V

    goto :goto_4c

    .line 689
    :pswitch_3a
    sget-object v0, Lcom/mediatek/internal/telephony/NrMap;->NR_SET_UNKNOWN:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/NrMap;->setNrCity(Ljava/lang/String;)V

    .line 690
    goto :goto_4c

    .line 686
    :pswitch_40
    sget-object v0, Lcom/mediatek/internal/telephony/NrMap;->NR_SET_AVAILABLE:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/NrMap;->setNrCity(Ljava/lang/String;)V

    .line 687
    goto :goto_4c

    .line 683
    :pswitch_46
    sget-object v0, Lcom/mediatek/internal/telephony/NrMap;->NR_SET_UNAVAILABLE:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/NrMap;->setNrCity(Ljava/lang/String;)V

    .line 684
    nop

    .line 700
    :cond_4c
    :goto_4c
    return-void

    nop

    :pswitch_data_4e
    .packed-switch 0x0
        :pswitch_46
        :pswitch_40
        :pswitch_3a
    .end packed-switch
.end method

.method public blacklist setAggressiveUpdateInterval(I)V
    .registers 5
    .param p1, "interval"    # I

    .line 461
    iget-object v0, p0, Lcom/mediatek/internal/telephony/NrMap;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setAggressiveUpdateInterval "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 462
    sget-object v0, Lcom/mediatek/internal/telephony/NrMap;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 463
    :try_start_1b
    iput p1, p0, Lcom/mediatek/internal/telephony/NrMap;->interval_location_update:I

    .line 464
    monitor-exit v0

    .line 465
    return-void

    .line 464
    :catchall_1f
    move-exception v1

    monitor-exit v0
    :try_end_21
    .catchall {:try_start_1b .. :try_end_21} :catchall_1f

    throw v1
.end method

.method public blacklist swtichNrMap(Z)V
    .registers 8
    .param p1, "sw"    # Z

    .line 408
    const/4 v0, 0x0

    .line 409
    .local v0, "listen":Z
    sget-object v1, Lcom/mediatek/internal/telephony/NrMap;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 410
    :try_start_4
    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/NrMap;->listening:Z

    move v0, v2

    .line 411
    monitor-exit v1
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_94

    .line 412
    iget-object v1, p0, Lcom/mediatek/internal/telephony/NrMap;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "swtichNrMap="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " listening="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 413
    const/4 v1, 0x2

    const/4 v2, 0x0

    if-eqz p1, :cond_61

    .line 414
    iget-object v3, p0, Lcom/mediatek/internal/telephony/NrMap;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/GsmCdmaPhone;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/NrMap;->NR_MAP_SP_KEY:Ljava/lang/String;

    invoke-virtual {v3, v4, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 415
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/internal/telephony/NrMap;->NR_MAP_SW_KEY:Ljava/lang/String;

    const-string v4, "1"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 416
    if-nez v0, :cond_93

    .line 417
    sget-object v2, Lcom/mediatek/internal/telephony/NrMap;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 418
    const/4 v3, 0x1

    :try_start_4f
    iput-boolean v3, p0, Lcom/mediatek/internal/telephony/NrMap;->listening:Z

    .line 419
    monitor-exit v2
    :try_end_52
    .catchall {:try_start_4f .. :try_end_52} :catchall_5e

    .line 420
    iget-object v2, p0, Lcom/mediatek/internal/telephony/NrMap;->mtkHandler:Landroid/os/Handler;

    iget-object v3, p0, Lcom/mediatek/internal/telephony/NrMap;->mtkHandler:Landroid/os/Handler;

    invoke-virtual {v3, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_93

    .line 419
    :catchall_5e
    move-exception v1

    :try_start_5f
    monitor-exit v2
    :try_end_60
    .catchall {:try_start_5f .. :try_end_60} :catchall_5e

    throw v1

    .line 423
    :cond_61
    iget-object v3, p0, Lcom/mediatek/internal/telephony/NrMap;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/GsmCdmaPhone;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/NrMap;->NR_MAP_SP_KEY:Ljava/lang/String;

    invoke-virtual {v3, v4, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 424
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/NrMap;->NR_MAP_SW_KEY:Ljava/lang/String;

    const-string v5, "0"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 425
    if-eqz v0, :cond_93

    .line 426
    sget-object v3, Lcom/mediatek/internal/telephony/NrMap;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 427
    :try_start_81
    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/NrMap;->listening:Z

    .line 428
    monitor-exit v3
    :try_end_84
    .catchall {:try_start_81 .. :try_end_84} :catchall_90

    .line 429
    iget-object v2, p0, Lcom/mediatek/internal/telephony/NrMap;->mtkHandler:Landroid/os/Handler;

    iget-object v3, p0, Lcom/mediatek/internal/telephony/NrMap;->mtkHandler:Landroid/os/Handler;

    invoke-virtual {v3, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_93

    .line 428
    :catchall_90
    move-exception v1

    :try_start_91
    monitor-exit v3
    :try_end_92
    .catchall {:try_start_91 .. :try_end_92} :catchall_90

    throw v1

    .line 432
    :cond_93
    :goto_93
    return-void

    .line 411
    :catchall_94
    move-exception v2

    :try_start_95
    monitor-exit v1
    :try_end_96
    .catchall {:try_start_95 .. :try_end_96} :catchall_94

    throw v2
.end method
