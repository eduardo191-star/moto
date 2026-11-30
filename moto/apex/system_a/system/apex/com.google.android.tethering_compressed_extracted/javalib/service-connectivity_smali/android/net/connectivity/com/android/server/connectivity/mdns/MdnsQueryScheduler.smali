.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;
.super Ljava/lang/Object;
.source "MdnsQueryScheduler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;
    }
.end annotation


# static fields
.field static final INITIAL_AGGRESSIVE_TIME_BETWEEN_BURSTS_MS:I = 0x3e8

.field private static final INITIAL_TIME_BETWEEN_BURSTS_MS:I

.field private static final MAX_TIME_BETWEEN_ACTIVE_PASSIVE_BURSTS_MS:I

.field private static final QUERIES_PER_BURST:I

.field private static final QUERIES_PER_BURST_PASSIVE_MODE:I

.field private static final TIME_BETWEEN_QUERIES_IN_BURST_MS:I

.field static final TIME_BETWEEN_RETRANSMISSION_QUERIES_IN_BURST_MS:I = 0x64


# instance fields
.field private mLastScheduledQueryTaskArgs:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 38
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsConfigs;->initialTimeBetweenBurstsMs()J

    move-result-wide v0

    long-to-int v0, v0

    sput v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->INITIAL_TIME_BETWEEN_BURSTS_MS:I

    .line 40
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsConfigs;->timeBetweenBurstsMs()J

    move-result-wide v0

    long-to-int v0, v0

    sput v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->MAX_TIME_BETWEEN_ACTIVE_PASSIVE_BURSTS_MS:I

    .line 41
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsConfigs;->queriesPerBurst()I

    move-result v0

    sput v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->QUERIES_PER_BURST:I

    .line 43
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsConfigs;->timeBetweenQueriesInBurstMs()J

    move-result-wide v0

    long-to-int v0, v0

    sput v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->TIME_BETWEEN_QUERIES_IN_BURST_MS:I

    .line 45
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsConfigs;->queriesPerBurstPassive()I

    move-result v0

    sput v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->QUERIES_PER_BURST_PASSIVE_MODE:I

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static boundedLeftShift(III)I
    .registers 4

    .line 234
    invoke-static {p0}, Ljava/lang/Integer;->numberOfLeadingZeros(I)I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-le p1, v0, :cond_9

    return p2

    :cond_9
    shl-int/2addr p0, p1

    .line 239
    invoke-static {p0, p2}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0
.end method

