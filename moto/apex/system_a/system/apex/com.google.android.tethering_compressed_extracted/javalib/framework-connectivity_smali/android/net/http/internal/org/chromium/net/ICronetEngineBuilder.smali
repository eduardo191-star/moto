.class public abstract Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
.super Ljava/lang/Object;
.source "ICronetEngineBuilder.java"


# static fields
.field public static final blacklist CONNECTION_MIGRATION_OPTIONS:I = 0x1

.field public static final blacklist DNS_OPTIONS:I = 0x2

.field public static final blacklist PROXY_OPTIONS:I = 0x4

.field public static final blacklist QUIC_OPTIONS:I = 0x3


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract blacklist addPublicKeyPins(Ljava/lang/String;Ljava/util/Set;ZLjava/util/Date;)Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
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
.end method

.method public abstract blacklist addQuicHint(Ljava/lang/String;II)Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
.end method

.method public abstract blacklist build()Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine;
.end method

.method public blacklist enableBrotli(Z)Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
    .registers 2
    .param p1, "value"    # Z

    .line 56
    return-object p0
.end method

.method public abstract blacklist enableHttp2(Z)Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
.end method

.method public abstract blacklist enableHttpCache(IJ)Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
.end method

.method public blacklist enableNetworkQualityEstimator(Z)Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
    .registers 2
    .param p1, "value"    # Z

    .line 110
    return-object p0
.end method

.method public abstract blacklist enablePublicKeyPinningBypassForLocalTrustAnchors(Z)Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
.end method

.method public abstract blacklist enableQuic(Z)Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
.end method

.method public abstract blacklist enableSdch(Z)Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
.end method

.method public abstract blacklist getDefaultUserAgent()Ljava/lang/String;
.end method

.method protected blacklist getLogCronetInitializationRef()J
    .registers 3

    .line 124
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method protected blacklist getSupportedConfigOptions()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 100
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public blacklist setConnectionMigrationOptions(Landroid/net/http/internal/org/chromium/net/ConnectionMigrationOptions;)Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
    .registers 2
    .param p1, "connectionMigrationOptions"    # Landroid/net/http/internal/org/chromium/net/ConnectionMigrationOptions;

    .line 69
    return-object p0
.end method

.method public blacklist setDnsOptions(Landroid/net/http/internal/org/chromium/net/DnsOptions;)Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
    .registers 2
    .param p1, "dnsOptions"    # Landroid/net/http/internal/org/chromium/net/DnsOptions;

    .line 64
    return-object p0
.end method

.method public abstract blacklist setExperimentalOptions(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
.end method

.method public abstract blacklist setLibraryLoader(Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder$LibraryLoader;)Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
.end method

.method public blacklist setProxyOptions(Landroid/net/http/internal/org/chromium/net/ProxyOptions;)Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
    .registers 4
    .param p1, "proxyOptions"    # Landroid/net/http/internal/org/chromium/net/ProxyOptions;

    .line 75
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "This Cronet implementation does not support ProxyOptions"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist setQuicOptions(Landroid/net/http/internal/org/chromium/net/QuicOptions;)Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
    .registers 2
    .param p1, "quicOptions"    # Landroid/net/http/internal/org/chromium/net/QuicOptions;

    .line 60
    return-object p0
.end method

.method public abstract blacklist setStoragePath(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
.end method

.method public blacklist setThreadPriority(I)Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
    .registers 2
    .param p1, "priority"    # I

    .line 114
    return-object p0
.end method

.method public abstract blacklist setUserAgent(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
.end method
