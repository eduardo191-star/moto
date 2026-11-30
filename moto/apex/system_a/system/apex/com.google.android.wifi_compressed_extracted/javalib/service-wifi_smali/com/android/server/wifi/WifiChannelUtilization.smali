.class public Lcom/android/server/wifi/WifiChannelUtilization;
.super Ljava/lang/Object;
.source "WifiChannelUtilization.java"


# static fields
.field static final CHANNEL_STATS_CACHE_SIZE:I = 0x5

.field static final DEFAULT_CACHE_UPDATE_INTERVAL_MIN_MS:I = 0x927c0

.field static final RADIO_ON_TIME_DIFF_MIN_MS:I = 0xfa

.field private static sVerboseLoggingEnabled:Z = false


# instance fields
.field private mCacheUpdateIntervalMinMs:I

.field private mChannelStatsMapCache:Ljava/util/ArrayDeque;

.field private mChannelUtilizationMap:Landroid/util/SparseIntArray;

.field private final mClock:Lcom/android/server/wifi/Clock;

.field private final mContext:Landroid/content/Context;

.field private mDeviceMobilityState:I

.field private mLastChannelStatsMapMobilityState:I

.field private mLastChannelStatsMapTimeStamp:J


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/Clock;Landroid/content/Context;)V
    .registers 4

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 68
    iput v0, p0, Lcom/android/server/wifi/WifiChannelUtilization;->mDeviceMobilityState:I

    const v0, 0x927c0

    .line 69
    iput v0, p0, Lcom/android/server/wifi/WifiChannelUtilization;->mCacheUpdateIntervalMinMs:I

    .line 75
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiChannelUtilization;->mChannelUtilizationMap:Landroid/util/SparseIntArray;

    .line 76
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiChannelUtilization;->mChannelStatsMapCache:Ljava/util/ArrayDeque;

    .line 81
    iput-object p2, p0, Lcom/android/server/wifi/WifiChannelUtilization;->mContext:Landroid/content/Context;

    .line 82
    iput-object p1, p0, Lcom/android/server/wifi/WifiChannelUtilization;->mClock:Lcom/android/server/wifi/Clock;

    return-void
.end method

.method private calculateChannelUtilization(Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;)V
    .registers 9

    .line 200
    iget v0, p1, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->frequency:I

    .line 201
    iget v1, p1, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->ccaBusyTimeMs:I

    .line 202
    iget p1, p1, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->radioOnTimeMs:I

    .line 204
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/WifiChannelUtilization;->findChanStatsReference(II)Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;

    move-result-object v2

    .line 205
    iget v3, v2, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->ccaBusyTimeMs:I

    sub-int v3, v1, v3

    .line 206
    iget v2, v2, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->radioOnTimeMs:I

    sub-int v2, p1, v2

    const/16 v4, 0xfa

    if-lt v2, v4, :cond_1d

    if-ltz v3, :cond_1d

    .line 209
    invoke-direct {p0, v2, v3}, Lcom/android/server/wifi/WifiChannelUtilization;->calculateUtilizationRatio(II)I

    move-result v4

    goto :goto_1e

    :cond_1d
    const/4 v4, -0x1

    .line 211
    :goto_1e
    iget-object v5, p0, Lcom/android/server/wifi/WifiChannelUtilization;->mChannelUtilizationMap:Landroid/util/SparseIntArray;

    invoke-virtual {v5, v0, v4}, Landroid/util/SparseIntArray;->put(II)V

    .line 213
    sget-boolean v5, Lcom/android/server/wifi/WifiChannelUtilization;->sVerboseLoggingEnabled:Z

    if-eqz v5, :cond_6e

    .line 214
    invoke-direct {p0, p1, v1}, Lcom/android/server/wifi/WifiChannelUtilization;->calculateUtilizationRatio(II)I

    move-result p0

    .line 215
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, " freq: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 216
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " onTime: "

    .line 217
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " busyTime: "

    .line 218
    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " onTimeDiff: "

    .line 219
    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " busyTimeDiff: "

    .line 220
    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " utilization: "

    .line 221
    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " utilization t0: "

    .line 222
    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 223
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 216
    const-string p1, "WifiChannelUtilization"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6e
    return-void
.end method

.method private calculateUtilizationRatio(II)I
    .registers 3

    const/4 p0, -0x1

    if-lez p1, :cond_c

    mul-int/lit16 p2, p2, 0xff

    .line 264
    div-int/2addr p2, p1

    const/16 p1, 0xef

    if-le p2, p1, :cond_b

    return p0

    :cond_b
    return p2

    :cond_c
    return p0
.end method