.method private static calculateTimeToRun(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;IIJJJIZ)J
    .registers 13

    .line 164
    invoke-static {p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->getDelayBeforeTaskWithoutBackoff(II)J

    move-result-wide v0

    if-nez p10, :cond_e

    .line 166
    invoke-static {p1, p2, p9}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->shouldUseQueryBackoff(III)Z

    move-result p1

    if-nez p1, :cond_e

    add-long/2addr p7, v0

    return-wide p7

    :cond_e
    const-wide/16 p1, 0x0

    cmp-long p1, p5, p1

    if-gtz p1, :cond_16

    add-long/2addr p7, v0

    return-wide p7

    :cond_16
    cmp-long p1, p7, p3

    if-gez p1, :cond_27

    if-eqz p0, :cond_27

    .line 175
    iget-wide p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;->minTtlExpirationTimeWhenScheduled:J

    add-long p9, p3, p5

    cmp-long p1, p1, p9

    if-nez p1, :cond_27

    .line 179
    iget-wide p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;->timeToRun:J

    return-wide p0

    :cond_27
    const-wide p0, 0x3fe999999999999aL    # 0.8

    long-to-double p5, p5

    mul-double/2addr p5, p0

    double-to-long p0, p5

    add-long/2addr p3, p0

    add-long/2addr p7, v0

    .line 181
    invoke-static {p3, p4, p7, p8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    return-wide p0
.end method

.method private static getBurstIndex(II)I
    .registers 2

    if-nez p1, :cond_d

    .line 185
    sget p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->QUERIES_PER_BURST:I

    if-lt p0, p1, :cond_d

    sub-int/2addr p0, p1

    .line 189
    sget p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->QUERIES_PER_BURST_PASSIVE_MODE:I

    div-int/2addr p0, p1

    add-int/lit8 p0, p0, 0x1

    return p0

    .line 191
    :cond_d
    sget p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->QUERIES_PER_BURST:I

    div-int/2addr p0, p1

    return p0
.end method

.method private static getDelayBeforeTaskWithoutBackoff(II)J
    .registers 4

    .line 213
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->getBurstIndex(II)I

    move-result v0

    .line 214
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->getQueryIndexInBurst(II)I

    move-result p0

    if-nez p0, :cond_10

    .line 216
    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->getTimeToBurstMs(II)I

    move-result p0

    :goto_e
    int-to-long p0, p0

    return-wide p0

    :cond_10
    const/4 v0, 0x1

    const/4 v1, 0x2

    if-ne p0, v0, :cond_19

    if-ne p1, v1, :cond_19

    const-wide/16 p0, 0x0

    return-wide p0

    :cond_19
    if-ne p1, v1, :cond_1e

    const-wide/16 p0, 0x64

    return-wide p0

    .line 223
    :cond_1e
    sget p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->TIME_BETWEEN_QUERIES_IN_BURST_MS:I

    goto :goto_e
.end method

.method private static getQueryIndexInBurst(II)I
    .registers 2

    if-nez p1, :cond_b

    .line 196
    sget p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->QUERIES_PER_BURST:I

    if-lt p0, p1, :cond_b

    sub-int/2addr p0, p1

    .line 198
    sget p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->QUERIES_PER_BURST_PASSIVE_MODE:I

    rem-int/2addr p0, p1

    return p0

    .line 200
    :cond_b
    sget p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->QUERIES_PER_BURST:I

    rem-int/2addr p0, p1

    return p0
.end method

.method private static getTimeToBurstMs(II)I
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_4
    if-eqz p1, :cond_20

    const/4 v0, 0x2

    if-eq p1, v0, :cond_14

    .line 255
    sget p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->INITIAL_TIME_BETWEEN_BURSTS_MS:I

    add-int/lit8 p0, p0, -0x1

    sget v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->MAX_TIME_BETWEEN_ACTIVE_PASSIVE_BURSTS_MS:I

    invoke-static {p1, p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->boundedLeftShift(III)I

    move-result p0

    return p0

    :cond_14
    add-int/lit8 p0, p0, -0x1

    const p1, 0xea60

    const/16 v0, 0x3e8

    .line 251
    invoke-static {v0, p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->boundedLeftShift(III)I

    move-result p0

    return p0

    .line 249
    :cond_20
    sget p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->MAX_TIME_BETWEEN_ACTIVE_PASSIVE_BURSTS_MS:I

    return p0
.end method

.method private static isFirstBurst(II)Z
    .registers 2

    .line 205
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->getBurstIndex(II)I

    move-result p0

    if-nez p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method static isFirstQueryInBurst(II)Z
    .registers 2

    .line 209
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->getQueryIndexInBurst(II)I

    move-result p0

    if-nez p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static shouldUseQueryBackoff(III)Z
    .registers 5

    .line 267
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->isFirstQueryInBurst(II)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_12

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->isFirstBurst(II)Z

    move-result p1

    if-eqz p1, :cond_e

    goto :goto_12

    :cond_e
    if-le p0, p2, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    :goto_12
    return v1
.end method


# virtual methods
.method public cancelScheduledRun()V
    .registers 2

    const/4 v0, 0x0

    .line 82
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->mLastScheduledQueryTaskArgs:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;

    return-void
.end method

.method public maybeRescheduleCurrentRun(JJJJI)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;
    .registers 26

    move-object/from16 v0, p0

    .line 96
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->mLastScheduledQueryTaskArgs:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;

    const/4 v2, 0x0

    if-nez v1, :cond_8

    return-object v2

    .line 99
    :cond_8
    iget-object v4, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;->config:Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;

    .line 100
    iget v1, v4, Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;->queryIndex:I

    iget v3, v4, Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;->queryMode:I

    move/from16 v14, p9

    invoke-static {v1, v3, v14}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->shouldUseQueryBackoff(III)Z

    move-result v1

    if-nez v1, :cond_17

    return-object v2

    .line 105
    :cond_17
    iget-object v5, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->mLastScheduledQueryTaskArgs:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;

    iget v6, v4, Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;->queryIndex:I

    iget v7, v4, Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;->queryMode:I

    const/4 v15, 0x0

    move-wide/from16 v8, p1

    move-wide/from16 v10, p3

    move-wide/from16 v12, p5

    invoke-static/range {v5 .. v15}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->calculateTimeToRun(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;IIJJJIZ)J

    move-result-wide v5

    .line 109
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->mLastScheduledQueryTaskArgs:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;

    iget-wide v7, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;->timeToRun:J

    cmp-long v1, v5, v7

    if-gtz v1, :cond_31

    return-object v2

    .line 113
    :cond_31
    new-instance v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;

    add-long v7, p3, p1

    move-wide/from16 v9, p7

    invoke-direct/range {v3 .. v10}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;JJJ)V

    iput-object v3, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->mLastScheduledQueryTaskArgs:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;

    return-object v3
.end method

.method public scheduleFirstRun(Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;JJJ)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;
    .registers 16

    .line 155
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;

    add-long v4, p2, p4

    move-object v1, p1

    move-wide v2, p2

    move-wide v6, p6

    invoke-direct/range {v0 .. v7}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;JJJ)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->mLastScheduledQueryTaskArgs:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;

    return-object v0
.end method

.method public scheduleNextRun(Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;JJJJIIZ)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;
    .registers 24

    move/from16 v2, p10

    .line 133
    invoke-virtual {p1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;->getConfigForNextRun(I)Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;

    move-result-object v0

    iget v1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;->queryIndex:I

    .line 135
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->mLastScheduledQueryTaskArgs:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;

    if-nez v0, :cond_15

    if-nez p12, :cond_15

    .line 136
    invoke-static {v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->getDelayBeforeTaskWithoutBackoff(II)J

    move-result-wide v0

    add-long/2addr v0, p4

    :goto_13
    move-wide v4, v0

    goto :goto_22

    :cond_15
    move-wide v5, p2

    move-wide v3, p4

    move-wide/from16 v7, p6

    move/from16 v9, p11

    move/from16 v10, p12

    .line 139
    invoke-static/range {v0 .. v10}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->calculateTimeToRun(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;IIJJJIZ)J

    move-result-wide v0

    goto :goto_13

    .line 143
    :goto_22
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;

    .line 144
    invoke-virtual {p1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;->getConfigForNextRun(I)Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;

    move-result-object v3

    add-long v6, p2, p4

    move-wide/from16 v8, p8

    move-object v2, v0

    invoke-direct/range {v2 .. v9}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;JJJ)V

    iput-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->mLastScheduledQueryTaskArgs:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;

    return-object v2
.end method
