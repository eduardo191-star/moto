.class public final Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
.super Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;
.source "RequestContextConfigOptions.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptionsOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<",
        "Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;",
        "Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;",
        ">;",
        "Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptionsOrBuilder;"
    }
.end annotation


# direct methods
.method private constructor blacklist <init>()V
    .registers 2

    .line 725
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)V

    .line 726
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions-IA;)V
    .registers 2

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist clearBrotliEnabled()Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 2

    .line 1003
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 1004
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$mclearBrotliEnabled(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;)V

    .line 1005
    return-object p0
.end method

.method public blacklist clearBypassPublicKeyPinningForLocalTrustAnchors()Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 2

    .line 1276
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 1277
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$mclearBypassPublicKeyPinningForLocalTrustAnchors(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;)V

    .line 1278
    return-object p0
.end method

.method public blacklist clearDisableCache()Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 2

    .line 1039
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 1040
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$mclearDisableCache(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;)V

    .line 1041
    return-object p0
.end method

.method public blacklist clearEnableNetworkQualityEstimator()Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 2

    .line 1240
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 1241
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$mclearEnableNetworkQualityEstimator(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;)V

    .line 1242
    return-object p0
.end method

.method public blacklist clearExperimentalOptions()Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 2

    .line 1157
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 1158
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$mclearExperimentalOptions(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;)V

    .line 1159
    return-object p0
.end method

.method public blacklist clearHttp2Enabled()Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 2

    .line 967
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 968
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$mclearHttp2Enabled(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;)V

    .line 969
    return-object p0
.end method

.method public blacklist clearHttpCacheMaxSize()Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 2

    .line 1111
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 1112
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$mclearHttpCacheMaxSize(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;)V

    .line 1113
    return-object p0
.end method

.method public blacklist clearHttpCacheMode()Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 2

    .line 1075
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 1076
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$mclearHttpCacheMode(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;)V

    .line 1077
    return-object p0
.end method

.method public blacklist clearMockCertVerifier()Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 2

    .line 1204
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 1205
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$mclearMockCertVerifier(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;)V

    .line 1206
    return-object p0
.end method

.method public blacklist clearNetworkThreadPriority()Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 2

    .line 1312
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 1313
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$mclearNetworkThreadPriority(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;)V

    .line 1314
    return-object p0
.end method

.method public blacklist clearProxyOptions()Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 2

    .line 1359
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 1360
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$mclearProxyOptions(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;)V

    .line 1361
    return-object p0
.end method

.method public blacklist clearQuicDefaultUserAgentId()Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 2

    .line 920
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 921
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$mclearQuicDefaultUserAgentId(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;)V

    .line 922
    return-object p0
.end method

.method public blacklist clearQuicEnabled()Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 2

    .line 874
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 875
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$mclearQuicEnabled(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;)V

    .line 876
    return-object p0
.end method

.method public blacklist clearStoragePath()Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 2

    .line 827
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 828
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$mclearStoragePath(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;)V

    .line 829
    return-object p0
.end method

.method public blacklist clearUserAgent()Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 2

    .line 770
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 771
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$mclearUserAgent(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;)V

    .line 772
    return-object p0
.end method

.method public blacklist getBrotliEnabled()Z
    .registers 2

    .line 986
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->getBrotliEnabled()Z

    move-result v0

    return v0
.end method

.method public blacklist getBypassPublicKeyPinningForLocalTrustAnchors()Z
    .registers 2

    .line 1259
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->getBypassPublicKeyPinningForLocalTrustAnchors()Z

    move-result v0

    return v0
.end method

.method public blacklist getDisableCache()Z
    .registers 2

    .line 1022
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->getDisableCache()Z

    move-result v0

    return v0
.end method

.method public blacklist getEnableNetworkQualityEstimator()Z
    .registers 2

    .line 1223
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->getEnableNetworkQualityEstimator()Z

    move-result v0

    return v0
.end method

.method public blacklist getExperimentalOptions()Ljava/lang/String;
    .registers 2

    .line 1130
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->getExperimentalOptions()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getExperimentalOptionsBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 2

    .line 1139
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->getExperimentalOptionsBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getHttp2Enabled()Z
    .registers 2

    .line 950
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->getHttp2Enabled()Z

    move-result v0

    return v0
.end method

