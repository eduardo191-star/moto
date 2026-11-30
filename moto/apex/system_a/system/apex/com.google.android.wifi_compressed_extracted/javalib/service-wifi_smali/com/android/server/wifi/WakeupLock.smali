.class public Lcom/android/server/wifi/WakeupLock;
.super Ljava/lang/Object;
.source "WakeupLock.java"


# static fields
.field static final CONSECUTIVE_MISSED_SCANS_REQUIRED_TO_EVICT:I = 0x5

.field static final MAX_LOCK_TIME_MILLIS:J = 0x927c0L

.field private static final TAG:Ljava/lang/String; = "WakeupLock"


# instance fields
.field private final mClock:Lcom/android/server/wifi/Clock;

.field private mIsInitialized:Z

.field private mLockTimestamp:J

.field private final mLockedNetworks:Ljava/util/Map;

.field private mNumScans:I

.field private mVerboseLoggingEnabled:Z

.field private final mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

.field private final mWifiWakeMetrics:Lcom/android/server/wifi/WifiWakeMetrics;


# direct methods
.method static bridge synthetic -$$Nest$fgetmLockedNetworks(Lcom/android/server/wifi/WakeupLock;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WakeupLock;->mLockedNetworks:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmIsInitialized(Lcom/android/server/wifi/WakeupLock;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WakeupLock;->mIsInitialized:Z

    return-void
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/WifiWakeMetrics;Lcom/android/server/wifi/Clock;)V
    .registers 5

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WakeupLock;->mLockedNetworks:Ljava/util/Map;

    .line 58
    iput-object p1, p0, Lcom/android/server/wifi/WakeupLock;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 59
    iput-object p2, p0, Lcom/android/server/wifi/WakeupLock;->mWifiWakeMetrics:Lcom/android/server/wifi/WifiWakeMetrics;

    .line 60
    iput-object p3, p0, Lcom/android/server/wifi/WakeupLock;->mClock:Lcom/android/server/wifi/Clock;

    return-void
.end method

.method private addToLock(Ljava/util/Collection;)V
    .registers 5

    .line 149
    iget-boolean v0, p0, Lcom/android/server/wifi/WakeupLock;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_17

    .line 150
    sget-object v0, Lcom/android/server/wifi/WakeupLock;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Initializing lock with networks: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    :cond_17
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :cond_1c
    :goto_1c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/ScanResultMatchInfo;

    .line 156
    iget-object v2, p0, Lcom/android/server/wifi/WakeupLock;->mLockedNetworks:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1c

    .line 157
    iget-object v0, p0, Lcom/android/server/wifi/WakeupLock;->mLockedNetworks:Ljava/util/Map;

    const/4 v2, 0x5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x1

    goto :goto_1c

    :cond_3c
    if-eqz v0, :cond_43

    .line 163
    iget-object p1, p0, Lcom/android/server/wifi/WakeupLock;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    .line 167
    :cond_43
    iget p1, p0, Lcom/android/server/wifi/WakeupLock;->mNumScans:I

    invoke-direct {p0, p1}, Lcom/android/server/wifi/WakeupLock;->maybeSetInitializedByScans(I)V

    return-void
.end method

.method private maybeSetInitializedByScans(I)V
    .registers 5

    .line 91
    iget-boolean v0, p0, Lcom/android/server/wifi/WakeupLock;->mIsInitialized:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x5

    if-lt p1, v0, :cond_42

    const/4 v0, 0x1

    .line 96
    iput-boolean v0, p0, Lcom/android/server/wifi/WakeupLock;->mIsInitialized:Z

    .line 98
    sget-object v0, Lcom/android/server/wifi/WakeupLock;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Lock initialized by handled scans. Scans: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    iget-boolean p1, p0, Lcom/android/server/wifi/WakeupLock;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_35

    .line 100
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "State of lock: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/WakeupLock;->mLockedNetworks:Ljava/util/Map;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    :cond_35
    iget-object p1, p0, Lcom/android/server/wifi/WakeupLock;->mWifiWakeMetrics:Lcom/android/server/wifi/WifiWakeMetrics;

    iget v0, p0, Lcom/android/server/wifi/WakeupLock;->mNumScans:I

    iget-object p0, p0, Lcom/android/server/wifi/WakeupLock;->mLockedNetworks:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    invoke-virtual {p1, v0, p0}, Lcom/android/server/wifi/WifiWakeMetrics;->recordInitializeEvent(II)V

    :cond_42
    return-void
.end method

.method private maybeSetInitializedByTimeout(J)V
    .registers 6

    .line 114
    iget-boolean v0, p0, Lcom/android/server/wifi/WakeupLock;->mIsInitialized:Z

    if-eqz v0, :cond_5

    return-void

    .line 117
    :cond_5
    iget-wide v0, p0, Lcom/android/server/wifi/WakeupLock;->mLockTimestamp:J

    sub-long/2addr p1, v0

    const-wide/32 v0, 0x927c0

    cmp-long v0, p1, v0

    if-lez v0, :cond_52

    const/4 v0, 0x1

    .line 121
    iput-boolean v0, p0, Lcom/android/server/wifi/WakeupLock;->mIsInitialized:Z

    .line 123
    sget-object v0, Lcom/android/server/wifi/WakeupLock;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Lock initialized by timeout. Elapsed time: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    iget p1, p0, Lcom/android/server/wifi/WakeupLock;->mNumScans:I

    if-nez p1, :cond_2e

    .line 125
    const-string p1, "Lock initialized with 0 handled scans!"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    :cond_2e
    iget-boolean p1, p0, Lcom/android/server/wifi/WakeupLock;->mVerboseLoggingEnabled:Z

    if-eqz p1, :cond_45

    .line 128
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "State of lock: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/android/server/wifi/WakeupLock;->mLockedNetworks:Ljava/util/Map;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    :cond_45
    iget-object p1, p0, Lcom/android/server/wifi/WakeupLock;->mWifiWakeMetrics:Lcom/android/server/wifi/WifiWakeMetrics;

    iget p2, p0, Lcom/android/server/wifi/WakeupLock;->mNumScans:I

    iget-object p0, p0, Lcom/android/server/wifi/WakeupLock;->mLockedNetworks:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    invoke-virtual {p1, p2, p0}, Lcom/android/server/wifi/WifiWakeMetrics;->recordInitializeEvent(II)V

    :cond_52
    return-void
.end method

.method private removeFromLock(Ljava/util/Collection;)V
    .registers 8

    .line 180
    iget-boolean v0, p0, Lcom/android/server/wifi/WakeupLock;->mVerboseLoggingEnabled:Z

    if-eqz v0, :cond_17

    .line 181
    sget-object v0, Lcom/android/server/wifi/WakeupLock;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Filtering lock with networks: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 185
    :cond_17
    iget-object v0, p0, Lcom/android/server/wifi/WakeupLock;->mLockedNetworks:Ljava/util/Map;

    .line 186
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    .line 187
    :cond_22
    :goto_22
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9f

    .line 188
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 191
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_60

    .line 192
    iget-boolean v3, p0, Lcom/android/server/wifi/WakeupLock;->mVerboseLoggingEnabled:Z

    if-eqz v3, :cond_57

    .line 193
    sget-object v3, Lcom/android/server/wifi/WakeupLock;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Found network in lock: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/wifi/ScanResultMatchInfo;

    iget-object v5, v5, Lcom/android/server/wifi/ScanResultMatchInfo;->networkSsid:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_57
    const/4 v3, 0x5

    .line 195
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_22

    .line 200
    :cond_60
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    .line 201
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-gtz v3, :cond_22

    .line 202
    sget-object v1, Lcom/android/server/wifi/WakeupLock;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "Removed network from lock: "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/ScanResultMatchInfo;

    iget-object v2, v2, Lcom/android/server/wifi/ScanResultMatchInfo;->networkSsid:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 203
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    move v1, v4

    goto :goto_22

    :cond_9f
    if-eqz v1, :cond_a6

    .line 209
    iget-object p1, p0, Lcom/android/server/wifi/WakeupLock;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    .line 212
    :cond_a6
    invoke-virtual {p0}, Lcom/android/server/wifi/WakeupLock;->isUnlocked()Z

    move-result p1

    if-eqz p1, :cond_ba

    .line 213
    sget-object p1, Lcom/android/server/wifi/WakeupLock;->TAG:Ljava/lang/String;

    const-string v0, "Lock emptied. Recording unlock event."

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 214
    iget-object p1, p0, Lcom/android/server/wifi/WakeupLock;->mWifiWakeMetrics:Lcom/android/server/wifi/WifiWakeMetrics;

    iget p0, p0, Lcom/android/server/wifi/WakeupLock;->mNumScans:I

    invoke-virtual {p1, p0}, Lcom/android/server/wifi/WifiWakeMetrics;->recordUnlockEvent(I)V

    :cond_ba
    return-void
.end method


# virtual methods
.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 5

    .line 262
    const-string p1, "WakeupLock: "

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 263
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mNumScans: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p3, p0, Lcom/android/server/wifi/WakeupLock;->mNumScans:I

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 264
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "mIsInitialized: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p3, p0, Lcom/android/server/wifi/WakeupLock;->mIsInitialized:Z

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 265
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Locked networks: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/WakeupLock;->mLockedNetworks:Ljava/util/Map;

    invoke-interface {p3}, Ljava/util/Map;->size()I

    move-result p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 266
    iget-object p0, p0, Lcom/android/server/wifi/WakeupLock;->mLockedNetworks:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_4c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_78

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map$Entry;

    .line 267
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", scans to evict: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_4c

    :cond_78
    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 273
    iput-boolean p1, p0, Lcom/android/server/wifi/WakeupLock;->mVerboseLoggingEnabled:Z

    return-void
.end method

.method public getDataSource()Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;
    .registers 3

    .line 257
    new-instance v0, Lcom/android/server/wifi/WakeupLock$WakeupLockDataSource;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/WakeupLock$WakeupLockDataSource;-><init>(Lcom/android/server/wifi/WakeupLock;Lcom/android/server/wifi/WakeupLock-IA;)V

    return-object v0
.end method

.method public isUnlocked()Z
    .registers 2

    .line 252
    iget-boolean v0, p0, Lcom/android/server/wifi/WakeupLock;->mIsInitialized:Z

    if-eqz v0, :cond_e

    iget-object p0, p0, Lcom/android/server/wifi/WakeupLock;->mLockedNetworks:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public setLock(Ljava/util/Collection;)V
    .registers 5

    .line 71
    iget-object v0, p0, Lcom/android/server/wifi/WakeupLock;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/wifi/WakeupLock;->mLockTimestamp:J

    const/4 v0, 0x0

    .line 72
    iput-boolean v0, p0, Lcom/android/server/wifi/WakeupLock;->mIsInitialized:Z

    .line 73
    iput v0, p0, Lcom/android/server/wifi/WakeupLock;->mNumScans:I

    .line 75
    iget-object v0, p0, Lcom/android/server/wifi/WakeupLock;->mLockedNetworks:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 76
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_16
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/ScanResultMatchInfo;

    .line 77
    iget-object v1, p0, Lcom/android/server/wifi/WakeupLock;->mLockedNetworks:Ljava/util/Map;

    const/4 v2, 0x5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_16

    .line 80
    :cond_2d
    sget-object p1, Lcom/android/server/wifi/WakeupLock;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Lock set. Number of networks: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/WakeupLock;->mLockedNetworks:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    iget-object p0, p0, Lcom/android/server/wifi/WakeupLock;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiConfigManager;->saveToStore()Z

    return-void
.end method

.method public update(Ljava/util/Collection;)V
    .registers 4

    .line 232
    invoke-virtual {p0}, Lcom/android/server/wifi/WakeupLock;->isUnlocked()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 238
    :cond_7
    iget-object v0, p0, Lcom/android/server/wifi/WakeupLock;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v0}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/WakeupLock;->maybeSetInitializedByTimeout(J)V

    .line 240
    iget v0, p0, Lcom/android/server/wifi/WakeupLock;->mNumScans:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/wifi/WakeupLock;->mNumScans:I

    .line 243
    iget-boolean v0, p0, Lcom/android/server/wifi/WakeupLock;->mIsInitialized:Z

    if-eqz v0, :cond_1e

    .line 244
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WakeupLock;->removeFromLock(Ljava/util/Collection;)V

    return-void

    .line 246
    :cond_1e
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WakeupLock;->addToLock(Ljava/util/Collection;)V

    return-void
.end method
