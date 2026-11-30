.class public final Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;
.super Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;
.source "RequestContextConfigOptions.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptionsOrBuilder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite<",
        "Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;",
        "Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;",
        ">;",
        "Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptionsOrBuilder;"
    }
.end annotation


# static fields
.field public static final blacklist BROTLI_ENABLED_FIELD_NUMBER:I = 0x6

.field public static final blacklist BYPASS_PUBLIC_KEY_PINNING_FOR_LOCAL_TRUST_ANCHORS_FIELD_NUMBER:I = 0xd

.field private static final blacklist DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

.field public static final blacklist DISABLE_CACHE_FIELD_NUMBER:I = 0x7

.field public static final blacklist ENABLE_NETWORK_QUALITY_ESTIMATOR_FIELD_NUMBER:I = 0xc

.field public static final blacklist EXPERIMENTAL_OPTIONS_FIELD_NUMBER:I = 0xa

.field public static final blacklist HTTP2_ENABLED_FIELD_NUMBER:I = 0x5

.field public static final blacklist HTTP_CACHE_MAX_SIZE_FIELD_NUMBER:I = 0x9

.field public static final blacklist HTTP_CACHE_MODE_FIELD_NUMBER:I = 0x8

.field public static final blacklist MOCK_CERT_VERIFIER_FIELD_NUMBER:I = 0xb

.field public static final blacklist NETWORK_THREAD_PRIORITY_FIELD_NUMBER:I = 0xe

.field private static volatile blacklist PARSER:Landroid/net/http/internal/com/google/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/com/google/protobuf/Parser<",
            "Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist PROXY_OPTIONS_FIELD_NUMBER:I = 0xf

.field public static final blacklist QUIC_DEFAULT_USER_AGENT_ID_FIELD_NUMBER:I = 0x4

.field public static final blacklist QUIC_ENABLED_FIELD_NUMBER:I = 0x3

.field public static final blacklist STORAGE_PATH_FIELD_NUMBER:I = 0x2

.field public static final blacklist USER_AGENT_FIELD_NUMBER:I = 0x1


# instance fields
.field private blacklist bitField0_:I

.field private blacklist brotliEnabled_:Z

.field private blacklist bypassPublicKeyPinningForLocalTrustAnchors_:Z

.field private blacklist disableCache_:Z

.field private blacklist enableNetworkQualityEstimator_:Z

.field private blacklist experimentalOptions_:Ljava/lang/String;

.field private blacklist http2Enabled_:Z

.field private blacklist httpCacheMaxSize_:J

.field private blacklist httpCacheMode_:I

.field private blacklist mockCertVerifier_:J

.field private blacklist networkThreadPriority_:I

.field private blacklist proxyOptions_:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

.field private blacklist quicDefaultUserAgentId_:Ljava/lang/String;

.field private blacklist quicEnabled_:Z

.field private blacklist storagePath_:Ljava/lang/String;

.field private blacklist userAgent_:Ljava/lang/String;