.method public blacklist getHttpCacheMaxSize()J
    .registers 3

    .line 1094
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->getHttpCacheMaxSize()J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist getHttpCacheMode()I
    .registers 2

    .line 1058
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->getHttpCacheMode()I

    move-result v0

    return v0
.end method

.method public blacklist getMockCertVerifier()J
    .registers 3

    .line 1187
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->getMockCertVerifier()J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist getNetworkThreadPriority()I
    .registers 2

    .line 1295
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->getNetworkThreadPriority()I

    move-result v0

    return v0
.end method

.method public blacklist getProxyOptions()Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;
    .registers 2

    .line 1329
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->getProxyOptions()Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getQuicDefaultUserAgentId()Ljava/lang/String;
    .registers 2

    .line 893
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->getQuicDefaultUserAgentId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getQuicDefaultUserAgentIdBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 2

    .line 902
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->getQuicDefaultUserAgentIdBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getQuicEnabled()Z
    .registers 2

    .line 857
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->getQuicEnabled()Z

    move-result v0

    return v0
.end method

.method public blacklist getStoragePath()Ljava/lang/String;
    .registers 2

    .line 800
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->getStoragePath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getStoragePathBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 2

    .line 809
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->getStoragePathBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getUserAgent()Ljava/lang/String;
    .registers 2

    .line 743
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->getUserAgent()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getUserAgentBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 2

    .line 752
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->getUserAgentBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v0

    return-object v0
.end method

.method public blacklist hasBrotliEnabled()Z
    .registers 2

    .line 978
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->hasBrotliEnabled()Z

    move-result v0

    return v0
.end method

.method public blacklist hasBypassPublicKeyPinningForLocalTrustAnchors()Z
    .registers 2

    .line 1251
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->hasBypassPublicKeyPinningForLocalTrustAnchors()Z

    move-result v0

    return v0
.end method

.method public blacklist hasDisableCache()Z
    .registers 2

    .line 1014
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->hasDisableCache()Z

    move-result v0

    return v0
.end method

.method public blacklist hasEnableNetworkQualityEstimator()Z
    .registers 2

    .line 1215
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->hasEnableNetworkQualityEstimator()Z

    move-result v0

    return v0
.end method

.method public blacklist hasExperimentalOptions()Z
    .registers 2

    .line 1122
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->hasExperimentalOptions()Z

    move-result v0

    return v0
.end method

.method public blacklist hasHttp2Enabled()Z
    .registers 2

    .line 942
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->hasHttp2Enabled()Z

    move-result v0

    return v0
.end method

.method public blacklist hasHttpCacheMaxSize()Z
    .registers 2

    .line 1086
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->hasHttpCacheMaxSize()Z

    move-result v0

    return v0
.end method

.method public blacklist hasHttpCacheMode()Z
    .registers 2

    .line 1050
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->hasHttpCacheMode()Z

    move-result v0

    return v0
.end method

.method public blacklist hasMockCertVerifier()Z
    .registers 2

    .line 1179
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->hasMockCertVerifier()Z

    move-result v0

    return v0
.end method

.method public blacklist hasNetworkThreadPriority()Z
    .registers 2

    .line 1287
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->hasNetworkThreadPriority()Z

    move-result v0

    return v0
.end method

.method public blacklist hasProxyOptions()Z
    .registers 2

    .line 1322
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->hasProxyOptions()Z

    move-result v0

    return v0
.end method

.method public blacklist hasQuicDefaultUserAgentId()Z
    .registers 2

    .line 885
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->hasQuicDefaultUserAgentId()Z

    move-result v0

    return v0
.end method

.method public blacklist hasQuicEnabled()Z
    .registers 2

    .line 849
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->hasQuicEnabled()Z

    move-result v0

    return v0
.end method

.method public blacklist hasStoragePath()Z
    .registers 2

    .line 792
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->hasStoragePath()Z

    move-result v0

    return v0
.end method

.method public blacklist hasUserAgent()Z
    .registers 2

    .line 735
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->hasUserAgent()Z

    move-result v0

    return v0
.end method

