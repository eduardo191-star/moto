.class public Landroid/net/http/internal/org/chromium/net/impl/HttpEngineNativeProvider;
.super Landroid/net/http/internal/org/chromium/net/CronetProvider;
.source "HttpEngineNativeProvider.java"


# static fields
.field static final blacklist EXT_API_LEVEL:I = 0x1f

.field static final blacklist EXT_VERSION:I = 0x7

.field public static final blacklist PROVIDER_NAME_HTTPENGINE_NATIVE:Ljava/lang/String; = "HttpEngine-Native-Provider"


# direct methods
.method public constructor blacklist <init>(Landroid/content/Context;)V
    .registers 2
    .param p1, "context"    # Landroid/content/Context;

    .line 42
    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/net/CronetProvider;-><init>(Landroid/content/Context;)V

    .line 43
    return-void
.end method

.method static blacklist isHttpEngineAvailable()Z
    .registers 2

    .line 72
    nop

    .line 73
    const/16 v0, 0x1f

    invoke-static {v0}, Landroid/os/ext/SdkExtensions;->getExtensionVersion(I)I

    move-result v0

    const/4 v1, 0x7

    if-lt v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    .line 72
    :goto_d
    return v0
.end method


# virtual methods
.method public blacklist createBuilder()Landroid/net/http/internal/org/chromium/net/CronetEngine$Builder;
    .registers 6

    .line 48
    nop

    .line 49
    const-string v0, "HttpEngineNativeProvider#createBuilder"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 50
    .local v0, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_7
    new-instance v1, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;

    new-instance v2, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper;

    new-instance v3, Landroid/net/http/HttpEngine$Builder;

    iget-object v4, p0, Landroid/net/http/internal/org/chromium/net/impl/HttpEngineNativeProvider;->mContext:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/net/http/HttpEngine$Builder;-><init>(Landroid/content/Context;)V

    invoke-direct {v2, v3}, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineBuilderWrapper;-><init>(Landroid/net/http/HttpEngine$Builder;)V

    invoke-direct {v1, v2}, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;-><init>(Landroid/net/http/internal/org/chromium/net/ICronetEngineBuilder;)V
    :try_end_18
    .catchall {:try_start_7 .. :try_end_18} :catchall_1e

    .line 52
    if-eqz v0, :cond_1d

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 50
    :cond_1d
    return-object v1

    .line 48
    :catchall_1e
    move-exception v1

    if-eqz v0, :cond_29

    :try_start_21
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_24
    .catchall {:try_start_21 .. :try_end_24} :catchall_25

    goto :goto_29

    :catchall_25
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_29
    :goto_29
    throw v1
.end method

.method public blacklist getName()Ljava/lang/String;
    .registers 2

    .line 57
    const-string v0, "HttpEngine-Native-Provider"

    return-object v0
.end method

.method public blacklist getVersion()Ljava/lang/String;
    .registers 2

    .line 63
    invoke-static {}, Landroid/net/http/HttpEngine;->getVersionString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public blacklist isEnabled()Z
    .registers 2

    .line 68
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/HttpEngineNativeProvider;->isHttpEngineAvailable()Z

    move-result v0

    return v0
.end method