# direct methods
.method static bridge synthetic blacklist -$$Nest$mclearBrotliEnabled(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->clearBrotliEnabled()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mclearBypassPublicKeyPinningForLocalTrustAnchors(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->clearBypassPublicKeyPinningForLocalTrustAnchors()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mclearDisableCache(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->clearDisableCache()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mclearEnableNetworkQualityEstimator(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->clearEnableNetworkQualityEstimator()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mclearExperimentalOptions(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->clearExperimentalOptions()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mclearHttp2Enabled(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->clearHttp2Enabled()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mclearHttpCacheMaxSize(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->clearHttpCacheMaxSize()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mclearHttpCacheMode(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->clearHttpCacheMode()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mclearMockCertVerifier(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->clearMockCertVerifier()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mclearNetworkThreadPriority(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->clearNetworkThreadPriority()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mclearProxyOptions(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->clearProxyOptions()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mclearQuicDefaultUserAgentId(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->clearQuicDefaultUserAgentId()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mclearQuicEnabled(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->clearQuicEnabled()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mclearStoragePath(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->clearStoragePath()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mclearUserAgent(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->clearUserAgent()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mmergeProxyOptions(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->mergeProxyOptions(Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetBrotliEnabled(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;Z)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->setBrotliEnabled(Z)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetBypassPublicKeyPinningForLocalTrustAnchors(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;Z)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->setBypassPublicKeyPinningForLocalTrustAnchors(Z)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetDisableCache(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;Z)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->setDisableCache(Z)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetEnableNetworkQualityEstimator(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;Z)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->setEnableNetworkQualityEstimator(Z)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetExperimentalOptions(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->setExperimentalOptions(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetExperimentalOptionsBytes(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;Landroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->setExperimentalOptionsBytes(Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetHttp2Enabled(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;Z)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->setHttp2Enabled(Z)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetHttpCacheMaxSize(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;J)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->setHttpCacheMaxSize(J)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetHttpCacheMode(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;I)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->setHttpCacheMode(I)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetMockCertVerifier(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;J)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->setMockCertVerifier(J)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetNetworkThreadPriority(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;I)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->setNetworkThreadPriority(I)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetProxyOptions(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->setProxyOptions(Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetQuicDefaultUserAgentId(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->setQuicDefaultUserAgentId(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetQuicDefaultUserAgentIdBytes(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;Landroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->setQuicDefaultUserAgentIdBytes(Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetQuicEnabled(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;Z)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->setQuicEnabled(Z)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetStoragePath(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->setStoragePath(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetStoragePathBytes(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;Landroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->setStoragePathBytes(Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetUserAgent(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->setUserAgent(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetUserAgentBytes(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;Landroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->setUserAgentBytes(Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;
    .registers 1

    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 1437
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;-><init>()V

    .line 1440
    .local v0, "defaultInstance":Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;
    sput-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    .line 1441
    const-class v1, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v1, v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)V

    .line 1443
    .end local v0    # "defaultInstance":Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;
    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 2

    .line 17
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;-><init>()V

    .line 18
    const-string v0, ""

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->userAgent_:Ljava/lang/String;

    .line 19
    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->storagePath_:Ljava/lang/String;

    .line 20
    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->quicDefaultUserAgentId_:Ljava/lang/String;

    .line 21
    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->experimentalOptions_:Ljava/lang/String;

    .line 22
    return-void
.end method

.method private blacklist clearBrotliEnabled()V
    .registers 2

    .line 287
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    and-int/lit8 v0, v0, -0x21

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    .line 288
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->brotliEnabled_:Z

    .line 289
    return-void
.end method

.method private blacklist clearBypassPublicKeyPinningForLocalTrustAnchors()V
    .registers 2

    .line 546
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    and-int/lit16 v0, v0, -0x1001

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    .line 547
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bypassPublicKeyPinningForLocalTrustAnchors_:Z

    .line 548
    return-void
.end method

.method private blacklist clearDisableCache()V
    .registers 2

    .line 321
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    and-int/lit8 v0, v0, -0x41

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    .line 322
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->disableCache_:Z

    .line 323
    return-void
.end method

.method private blacklist clearEnableNetworkQualityEstimator()V
    .registers 2

    .line 512
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    and-int/lit16 v0, v0, -0x801

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    .line 513
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->enableNetworkQualityEstimator_:Z

    .line 514
    return-void
.end method

.method private blacklist clearExperimentalOptions()V
    .registers 2

    .line 435
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    and-int/lit16 v0, v0, -0x201

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    .line 436
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->getDefaultInstance()Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->getExperimentalOptions()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->experimentalOptions_:Ljava/lang/String;

    .line 437
    return-void
.end method

.method private blacklist clearHttp2Enabled()V
    .registers 2

    .line 253
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    and-int/lit8 v0, v0, -0x11

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    .line 254
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->http2Enabled_:Z

    .line 255
    return-void
.end method

.method private blacklist clearHttpCacheMaxSize()V
    .registers 3

    .line 389
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    and-int/lit16 v0, v0, -0x101

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    .line 390
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->httpCacheMaxSize_:J

    .line 391
    return-void
.end method

.method private blacklist clearHttpCacheMode()V
    .registers 2

    .line 355
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    and-int/lit16 v0, v0, -0x81

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    .line 356
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->httpCacheMode_:I

    .line 357
    return-void
.end method

.method private blacklist clearMockCertVerifier()V
    .registers 3

    .line 478
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    and-int/lit16 v0, v0, -0x401

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    .line 479
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->mockCertVerifier_:J

    .line 480
    return-void
.end method

.method private blacklist clearNetworkThreadPriority()V
    .registers 2

    .line 580
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    and-int/lit16 v0, v0, -0x2001

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    .line 581
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->networkThreadPriority_:I

    .line 582
    return-void
.end method

.method private blacklist clearProxyOptions()V
    .registers 2

    .line 628
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->proxyOptions_:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    .line 629
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    and-int/lit16 v0, v0, -0x4001

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    .line 630
    return-void
.end method

.method private blacklist clearQuicDefaultUserAgentId()V
    .registers 2

    .line 210
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    and-int/lit8 v0, v0, -0x9

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    .line 211
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->getDefaultInstance()Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->getQuicDefaultUserAgentId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->quicDefaultUserAgentId_:Ljava/lang/String;

    .line 212
    return-void
.end method

.method private blacklist clearQuicEnabled()V
    .registers 2

    .line 164
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    and-int/lit8 v0, v0, -0x5

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    .line 165
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->quicEnabled_:Z

    .line 166
    return-void
.end method

.method private blacklist clearStoragePath()V
    .registers 2

    .line 121
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    and-int/lit8 v0, v0, -0x3

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    .line 122
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->getDefaultInstance()Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->getStoragePath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->storagePath_:Ljava/lang/String;

    .line 123
    return-void
.end method

.method private blacklist clearUserAgent()V
    .registers 2

    .line 66
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    and-int/lit8 v0, v0, -0x2

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    .line 67
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->getDefaultInstance()Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->getUserAgent()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->userAgent_:Ljava/lang/String;

    .line 68
    return-void
.end method

.method public static blacklist getDefaultInstance()Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;
    .registers 1

    .line 1446
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    return-object v0
.end method

.method private blacklist mergeProxyOptions(Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;)V
    .registers 4
    .param p1, "value"    # Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    .line 614
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 615
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->proxyOptions_:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    if-eqz v0, :cond_24

    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->proxyOptions_:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    .line 616
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->getDefaultInstance()Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    move-result-object v1

    if-eq v0, v1, :cond_24

    .line 617
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->proxyOptions_:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    .line 618
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->newBuilder(Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;)Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;->mergeFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;->buildPartial()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->proxyOptions_:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    goto :goto_26

    .line 620
    :cond_24
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->proxyOptions_:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    .line 622
    :goto_26
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    or-int/lit16 v0, v0, 0x4000

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    .line 623
    return-void
.end method

.method public static blacklist newBuilder()Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 1

    .line 709
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->createBuilder()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;

    return-object v0
.end method

.method public static blacklist newBuilder(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 2
    .param p0, "prototype"    # Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    .line 712
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0, p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->createBuilder(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;

    return-object v0
.end method

.method public static blacklist parseDelimitedFrom(Ljava/io/InputStream;)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;
    .registers 2
    .param p0, "input"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 685
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0, p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->parseDelimitedFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    return-object v0
.end method

.method public static blacklist parseDelimitedFrom(Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;
    .registers 3
    .param p0, "input"    # Ljava/io/InputStream;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 692
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->parseDelimitedFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    return-object v0
.end method

.method public static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;
    .registers 2
    .param p0, "data"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 648
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    return-object v0
.end method

.method public static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;
    .registers 3
    .param p0, "data"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 655
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    return-object v0
.end method

.method public static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;
    .registers 2
    .param p0, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 697
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/CodedInputStream;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    return-object v0
.end method

.method public static blacklist parseFrom(Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;
    .registers 3
    .param p0, "input"    # Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 704
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Landroid/net/http/internal/com/google/protobuf/CodedInputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    return-object v0
.end method

.method public static blacklist parseFrom(Ljava/io/InputStream;)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;
    .registers 2
    .param p0, "input"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 672
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    return-object v0
.end method

.method public static blacklist parseFrom(Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;
    .registers 3
    .param p0, "input"    # Ljava/io/InputStream;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 679
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/io/InputStream;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    return-object v0
.end method

.method public static blacklist parseFrom(Ljava/nio/ByteBuffer;)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;
    .registers 2
    .param p0, "data"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 635
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/nio/ByteBuffer;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    return-object v0
.end method

.method public static blacklist parseFrom(Ljava/nio/ByteBuffer;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;
    .registers 3
    .param p0, "data"    # Ljava/nio/ByteBuffer;
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 642
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;Ljava/nio/ByteBuffer;Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    return-object v0
.end method

.method public static blacklist parseFrom([B)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;
    .registers 2
    .param p0, "data"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 660
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0, p0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;[B)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    return-object v0
.end method

.method public static blacklist parseFrom([BLandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;
    .registers 3
    .param p0, "data"    # [B
    .param p1, "extensionRegistry"    # Landroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/com/google/protobuf/InvalidProtocolBufferException;
        }
    .end annotation

    .line 667
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;->parseFrom(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;[BLandroid/net/http/internal/com/google/protobuf/ExtensionRegistryLite;)Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    return-object v0
.end method

.method public static blacklist parser()Landroid/net/http/internal/com/google/protobuf/Parser;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/net/http/internal/com/google/protobuf/Parser<",
            "Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;",
            ">;"
        }
    .end annotation

    .line 1452
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->getParserForType()Landroid/net/http/internal/com/google/protobuf/Parser;

    move-result-object v0

    return-object v0
.end method

.method private blacklist setBrotliEnabled(Z)V
    .registers 3
    .param p1, "value"    # Z

    .line 280
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    or-int/lit8 v0, v0, 0x20

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    .line 281
    iput-boolean p1, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->brotliEnabled_:Z

    .line 282
    return-void
.end method

.method private blacklist setBypassPublicKeyPinningForLocalTrustAnchors(Z)V
    .registers 3
    .param p1, "value"    # Z

    .line 539
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    or-int/lit16 v0, v0, 0x1000

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    .line 540
    iput-boolean p1, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bypassPublicKeyPinningForLocalTrustAnchors_:Z

    .line 541
    return-void
.end method

.method private blacklist setDisableCache(Z)V
    .registers 3
    .param p1, "value"    # Z

    .line 314
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    or-int/lit8 v0, v0, 0x40

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    .line 315
    iput-boolean p1, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->disableCache_:Z

    .line 316
    return-void
.end method

.method private blacklist setEnableNetworkQualityEstimator(Z)V
    .registers 3
    .param p1, "value"    # Z

    .line 505
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    or-int/lit16 v0, v0, 0x800

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    .line 506
    iput-boolean p1, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->enableNetworkQualityEstimator_:Z

    .line 507
    return-void
.end method

.method private blacklist setExperimentalOptions(Ljava/lang/String;)V
    .registers 3
    .param p1, "value"    # Ljava/lang/String;

    .line 427
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 428
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    or-int/lit16 v0, v0, 0x200

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    .line 429
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->experimentalOptions_:Ljava/lang/String;

    .line 430
    return-void
.end method

.method private blacklist setExperimentalOptionsBytes(Landroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 3
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 444
    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->toStringUtf8()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->experimentalOptions_:Ljava/lang/String;

    .line 445
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    or-int/lit16 v0, v0, 0x200

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    .line 446
    return-void
.end method

.method private blacklist setHttp2Enabled(Z)V
    .registers 3
    .param p1, "value"    # Z

    .line 246
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    or-int/lit8 v0, v0, 0x10

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    .line 247
    iput-boolean p1, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->http2Enabled_:Z

    .line 248
    return-void
.end method

.method private blacklist setHttpCacheMaxSize(J)V
    .registers 4
    .param p1, "value"    # J

    .line 382
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    or-int/lit16 v0, v0, 0x100

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    .line 383
    iput-wide p1, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->httpCacheMaxSize_:J

    .line 384
    return-void
.end method

.method private blacklist setHttpCacheMode(I)V
    .registers 3
    .param p1, "value"    # I

    .line 348
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    or-int/lit16 v0, v0, 0x80

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    .line 349
    iput p1, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->httpCacheMode_:I

    .line 350
    return-void
.end method

.method private blacklist setMockCertVerifier(J)V
    .registers 4
    .param p1, "value"    # J

    .line 471
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    or-int/lit16 v0, v0, 0x400

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    .line 472
    iput-wide p1, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->mockCertVerifier_:J

    .line 473
    return-void
.end method

.method private blacklist setNetworkThreadPriority(I)V
    .registers 3
    .param p1, "value"    # I

    .line 573
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    or-int/lit16 v0, v0, 0x2000

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    .line 574
    iput p1, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->networkThreadPriority_:I

    .line 575
    return-void
.end method

.method private blacklist setProxyOptions(Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;)V
    .registers 3
    .param p1, "value"    # Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    .line 605
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 606
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->proxyOptions_:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    .line 607
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    or-int/lit16 v0, v0, 0x4000

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    .line 608
    return-void
.end method

.method private blacklist setQuicDefaultUserAgentId(Ljava/lang/String;)V
    .registers 3
    .param p1, "value"    # Ljava/lang/String;

    .line 202
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 203
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    or-int/lit8 v0, v0, 0x8

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    .line 204
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->quicDefaultUserAgentId_:Ljava/lang/String;

    .line 205
    return-void
.end method

.method private blacklist setQuicDefaultUserAgentIdBytes(Landroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 3
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 219
    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->toStringUtf8()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->quicDefaultUserAgentId_:Ljava/lang/String;

    .line 220
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    or-int/lit8 v0, v0, 0x8

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    .line 221
    return-void
.end method

.method private blacklist setQuicEnabled(Z)V
    .registers 3
    .param p1, "value"    # Z

    .line 157
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    or-int/lit8 v0, v0, 0x4

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    .line 158
    iput-boolean p1, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->quicEnabled_:Z

    .line 159
    return-void
.end method

.method private blacklist setStoragePath(Ljava/lang/String;)V
    .registers 3
    .param p1, "value"    # Ljava/lang/String;

    .line 113
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 114
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    .line 115
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->storagePath_:Ljava/lang/String;

    .line 116
    return-void
.end method

.method private blacklist setStoragePathBytes(Landroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 3
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 130
    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->toStringUtf8()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->storagePath_:Ljava/lang/String;

    .line 131
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    or-int/lit8 v0, v0, 0x2

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    .line 132
    return-void
.end method

.method private blacklist setUserAgent(Ljava/lang/String;)V
    .registers 3
    .param p1, "value"    # Ljava/lang/String;

    .line 58
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 59
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    .line 60
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->userAgent_:Ljava/lang/String;

    .line 61
    return-void
.end method

.method private blacklist setUserAgentBytes(Landroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 3
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 75
    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->toStringUtf8()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->userAgent_:Ljava/lang/String;

    .line 76
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    .line 77
    return-void
.end method


# virtual methods
.method protected final blacklist dynamicMethod(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 22
    .param p1, "method"    # Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;
    .param p2, "arg0"    # Ljava/lang/Object;
    .param p3, "arg1"    # Ljava/lang/Object;

    .line 1371
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$1;->$SwitchMap$com$google$protobuf$GeneratedMessageLite$MethodToInvoke:[I

    invoke-virtual/range {p1 .. p1}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$MethodToInvoke;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_6c

    .line 1430
    throw v1

    .line 1423
    :pswitch_d
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    return-object v0

    .line 1408
    :pswitch_13
    sget-object v1, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->PARSER:Landroid/net/http/internal/com/google/protobuf/Parser;

    .line 1409
    .local v1, "parser":Landroid/net/http/internal/com/google/protobuf/Parser;, "Landroid/net/http/internal/com/google/protobuf/Parser<Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;>;"
    if-nez v1, :cond_2e

    .line 1410
    const-class v2, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    monitor-enter v2

    .line 1411
    :try_start_1a
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->PARSER:Landroid/net/http/internal/com/google/protobuf/Parser;

    move-object v1, v0

    .line 1412
    if-nez v1, :cond_29

    .line 1413
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    sget-object v3, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-direct {v0, v3}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)V

    move-object v1, v0

    .line 1416
    sput-object v1, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->PARSER:Landroid/net/http/internal/com/google/protobuf/Parser;

    .line 1418
    :cond_29
    monitor-exit v2

    goto :goto_2e

    :catchall_2b
    move-exception v0

    monitor-exit v2
    :try_end_2d
    .catchall {:try_start_1a .. :try_end_2d} :catchall_2b

    throw v0

    .line 1420
    :cond_2e
    :goto_2e
    return-object v1

    .line 1405
    .end local v1    # "parser":Landroid/net/http/internal/com/google/protobuf/Parser;, "Landroid/net/http/internal/com/google/protobuf/Parser<Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;>;"
    :pswitch_2f
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    return-object v0

    .line 1379
    :pswitch_32
    const-string v2, "bitField0_"

    const-string v3, "userAgent_"

    const-string v4, "storagePath_"

    const-string v5, "quicEnabled_"

    const-string v6, "quicDefaultUserAgentId_"

    const-string v7, "http2Enabled_"

    const-string v8, "brotliEnabled_"

    const-string v9, "disableCache_"

    const-string v10, "httpCacheMode_"

    const-string v11, "httpCacheMaxSize_"

    const-string v12, "experimentalOptions_"

    const-string v13, "mockCertVerifier_"

    const-string v14, "enableNetworkQualityEstimator_"

    const-string v15, "bypassPublicKeyPinningForLocalTrustAnchors_"

    const-string v16, "networkThreadPriority_"

    const-string v17, "proxyOptions_"

    filled-new-array/range {v2 .. v17}, [Ljava/lang/Object;

    move-result-object v0

    .line 1397
    .local v0, "objects":[Ljava/lang/Object;
    const-string v1, "\u0001\u000f\u0000\u0001\u0001\u000f\u000f\u0000\u0000\u0000\u0001\u1008\u0000\u0002\u1008\u0001\u0003\u1007\u0002\u0004\u1008\u0003\u0005\u1007\u0004\u0006\u1007\u0005\u0007\u1007\u0006\u0008\u1004\u0007\t\u1002\u0008\n\u1008\t\u000b\u1002\n\u000c\u1007\u000b\r\u1007\u000c\u000e\u1004\r\u000f\u1009\u000e"

    .line 1402
    .local v1, "info":Ljava/lang/String;
    sget-object v2, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->DEFAULT_INSTANCE:Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v2, v1, v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->newMessageInfo(Landroid/net/http/internal/com/google/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    return-object v2

    .line 1376
    .end local v0    # "objects":[Ljava/lang/Object;
    .end local v1    # "info":Ljava/lang/String;
    :pswitch_5f
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;

    invoke-direct {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;-><init>(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions-IA;)V

    return-object v0

    .line 1373
    :pswitch_65
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;-><init>()V

    return-object v0

    nop

    :pswitch_data_6c
    .packed-switch 0x1
        :pswitch_65
        :pswitch_5f
        :pswitch_32
        :pswitch_2f
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method

.method public blacklist getBrotliEnabled()Z
    .registers 2

    .line 273
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->brotliEnabled_:Z

    return v0
.end method

.method public blacklist getBypassPublicKeyPinningForLocalTrustAnchors()Z
    .registers 2

    .line 532
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bypassPublicKeyPinningForLocalTrustAnchors_:Z

    return v0
.end method

.method public blacklist getDisableCache()Z
    .registers 2

    .line 307
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->disableCache_:Z

    return v0
.end method

.method public blacklist getEnableNetworkQualityEstimator()Z
    .registers 2

    .line 498
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->enableNetworkQualityEstimator_:Z

    return v0
.end method

.method public blacklist getExperimentalOptions()Ljava/lang/String;
    .registers 2

    .line 409
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->experimentalOptions_:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getExperimentalOptionsBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 2

    .line 418
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->experimentalOptions_:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->copyFromUtf8(Ljava/lang/String;)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getHttp2Enabled()Z
    .registers 2

    .line 239
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->http2Enabled_:Z

    return v0
.end method

.method public blacklist getHttpCacheMaxSize()J
    .registers 3

    .line 375
    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->httpCacheMaxSize_:J

    return-wide v0
.end method

.method public blacklist getHttpCacheMode()I
    .registers 2

    .line 341
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->httpCacheMode_:I

    return v0
.end method

.method public blacklist getMockCertVerifier()J
    .registers 3

    .line 464
    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->mockCertVerifier_:J

    return-wide v0
.end method

.method public blacklist getNetworkThreadPriority()I
    .registers 2

    .line 566
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->networkThreadPriority_:I

    return v0
.end method

.method public blacklist getProxyOptions()Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;
    .registers 2

    .line 598
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->proxyOptions_:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    if-nez v0, :cond_9

    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;->getDefaultInstance()Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    move-result-object v0

    goto :goto_b

    :cond_9
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->proxyOptions_:Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    :goto_b
    return-object v0
.end method

.method public blacklist getQuicDefaultUserAgentId()Ljava/lang/String;
    .registers 2

    .line 184
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->quicDefaultUserAgentId_:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getQuicDefaultUserAgentIdBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 2

    .line 193
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->quicDefaultUserAgentId_:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->copyFromUtf8(Ljava/lang/String;)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getQuicEnabled()Z
    .registers 2

    .line 150
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->quicEnabled_:Z

    return v0
.end method

.method public blacklist getStoragePath()Ljava/lang/String;
    .registers 2

    .line 95
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->storagePath_:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getStoragePathBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 2

    .line 104
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->storagePath_:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->copyFromUtf8(Ljava/lang/String;)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getUserAgent()Ljava/lang/String;
    .registers 2

    .line 40
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->userAgent_:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getUserAgentBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 2

    .line 49
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->userAgent_:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->copyFromUtf8(Ljava/lang/String;)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v0

    return-object v0
.end method

.method public blacklist hasBrotliEnabled()Z
    .registers 2

    .line 265
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    and-int/lit8 v0, v0, 0x20

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public blacklist hasBypassPublicKeyPinningForLocalTrustAnchors()Z
    .registers 2

    .line 524
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    and-int/lit16 v0, v0, 0x1000

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public blacklist hasDisableCache()Z
    .registers 2

    .line 299
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    and-int/lit8 v0, v0, 0x40

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public blacklist hasEnableNetworkQualityEstimator()Z
    .registers 2

    .line 490
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    and-int/lit16 v0, v0, 0x800

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public blacklist hasExperimentalOptions()Z
    .registers 2

    .line 401
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    and-int/lit16 v0, v0, 0x200

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public blacklist hasHttp2Enabled()Z
    .registers 2

    .line 231
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    and-int/lit8 v0, v0, 0x10

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public blacklist hasHttpCacheMaxSize()Z
    .registers 2

    .line 367
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    and-int/lit16 v0, v0, 0x100

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public blacklist hasHttpCacheMode()Z
    .registers 2

    .line 333
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public blacklist hasMockCertVerifier()Z
    .registers 2

    .line 456
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    and-int/lit16 v0, v0, 0x400

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public blacklist hasNetworkThreadPriority()Z
    .registers 2

    .line 558
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    and-int/lit16 v0, v0, 0x2000

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public blacklist hasProxyOptions()Z
    .registers 2

    .line 591
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    and-int/lit16 v0, v0, 0x4000

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public blacklist hasQuicDefaultUserAgentId()Z
    .registers 2

    .line 176
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public blacklist hasQuicEnabled()Z
    .registers 2

    .line 142
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public blacklist hasStoragePath()Z
    .registers 2

    .line 87
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public blacklist hasUserAgent()Z
    .registers 3

    .line 32
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->bitField0_:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_7

    goto :goto_8

    :cond_7
    const/4 v1, 0x0

    :goto_8
    return v1
.end method