.method private findChanStatsReference(II)Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;
    .registers 7

    .line 241
    new-instance v0, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;-><init>()V

    .line 242
    iput p2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->radioOnTimeMs:I

    .line 243
    iget-object p0, p0, Lcom/android/server/wifi/WifiChannelUtilization;->mChannelStatsMapCache:Ljava/util/ArrayDeque;

    invoke-virtual {p0}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 244
    :cond_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_37

    .line 245
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/SparseArray;

    if-eqz v1, :cond_31

    .line 250
    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_22

    goto :goto_31

    .line 253
    :cond_22
    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;

    .line 254
    iget v2, v1, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->radioOnTimeMs:I

    sub-int v2, p2, v2

    const/16 v3, 0xfa

    if-lt v2, v3, :cond_d

    return-object v1

    .line 251
    :cond_31
    :goto_31
    new-instance p0, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;

    invoke-direct {p0}, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;-><init>()V

    return-object p0

    :cond_37
    return-object v0
.end method

.method private isChannelStatsMapCacheEmpty(I)Z
    .registers 4

    .line 290
    iget-object p0, p0, Lcom/android/server/wifi/WifiChannelUtilization;->mChannelStatsMapCache:Ljava/util/ArrayDeque;

    invoke-virtual {p0}, Ljava/util/ArrayDeque;->peekFirst()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/SparseArray;

    const/4 v0, 0x1

    if-eqz p0, :cond_1e

    .line 291
    invoke-virtual {p0}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-nez v1, :cond_12

    goto :goto_1e

    :cond_12
    const/4 v1, -0x1

    if-eq p1, v1, :cond_1c

    .line 292
    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_1c

    return v0

    :cond_1c
    const/4 p0, 0x0

    return p0

    :cond_1e
    :goto_1e
    return v0
.end method

.method private updateChannelStatsCache(Landroid/util/SparseArray;I)V
    .registers 10

    .line 275
    iget v0, p0, Lcom/android/server/wifi/WifiChannelUtilization;->mLastChannelStatsMapMobilityState:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_b

    iget v0, p0, Lcom/android/server/wifi/WifiChannelUtilization;->mDeviceMobilityState:I

    if-ne v0, v1, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    .line 278
    :goto_c
    iget-object v1, p0, Lcom/android/server/wifi/WifiChannelUtilization;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    .line 279
    iget-wide v3, p0, Lcom/android/server/wifi/WifiChannelUtilization;->mLastChannelStatsMapTimeStamp:J

    sub-long v3, v1, v3

    iget v5, p0, Lcom/android/server/wifi/WifiChannelUtilization;->mCacheUpdateIntervalMinMs:I

    int-to-long v5, v5

    cmp-long v3, v3, v5

    if-ltz v3, :cond_1f

    if-eqz v0, :cond_25

    .line 281
    :cond_1f
    invoke-direct {p0, p2}, Lcom/android/server/wifi/WifiChannelUtilization;->isChannelStatsMapCacheEmpty(I)Z

    move-result p2

    if-eqz p2, :cond_35

    .line 282
    :cond_25
    iget-object p2, p0, Lcom/android/server/wifi/WifiChannelUtilization;->mChannelStatsMapCache:Ljava/util/ArrayDeque;

    invoke-virtual {p2, p1}, Ljava/util/ArrayDeque;->addFirst(Ljava/lang/Object;)V

    .line 283
    iget-object p1, p0, Lcom/android/server/wifi/WifiChannelUtilization;->mChannelStatsMapCache:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->removeLast()Ljava/lang/Object;

    .line 284
    iput-wide v1, p0, Lcom/android/server/wifi/WifiChannelUtilization;->mLastChannelStatsMapTimeStamp:J

    .line 285
    iget p1, p0, Lcom/android/server/wifi/WifiChannelUtilization;->mDeviceMobilityState:I

    iput p1, p0, Lcom/android/server/wifi/WifiChannelUtilization;->mLastChannelStatsMapMobilityState:I

    :cond_35
    return-void
.end method


# virtual methods
.method public enableVerboseLogging(Z)V
    .registers 2

    .line 90
    sput-boolean p1, Lcom/android/server/wifi/WifiChannelUtilization;->sVerboseLoggingEnabled:Z

    return-void
.end method

.method public getUtilizationRatio(I)I
    .registers 4

    .line 129
    iget-object v0, p0, Lcom/android/server/wifi/WifiChannelUtilization;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f02001b

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_43

    .line 131
    invoke-static {p1}, Landroid/net/wifi/ScanResult;->is24GHz(I)Z

    move-result v0

    if-eqz v0, :cond_23

    .line 132
    iget-object p0, p0, Lcom/android/server/wifi/WifiChannelUtilization;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f050019

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0

    .line 135
    :cond_23
    invoke-static {p1}, Landroid/net/wifi/ScanResult;->is5GHz(I)Z

    move-result p1

    .line 139
    iget-object p0, p0, Lcom/android/server/wifi/WifiChannelUtilization;->mContext:Landroid/content/Context;

    if-eqz p1, :cond_37

    .line 136
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f05001a

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0

    .line 139
    :cond_37
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f05001b

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    return p0

    .line 142
    :cond_43
    iget-object p0, p0, Lcom/android/server/wifi/WifiChannelUtilization;->mChannelUtilizationMap:Landroid/util/SparseIntArray;

    const/4 v0, -0x1

    invoke-virtual {p0, p1, v0}, Landroid/util/SparseIntArray;->get(II)I

    move-result p0

    return p0