.method public blacklist mergeProxyOptions(Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 3
    .param p1, "value"    # Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    .line 1352
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 1353
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$mmergeProxyOptions(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;)V

    .line 1354
    return-object p0
.end method

.method public blacklist setBrotliEnabled(Z)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 3
    .param p1, "value"    # Z

    .line 994
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 995
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$msetBrotliEnabled(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;Z)V

    .line 996
    return-object p0
.end method

.method public blacklist setBypassPublicKeyPinningForLocalTrustAnchors(Z)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 3
    .param p1, "value"    # Z

    .line 1267
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 1268
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$msetBypassPublicKeyPinningForLocalTrustAnchors(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;Z)V

    .line 1269
    return-object p0
.end method

.method public blacklist setDisableCache(Z)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 3
    .param p1, "value"    # Z

    .line 1030
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 1031
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$msetDisableCache(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;Z)V

    .line 1032
    return-object p0
.end method

.method public blacklist setEnableNetworkQualityEstimator(Z)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 3
    .param p1, "value"    # Z

    .line 1231
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 1232
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$msetEnableNetworkQualityEstimator(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;Z)V

    .line 1233
    return-object p0
.end method

.method public blacklist setExperimentalOptions(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 3
    .param p1, "value"    # Ljava/lang/String;

    .line 1148
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 1149
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$msetExperimentalOptions(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;Ljava/lang/String;)V

    .line 1150
    return-object p0
.end method

.method public blacklist setExperimentalOptionsBytes(Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 3
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 1168
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 1169
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$msetExperimentalOptionsBytes(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 1170
    return-object p0
.end method

.method public blacklist setHttp2Enabled(Z)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 3
    .param p1, "value"    # Z

    .line 958
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 959
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$msetHttp2Enabled(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;Z)V

    .line 960
    return-object p0
.end method

.method public blacklist setHttpCacheMaxSize(J)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 4
    .param p1, "value"    # J

    .line 1102
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 1103
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0, p1, p2}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$msetHttpCacheMaxSize(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;J)V

    .line 1104
    return-object p0
.end method

.method public blacklist setHttpCacheMode(I)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 3
    .param p1, "value"    # I

    .line 1066
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 1067
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$msetHttpCacheMode(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;I)V

    .line 1068
    return-object p0
.end method

.method public blacklist setMockCertVerifier(J)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 4
    .param p1, "value"    # J

    .line 1195
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 1196
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0, p1, p2}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$msetMockCertVerifier(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;J)V

    .line 1197
    return-object p0
.end method

.method public blacklist setNetworkThreadPriority(I)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 3
    .param p1, "value"    # I

    .line 1303
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 1304
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$msetNetworkThreadPriority(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;I)V

    .line 1305
    return-object p0
.end method

.method public blacklist setProxyOptions(Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 4
    .param p1, "builderForValue"    # Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;

    .line 1344
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 1345
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-virtual {p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions$Builder;->build()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v1

    check-cast v1, Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$msetProxyOptions(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;)V

    .line 1346
    return-object p0
.end method

.method public blacklist setProxyOptions(Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 3
    .param p1, "value"    # Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    .line 1335
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 1336
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$msetProxyOptions(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;)V

    .line 1337
    return-object p0
.end method

.method public blacklist setQuicDefaultUserAgentId(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 3
    .param p1, "value"    # Ljava/lang/String;

    .line 911
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 912
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$msetQuicDefaultUserAgentId(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;Ljava/lang/String;)V

    .line 913
    return-object p0
.end method

.method public blacklist setQuicDefaultUserAgentIdBytes(Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 3
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 931
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 932
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$msetQuicDefaultUserAgentIdBytes(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 933
    return-object p0
.end method

.method public blacklist setQuicEnabled(Z)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 3
    .param p1, "value"    # Z

    .line 865
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 866
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$msetQuicEnabled(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;Z)V

    .line 867
    return-object p0
.end method

.method public blacklist setStoragePath(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 3
    .param p1, "value"    # Ljava/lang/String;

    .line 818
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 819
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$msetStoragePath(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;Ljava/lang/String;)V

    .line 820
    return-object p0
.end method

.method public blacklist setStoragePathBytes(Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 3
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 838
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 839
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$msetStoragePathBytes(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 840
    return-object p0
.end method

.method public blacklist setUserAgent(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 3
    .param p1, "value"    # Ljava/lang/String;

    .line 761
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 762
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$msetUserAgent(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;Ljava/lang/String;)V

    .line 763
    return-object p0
.end method

.method public blacklist setUserAgentBytes(Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    .registers 3
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 781
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->copyOnWrite()V

    .line 782
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->-$$Nest$msetUserAgentBytes(Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 783
    return-object p0
.end method
