.class Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper;
.super Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
.source "AndroidHttpEngineBuilderWrapper.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "HttpEngBuilderWrap"

.field private static blacklist sLibraryLoaderUnsupportedLogged:Z

.field private static blacklist sNQEUnsupportedLogged:Z


# instance fields
.field private final blacklist mBackend:Landroid/net/http/HttpEngine$Builder;


# direct methods
.method public constructor blacklist <init>(Landroid/net/http/HttpEngine$Builder;)V
    .registers 2
    .param p1, "backend"    # Landroid/net/http/HttpEngine$Builder;

    .line 35
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;-><init>()V

    .line 36
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper;->mBackend:Landroid/net/http/HttpEngine$Builder;

    .line 37
    return-void
.end method

.method private static blacklist optionalBooleanToMigrationOptionState(Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;)I
    .registers 4
    .param p0, "value"    # Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;

    .line 260
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper$1;->$SwitchMap$org$chromium$net$telemetry$OptionalBoolean:[I

    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_2a

    .line 269
    new-instance v0, Ljava/lang/AssertionError;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid OptionalBoolean value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0

    .line 266
    :pswitch_24
    const/4 v0, 0x0

    return v0

    .line 264
    :pswitch_26
    const/4 v0, 0x2

    return v0

    .line 262
    :pswitch_28
    const/4 v0, 0x1

    return v0

    :pswitch_data_2a
    .packed-switch 0x1
        :pswitch_28
        :pswitch_26
        :pswitch_24
    .end packed-switch
.end method

.method public static blacklist parseConnectionMigrationOptions(Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;)Landroid/net/http/ConnectionMigrationOptions;
    .registers 4
    .param p0, "options"    # Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;

    .line 160
    new-instance v0, Landroid/net/http/ConnectionMigrationOptions$Builder;

    invoke-direct {v0}, Landroid/net/http/ConnectionMigrationOptions$Builder;-><init>()V

    .line 163
    .local v0, "cmOptionsBuilder":Landroid/net/http/ConnectionMigrationOptions$Builder;
    nop

    .line 165
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getMigrateSessionsOnNetworkChangeV2Option()Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;

    move-result-object v1

    .line 164
    invoke-static {v1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper;->optionalBooleanToMigrationOptionState(Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;)I

    move-result v1

    .line 163
    invoke-virtual {v0, v1}, Landroid/net/http/ConnectionMigrationOptions$Builder;->setDefaultNetworkMigration(I)Landroid/net/http/ConnectionMigrationOptions$Builder;

    .line 166
    nop

    .line 167
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getAllowPortMigration()Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;

    move-result-object v1

    invoke-static {v1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper;->optionalBooleanToMigrationOptionState(Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;)I

    move-result v1

    .line 166
    invoke-virtual {v0, v1}, Landroid/net/http/ConnectionMigrationOptions$Builder;->setPathDegradationMigration(I)Landroid/net/http/ConnectionMigrationOptions$Builder;

    .line 169
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getMigrateSessionsEarlyV2()Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;

    move-result-object v1

    .line 170
    .local v1, "migrateSessionsEarly":Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;
    nop

    .line 171
    invoke-static {v1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper;->optionalBooleanToMigrationOptionState(Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;)I

    move-result v2

    .line 170
    invoke-virtual {v0, v2}, Landroid/net/http/ConnectionMigrationOptions$Builder;->setAllowNonDefaultNetworkUsage(I)Landroid/net/http/ConnectionMigrationOptions$Builder;

    .line 172
    sget-object v2, Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;->TRUE:Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;

    if-ne v1, v2, :cond_36

    .line 173
    sget-object v2, Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;->TRUE:Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;

    .line 174
    invoke-static {v2}, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper;->optionalBooleanToMigrationOptionState(Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;)I

    move-result v2

    .line 173
    invoke-virtual {v0, v2}, Landroid/net/http/ConnectionMigrationOptions$Builder;->setPathDegradationMigration(I)Landroid/net/http/ConnectionMigrationOptions$Builder;

    .line 177
    :cond_36
    invoke-virtual {v0}, Landroid/net/http/ConnectionMigrationOptions$Builder;->build()Landroid/net/http/ConnectionMigrationOptions;

    move-result-object v2

    return-object v2
.end method

.method public static blacklist parseDnsOptions(Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;)Landroid/net/http/DnsOptions;
    .registers 9
    .param p0, "options"    # Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;

    .line 182
    new-instance v0, Landroid/net/http/DnsOptions$StaleDnsOptions$Builder;

    invoke-direct {v0}, Landroid/net/http/DnsOptions$StaleDnsOptions$Builder;-><init>()V

    .line 184
    .local v0, "staleDnsOptionBuilder":Landroid/net/http/DnsOptions$StaleDnsOptions$Builder;
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getStaleDnsDelayMillisOption()I

    move-result v1

    .line 185
    .local v1, "staleDnsDelay":I
    const/4 v2, -0x1

    if-eq v1, v2, :cond_14

    .line 186
    int-to-long v3, v1

    invoke-static {v3, v4}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/net/http/DnsOptions$StaleDnsOptions$Builder;->setFreshLookupTimeout(Ljava/time/Duration;)Landroid/net/http/DnsOptions$StaleDnsOptions$Builder;

    .line 189
    :cond_14
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getStaleDnsMaxExpiredTimeMillisOption()I

    move-result v3

    .line 190
    .local v3, "expiredDelay":I
    if-eq v3, v2, :cond_22

    .line 191
    int-to-long v4, v3

    invoke-static {v4, v5}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/net/http/DnsOptions$StaleDnsOptions$Builder;->setMaxExpiredDelay(Ljava/time/Duration;)Landroid/net/http/DnsOptions$StaleDnsOptions$Builder;

    .line 194
    :cond_22
    nop

    .line 197
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getStaleDnsAllowOtherNetworkOption()Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;

    move-result-object v4

    .line 196
    invoke-static {v4}, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper;->optionalBooleanToMigrationOptionState(Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;)I

    move-result v4

    .line 195
    invoke-virtual {v0, v4}, Landroid/net/http/DnsOptions$StaleDnsOptions$Builder;->setAllowCrossNetworkUsage(I)Landroid/net/http/DnsOptions$StaleDnsOptions$Builder;

    move-result-object v4

    .line 200
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getStaleDnsUseStaleOnNameNotResolvedOption()Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;

    move-result-object v5

    .line 199
    invoke-static {v5}, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper;->optionalBooleanToMigrationOptionState(Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;)I

    move-result v5

    .line 198
    invoke-virtual {v4, v5}, Landroid/net/http/DnsOptions$StaleDnsOptions$Builder;->setUseStaleOnNameNotResolved(I)Landroid/net/http/DnsOptions$StaleDnsOptions$Builder;

    .line 202
    new-instance v4, Landroid/net/http/DnsOptions$Builder;

    invoke-direct {v4}, Landroid/net/http/DnsOptions$Builder;-><init>()V

    .line 204
    .local v4, "dnsOptionsBuilder":Landroid/net/http/DnsOptions$Builder;
    nop

    .line 206
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getAsyncDnsEnableOption()Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;

    move-result-object v5

    invoke-static {v5}, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper;->optionalBooleanToMigrationOptionState(Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;)I

    move-result v5

    .line 205
    invoke-virtual {v4, v5}, Landroid/net/http/DnsOptions$Builder;->setUseHttpStackDnsResolver(I)Landroid/net/http/DnsOptions$Builder;

    move-result-object v5

    .line 208
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getStaleDnsEnableOption()Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;

    move-result-object v6

    invoke-static {v6}, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper;->optionalBooleanToMigrationOptionState(Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;)I

    move-result v6

    .line 207
    invoke-virtual {v5, v6}, Landroid/net/http/DnsOptions$Builder;->setStaleDns(I)Landroid/net/http/DnsOptions$Builder;

    move-result-object v5

    .line 209
    invoke-virtual {v0}, Landroid/net/http/DnsOptions$StaleDnsOptions$Builder;->build()Landroid/net/http/DnsOptions$StaleDnsOptions;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/net/http/DnsOptions$Builder;->setStaleDnsOptions(Landroid/net/http/DnsOptions$StaleDnsOptions;)Landroid/net/http/DnsOptions$Builder;

    move-result-object v5

    .line 212
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getRaceStaleDnsOnConnection()Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;

    move-result-object v6

    .line 211
    invoke-static {v6}, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper;->optionalBooleanToMigrationOptionState(Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;)I

    move-result v6

    .line 210
    invoke-virtual {v5, v6}, Landroid/net/http/DnsOptions$Builder;->setPreestablishConnectionsToStaleDnsResults(I)Landroid/net/http/DnsOptions$Builder;

    move-result-object v5

    .line 215
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getStaleDnsPersistToDiskOption()Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;

    move-result-object v6

    .line 214
    invoke-static {v6}, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper;->optionalBooleanToMigrationOptionState(Landroid/net/http/internal/org/chromium/net/telemetry/OptionalBoolean;)I

    move-result v6

    .line 213
    invoke-virtual {v5, v6}, Landroid/net/http/DnsOptions$Builder;->setPersistHostCache(I)Landroid/net/http/DnsOptions$Builder;

    .line 216
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getStaleDnsPersistDelayMillisOption()I

    move-result v5

    .line 217
    .local v5, "persistHostCachePeriod":I
    if-eq v5, v2, :cond_85

    .line 218
    int-to-long v6, v5

    invoke-static {v6, v7}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/net/http/DnsOptions$Builder;->setPersistHostCachePeriod(Ljava/time/Duration;)Landroid/net/http/DnsOptions$Builder;

    .line 221
    :cond_85
    invoke-virtual {v4}, Landroid/net/http/DnsOptions$Builder;->build()Landroid/net/http/DnsOptions;

    move-result-object v2

    return-object v2
.end method

.method public static blacklist parseQuicOptions(Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;)Landroid/net/http/QuicOptions;
    .registers 8
    .param p0, "options"    # Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;

    .line 226
    new-instance v0, Landroid/net/http/QuicOptions$Builder;

    invoke-direct {v0}, Landroid/net/http/QuicOptions$Builder;-><init>()V

    .line 229
    .local v0, "quicOptionsBuilder":Landroid/net/http/QuicOptions$Builder;
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getHostWhitelist()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_21

    .line 230
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getHostWhitelist()Ljava/lang/String;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_17
    if-ge v3, v2, :cond_21

    aget-object v4, v1, v3

    .line 231
    .local v4, "host":Ljava/lang/String;
    invoke-virtual {v0, v4}, Landroid/net/http/QuicOptions$Builder;->addAllowedQuicHost(Ljava/lang/String;)Landroid/net/http/QuicOptions$Builder;

    .line 230
    .end local v4    # "host":Ljava/lang/String;
    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    .line 235
    :cond_21
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getMaxServerConfigsStoredInPropertiesOption()I

    move-result v1

    .line 236
    .local v1, "inMemoryServerConfigsCacheSize":I
    const/4 v2, -0x1

    if-eq v1, v2, :cond_2b

    .line 237
    invoke-virtual {v0, v1}, Landroid/net/http/QuicOptions$Builder;->setInMemoryServerConfigsCacheSize(I)Landroid/net/http/QuicOptions$Builder;

    .line 240
    :cond_2b
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getUserAgentId()Ljava/lang/String;

    move-result-object v3

    .line 241
    .local v3, "handshakeUserAgent":Ljava/lang/String;
    if-eqz v3, :cond_34

    .line 242
    invoke-virtual {v0, v3}, Landroid/net/http/QuicOptions$Builder;->setHandshakeUserAgent(Ljava/lang/String;)Landroid/net/http/QuicOptions$Builder;

    .line 245
    :cond_34
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;->getIdleConnectionTimeoutSecondsOption()I

    move-result v4

    .line 246
    .local v4, "idleConnectionTimeoutSeconds":I
    if-eq v4, v2, :cond_42

    .line 247
    int-to-long v5, v4

    .line 248
    invoke-static {v5, v6}, Ljava/time/Duration;->ofSeconds(J)Ljava/time/Duration;

    move-result-object v2

    .line 247
    invoke-virtual {v0, v2}, Landroid/net/http/QuicOptions$Builder;->setIdleConnectionTimeout(Ljava/time/Duration;)Landroid/net/http/QuicOptions$Builder;

    .line 251
    :cond_42
    invoke-virtual {v0}, Landroid/net/http/QuicOptions$Builder;->build()Landroid/net/http/QuicOptions;

    move-result-object v2

    return-object v2
.end method


# virtual methods
.method public blacklist addPublicKeyPins(Ljava/lang/String;Ljava/util/Set;ZLjava/util/Date;)Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
    .registers 7
    .param p1, "hostName"    # Ljava/lang/String;
    .param p3, "includeSubdomains"    # Z
    .param p4, "expirationDate"    # Ljava/util/Date;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "[B>;Z",
            "Ljava/util/Date;",
            ")",
            "Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;"
        }
    .end annotation

    .line 109
    .local p2, "pinsSha256":Ljava/util/Set;, "Ljava/util/Set<[B>;"
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper;->mBackend:Landroid/net/http/HttpEngine$Builder;

    .line 110
    invoke-virtual {p4}, Ljava/util/Date;->toInstant()Ljava/time/Instant;

    move-result-object v1

    .line 109
    invoke-virtual {v0, p1, p2, p3, v1}, Landroid/net/http/HttpEngine$Builder;->addPublicKeyPins(Ljava/lang/String;Ljava/util/Set;ZLjava/time/Instant;)Landroid/net/http/HttpEngine$Builder;

    .line 111
    return-object p0
.end method

.method public blacklist addQuicHint(Ljava/lang/String;II)Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
    .registers 5
    .param p1, "host"    # Ljava/lang/String;
    .param p2, "port"    # I
    .param p3, "alternatePort"    # I

    .line 99
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper;->mBackend:Landroid/net/http/HttpEngine$Builder;

    invoke-virtual {v0, p1, p2, p3}, Landroid/net/http/HttpEngine$Builder;->addQuicHint(Ljava/lang/String;II)Landroid/net/http/HttpEngine$Builder;

    .line 100
    return-object p0
.end method

.method public blacklist build()Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine;
    .registers 3

    .line 154
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper;->mBackend:Landroid/net/http/HttpEngine$Builder;

    invoke-virtual {v1}, Landroid/net/http/HttpEngine$Builder;->build()Landroid/net/http/HttpEngine;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;-><init>(Landroid/net/http/HttpEngine;)V

    return-object v0
.end method

.method public blacklist enableBrotli(Z)Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
    .registers 3
    .param p1, "value"    # Z

    .line 87
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper;->mBackend:Landroid/net/http/HttpEngine$Builder;

    invoke-virtual {v0, p1}, Landroid/net/http/HttpEngine$Builder;->setEnableBrotli(Z)Landroid/net/http/HttpEngine$Builder;

    .line 88
    return-object p0
.end method

.method public blacklist enableHttp2(Z)Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
    .registers 3
    .param p1, "value"    # Z

    .line 81
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper;->mBackend:Landroid/net/http/HttpEngine$Builder;

    invoke-virtual {v0, p1}, Landroid/net/http/HttpEngine$Builder;->setEnableHttp2(Z)Landroid/net/http/HttpEngine$Builder;

    .line 82
    return-object p0
.end method

.method public blacklist enableHttpCache(IJ)Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
    .registers 5
    .param p1, "cacheMode"    # I
    .param p2, "maxSize"    # J

    .line 93
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper;->mBackend:Landroid/net/http/HttpEngine$Builder;

    invoke-virtual {v0, p1, p2, p3}, Landroid/net/http/HttpEngine$Builder;->setEnableHttpCache(IJ)Landroid/net/http/HttpEngine$Builder;

    .line 94
    return-object p0
.end method

.method public blacklist enableNetworkQualityEstimator(Z)Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
    .registers 4
    .param p1, "value"    # Z

    .line 138
    sget-boolean v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper;->sNQEUnsupportedLogged:Z

    if-nez v0, :cond_e

    .line 139
    const-string v0, "HttpEngBuilderWrap"

    const-string v1, "NetworkQualityEstimator is unsupported when HttpEngineNativeProvider is used"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    const/4 v0, 0x1

    sput-boolean v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper;->sNQEUnsupportedLogged:Z

    .line 144
    :cond_e
    return-object p0
.end method

.method public blacklist enablePublicKeyPinningBypassForLocalTrustAnchors(Z)Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
    .registers 3
    .param p1, "value"    # Z

    .line 116
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper;->mBackend:Landroid/net/http/HttpEngine$Builder;

    invoke-virtual {v0, p1}, Landroid/net/http/HttpEngine$Builder;->setEnablePublicKeyPinningBypassForLocalTrustAnchors(Z)Landroid/net/http/HttpEngine$Builder;

    .line 117
    return-object p0
.end method

.method public blacklist enableQuic(Z)Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
    .registers 3
    .param p1, "value"    # Z

    .line 69
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper;->mBackend:Landroid/net/http/HttpEngine$Builder;

    invoke-virtual {v0, p1}, Landroid/net/http/HttpEngine$Builder;->setEnableQuic(Z)Landroid/net/http/HttpEngine$Builder;

    .line 70
    return-object p0
.end method

.method public blacklist enableSdch(Z)Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
    .registers 2
    .param p1, "value"    # Z

    .line 76
    return-object p0
.end method

.method public blacklist getDefaultUserAgent()Ljava/lang/String;
    .registers 2

    .line 41
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper;->mBackend:Landroid/net/http/HttpEngine$Builder;

    invoke-virtual {v0}, Landroid/net/http/HttpEngine$Builder;->getDefaultUserAgent()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public blacklist setExperimentalOptions(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
    .registers 5
    .param p1, "stringOptions"    # Ljava/lang/String;

    .line 129
    new-instance v0, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;

    invoke-direct {v0, p1}, Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;-><init>(Ljava/lang/String;)V

    .line 130
    .local v0, "options":Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper;->mBackend:Landroid/net/http/HttpEngine$Builder;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper;->parseConnectionMigrationOptions(Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;)Landroid/net/http/ConnectionMigrationOptions;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/net/http/HttpEngine$Builder;->setConnectionMigrationOptions(Landroid/net/http/ConnectionMigrationOptions;)Landroid/net/http/HttpEngine$Builder;

    .line 131
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper;->mBackend:Landroid/net/http/HttpEngine$Builder;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper;->parseDnsOptions(Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;)Landroid/net/http/DnsOptions;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/net/http/HttpEngine$Builder;->setDnsOptions(Landroid/net/http/DnsOptions;)Landroid/net/http/HttpEngine$Builder;

    .line 132
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper;->mBackend:Landroid/net/http/HttpEngine$Builder;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper;->parseQuicOptions(Landroid/net/http/internal/org/chromium/net/telemetry/ExperimentalOptions;)Landroid/net/http/QuicOptions;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/net/http/HttpEngine$Builder;->setQuicOptions(Landroid/net/http/QuicOptions;)Landroid/net/http/HttpEngine$Builder;

    .line 133
    return-object p0
.end method

.method public blacklist setLibraryLoader(Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder$LibraryLoader;)Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
    .registers 4
    .param p1, "loader"    # Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder$LibraryLoader;

    .line 58
    sget-boolean v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper;->sLibraryLoaderUnsupportedLogged:Z

    if-nez v0, :cond_e

    .line 59
    const-string v0, "HttpEngBuilderWrap"

    const-string v1, "Custom library loader is unsupported when HttpEngineNativeProvider is used."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    const/4 v0, 0x1

    sput-boolean v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper;->sLibraryLoaderUnsupportedLogged:Z

    .line 64
    :cond_e
    return-object p0
.end method

.method public blacklist setStoragePath(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
    .registers 3
    .param p1, "value"    # Ljava/lang/String;

    .line 52
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper;->mBackend:Landroid/net/http/HttpEngine$Builder;

    invoke-virtual {v0, p1}, Landroid/net/http/HttpEngine$Builder;->setStoragePath(Ljava/lang/String;)Landroid/net/http/HttpEngine$Builder;

    .line 53
    return-object p0
.end method

.method public blacklist setThreadPriority(I)Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
    .registers 2
    .param p1, "priority"    # I

    .line 123
    return-object p0
.end method

.method public blacklist setUserAgent(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
    .registers 3
    .param p1, "userAgent"    # Ljava/lang/String;

    .line 46
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper;->mBackend:Landroid/net/http/HttpEngine$Builder;

    invoke-virtual {v0, p1}, Landroid/net/http/HttpEngine$Builder;->setUserAgent(Ljava/lang/String;)Landroid/net/http/HttpEngine$Builder;

    .line 47
    return-object p0
.end method
