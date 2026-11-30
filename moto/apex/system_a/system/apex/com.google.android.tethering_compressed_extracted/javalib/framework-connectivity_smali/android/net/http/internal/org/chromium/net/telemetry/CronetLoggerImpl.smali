.class public Landroid/net/http/internal/org/chromium/net/telemetry/CronetLoggerImpl;
.super Landroid/net/http/internal/org/chromium/net/impl/CronetLogger;
.source "CronetLoggerImpl.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String;


# instance fields
.field private final blacklist mRateLimiter:Landroid/net/http/internal/org/chromium/net/telemetry/RateLimiter;

.field private final blacklist mSamplesRateLimited:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 24
    const-class v0, Landroid/net/http/internal/org/chromium/net/telemetry/CronetLoggerImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/net/telemetry/CronetLoggerImpl;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>(I)V
    .registers 3
    .param p1, "sampleRatePerSecond"    # I

    .line 30
    new-instance v0, Landroid/net/http/internal/org/chromium/net/telemetry/RateLimiter;

    invoke-direct {v0, p1}, Landroid/net/http/internal/org/chromium/net/telemetry/RateLimiter;-><init>(I)V

    invoke-direct {p0, v0}, Landroid/net/http/internal/org/chromium/net/telemetry/CronetLoggerImpl;-><init>(Landroid/net/http/internal/org/chromium/net/telemetry/RateLimiter;)V

    .line 31
    return-void
.end method

.method public constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/telemetry/RateLimiter;)V
    .registers 3
    .param p1, "rateLimiter"    # Landroid/net/http/internal/org/chromium/net/telemetry/RateLimiter;

    .line 35
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger;-><init>()V

    .line 26
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/telemetry/CronetLoggerImpl;->mSamplesRateLimited:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 36
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/telemetry/CronetLoggerImpl;->mRateLimiter:Landroid/net/http/internal/org/chromium/net/telemetry/RateLimiter;

    .line 37
    return-void
.end method

.method private static blacklist convertToProtoConnectionCloseSource(I)I
    .registers 2
    .param p0, "source"    # I

    .line 261
    packed-switch p0, :pswitch_data_a

    .line 269
    const/4 v0, 0x0

    return v0

    .line 263
    :pswitch_5
    const/4 v0, 0x1

    return v0

    .line 266
    :pswitch_7
    const/4 v0, 0x2

    return v0

    nop

    :pswitch_data_a
    .packed-switch 0x1
        :pswitch_7
        :pswitch_5
    .end packed-switch
.end method

