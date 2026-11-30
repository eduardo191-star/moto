.class public abstract Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine;
.super Landroid/net/http/internal/org/chromium/net/CronetEngine;
.source "ExperimentalCronetEngine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field public static final blacklist CONNECTION_METRIC_UNKNOWN:I = -0x1

.field public static final blacklist EFFECTIVE_CONNECTION_TYPE_2G:I = 0x3

.field public static final blacklist EFFECTIVE_CONNECTION_TYPE_3G:I = 0x4

.field public static final blacklist EFFECTIVE_CONNECTION_TYPE_4G:I = 0x5

.field public static final blacklist EFFECTIVE_CONNECTION_TYPE_OFFLINE:I = 0x1

.field public static final blacklist EFFECTIVE_CONNECTION_TYPE_SLOW_2G:I = 0x2

.field public static final blacklist EFFECTIVE_CONNECTION_TYPE_UNKNOWN:I = 0x0

.field private static final blacklist SHOULD_OVERRIDE_WITH_HTTPENGINE:Ljava/lang/String; = "Cronet_OverrideWithHttpEngine"

.field public static final blacklist UNBIND_NETWORK_HANDLE:J = -0x1L


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 31
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/CronetEngine;-><init>()V

    return-void
.end method

.method public static blacklist shouldOverrideWithHttpEngine(Landroid/content/Context;)Z
    .registers 3
    .param p0, "context"    # Landroid/content/Context;

    .line 270
    nop

    .line 271
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/net/HttpFlagsForApi;->getHttpFlags(Landroid/content/Context;)Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags;->flags()Ljava/util/Map;

    move-result-object v0

    const-string v1, "Cronet_OverrideWithHttpEngine"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags$Value;

    .line 272
    .local v0, "shouldOverrideWithHttpEngineFlagValue":Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags$Value;
    if-eqz v0, :cond_1b

    .line 273
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags$Value;->getBoolValue()Z

    move-result v1

    if-eqz v1, :cond_1b

    const/4 v1, 0x1

    goto :goto_1c

    :cond_1b
    const/4 v1, 0x0

    .line 272
    :goto_1c
    return v1
.end method


# virtual methods
.method public bridge synthetic blacklist newBidirectionalStreamBuilder(Ljava/lang/String;Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;Ljava/util/concurrent/Executor;)Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Builder;
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 30
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine;->newBidirectionalStreamBuilder(Ljava/lang/String;Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;Ljava/util/concurrent/Executor;)Landroid/net/http/internal/org/chromium/net/ExperimentalBidirectionalStream$Builder;

    move-result-object p1

    return-object p1
.end method

.method public abstract blacklist newBidirectionalStreamBuilder(Ljava/lang/String;Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;Ljava/util/concurrent/Executor;)Landroid/net/http/internal/org/chromium/net/ExperimentalBidirectionalStream$Builder;
.end method

.method public abstract blacklist newUrlRequestBuilder(Ljava/lang/String;Landroid/net/http/internal/org/chromium/net/UrlRequest$Callback;Ljava/util/concurrent/Executor;)Landroid/net/http/internal/org/chromium/net/ExperimentalUrlRequest$Builder;
.end method

.method public bridge synthetic blacklist newUrlRequestBuilder(Ljava/lang/String;Landroid/net/http/internal/org/chromium/net/UrlRequest$Callback;Ljava/util/concurrent/Executor;)Landroid/net/http/internal/org/chromium/net/UrlRequest$Builder;
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 30
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine;->newUrlRequestBuilder(Ljava/lang/String;Landroid/net/http/internal/org/chromium/net/UrlRequest$Callback;Ljava/util/concurrent/Executor;)Landroid/net/http/internal/org/chromium/net/ExperimentalUrlRequest$Builder;

    move-result-object p1

    return-object p1
.end method

.method public blacklist openConnection(Ljava/net/URL;Ljava/net/Proxy;)Ljava/net/URLConnection;
    .registers 4
    .param p1, "url"    # Ljava/net/URL;
    .param p2, "proxy"    # Ljava/net/Proxy;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 265
    invoke-virtual {p1, p2}, Ljava/net/URL;->openConnection(Ljava/net/Proxy;)Ljava/net/URLConnection;

    move-result-object v0

    return-object v0
.end method