.end method

.method public init(Lcom/android/server/wifi/WifiLinkLayerStats;)V
    .registers 5

    .line 98
    iget-object v0, p0, Lcom/android/server/wifi/WifiChannelUtilization;->mChannelUtilizationMap:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->clear()V

    .line 99
    iget-object v0, p0, Lcom/android/server/wifi/WifiChannelUtilization;->mChannelStatsMapCache:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    const/4 v0, 0x0

    .line 100
    iput v0, p0, Lcom/android/server/wifi/WifiChannelUtilization;->mDeviceMobilityState:I

    .line 101
    iput v0, p0, Lcom/android/server/wifi/WifiChannelUtilization;->mLastChannelStatsMapMobilityState:I

    :goto_f
    const/4 v1, 0x4

    if-ge v0, v1, :cond_1f

    .line 103
    iget-object v1, p0, Lcom/android/server/wifi/WifiChannelUtilization;->mChannelStatsMapCache:Ljava/util/ArrayDeque;

    new-instance v2, Landroid/util/SparseArray;

    invoke-direct {v2}, Landroid/util/SparseArray;-><init>()V

    invoke-virtual {v1, v2}, Ljava/util/ArrayDeque;->addFirst(Ljava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_f

    .line 108
    :cond_1f
    iget-object v0, p0, Lcom/android/server/wifi/WifiChannelUtilization;->mChannelStatsMapCache:Ljava/util/ArrayDeque;

    if-eqz p1, :cond_29

    .line 106
    iget-object p1, p1, Lcom/android/server/wifi/WifiLinkLayerStats;->channelStatsMap:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Ljava/util/ArrayDeque;->addFirst(Ljava/lang/Object;)V

    goto :goto_31

    .line 108
    :cond_29
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    invoke-virtual {v0, p1}, Ljava/util/ArrayDeque;->addFirst(Ljava/lang/Object;)V

    .line 110
    :goto_31
    iget-object p1, p0, Lcom/android/server/wifi/WifiChannelUtilization;->mClock:Lcom/android/server/wifi/Clock;

    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/wifi/WifiChannelUtilization;->mLastChannelStatsMapTimeStamp:J

    .line 111
    sget-boolean p0, Lcom/android/server/wifi/WifiChannelUtilization;->sVerboseLoggingEnabled:Z

    if-eqz p0, :cond_44

    .line 112
    const-string p0, "WifiChannelUtilization"

    const-string p1, "initializing"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_44
    return-void
.end method

.method public refreshChannelStatsAndChannelUtilization(Lcom/android/server/wifi/WifiLinkLayerStats;I)V
    .registers 5

    .line 175
    iget-object v0, p0, Lcom/android/server/wifi/WifiChannelUtilization;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f02001b

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_17

    :cond_10
    if-nez p1, :cond_13

    goto :goto_17

    .line 183
    :cond_13
    iget-object p1, p1, Lcom/android/server/wifi/WifiLinkLayerStats;->channelStatsMap:Landroid/util/SparseArray;

    if-nez p1, :cond_18

    :goto_17
    return-void

    :cond_18
    const/4 v0, -0x1

    if-eq p2, v0, :cond_28

    const/4 v0, 0x0

    .line 188
    invoke-virtual {p1, p2, v0}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;

    if-eqz v0, :cond_3b

    .line 189
    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiChannelUtilization;->calculateChannelUtilization(Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;)V

    goto :goto_3b

    :cond_28
    const/4 v0, 0x0

    .line 191
    :goto_29
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_3b

    .line 192
    invoke-virtual {p1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;

    .line 193
    invoke-direct {p0, v1}, Lcom/android/server/wifi/WifiChannelUtilization;->calculateChannelUtilization(Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_29

    .line 196
    :cond_3b
    :goto_3b
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiChannelUtilization;->updateChannelStatsCache(Landroid/util/SparseArray;I)V

    return-void
.end method

.method public setCacheUpdateIntervalMs(I)V
    .registers 2

    .line 120
    iput p1, p0, Lcom/android/server/wifi/WifiChannelUtilization;->mCacheUpdateIntervalMinMs:I

    return-void
.end method

.method public setDeviceMobilityState(I)V
    .registers 3

    .line 150
    iput p1, p0, Lcom/android/server/wifi/WifiChannelUtilization;->mDeviceMobilityState:I

    .line 151
    sget-boolean p0, Lcom/android/server/wifi/WifiChannelUtilization;->sVerboseLoggingEnabled:Z

    if-eqz p0, :cond_19

    .line 152
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, " update device mobility state to "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiChannelUtilization"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_19
    return-void
.end method
