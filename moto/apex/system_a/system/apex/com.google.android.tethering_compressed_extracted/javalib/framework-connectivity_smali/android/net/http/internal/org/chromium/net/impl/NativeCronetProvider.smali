.class public Landroid/net/http/internal/org/chromium/net/impl/NativeCronetProvider;
.super Landroid/net/http/internal/org/chromium/net/CronetProvider;
.source "NativeCronetProvider.java"


# static fields
.field public static final blacklist OVERRIDE_NATIVE_CRONET_WITH_HTTPENGINE_FLAG:Ljava/lang/String; = "Cronet_OverrideNativeCronetWithHttpEngine"


# instance fields
.field private final blacklist mHttpEngineProvider:Landroid/net/http/internal/org/chromium/net/impl/HttpEngineNativeProvider;


# direct methods
.method public constructor blacklist <init>(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    .line 34
    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/CronetProvider;-><init>(Landroid/content/Context;)V

    .line 35
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/HttpEngineNativeProvider;

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetProvider;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/HttpEngineNativeProvider;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetProvider;->mHttpEngineProvider:Landroid/net/http/internal/org/chromium/net/impl/HttpEngineNativeProvider;

    .line 36
    return-void
.end method

.method private blacklist shouldUseHttpEngine()Z
    .registers 4

    .line 79
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/HttpEngineNativeProvider;->isHttpEngineAvailable()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 80
    :cond_8
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetProvider;->mContext:Landroid/content/Context;

    sget-object v2, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;->CRONET_SOURCE_STATICALLY_LINKED:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;

    .line 81
    invoke-static {v0, v2}, Landroid/net/http/internal/org/chromium/net/impl/HttpFlagsForImpl;->getHttpFlags(Landroid/content/Context;Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;)Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags;

    move-result-object v0

    .line 83
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags;->flags()Ljava/util/Map;

    move-result-object v0

    .line 84
    const-string v2, "Cronet_OverrideNativeCronetWithHttpEngine"

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags$Value;

    .line 85
    .local v0, "shouldForceHttpEngine":Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags$Value;
    if-eqz v0, :cond_25

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags$Value;->getBoolValue()Z

    move-result v2

    if-eqz v2, :cond_25

    const/4 v1, 0x1

    :cond_25
    return v1
.end method


# virtual methods
.method public blacklist createBuilder()Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;
    .registers 3

    .line 40
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetProvider;->shouldUseHttpEngine()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 41
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetProvider;->mHttpEngineProvider:Landroid/net/http/internal/org/chromium/net/impl/HttpEngineNativeProvider;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/HttpEngineNativeProvider;->createBuilder()Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;

    move-result-object v0

    return-object v0

    .line 43
    :cond_d
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetEngineBuilderWithLibraryLoaderImpl;

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetProvider;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetEngineBuilderWithLibraryLoaderImpl;-><init>(Landroid/content/Context;)V

    .line 45
    .local v0, "impl":Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;
    new-instance v1, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    invoke-direct {v1, v0}, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;-><init>(Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;)V

    return-object v1
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 4
    .param p1, "other"    # Ljava/lang/Object;

    .line 73
    if-eq p1, p0, :cond_16

    instance-of v0, p1, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetProvider;

    if-eqz v0, :cond_14

    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetProvider;->mContext:Landroid/content/Context;

    move-object v1, p1

    check-cast v1, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetProvider;

    iget-object v1, v1, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetProvider;->mContext:Landroid/content/Context;

    .line 75
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    goto :goto_16

    :cond_14
    const/4 v0, 0x0

    goto :goto_17

    :cond_16
    :goto_16
    const/4 v0, 0x1

    .line 73
    :goto_17
    return v0
.end method

.method public blacklist getName()Ljava/lang/String;
    .registers 2

    .line 51
    const-string v0, "App-Packaged-Cronet-Provider"

    return-object v0
.end method

.method public blacklist getVersion()Ljava/lang/String;
    .registers 2

    .line 56
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetProvider;->shouldUseHttpEngine()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 57
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetProvider;->mHttpEngineProvider:Landroid/net/http/internal/org/chromium/net/impl/HttpEngineNativeProvider;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/HttpEngineNativeProvider;->getVersion()Ljava/lang/String;

    move-result-object v0

    goto :goto_11

    .line 58
    :cond_d
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/ImplVersion;->getCronetVersion()Ljava/lang/String;

    move-result-object v0

    .line 56
    :goto_11
    return-object v0
.end method

.method public whitelist test-api hashCode()I
    .registers 3

    .line 68
    const-class v0, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetProvider;

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetProvider;->mContext:Landroid/content/Context;

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public blacklist isEnabled()Z
    .registers 2

    .line 63
    const/4 v0, 0x1

    return v0
.end method