.method private static blacklist convertToProtoCronetEngineBuilderInitializedAuthor(Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInitializedInfo$Author;)I
    .registers 3
    .param p0, "author"    # Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInitializedInfo$Author;

    .line 275
    sget-object v0, Landroid/net/http/internal/org/chromium/net/telemetry/CronetLoggerImpl$1;->$SwitchMap$org$chromium$net$impl$CronetLogger$CronetEngineBuilderInitializedInfo$Author:[I

    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInitializedInfo$Author;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_12

    .line 281
    const/4 v0, 0x0

    return v0

    .line 279
    :pswitch_d
    const/4 v0, 0x2

    return v0

    .line 277
    :pswitch_f
    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_12
    .packed-switch 0x1
        :pswitch_f
        :pswitch_d
    .end packed-switch
.end method

.method private static blacklist convertToProtoCronetEngineBuilderInitializedSource(Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;)I
    .registers 3
    .param p0, "source"    # Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;

    .line 299
    sget-object v0, Landroid/net/http/internal/org/chromium/net/telemetry/CronetLoggerImpl$1;->$SwitchMap$org$chromium$net$impl$CronetLogger$CronetSource:[I

    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_16

    .line 313
    const/4 v0, 0x0

    return v0

    .line 310
    :pswitch_d
    const/4 v0, 0x4

    return v0

    .line 307
    :pswitch_f
    const/4 v0, 0x3

    return v0

    .line 304
    :pswitch_11
    const/4 v0, 0x2

    return v0

    .line 301
    :pswitch_13
    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_16
    .packed-switch 0x1
        :pswitch_13
        :pswitch_11
        :pswitch_f
        :pswitch_d
    .end packed-switch
.end method

.method private static blacklist convertToProtoCronetEngineCreatedSource(Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;)I
    .registers 3
    .param p0, "source"    # Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;

    .line 319
    sget-object v0, Landroid/net/http/internal/org/chromium/net/telemetry/CronetLoggerImpl$1;->$SwitchMap$org$chromium$net$impl$CronetLogger$CronetSource:[I

    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_16

    .line 332
    return v1

    .line 330
    :pswitch_d
    return v1

    .line 328
    :pswitch_e
    const/4 v0, 0x4

    return v0

    .line 326
    :pswitch_10
    const/4 v0, 0x3

    return v0

    .line 324
    :pswitch_12
    const/4 v0, 0x2

    return v0

    .line 321
    :pswitch_14
    const/4 v0, 0x1

    return v0

    :pswitch_data_16
    .packed-switch 0x1
        :pswitch_14
        :pswitch_12
        :pswitch_10
        :pswitch_e
        :pswitch_d
    .end packed-switch
.end method

.method private static blacklist convertToProtoCronetRequestTerminalState(Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestTerminalState;)I
    .registers 3
    .param p0, "requestTerminalState"    # Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestTerminalState;

    .line 286
    sget-object v0, Landroid/net/http/internal/org/chromium/net/telemetry/CronetLoggerImpl$1;->$SwitchMap$org$chromium$net$impl$CronetLogger$CronetTrafficInfo$RequestTerminalState:[I

    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestTerminalState;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_14

    .line 294
    const/4 v0, 0x0

    return v0

    .line 292
    :pswitch_d
    const/4 v0, 0x3

    return v0

    .line 290
    :pswitch_f
    const/4 v0, 0x2

    return v0

    .line 288
    :pswitch_11
    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_14
    .packed-switch 0x1
        :pswitch_11
        :pswitch_f
        :pswitch_d
    .end packed-switch
.end method

.method private static blacklist convertToProtoFailureReason(Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestFailureReason;)I
    .registers 3
    .param p0, "failureReason"    # Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestFailureReason;

    .line 248
    sget-object v0, Landroid/net/http/internal/org/chromium/net/telemetry/CronetLoggerImpl$1;->$SwitchMap$org$chromium$net$impl$CronetLogger$CronetTrafficInfo$RequestFailureReason:[I

    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestFailureReason;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_12

    .line 255
    const/4 v0, 0x0

    return v0

    .line 253
    :pswitch_d
    const/16 v0, 0x64

    return v0

    .line 250
    :pswitch_10
    const/4 v0, 0x1

    return v0

    :pswitch_data_12
    .packed-switch 0x1
        :pswitch_10
        :pswitch_d
    .end packed-switch
.end method

.method private static blacklist convertToProtoHttpCacheMode(I)I
    .registers 3
    .param p0, "httpCacheMode"    # I

    .line 337
    packed-switch p0, :pswitch_data_14

    .line 348
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Expected httpCacheMode to range from 0 to 3"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 346
    :pswitch_b
    const/4 v0, 0x4

    return v0

    .line 343
    :pswitch_d
    const/4 v0, 0x3

    return v0

    .line 341
    :pswitch_f
    const/4 v0, 0x2

    return v0

    .line 339
    :pswitch_11
    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_14
    .packed-switch 0x0
        :pswitch_11
        :pswitch_f
        :pswitch_d
        :pswitch_b
    .end packed-switch
.end method


# virtual methods
.method public blacklist generateId()J
    .registers 6

    .line 43
    invoke-static {}, Ljava/util/concurrent/ThreadLocalRandom;->current()Ljava/util/concurrent/ThreadLocalRandom;

    move-result-object v0

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v3, 0x7ffffffffffffffdL

    invoke-virtual {v0, v1, v2, v3, v4}, Ljava/util/concurrent/ThreadLocalRandom;->nextLong(JJ)J

    move-result-wide v0

    .line 44
    .local v0, "id":J
    const-wide/16 v2, -0x1

    cmp-long v2, v0, v2

    if-ltz v2, :cond_1c

    const-wide/16 v2, 0x2

    add-long/2addr v2, v0

    goto :goto_1d

    :cond_1c
    move-wide v2, v0

    :goto_1d
    return-wide v2
.end method

.method public blacklist logCronetEngineBuilderInitializedInfo(Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInitializedInfo;)V
    .registers 21
    .param p1, "info"    # Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInitializedInfo;

    .line 49
    move-object/from16 v1, p1

    .line 50
    const-string v0, "CronetLoggerImpl#logCronetEngineBuilderInitializedInfo"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v2

    .line 52
    .local v2, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_8
    iget-wide v4, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInitializedInfo;->cronetInitializationRef:J

    iget-object v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInitializedInfo;->author:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInitializedInfo$Author;

    .line 55
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/CronetLoggerImpl;->convertToProtoCronetEngineBuilderInitializedAuthor(Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInitializedInfo$Author;)I

    move-result v6

    iget v7, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInitializedInfo;->engineBuilderCreatedLatencyMillis:I

    iget-object v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInitializedInfo;->source:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;

    .line 57
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/CronetLoggerImpl;->convertToProtoCronetEngineBuilderInitializedSource(Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;)I

    move-result v8

    iget-object v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInitializedInfo;->creationSuccessful:Ljava/lang/Boolean;

    .line 58
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;->fromBoolean(Ljava/lang/Boolean;)Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;->getValue()I

    move-result v9

    iget-object v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInitializedInfo;->apiVersion:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;

    .line 59
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;->getMajorVersion()I

    move-result v10

    iget-object v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInitializedInfo;->apiVersion:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;

    .line 60
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;->getMinorVersion()I

    move-result v11

    iget-object v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInitializedInfo;->apiVersion:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;

    .line 61
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;->getBuildVersion()I

    move-result v12

    iget-object v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInitializedInfo;->apiVersion:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;

    .line 62
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;->getPatchVersion()I

    move-result v13

    .line 64
    iget-object v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInitializedInfo;->implVersion:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;

    const/4 v3, -0x1

    if-nez v0, :cond_41

    move v14, v3

    goto :goto_48

    :cond_41
    iget-object v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInitializedInfo;->implVersion:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;->getMajorVersion()I

    move-result v0

    move v14, v0

    .line 65
    :goto_48
    iget-object v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInitializedInfo;->implVersion:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;

    if-nez v0, :cond_4e

    move v15, v3

    goto :goto_55

    :cond_4e
    iget-object v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInitializedInfo;->implVersion:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;->getMinorVersion()I

    move-result v0

    move v15, v0

    .line 66
    :goto_55
    iget-object v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInitializedInfo;->implVersion:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;

    if-nez v0, :cond_5c

    move/from16 v16, v3

    goto :goto_64

    :cond_5c
    iget-object v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInitializedInfo;->implVersion:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;->getBuildVersion()I

    move-result v0

    move/from16 v16, v0

    .line 67
    :goto_64
    iget-object v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInitializedInfo;->implVersion:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;

    if-nez v0, :cond_6b

    :goto_68
    move/from16 v17, v3

    goto :goto_72

    :cond_6b
    iget-object v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInitializedInfo;->implVersion:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;->getPatchVersion()I

    move-result v3

    goto :goto_68

    :goto_72
    iget v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInitializedInfo;->uid:I

    .line 52
    const/16 v3, 0x2fa

    move/from16 v18, v0

    invoke-static/range {v3 .. v18}, Landroid/net/http/internal/org/chromium/net/telemetry/CronetStatsLog;->write(IJIIIIIIIIIIIII)V
    :try_end_7b
    .catchall {:try_start_8 .. :try_end_7b} :catchall_81

    .line 69
    if-eqz v2, :cond_80

    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 70
    .end local v2    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_80
    return-void

    .line 49
    .restart local v2    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :catchall_81
    move-exception v0

    move-object v3, v0

    if-eqz v2, :cond_8d

    :try_start_85
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_88
    .catchall {:try_start_85 .. :try_end_88} :catchall_89

    goto :goto_8d

    :catchall_89
    move-exception v0

    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_8d
    :goto_8d
    throw v3
.end method

.method public blacklist logCronetEngineCreation(JLandroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInfo;Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;)V
    .registers 6
    .param p1, "cronetEngineId"    # J
    .param p3, "builder"    # Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInfo;
    .param p4, "version"    # Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;
    .param p5, "source"    # Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;

    .line 103
    if-eqz p3, :cond_b

    if-eqz p4, :cond_b

    if-nez p5, :cond_7

    goto :goto_b

    .line 107
    :cond_7
    invoke-virtual/range {p0 .. p5}, Landroid/net/http/internal/org/chromium/net/telemetry/CronetLoggerImpl;->writeCronetEngineCreation(JLandroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInfo;Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;)V

    .line 108
    return-void

    .line 104
    :cond_b
    :goto_b
    return-void
.end method

.method public blacklist logCronetInitializedInfo(Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetInitializedInfo;)V
    .registers 16
    .param p1, "info"    # Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetInitializedInfo;

    .line 78
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-ge v0, v1, :cond_7

    return-void

    .line 80
    :cond_7
    nop

    .line 81
    const-string v0, "CronetLoggerImpl#logCronetInitializedInfo"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v1

    .line 82
    .local v1, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_e
    iget-wide v3, p1, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetInitializedInfo;->cronetInitializationRef:J

    iget v5, p1, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetInitializedInfo;->engineCreationLatencyMillis:I

    iget v6, p1, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetInitializedInfo;->engineAsyncLatencyMillis:I

    sget-object v0, Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;->UNSET:Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;

    .line 88
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;->getValue()I

    move-result v8

    const/4 v0, 0x0

    new-array v9, v0, [J

    new-array v10, v0, [J

    iget-object v11, p1, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetInitializedInfo;->cronetImplVersion:Ljava/lang/String;

    iget-object v0, p1, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetInitializedInfo;->source:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;

    .line 92
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/CronetLoggerImpl;->convertToProtoCronetEngineBuilderInitializedSource(Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;)I

    move-result v12

    .line 93
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v13

    .line 82
    const/16 v2, 0x2fc

    const/4 v7, -0x1

    invoke-static/range {v2 .. v13}, Landroid/net/http/internal/org/chromium/net/telemetry/CronetStatsLog;->write(IJIIII[J[JLjava/lang/String;II)V
    :try_end_31
    .catchall {:try_start_e .. :try_end_31} :catchall_37

    .line 94
    if-eqz v1, :cond_36

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 95
    .end local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_36
    return-void

    .line 80
    .restart local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :catchall_37
    move-exception v0

    move-object v2, v0

    if-eqz v1, :cond_43

    :try_start_3b
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_3e
    .catchall {:try_start_3b .. :try_end_3e} :catchall_3f

    goto :goto_43

    :catchall_3f
    move-exception v0

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_43
    :goto_43
    throw v2
.end method

.method public blacklist logCronetTrafficInfo(JLandroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;)V
    .registers 6
    .param p1, "cronetEngineId"    # J
    .param p3, "trafficInfo"    # Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;

    .line 112
    if-nez p3, :cond_3

    .line 113
    return-void

    .line 116
    :cond_3
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/telemetry/CronetLoggerImpl;->mRateLimiter:Landroid/net/http/internal/org/chromium/net/telemetry/RateLimiter;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/RateLimiter;->tryAcquire()Z

    move-result v0

    .line 121
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/telemetry/CronetLoggerImpl;->mSamplesRateLimited:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 116
    if-nez v0, :cond_11

    .line 117
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 118
    return-void

    .line 121
    :cond_11
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndSet(I)I

    move-result v0

    invoke-virtual {p0, p1, p2, p3, v0}, Landroid/net/http/internal/org/chromium/net/telemetry/CronetLoggerImpl;->writeCronetTrafficReported(JLandroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;I)V

    .line 122
    return-void
.end method

.method public blacklist writeCronetEngineCreation(JLandroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInfo;Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;)V
    .registers 48
    .param p1, "cronetEngineId"    # J
    .param p3, "builder"    # Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInfo;
    .param p4, "version"    # Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;
    .param p5, "source"    # Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;

    .line 130
    :try_start_0
    const-string v0, "CronetLoggerImpl#writeCronetEngineCreation"

    .line 131
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_6} :catch_f3

    move-object v1, v0

    .line 133
    .local v1, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_7
    new-instance v0, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;

    .line 134
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInfo;->getExperimentalOptions()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;-><init>(Ljava/lang/String;)V

    .line 136
    .local v0, "experimentalOptions":Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;
    nop

    .line 139
    invoke-virtual/range {p4 .. p4}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;->getMajorVersion()I

    move-result v5

    .line 140
    invoke-virtual/range {p4 .. p4}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;->getMinorVersion()I

    move-result v6

    .line 141
    invoke-virtual/range {p4 .. p4}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;->getBuildVersion()I

    move-result v7

    .line 142
    invoke-virtual/range {p4 .. p4}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;->getPatchVersion()I

    move-result v8

    .line 143
    invoke-static/range {p5 .. p5}, Landroid/net/http/internal/org/chromium/net/telemetry/CronetLoggerImpl;->convertToProtoCronetEngineCreatedSource(Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;)I

    move-result v9

    .line 144
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInfo;->isBrotliEnabled()Z

    move-result v10

    .line 145
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInfo;->isHttp2Enabled()Z

    move-result v11

    .line 146
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInfo;->getHttpCacheMode()I

    move-result v2

    invoke-static {v2}, Landroid/net/http/internal/org/chromium/net/telemetry/CronetLoggerImpl;->convertToProtoHttpCacheMode(I)I

    move-result v12

    .line 147
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInfo;->isPublicKeyPinningBypassForLocalTrustAnchorsEnabled()Z

    move-result v13

    .line 148
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInfo;->isQuicEnabled()Z

    move-result v14

    .line 149
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInfo;->isNetworkQualityEstimatorEnabled()Z

    move-result v15

    .line 150
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInfo;->getThreadPriority()I

    move-result v16

    .line 152
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getConnectionOptionsOption()Ljava/lang/String;

    move-result-object v17

    .line 153
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getStoreServerConfigsInPropertiesOption()Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;->getValue()I

    move-result v18

    .line 154
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getMaxServerConfigsStoredInPropertiesOption()I

    move-result v19

    .line 155
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getIdleConnectionTimeoutSecondsOption()I

    move-result v20

    .line 156
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getGoawaySessionsOnIpChangeOption()Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;->getValue()I

    move-result v21

    .line 157
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getCloseSessionsOnIpChangeOption()Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;->getValue()I

    move-result v22

    .line 158
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getMigrateSessionsOnNetworkChangeV2Option()Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;->getValue()I

    move-result v23

    .line 159
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getMigrateSessionsEarlyV2()Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;->getValue()I

    move-result v24

    .line 160
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getDisableBidirectionalStreamsOption()Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;->getValue()I

    move-result v25

    .line 161
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getMaxTimeBeforeCryptoHandshakeSecondsOption()I

    move-result v26

    .line 162
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getMaxIdleTimeBeforeCryptoHandshakeSecondsOption()I

    move-result v27

    .line 163
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getEnableSocketRecvOptimizationOption()Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;->getValue()I

    move-result v28

    .line 165
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getAsyncDnsEnableOption()Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;->getValue()I

    move-result v29

    .line 167
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getStaleDnsEnableOption()Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;->getValue()I

    move-result v30

    .line 168
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getStaleDnsDelayMillisOption()I

    move-result v31

    .line 169
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getStaleDnsMaxExpiredTimeMillisOption()I

    move-result v32

    .line 170
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getStaleDnsMaxStaleUsesOption()I

    move-result v33

    .line 171
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getStaleDnsAllowOtherNetworkOption()Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;->getValue()I

    move-result v34

    .line 172
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getStaleDnsPersistToDiskOption()Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;->getValue()I

    move-result v35

    .line 173
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getStaleDnsPersistDelayMillisOption()I

    move-result v36

    .line 174
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getStaleDnsUseStaleOnNameNotResolvedOption()Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;->getValue()I

    move-result v37

    .line 175
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getDisableIpv6OnWifiOption()Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;->getValue()I

    move-result v38

    .line 176
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInfo;->getCronetInitializationRef()J

    move-result-wide v39

    .line 177
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v41

    .line 136
    const/16 v2, 0x2bf

    move-wide/from16 v3, p1

    invoke-static/range {v2 .. v41}, Landroid/net/http/internal/org/chromium/net/telemetry/CronetStatsLog;->write(IJIIIIIZZIZZZILjava/lang/String;IIIIIIIIIIIIIIIIIIIIIJI)V
    :try_end_e0
    .catchall {:try_start_7 .. :try_end_e0} :catchall_e6

    .line 178
    .end local v0    # "experimentalOptions":Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;
    if-eqz v1, :cond_e5

    :try_start_e2
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_e5
    .catch Ljava/lang/Exception; {:try_start_e2 .. :try_end_e5} :catch_f3

    .line 186
    .end local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_e5
    goto :goto_114

    .line 130
    .restart local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :catchall_e6
    move-exception v0

    move-object v2, v0

    if-eqz v1, :cond_f2

    :try_start_ea
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_ed
    .catchall {:try_start_ea .. :try_end_ed} :catchall_ee

    goto :goto_f2

    :catchall_ee
    move-exception v0

    :try_start_ef
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/telemetry/CronetLoggerImpl;
    .end local p1    # "cronetEngineId":J
    .end local p3    # "builder":Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInfo;
    .end local p4    # "version":Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;
    .end local p5    # "source":Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;
    :cond_f2
    :goto_f2
    throw v2
    :try_end_f3
    .catch Ljava/lang/Exception; {:try_start_ef .. :try_end_f3} :catch_f3

    .line 178
    .end local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/telemetry/CronetLoggerImpl;
    .restart local p1    # "cronetEngineId":J
    .restart local p3    # "builder":Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInfo;
    .restart local p4    # "version":Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;
    .restart local p5    # "source":Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;
    :catch_f3
    move-exception v0

    .line 179
    .local v0, "e":Ljava/lang/Exception;
    sget-object v1, Landroid/net/http/internal/org/chromium/net/telemetry/CronetLoggerImpl;->TAG:Ljava/lang/String;

    const/4 v2, 0x3

    invoke-static {v1, v2}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_114

    .line 180
    sget-object v1, Landroid/net/http/internal/org/chromium/net/telemetry/CronetLoggerImpl;->TAG:Ljava/lang/String;

    .line 184
    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    .line 182
    const-string v3, "Failed to log CronetEngine:%s creation: %s"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 180
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 187
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_114
    :goto_114
    return-void
.end method

.method public blacklist writeCronetTrafficReported(JLandroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;I)V
    .registers 50
    .param p1, "cronetEngineId"    # J
    .param p3, "trafficInfo"    # Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;
    .param p4, "samplesRateLimitedCount"    # I

    .line 193
    :try_start_0
    const-string v0, "CronetLoggerImpl#writeCronetTrafficReported"

    .line 194
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_6} :catch_ee

    move-object v1, v0

    .line 195
    .local v1, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    nop

    .line 199
    :try_start_8
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;->getRequestHeaderSizeInBytes()J

    move-result-wide v2

    .line 198
    invoke-static {v2, v3}, Landroid/net/http/internal/org/chromium/net/telemetry/SizeBuckets;->calcRequestHeadersSizeBucket(J)I

    move-result v7

    .line 200
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;->getRequestBodySizeInBytes()J

    move-result-wide v2

    invoke-static {v2, v3}, Landroid/net/http/internal/org/chromium/net/telemetry/SizeBuckets;->calcRequestBodySizeBucket(J)I

    move-result v8

    .line 202
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;->getResponseHeaderSizeInBytes()J

    move-result-wide v2

    .line 201
    invoke-static {v2, v3}, Landroid/net/http/internal/org/chromium/net/telemetry/SizeBuckets;->calcResponseHeadersSizeBucket(J)I

    move-result v9

    .line 204
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;->getResponseBodySizeInBytes()J

    move-result-wide v2

    .line 203
    invoke-static {v2, v3}, Landroid/net/http/internal/org/chromium/net/telemetry/SizeBuckets;->calcResponseBodySizeBucket(J)I

    move-result v10

    .line 205
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;->getResponseStatusCode()I

    move-result v11

    .line 206
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;->getNegotiatedProtocol()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/Hash;->hash(Ljava/lang/String;)J

    move-result-wide v12

    .line 207
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;->getHeadersLatency()Ljava/time/Duration;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/Duration;->toMillis()J

    move-result-wide v2

    long-to-int v14, v2

    .line 208
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;->getTotalLatency()Ljava/time/Duration;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/Duration;->toMillis()J

    move-result-wide v2

    long-to-int v15, v2

    .line 209
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;->wasConnectionMigrationAttempted()Z

    move-result v16

    .line 210
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;->didConnectionMigrationSucceed()Z

    move-result v17

    .line 212
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;->getTerminalState()Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestTerminalState;

    move-result-object v0

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/CronetLoggerImpl;->convertToProtoCronetRequestTerminalState(Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestTerminalState;)I

    move-result v19

    .line 213
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;->getNonfinalUserCallbackExceptionCount()I

    move-result v20

    .line 216
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;->getReadCount()I

    move-result v25

    .line 217
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;->getOnUploadReadCount()I

    move-result v26

    .line 218
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;->getIsBidiStream()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;->fromBoolean(Ljava/lang/Boolean;)Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;->getValue()I

    move-result v27

    .line 219
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;->getFinalUserCallbackThrew()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;->fromBoolean(Ljava/lang/Boolean;)Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;->getValue()I

    move-result v28

    .line 220
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;->getUid()I

    move-result v29

    .line 221
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;->getNetworkInternalErrorCode()I

    move-result v30

    .line 222
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;->getQuicErrorCode()I

    move-result v31

    .line 223
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;->getConnectionCloseSource()I

    move-result v0

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/CronetLoggerImpl;->convertToProtoConnectionCloseSource(I)I

    move-result v32

    .line 224
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;->getFailureReason()Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestFailureReason;

    move-result-object v0

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/CronetLoggerImpl;->convertToProtoFailureReason(Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo$RequestFailureReason;)I

    move-result v33

    .line 225
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;->getIsSocketReused()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;->fromBoolean(Ljava/lang/Boolean;)Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;->getValue()I

    move-result v34

    .line 226
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;->getCronetVersion()Ljava/lang/String;

    move-result-object v35

    .line 228
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;->getCronetSource()Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;

    move-result-object v0

    .line 227
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/telemetry/CronetLoggerImpl;->convertToProtoCronetEngineBuilderInitializedSource(Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;)I

    move-result v36

    .line 229
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;->getTimeToEstablishDNSMillis()J

    move-result-wide v37

    .line 230
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;->getTimeToEstablishSSLMillis()J

    move-result-wide v39

    .line 231
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;->getTimeToConnectMillis()J

    move-result-wide v41

    .line 232
    invoke-virtual/range {p3 .. p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;->getTimeToSendFirstByteMillis()J

    move-result-wide v43

    .line 195
    const/16 v4, 0x2c0

    const-wide/16 v21, -0x1

    const-wide/16 v23, -0x1

    move-wide/from16 v5, p1

    move/from16 v18, p4

    invoke-static/range {v4 .. v44}, Landroid/net/http/internal/org/chromium/net/telemetry/CronetStatsLog;->write(IJIIIIIJIIZZIIIJJIIIIIIIIIILjava/lang/String;IJJJJ)V
    :try_end_d7
    .catchall {:try_start_8 .. :try_end_d7} :catchall_e1

    .line 233
    if-eqz v1, :cond_dc

    :try_start_d9
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_dc
    .catch Ljava/lang/Exception; {:try_start_d9 .. :try_end_dc} :catch_ee

    .line 243
    .end local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_dc
    move-object/from16 v1, p0

    move/from16 v3, p4

    goto :goto_118

    .line 193
    .restart local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :catchall_e1
    move-exception v0

    move-object v2, v0

    if-eqz v1, :cond_ed

    :try_start_e5
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_e8
    .catchall {:try_start_e5 .. :try_end_e8} :catchall_e9

    goto :goto_ed

    :catchall_e9
    move-exception v0

    :try_start_ea
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/telemetry/CronetLoggerImpl;
    .end local p1    # "cronetEngineId":J
    .end local p3    # "trafficInfo":Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;
    .end local p4    # "samplesRateLimitedCount":I
    :cond_ed
    :goto_ed
    throw v2
    :try_end_ee
    .catch Ljava/lang/Exception; {:try_start_ea .. :try_end_ee} :catch_ee

    .line 233
    .end local v1    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/telemetry/CronetLoggerImpl;
    .restart local p1    # "cronetEngineId":J
    .restart local p3    # "trafficInfo":Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetTrafficInfo;
    .restart local p4    # "samplesRateLimitedCount":I
    :catch_ee
    move-exception v0

    .line 235
    .local v0, "e":Ljava/lang/Exception;
    move-object/from16 v1, p0

    iget-object v2, v1, Landroid/net/http/internal/org/chromium/net/telemetry/CronetLoggerImpl;->mSamplesRateLimited:Ljava/util/concurrent/atomic/AtomicInteger;

    move/from16 v3, p4

    invoke-virtual {v2, v3}, Ljava/util/concurrent/atomic/AtomicInteger;->addAndGet(I)I

    .line 236
    sget-object v2, Landroid/net/http/internal/org/chromium/net/telemetry/CronetLoggerImpl;->TAG:Ljava/lang/String;

    const/4 v4, 0x3

    invoke-static {v2, v4}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_118

    .line 237
    sget-object v2, Landroid/net/http/internal/org/chromium/net/telemetry/CronetLoggerImpl;->TAG:Ljava/lang/String;

    .line 241
    invoke-static/range {p1 .. p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    .line 239
    const-string v5, "Failed to log cronet traffic sample for CronetEngine %s: %s"

    invoke-static {v5, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 237
    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 244
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_118
    :goto_118
    return-void
.end method
