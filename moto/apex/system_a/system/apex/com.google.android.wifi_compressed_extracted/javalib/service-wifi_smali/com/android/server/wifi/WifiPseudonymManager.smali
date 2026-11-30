.class public final Lcom/android/server/wifi/WifiPseudonymManager;
.super Ljava/lang/Object;
.source "WifiPseudonymManager.java"


# static fields
.field static final RETRY_INTERVALS_FOR_CONNECTION_ERROR:[J

.field static final RETRY_INTERVALS_FOR_SERVER_ERROR:[J

.field private static final SEVEN_DAYS_IN_MILLIS:J

.field static final TEN_MINUTES_IN_MILLIS:J

.field static final TEN_SECONDS_IN_MILLIS:J


# instance fields
.field private final mAlarmManager:Landroid/app/AlarmManager;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field final mLastFailureTimestampArray:Landroid/util/SparseLongArray;

.field private final mNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

.field private final mPendingToRetrieveSet:Ljava/util/Set;

.field private final mPseudonymInfoArray:Landroid/util/SparseArray;

.field private final mPseudonymUpdatingListeners:Ljava/util/Set;

.field final mRetrieveCallback:Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$Callback;

.field private final mRetrieveListenerSparseArray:Landroid/util/SparseArray;

.field private final mRetryTimesArrayForConnectionError:Landroid/util/SparseIntArray;

.field private final mRetryTimesArrayForServerError:Landroid/util/SparseIntArray;

.field private mVerboseLogEnabled:Z

.field private final mWifiContext:Landroid/net/wifi/WifiContext;

.field private final mWifiHandler:Landroid/os/Handler;

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;


# direct methods
.method static bridge synthetic -$$Nest$fgetmClock(Lcom/android/server/wifi/WifiPseudonymManager;)Lcom/android/server/wifi/Clock;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mClock:Lcom/android/server/wifi/Clock;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNetworkCallback(Lcom/android/server/wifi/WifiPseudonymManager;)Landroid/net/ConnectivityManager$NetworkCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPendingToRetrieveSet(Lcom/android/server/wifi/WifiPseudonymManager;)Ljava/util/Set;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mPendingToRetrieveSet:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPseudonymUpdatingListeners(Lcom/android/server/wifi/WifiPseudonymManager;)Ljava/util/Set;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mPseudonymUpdatingListeners:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRetryTimesArrayForConnectionError(Lcom/android/server/wifi/WifiPseudonymManager;)Landroid/util/SparseIntArray;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mRetryTimesArrayForConnectionError:Landroid/util/SparseIntArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRetryTimesArrayForServerError(Lcom/android/server/wifi/WifiPseudonymManager;)Landroid/util/SparseIntArray;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mRetryTimesArrayForServerError:Landroid/util/SparseIntArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiContext(Lcom/android/server/wifi/WifiPseudonymManager;)Landroid/net/wifi/WifiContext;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mWifiContext:Landroid/net/wifi/WifiContext;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiHandler(Lcom/android/server/wifi/WifiPseudonymManager;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mWifiHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/WifiPseudonymManager;)Lcom/android/server/wifi/WifiInjector;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetServerUrl(Lcom/android/server/wifi/WifiPseudonymManager;II)Ljava/lang/String;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiPseudonymManager;->getServerUrl(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mretrieveAllNeededOobPseudonym(Lcom/android/server/wifi/WifiPseudonymManager;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiPseudonymManager;->retrieveAllNeededOobPseudonym()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mscheduleToRetrieveDelayed(Lcom/android/server/wifi/WifiPseudonymManager;IJ)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiPseudonymManager;->scheduleToRetrieveDelayed(IJ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mvlogd(Lcom/android/server/wifi/WifiPseudonymManager;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiPseudonymManager;->vlogd(Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 17

    const-wide/16 v0, 0xa

    .line 63
    invoke-static {v0, v1}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v2

    invoke-virtual {v2}, Ljava/time/Duration;->toMillis()J

    move-result-wide v2

    sput-wide v2, Lcom/android/server/wifi/WifiPseudonymManager;->TEN_SECONDS_IN_MILLIS:J

    .line 64
    invoke-static {v0, v1}, Ljava/time/Duration;->ofMinutes(J)Ljava/time/Duration;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/Duration;->toMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/android/server/wifi/WifiPseudonymManager;->TEN_MINUTES_IN_MILLIS:J

    const-wide/16 v0, 0x7

    .line 67
    invoke-static {v0, v1}, Ljava/time/Duration;->ofDays(J)Ljava/time/Duration;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/Duration;->toMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/android/server/wifi/WifiPseudonymManager;->SEVEN_DAYS_IN_MILLIS:J

    const-wide/16 v0, 0x5

    .line 71
    invoke-static {v0, v1}, Ljava/time/Duration;->ofMinutes(J)Ljava/time/Duration;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/Duration;->toMillis()J

    move-result-wide v0

    const-wide/16 v2, 0xf

    .line 72
    invoke-static {v2, v3}, Ljava/time/Duration;->ofMinutes(J)Ljava/time/Duration;

    move-result-object v2

    invoke-virtual {v2}, Ljava/time/Duration;->toMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x1e

    .line 73
    invoke-static {v4, v5}, Ljava/time/Duration;->ofMinutes(J)Ljava/time/Duration;

    move-result-object v6

    invoke-virtual {v6}, Ljava/time/Duration;->toMillis()J

    move-result-wide v6

    const-wide/16 v8, 0x3c

    .line 74
    invoke-static {v8, v9}, Ljava/time/Duration;->ofMinutes(J)Ljava/time/Duration;

    move-result-object v8

    invoke-virtual {v8}, Ljava/time/Duration;->toMillis()J

    move-result-wide v8

    const-wide/16 v10, 0x78

    .line 75
    invoke-static {v10, v11}, Ljava/time/Duration;->ofMinutes(J)Ljava/time/Duration;

    move-result-object v10

    invoke-virtual {v10}, Ljava/time/Duration;->toMillis()J

    move-result-wide v10

    const/4 v12, 0x5

    new-array v13, v12, [J

    const/4 v14, 0x0

    aput-wide v0, v13, v14

    const/4 v0, 0x1

    aput-wide v2, v13, v0

    const/4 v1, 0x2

    aput-wide v6, v13, v1

    const/4 v2, 0x3

    aput-wide v8, v13, v2

    const/4 v3, 0x4

    aput-wide v10, v13, v3

    sput-object v13, Lcom/android/server/wifi/WifiPseudonymManager;->RETRY_INTERVALS_FOR_SERVER_ERROR:[J

    .line 78
    invoke-static {v4, v5}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v4

    invoke-virtual {v4}, Ljava/time/Duration;->toMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x1

    .line 79
    invoke-static {v6, v7}, Ljava/time/Duration;->ofMinutes(J)Ljava/time/Duration;

    move-result-object v8

    invoke-virtual {v8}, Ljava/time/Duration;->toMillis()J

    move-result-wide v8

    .line 80
    invoke-static {v6, v7}, Ljava/time/Duration;->ofHours(J)Ljava/time/Duration;

    move-result-object v6

    invoke-virtual {v6}, Ljava/time/Duration;->toMillis()J

    move-result-wide v6

    const-wide/16 v10, 0x3

    .line 81
    invoke-static {v10, v11}, Ljava/time/Duration;->ofHours(J)Ljava/time/Duration;

    move-result-object v10

    invoke-virtual {v10}, Ljava/time/Duration;->toMillis()J

    move-result-wide v10

    const-wide/16 v15, 0x9

    .line 82
    invoke-static/range {v15 .. v16}, Ljava/time/Duration;->ofHours(J)Ljava/time/Duration;

    move-result-object v13

    invoke-virtual {v13}, Ljava/time/Duration;->toMillis()J

    move-result-wide v15

    new-array v12, v12, [J

    aput-wide v4, v12, v14

    aput-wide v8, v12, v0

    aput-wide v6, v12, v1

    aput-wide v10, v12, v2

    aput-wide v15, v12, v3

    sput-object v12, Lcom/android/server/wifi/WifiPseudonymManager;->RETRY_INTERVALS_FOR_CONNECTION_ERROR:[J

    return-void
.end method

.method constructor <init>(Landroid/net/wifi/WifiContext;Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/Clock;Landroid/app/AlarmManager;Landroid/os/Looper;)V
    .registers 8

    .line 145
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 89
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mVerboseLogEnabled:Z

    .line 94
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mPseudonymInfoArray:Landroid/util/SparseArray;

    .line 97
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mRetrieveListenerSparseArray:Landroid/util/SparseArray;

    .line 102
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mRetryTimesArrayForServerError:Landroid/util/SparseIntArray;

    .line 103
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mRetryTimesArrayForConnectionError:Landroid/util/SparseIntArray;

    .line 108
    new-instance v0, Landroid/util/SparseLongArray;

    invoke-direct {v0}, Landroid/util/SparseLongArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mLastFailureTimestampArray:Landroid/util/SparseLongArray;

    .line 115
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mPendingToRetrieveSet:Ljava/util/Set;

    .line 117
    new-instance v0, Lcom/android/server/wifi/WifiPseudonymManager$1;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/WifiPseudonymManager$1;-><init>(Lcom/android/server/wifi/WifiPseudonymManager;)V

    iput-object v0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mNetworkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    .line 134
    new-instance v0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveCallback;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveCallback;-><init>(Lcom/android/server/wifi/WifiPseudonymManager;Lcom/android/server/wifi/WifiPseudonymManager-IA;)V

    iput-object v0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mRetrieveCallback:Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$Callback;

    .line 137
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mPseudonymUpdatingListeners:Ljava/util/Set;

    .line 146
    iput-object p1, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mWifiContext:Landroid/net/wifi/WifiContext;

    .line 147
    iput-object p2, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 148
    iput-object p3, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 149
    iput-object p4, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mAlarmManager:Landroid/app/AlarmManager;

    .line 151
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1, p5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mWifiHandler:Landroid/os/Handler;

    return-void
.end method

.method private getPseudonymInfo(I)Ljava/util/Optional;
    .registers 5

    .line 189
    iget-object v0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mPseudonymInfoArray:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/entitlement/PseudonymInfo;

    .line 190
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getPseudonymInfo("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ") = "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiPseudonymManager;->vlogd(Ljava/lang/String;)V

    .line 191
    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    return-object p0
.end method

.method private getServerUrl(II)Ljava/lang/String;
    .registers 3

    .line 412
    iget-object p0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mWifiContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {p0, p1, p2}, Landroid/net/wifi/WifiContext;->getStringResourceWrapper(II)Landroid/net/wifi/WifiStringResourceWrapper;

    move-result-object p0

    .line 413
    const-string p1, ""

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "config_wifiOobPseudonymEntitlementServerUrl"

    invoke-virtual {p0, p2, p1}, Landroid/net/wifi/WifiStringResourceWrapper;->getString(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private maskPseudonym(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 417
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    const/4 v0, 0x7

    if-lt p0, v0, :cond_13

    const/4 p0, 0x0

    invoke-virtual {p1, p0, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const-string p1, "***"

    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_13
    return-object p1
.end method

.method private retrieveAllNeededOobPseudonym()V
    .registers 3

    .line 359
    const-string v0, "retrieveAllNeededOobPseudonym()"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiPseudonymManager;->vlogd(Ljava/lang/String;)V

    .line 360
    iget-object v0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mPendingToRetrieveSet:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 361
    invoke-virtual {p0, v1}, Lcom/android/server/wifi/WifiPseudonymManager;->retrieveOobPseudonymIfNeeded(I)V

    goto :goto_b

    .line 363
    :cond_1f
    iget-object p0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mPendingToRetrieveSet:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    return-void
.end method

.method private scheduleToRetrieveDelayed(IJ)V
    .registers 15

    .line 391
    iget-object v0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mRetrieveListenerSparseArray:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveListener;

    if-nez v0, :cond_14

    .line 393
    new-instance v0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveListener;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveListener;-><init>(Lcom/android/server/wifi/WifiPseudonymManager;I)V

    .line 394
    iget-object v1, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mRetrieveListenerSparseArray:Landroid/util/SparseArray;

    .line 0
    invoke-virtual {v1, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_14
    move-object v9, v0

    .line 396
    iget-object v2, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object v0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 398
    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v0

    add-long v4, v0, p2

    sget-wide v6, Lcom/android/server/wifi/WifiPseudonymManager;->TEN_MINUTES_IN_MILLIS:J

    const-string v8, "WifiPseudonymManager"

    iget-object v10, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mWifiHandler:Landroid/os/Handler;

    const/4 v3, 0x0

    .line 396
    invoke-virtual/range {v2 .. v10}, Landroid/app/AlarmManager;->setWindow(IJJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V

    .line 408
    iget-object p2, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mLastFailureTimestampArray:Landroid/util/SparseLongArray;

    iget-object p0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p0}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v0

    invoke-virtual {p2, p1, v0, v1}, Landroid/util/SparseLongArray;->put(IJ)V

    return-void
.end method

.method private vlogd(Ljava/lang/String;)V
    .registers 3

    .line 428
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mVerboseLogEnabled:Z

    if-nez p0, :cond_5

    return-void

    .line 431
    :cond_5
    const-string p0, "WifiPseudonymManager"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method


# virtual methods
.method public enableStrictConservativePeerModeIfSupported(Landroid/net/wifi/WifiConfiguration;)V
    .registers 3

    .line 298
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-nez v0, :cond_5

    goto :goto_1f

    .line 301
    :cond_5
    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->isAuthenticationSimBased()Z

    move-result v0

    if-eqz v0, :cond_1f

    iget-object p0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    .line 302
    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getWifiCarrierInfoManager()Lcom/android/server/wifi/WifiCarrierInfoManager;

    move-result-object p0

    iget v0, p1, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    .line 303
    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isOobPseudonymFeatureEnabled(I)Z

    move-result p0

    if-eqz p0, :cond_1f

    .line 304
    iget-object p0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/net/wifi/WifiEnterpriseConfig;->setStrictConservativePeerMode(Z)V

    :cond_1f
    :goto_1f
    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 424
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mVerboseLogEnabled:Z

    return-void
.end method

.method public getValidPseudonymInfo(I)Ljava/util/Optional;
    .registers 5

    .line 161
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiPseudonymManager;->getPseudonymInfo(I)Ljava/util/Optional;

    move-result-object v0

    .line 162
    invoke-static {v0}, Lcom/android/server/wifi/NetworkSuggestionNominator$$ExternalSyntheticBackport0;->m(Ljava/util/Optional;)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 163
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p0

    return-object p0

    .line 166
    :cond_f
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/entitlement/PseudonymInfo;

    .line 167
    invoke-virtual {v1}, Lcom/android/server/wifi/entitlement/PseudonymInfo;->hasExpired()Z

    move-result v2

    if-eqz v2, :cond_20

    .line 168
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p0

    return-object p0

    .line 171
    :cond_20
    iget-object p0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getWifiCarrierInfoManager()Lcom/android/server/wifi/WifiCarrierInfoManager;

    move-result-object p0

    .line 174
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getMatchingSubId(I)I

    move-result v2

    .line 173
    invoke-virtual {p0, v2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getSimInfo(I)Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;

    move-result-object p0

    if-nez p0, :cond_32

    const/4 p0, 0x0

    goto :goto_34

    .line 175
    :cond_32
    iget-object p0, p0, Lcom/android/server/wifi/WifiCarrierInfoManager$SimInfo;->imsi:Ljava/lang/String;

    .line 176
    :goto_34
    const-string v2, "WifiPseudonymManager"

    if-nez p0, :cond_4e

    .line 177
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Matched IMSI is null for carrierId "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 178
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p0

    return-object p0

    .line 180
    :cond_4e
    invoke-virtual {v1}, Lcom/android/server/wifi/entitlement/PseudonymInfo;->getImsi()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_6e

    .line 181
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "IMSI doesn\'t match for carrierId "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 182
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p0

    return-object p0

    :cond_6e
    return-object v0
.end method

.method public registerPseudonymUpdatingListener(Lcom/android/server/wifi/WifiPseudonymManager$PseudonymUpdatingListener;)V
    .registers 2

    .line 237
    iget-object p0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mPseudonymUpdatingListeners:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public retrieveOobPseudonymIfNeeded(I)V
    .registers 4

    .line 345
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "retrieveOobPseudonymIfNeeded("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiPseudonymManager;->vlogd(Ljava/lang/String;)V

    .line 346
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiPseudonymManager;->getValidPseudonymInfo(I)Ljava/util/Optional;

    move-result-object v0

    .line 347
    invoke-static {v0}, Lcom/android/server/wifi/NetworkSuggestionNominator$$ExternalSyntheticBackport0;->m(Ljava/util/Optional;)Z

    move-result v1

    if-eqz v1, :cond_26

    const-wide/16 v0, 0x0

    .line 348
    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/WifiPseudonymManager;->scheduleToRetrieveDelayed(IJ)V

    return-void

    .line 350
    :cond_26
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/entitlement/PseudonymInfo;

    invoke-virtual {v0}, Lcom/android/server/wifi/entitlement/PseudonymInfo;->getLttrInMillis()J

    move-result-wide v0

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/WifiPseudonymManager;->scheduleToRetrieveDelayed(IJ)V

    return-void
.end method

.method public retrieveOobPseudonymWithRateLimit(I)V
    .registers 5

    .line 376
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "retrieveOobPseudonymWithRateLimit("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiPseudonymManager;->vlogd(Ljava/lang/String;)V

    .line 377
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiPseudonymManager;->getPseudonymInfo(I)Ljava/util/Optional;

    move-result-object v0

    .line 378
    invoke-static {v0}, Lcom/android/server/wifi/NetworkSuggestionNominator$$ExternalSyntheticBackport0;->m(Ljava/util/Optional;)Z

    move-result v1

    if-eqz v1, :cond_28

    .line 379
    const-string p0, "WifiPseudonymManager"

    const-string p1, "The authentication error only happens when there was already a valid pseudonym before. But now there isn\'t any PseudonymInfo!"

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 383
    :cond_28
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/entitlement/PseudonymInfo;

    invoke-virtual {v0}, Lcom/android/server/wifi/entitlement/PseudonymInfo;->isOldEnoughToRefresh()Z

    move-result v0

    if-eqz v0, :cond_44

    .line 385
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    sget-wide v1, Lcom/android/server/wifi/WifiPseudonymManager;->TEN_SECONDS_IN_MILLIS:J

    long-to-int v1, v1

    .line 386
    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    int-to-long v0, v0

    .line 385
    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/WifiPseudonymManager;->scheduleToRetrieveDelayed(IJ)V

    :cond_44
    return-void
.end method

.method public retrievePseudonymOnFailureTimeoutExpired(I)V
    .registers 8

    .line 219
    iget-object v0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWifiCarrierInfoManager()Lcom/android/server/wifi/WifiCarrierInfoManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isOobPseudonymFeatureEnabled(I)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_34

    .line 222
    :cond_d
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiPseudonymManager;->getValidPseudonymInfo(I)Ljava/util/Optional;

    move-result-object v0

    .line 223
    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_18

    goto :goto_34

    .line 226
    :cond_18
    iget-object v0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mLastFailureTimestampArray:Landroid/util/SparseLongArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseLongArray;->get(I)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_34

    .line 227
    iget-object v4, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mClock:Lcom/android/server/wifi/Clock;

    .line 228
    invoke-virtual {v4}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v4

    sub-long/2addr v4, v0

    sget-wide v0, Lcom/android/server/wifi/WifiPseudonymManager;->SEVEN_DAYS_IN_MILLIS:J

    cmp-long v0, v4, v0

    if-ltz v0, :cond_34

    .line 229
    invoke-direct {p0, p1, v2, v3}, Lcom/android/server/wifi/WifiPseudonymManager;->scheduleToRetrieveDelayed(IJ)V

    :cond_34
    :goto_34
    return-void
.end method

.method public retrievePseudonymOnFailureTimeoutExpired(Landroid/net/wifi/WifiConfiguration;)V
    .registers 3

    .line 206
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-eqz v0, :cond_10

    .line 207
    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->isAuthenticationSimBased()Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_10

    .line 210
    :cond_b
    iget p1, p1, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiPseudonymManager;->retrievePseudonymOnFailureTimeoutExpired(I)V

    :cond_10
    :goto_10
    return-void
.end method

.method public setInBandPseudonym(ILjava/lang/String;)V
    .registers 8

    .line 316
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setInBandPseudonym("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiPseudonymManager;->maskPseudonym(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiPseudonymManager;->vlogd(Ljava/lang/String;)V

    .line 317
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiPseudonymManager;->getPseudonymInfo(I)Ljava/util/Optional;

    move-result-object v0

    .line 318
    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-eqz v1, :cond_49

    .line 319
    new-instance v1, Lcom/android/server/wifi/entitlement/PseudonymInfo;

    .line 320
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/entitlement/PseudonymInfo;

    invoke-virtual {v2}, Lcom/android/server/wifi/entitlement/PseudonymInfo;->getImsi()Ljava/lang/String;

    move-result-object v2

    .line 321
    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/entitlement/PseudonymInfo;

    invoke-virtual {v0}, Lcom/android/server/wifi/entitlement/PseudonymInfo;->getTtlInMillis()J

    move-result-wide v3

    invoke-direct {v1, p2, v2, v3, v4}, Lcom/android/server/wifi/entitlement/PseudonymInfo;-><init>(Ljava/lang/String;Ljava/lang/String;J)V

    .line 319
    invoke-virtual {p0, p1, v1}, Lcom/android/server/wifi/WifiPseudonymManager;->setPseudonymAndScheduleRefresh(ILcom/android/server/wifi/entitlement/PseudonymInfo;)V

    return-void

    .line 323
    :cond_49
    const-string p0, "WifiPseudonymManager"

    const-string p1, "setInBandPseudonym() is called without an existing pseudonym!"

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method setPseudonymAndScheduleRefresh(ILcom/android/server/wifi/entitlement/PseudonymInfo;)V
    .registers 5

    .line 333
    iget-object v0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mPseudonymInfoArray:Landroid/util/SparseArray;

    invoke-virtual {v0, p1, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 334
    invoke-virtual {p2}, Lcom/android/server/wifi/entitlement/PseudonymInfo;->getLttrInMillis()J

    move-result-wide v0

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/WifiPseudonymManager;->scheduleToRetrieveDelayed(IJ)V

    return-void
.end method

.method public unregisterPseudonymUpdatingListener(Lcom/android/server/wifi/WifiPseudonymManager$PseudonymUpdatingListener;)V
    .registers 2

    .line 244
    iget-object p0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mPseudonymUpdatingListeners:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public updateWifiConfiguration(Landroid/net/wifi/WifiConfiguration;)V
    .registers 5

    .line 253
    iget-object v0, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-eqz v0, :cond_b4

    .line 254
    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->isAuthenticationSimBased()Z

    move-result v0

    if-nez v0, :cond_c

    goto/16 :goto_b4

    .line 257
    :cond_c
    iget-object v0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWifiCarrierInfoManager()Lcom/android/server/wifi/WifiCarrierInfoManager;

    move-result-object v0

    iget v1, p1, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    .line 258
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isOobPseudonymFeatureEnabled(I)Z

    move-result v0

    if-nez v0, :cond_1c

    goto/16 :goto_b4

    .line 261
    :cond_1c
    iget-object v0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWifiCarrierInfoManager()Lcom/android/server/wifi/WifiCarrierInfoManager;

    move-result-object v0

    .line 262
    iget v1, p1, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    .line 263
    invoke-virtual {p0, v1}, Lcom/android/server/wifi/WifiPseudonymManager;->getValidPseudonymInfo(I)Ljava/util/Optional;

    move-result-object v1

    .line 264
    invoke-static {v1}, Lcom/android/server/wifi/NetworkSuggestionNominator$$ExternalSyntheticBackport0;->m(Ljava/util/Optional;)Z

    move-result v2

    if-eqz v2, :cond_4b

    .line 265
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "pseudonym is not available, the wifi configuration: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 266
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " can not be updated."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 265
    const-string p1, "WifiPseudonymManager"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 270
    :cond_4b
    invoke-virtual {v1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/entitlement/PseudonymInfo;

    invoke-virtual {v1}, Lcom/android/server/wifi/entitlement/PseudonymInfo;->getPseudonym()Ljava/lang/String;

    move-result-object v1

    .line 272
    invoke-virtual {v0, p1, v1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->decoratePseudonymWith3GppRealm(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 274
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v2}, Landroid/net/wifi/WifiEnterpriseConfig;->getAnonymousIdentity()Ljava/lang/String;

    move-result-object v2

    .line 275
    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_66

    goto :goto_b4

    .line 279
    :cond_66
    iget-object v2, p1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v2, v0}, Landroid/net/wifi/WifiEnterpriseConfig;->setAnonymousIdentity(Ljava/lang/String;)V

    .line 280
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "update pseudonym: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiPseudonymManager;->maskPseudonym(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " for wifi config: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 281
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 280
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiPseudonymManager;->vlogd(Ljava/lang/String;)V

    .line 282
    iget-object v0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getWifiConfigManager()Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v0

    const/16 v1, 0x3f2

    .line 283
    invoke-virtual {v0, p1, v1}, Lcom/android/server/wifi/WifiConfigManager;->addOrUpdateNetwork(Landroid/net/wifi/WifiConfiguration;I)Lcom/android/server/wifi/NetworkUpdateResult;

    .line 284
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v0

    if-eqz v0, :cond_a7

    .line 285
    iget-object p0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getPasspointManager()Lcom/android/server/wifi/hotspot2/PasspointManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointManager;->setAnonymousIdentity(Landroid/net/wifi/WifiConfiguration;)V

    return-void

    .line 286
    :cond_a7
    iget-boolean v0, p1, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    if-eqz v0, :cond_b4

    .line 287
    iget-object p0, p0, Lcom/android/server/wifi/WifiPseudonymManager;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getWifiNetworkSuggestionsManager()Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    move-result-object p0

    .line 288
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->setAnonymousIdentity(Landroid/net/wifi/WifiConfiguration;)V

    :cond_b4
    :goto_b4
    return-void
.end method
