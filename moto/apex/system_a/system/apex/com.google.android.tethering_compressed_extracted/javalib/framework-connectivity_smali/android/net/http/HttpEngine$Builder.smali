.class public Landroid/net/http/HttpEngine$Builder;
.super Ljava/lang/Object;
.source "HttpEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/HttpEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/HttpEngine$Builder$ExperimentalOptionsPatch;
    }
.end annotation


# static fields
.field public static final whitelist HTTP_CACHE_DISABLED:I = 0x0

.field public static final whitelist HTTP_CACHE_DISK:I = 0x3

.field public static final whitelist HTTP_CACHE_DISK_NO_HTTP:I = 0x2

.field public static final whitelist HTTP_CACHE_IN_MEMORY:I = 0x1


# instance fields
.field private final blacklist mBackend:Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

.field private final blacklist mExperimentalOptionsPatches:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/net/http/HttpEngine$Builder$ExperimentalOptionsPatch;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mParsedExperimentalOptions:Lorg/json/JSONObject;


# direct methods
.method public constructor whitelist <init>(Landroid/content/Context;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;

    .line 146
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 636
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/net/http/HttpEngine$Builder;->mExperimentalOptionsPatches:Ljava/util/List;

    .line 638
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Landroid/net/http/HttpEngine$Builder;->mParsedExperimentalOptions:Lorg/json/JSONObject;

    .line 147
    const-string v0, "HttpEngine.Builder#init"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 148
    .local v0, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_17
    new-instance v1, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    new-instance v2, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetEngineBuilderImpl;

    invoke-direct {v2, p1}, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetEngineBuilderImpl;-><init>(Landroid/content/Context;)V

    invoke-direct {v1, v2}, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;-><init>(Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;)V

    iput-object v1, p0, Landroid/net/http/HttpEngine$Builder;->mBackend:Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;
    :try_end_23
    .catchall {:try_start_17 .. :try_end_23} :catchall_29

    .line 151
    if-eqz v0, :cond_28

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 152
    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_28
    return-void

    .line 147
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :catchall_29
    move-exception v1

    if-eqz v0, :cond_34

    :try_start_2c
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_2f
    .catchall {:try_start_2c .. :try_end_2f} :catchall_30

    goto :goto_34

    :catchall_30
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_34
    :goto_34
    throw v1
.end method

.method private static blacklist createDefaultIfAbsent(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 7
    .param p0, "jsonObject"    # Lorg/json/JSONObject;
    .param p1, "key"    # Ljava/lang/String;

    .line 616
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 617
    .local v0, "object":Lorg/json/JSONObject;
    if-nez v0, :cond_30

    .line 618
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    move-object v0, v1

    .line 620
    :try_start_c
    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_f
    .catch Lorg/json/JSONException; {:try_start_c .. :try_end_f} :catch_10

    .line 624
    goto :goto_30

    .line 621
    :catch_10
    move-exception v1

    .line 622
    .local v1, "e":Lorg/json/JSONException;
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed adding a default object for key ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "]"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 627
    .end local v1    # "e":Lorg/json/JSONException;
    :cond_30
    :goto_30
    return-object v0
.end method

.method static synthetic blacklist lambda$setConnectionMigrationOptions$2(Landroid/net/http/ConnectionMigrationOptions;Lorg/json/JSONObject;)V
    .registers 9
    .param p0, "options"    # Landroid/net/http/ConnectionMigrationOptions;
    .param p1, "experimentalOptions"    # Lorg/json/JSONObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 516
    const-string v0, "QUIC"

    invoke-static {p1, v0}, Landroid/net/http/HttpEngine$Builder;->createDefaultIfAbsent(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 518
    .local v0, "quicOptions":Lorg/json/JSONObject;
    invoke-virtual {p0}, Landroid/net/http/ConnectionMigrationOptions;->getDefaultNetworkMigration()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1d

    .line 519
    nop

    .line 521
    invoke-virtual {p0}, Landroid/net/http/ConnectionMigrationOptions;->getDefaultNetworkMigration()I

    move-result v1

    if-ne v1, v3, :cond_17

    move v1, v3

    goto :goto_18

    :cond_17
    move v1, v2

    .line 519
    :goto_18
    const-string v4, "migrate_sessions_on_network_change_v2"

    invoke-virtual {v0, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 525
    :cond_1d
    invoke-virtual {p0}, Landroid/net/http/ConnectionMigrationOptions;->getPathDegradationMigration()I

    move-result v1

    if-eqz v1, :cond_60

    .line 526
    nop

    .line 527
    invoke-virtual {p0}, Landroid/net/http/ConnectionMigrationOptions;->getPathDegradationMigration()I

    move-result v1

    if-ne v1, v3, :cond_2c

    move v1, v3

    goto :goto_2d

    :cond_2c
    move v1, v2

    .line 529
    .local v1, "pathDegradationValue":Z
    :goto_2d
    const/4 v4, 0x0

    .line 531
    .local v4, "skipPortMigrationFlag":Z
    invoke-virtual {p0}, Landroid/net/http/ConnectionMigrationOptions;->getAllowNonDefaultNetworkUsage()I

    move-result v5

    if-eqz v5, :cond_59

    .line 533
    nop

    .line 534
    invoke-virtual {p0}, Landroid/net/http/ConnectionMigrationOptions;->getAllowNonDefaultNetworkUsage()I

    move-result v5

    if-ne v5, v3, :cond_3d

    move v5, v3

    goto :goto_3e

    :cond_3d
    move v5, v2

    .line 536
    .local v5, "nonDefaultNetworkValue":Z
    :goto_3e
    if-nez v1, :cond_4b

    if-nez v5, :cond_43

    goto :goto_4b

    .line 539
    :cond_43
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "Unable to turn on non-default network usage without path degradation migration!"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 542
    :cond_4b
    :goto_4b
    const-string v6, "migrate_sessions_early_v2"

    if-eqz v1, :cond_56

    if-eqz v5, :cond_56

    .line 546
    invoke-virtual {v0, v6, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 547
    const/4 v4, 0x1

    goto :goto_59

    .line 549
    :cond_56
    invoke-virtual {v0, v6, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 553
    .end local v5    # "nonDefaultNetworkValue":Z
    :cond_59
    :goto_59
    if-nez v4, :cond_60

    .line 554
    const-string v2, "allow_port_migration"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 557
    .end local v1    # "pathDegradationValue":Z
    .end local v4    # "skipPortMigrationFlag":Z
    :cond_60
    return-void
.end method

.method static synthetic blacklist lambda$setDnsOptions$1(Landroid/net/http/DnsOptions;Lorg/json/JSONObject;)V
    .registers 10
    .param p0, "options"    # Landroid/net/http/DnsOptions;
    .param p1, "experimentalOptions"    # Lorg/json/JSONObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 424
    nop

    .line 425
    const-string v0, "AsyncDNS"

    invoke-static {p1, v0}, Landroid/net/http/HttpEngine$Builder;->createDefaultIfAbsent(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 427
    .local v0, "asyncDnsOptions":Lorg/json/JSONObject;
    invoke-virtual {p0}, Landroid/net/http/DnsOptions;->getUseHttpStackDnsResolver()I

    move-result v1

    const-string v2, "enable"

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_1e

    .line 428
    nop

    .line 430
    invoke-virtual {p0}, Landroid/net/http/DnsOptions;->getUseHttpStackDnsResolver()I

    move-result v1

    if-ne v1, v4, :cond_1a

    move v1, v4

    goto :goto_1b

    :cond_1a
    move v1, v3

    .line 428
    :goto_1b
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 433
    :cond_1e
    nop

    .line 434
    const-string v1, "StaleDNS"

    invoke-static {p1, v1}, Landroid/net/http/HttpEngine$Builder;->createDefaultIfAbsent(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 436
    .local v1, "staleDnsOptions":Lorg/json/JSONObject;
    invoke-virtual {p0}, Landroid/net/http/DnsOptions;->getStaleDns()I

    move-result v5

    if-eqz v5, :cond_38

    .line 437
    nop

    .line 438
    invoke-virtual {p0}, Landroid/net/http/DnsOptions;->getStaleDns()I

    move-result v5

    if-ne v5, v4, :cond_34

    move v5, v4

    goto :goto_35

    :cond_34
    move v5, v3

    .line 437
    :goto_35
    invoke-virtual {v1, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 441
    :cond_38
    invoke-virtual {p0}, Landroid/net/http/DnsOptions;->getPersistHostCache()I

    move-result v2

    if-eqz v2, :cond_4d

    .line 442
    nop

    .line 444
    invoke-virtual {p0}, Landroid/net/http/DnsOptions;->getPersistHostCache()I

    move-result v2

    if-ne v2, v4, :cond_47

    move v2, v4

    goto :goto_48

    :cond_47
    move v2, v3

    .line 442
    :goto_48
    const-string v5, "persist_to_disk"

    invoke-virtual {v1, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 447
    :cond_4d
    invoke-virtual {p0}, Landroid/net/http/DnsOptions;->getPersistHostCachePeriod()Ljava/time/Duration;

    move-result-object v2

    if-eqz v2, :cond_61

    .line 448
    nop

    .line 450
    invoke-virtual {p0}, Landroid/net/http/DnsOptions;->getPersistHostCachePeriod()Ljava/time/Duration;

    move-result-object v2

    invoke-virtual {v2}, Ljava/time/Duration;->toMillis()J

    move-result-wide v5

    .line 448
    const-string v2, "persist_delay_ms"

    invoke-virtual {v1, v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 453
    :cond_61
    invoke-virtual {p0}, Landroid/net/http/DnsOptions;->getStaleDnsOptions()Landroid/net/http/DnsOptions$StaleDnsOptions;

    move-result-object v2

    if-eqz v2, :cond_be

    .line 454
    nop

    .line 455
    invoke-virtual {p0}, Landroid/net/http/DnsOptions;->getStaleDnsOptions()Landroid/net/http/DnsOptions$StaleDnsOptions;

    move-result-object v2

    .line 457
    .local v2, "staleDnsOptionsJava":Landroid/net/http/DnsOptions$StaleDnsOptions;
    invoke-virtual {v2}, Landroid/net/http/DnsOptions$StaleDnsOptions;->getAllowCrossNetworkUsage()I

    move-result v5

    if-eqz v5, :cond_81

    .line 459
    nop

    .line 461
    invoke-virtual {v2}, Landroid/net/http/DnsOptions$StaleDnsOptions;->getAllowCrossNetworkUsage()I

    move-result v5

    if-ne v5, v4, :cond_7b

    move v5, v4

    goto :goto_7c

    :cond_7b
    move v5, v3

    .line 459
    :goto_7c
    const-string v6, "allow_other_network"

    invoke-virtual {v1, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 465
    :cond_81
    invoke-virtual {v2}, Landroid/net/http/DnsOptions$StaleDnsOptions;->getFreshLookupTimeout()Ljava/time/Duration;

    move-result-object v5

    if-eqz v5, :cond_95

    .line 466
    nop

    .line 468
    invoke-virtual {v2}, Landroid/net/http/DnsOptions$StaleDnsOptions;->getFreshLookupTimeout()Ljava/time/Duration;

    move-result-object v5

    invoke-virtual {v5}, Ljava/time/Duration;->toMillis()J

    move-result-wide v5

    .line 466
    const-string v7, "delay_ms"

    invoke-virtual {v1, v7, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 471
    :cond_95
    invoke-virtual {v2}, Landroid/net/http/DnsOptions$StaleDnsOptions;->getUseStaleOnNameNotResolved()I

    move-result v5

    if-eqz v5, :cond_aa

    .line 473
    nop

    .line 475
    invoke-virtual {v2}, Landroid/net/http/DnsOptions$StaleDnsOptions;->getUseStaleOnNameNotResolved()I

    move-result v5

    if-ne v5, v4, :cond_a4

    move v5, v4

    goto :goto_a5

    :cond_a4
    move v5, v3

    .line 473
    :goto_a5
    const-string v6, "use_stale_on_name_not_resolved"

    invoke-virtual {v1, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 479
    :cond_aa
    invoke-virtual {v2}, Landroid/net/http/DnsOptions$StaleDnsOptions;->getMaxExpiredDelay()Ljava/time/Duration;

    move-result-object v5

    if-eqz v5, :cond_be

    .line 480
    nop

    .line 482
    invoke-virtual {v2}, Landroid/net/http/DnsOptions$StaleDnsOptions;->getMaxExpiredDelay()Ljava/time/Duration;

    move-result-object v5

    invoke-virtual {v5}, Ljava/time/Duration;->toMillis()J

    move-result-wide v5

    .line 480
    const-string v7, "max_expired_time_ms"

    invoke-virtual {v1, v7, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 486
    .end local v2    # "staleDnsOptionsJava":Landroid/net/http/DnsOptions$StaleDnsOptions;
    :cond_be
    const-string v2, "QUIC"

    invoke-static {p1, v2}, Landroid/net/http/HttpEngine$Builder;->createDefaultIfAbsent(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 488
    .local v2, "quicOptions":Lorg/json/JSONObject;
    invoke-virtual {p0}, Landroid/net/http/DnsOptions;->getPreestablishConnectionsToStaleDnsResults()I

    move-result v5

    if-eqz v5, :cond_d7

    .line 490
    nop

    .line 492
    invoke-virtual {p0}, Landroid/net/http/DnsOptions;->getPreestablishConnectionsToStaleDnsResults()I

    move-result v5

    if-ne v5, v4, :cond_d2

    move v3, v4

    .line 490
    :cond_d2
    const-string v4, "race_stale_dns_on_connection"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 495
    :cond_d7
    return-void
.end method

.method static synthetic blacklist lambda$setQuicOptions$0(Landroid/net/http/QuicOptions;Lorg/json/JSONObject;)V
    .registers 6
    .param p0, "options"    # Landroid/net/http/QuicOptions;
    .param p1, "experimentalOptions"    # Lorg/json/JSONObject;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 382
    const-string v0, "QUIC"

    invoke-static {p1, v0}, Landroid/net/http/HttpEngine$Builder;->createDefaultIfAbsent(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 384
    .local v0, "quicOptions":Lorg/json/JSONObject;
    invoke-virtual {p0}, Landroid/net/http/QuicOptions;->getAllowedQuicHosts()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_20

    .line 385
    nop

    .line 387
    invoke-virtual {p0}, Landroid/net/http/QuicOptions;->getAllowedQuicHosts()Ljava/util/Set;

    move-result-object v1

    const-string v2, ","

    invoke-static {v2, v1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v1

    .line 385
    const-string v2, "host_whitelist"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 390
    :cond_20
    invoke-virtual {p0}, Landroid/net/http/QuicOptions;->hasInMemoryServerConfigsCacheSize()Z

    move-result v1

    if-eqz v1, :cond_30

    .line 391
    nop

    .line 393
    invoke-virtual {p0}, Landroid/net/http/QuicOptions;->getInMemoryServerConfigsCacheSize()I

    move-result v1

    .line 391
    const-string v2, "max_server_configs_stored_in_properties"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 396
    :cond_30
    invoke-virtual {p0}, Landroid/net/http/QuicOptions;->getHandshakeUserAgent()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3f

    .line 397
    const-string v1, "user_agent_id"

    invoke-virtual {p0}, Landroid/net/http/QuicOptions;->getHandshakeUserAgent()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 400
    :cond_3f
    invoke-virtual {p0}, Landroid/net/http/QuicOptions;->getIdleConnectionTimeout()Ljava/time/Duration;

    move-result-object v1

    if-eqz v1, :cond_53

    .line 401
    nop

    .line 403
    invoke-virtual {p0}, Landroid/net/http/QuicOptions;->getIdleConnectionTimeout()Ljava/time/Duration;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/Duration;->toSeconds()J

    move-result-wide v1

    .line 401
    const-string v3, "idle_connection_timeout_seconds"

    invoke-virtual {v0, v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 405
    :cond_53
    return-void
.end method


# virtual methods
.method public whitelist addPublicKeyPins(Ljava/lang/String;Ljava/util/Set;ZLjava/time/Instant;)Landroid/net/http/HttpEngine$Builder;
    .registers 7
    .param p1, "hostName"    # Ljava/lang/String;
    .param p3, "includeSubdomains"    # Z
    .param p4, "expirationInstant"    # Ljava/time/Instant;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "[B>;Z",
            "Ljava/time/Instant;",
            ")",
            "Landroid/net/http/HttpEngine$Builder;"
        }
    .end annotation

    .line 341
    .local p2, "pinsSha256":Ljava/util/Set;, "Ljava/util/Set<[B>;"
    iget-object v0, p0, Landroid/net/http/HttpEngine$Builder;->mBackend:Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    .line 342
    invoke-static {p4}, Ljava/util/Date;->from(Ljava/time/Instant;)Ljava/util/Date;

    move-result-object v1

    .line 341
    invoke-virtual {v0, p1, p2, p3, v1}, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;->addPublicKeyPins(Ljava/lang/String;Ljava/util/Set;ZLjava/util/Date;)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    .line 343
    return-object p0
.end method

.method public whitelist addQuicHint(Ljava/lang/String;II)Landroid/net/http/HttpEngine$Builder;
    .registers 5
    .param p1, "host"    # Ljava/lang/String;
    .param p2, "port"    # I
    .param p3, "alternatePort"    # I

    .line 300
    iget-object v0, p0, Landroid/net/http/HttpEngine$Builder;->mBackend:Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    invoke-virtual {v0, p1, p2, p3}, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;->addQuicHint(Ljava/lang/String;II)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    .line 301
    return-object p0
.end method

.method public whitelist build()Landroid/net/http/HttpEngine;
    .registers 6

    .line 602
    const-string v0, "HttpEngine#build"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 603
    .local v0, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_6
    iget-object v1, p0, Landroid/net/http/HttpEngine$Builder;->mExperimentalOptionsPatches:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_28

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/HttpEngine$Builder$ExperimentalOptionsPatch;
    :try_end_18
    .catchall {:try_start_6 .. :try_end_18} :catchall_44

    .line 605
    .local v2, "patch":Landroid/net/http/HttpEngine$Builder$ExperimentalOptionsPatch;
    :try_start_18
    iget-object v3, p0, Landroid/net/http/HttpEngine$Builder;->mParsedExperimentalOptions:Lorg/json/JSONObject;

    invoke-interface {v2, v3}, Landroid/net/http/HttpEngine$Builder$ExperimentalOptionsPatch;->applyTo(Lorg/json/JSONObject;)V
    :try_end_1d
    .catch Lorg/json/JSONException; {:try_start_18 .. :try_end_1d} :catch_1f
    .catchall {:try_start_18 .. :try_end_1d} :catchall_44

    .line 608
    nop

    .line 609
    .end local v2    # "patch":Landroid/net/http/HttpEngine$Builder$ExperimentalOptionsPatch;
    goto :goto_c

    .line 606
    .restart local v2    # "patch":Landroid/net/http/HttpEngine$Builder$ExperimentalOptionsPatch;
    :catch_1f
    move-exception v1

    .line 607
    .local v1, "e":Lorg/json/JSONException;
    :try_start_20
    new-instance v3, Ljava/lang/IllegalStateException;

    const-string v4, "Unable to apply JSON patch!"

    invoke-direct {v3, v4, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/HttpEngine$Builder;
    throw v3

    .line 610
    .end local v1    # "e":Lorg/json/JSONException;
    .end local v2    # "patch":Landroid/net/http/HttpEngine$Builder$ExperimentalOptionsPatch;
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/HttpEngine$Builder;
    :cond_28
    iget-object v1, p0, Landroid/net/http/HttpEngine$Builder;->mBackend:Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    iget-object v2, p0, Landroid/net/http/HttpEngine$Builder;->mParsedExperimentalOptions:Lorg/json/JSONObject;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;->setExperimentalOptions(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    .line 611
    new-instance v1, Landroid/net/http/CronetEngineWrapper;

    iget-object v2, p0, Landroid/net/http/HttpEngine$Builder;->mBackend:Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;->build()Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/net/http/CronetEngineWrapper;-><init>(Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine;)V
    :try_end_3e
    .catchall {:try_start_20 .. :try_end_3e} :catchall_44

    .line 612
    if-eqz v0, :cond_43

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 611
    :cond_43
    return-object v1

    .line 602
    :catchall_44
    move-exception v1

    if-eqz v0, :cond_4f

    :try_start_47
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_4a
    .catchall {:try_start_47 .. :try_end_4a} :catchall_4b

    goto :goto_4f

    :catchall_4b
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4f
    :goto_4f
    throw v1
.end method

.method public whitelist getDefaultUserAgent()Ljava/lang/String;
    .registers 2

    .line 164
    iget-object v0, p0, Landroid/net/http/HttpEngine$Builder;->mBackend:Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;->getDefaultUserAgent()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist setConnectionMigrationOptions(Landroid/net/http/ConnectionMigrationOptions;)Landroid/net/http/HttpEngine$Builder;
    .registers 4
    .param p1, "options"    # Landroid/net/http/ConnectionMigrationOptions;

    .line 514
    iget-object v0, p0, Landroid/net/http/HttpEngine$Builder;->mExperimentalOptionsPatches:Ljava/util/List;

    new-instance v1, Landroid/net/http/HttpEngine$Builder$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1}, Landroid/net/http/HttpEngine$Builder$$ExternalSyntheticLambda0;-><init>(Landroid/net/http/ConnectionMigrationOptions;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 558
    return-object p0
.end method

.method public whitelist setDnsOptions(Landroid/net/http/DnsOptions;)Landroid/net/http/HttpEngine$Builder;
    .registers 4
    .param p1, "options"    # Landroid/net/http/DnsOptions;

    .line 422
    iget-object v0, p0, Landroid/net/http/HttpEngine$Builder;->mExperimentalOptionsPatches:Ljava/util/List;

    new-instance v1, Landroid/net/http/HttpEngine$Builder$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1}, Landroid/net/http/HttpEngine$Builder$$ExternalSyntheticLambda1;-><init>(Landroid/net/http/DnsOptions;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 496
    return-object p0
.end method

.method public whitelist setEnableBrotli(Z)Landroid/net/http/HttpEngine$Builder;
    .registers 3
    .param p1, "value"    # Z

    .line 239
    iget-object v0, p0, Landroid/net/http/HttpEngine$Builder;->mBackend:Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;->enableBrotli(Z)Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;

    .line 240
    return-object p0
.end method

.method public whitelist setEnableHttp2(Z)Landroid/net/http/HttpEngine$Builder;
    .registers 3
    .param p1, "value"    # Z

    .line 224
    iget-object v0, p0, Landroid/net/http/HttpEngine$Builder;->mBackend:Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;->enableHttp2(Z)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    .line 225
    return-object p0
.end method

.method public whitelist setEnableHttpCache(IJ)Landroid/net/http/HttpEngine$Builder;
    .registers 5
    .param p1, "cacheMode"    # I
    .param p2, "maxSize"    # J

    .line 282
    iget-object v0, p0, Landroid/net/http/HttpEngine$Builder;->mBackend:Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    invoke-virtual {v0, p1, p2, p3}, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;->enableHttpCache(IJ)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    .line 283
    return-object p0
.end method

.method public whitelist setEnablePublicKeyPinningBypassForLocalTrustAnchors(Z)Landroid/net/http/HttpEngine$Builder;
    .registers 3
    .param p1, "value"    # Z

    .line 362
    iget-object v0, p0, Landroid/net/http/HttpEngine$Builder;->mBackend:Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;->enablePublicKeyPinningBypassForLocalTrustAnchors(Z)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    .line 363
    return-object p0
.end method

.method public whitelist setEnableQuic(Z)Landroid/net/http/HttpEngine$Builder;
    .registers 3
    .param p1, "value"    # Z

    .line 210
    iget-object v0, p0, Landroid/net/http/HttpEngine$Builder;->mBackend:Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;->enableQuic(Z)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    .line 211
    return-object p0
.end method

.method public blacklist setProxyOptions(Landroid/net/http/ProxyOptions;)Landroid/net/http/HttpEngine$Builder;
    .registers 4
    .param p1, "options"    # Landroid/net/http/ProxyOptions;

    .line 591
    iget-object v0, p0, Landroid/net/http/HttpEngine$Builder;->mBackend:Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/http/ProxyOptions;

    invoke-static {v0, v1}, Landroid/net/http/ProxyOptions;->apply(Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;Landroid/net/http/ProxyOptions;)V

    .line 592
    return-object p0
.end method

.method public whitelist setQuicOptions(Landroid/net/http/QuicOptions;)Landroid/net/http/HttpEngine$Builder;
    .registers 4
    .param p1, "options"    # Landroid/net/http/QuicOptions;

    .line 380
    iget-object v0, p0, Landroid/net/http/HttpEngine$Builder;->mExperimentalOptionsPatches:Ljava/util/List;

    new-instance v1, Landroid/net/http/HttpEngine$Builder$$ExternalSyntheticLambda2;

    invoke-direct {v1, p1}, Landroid/net/http/HttpEngine$Builder$$ExternalSyntheticLambda2;-><init>(Landroid/net/http/QuicOptions;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 406
    return-object p0
.end method

.method public whitelist setStoragePath(Ljava/lang/String;)Landroid/net/http/HttpEngine$Builder;
    .registers 3
    .param p1, "value"    # Ljava/lang/String;

    .line 196
    iget-object v0, p0, Landroid/net/http/HttpEngine$Builder;->mBackend:Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;->setStoragePath(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    .line 197
    return-object p0
.end method

.method public whitelist setUserAgent(Ljava/lang/String;)Landroid/net/http/HttpEngine$Builder;
    .registers 3
    .param p1, "userAgent"    # Ljava/lang/String;

    .line 178
    iget-object v0, p0, Landroid/net/http/HttpEngine$Builder;->mBackend:Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;->setUserAgent(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    .line 179
    return-object p0
.end method
