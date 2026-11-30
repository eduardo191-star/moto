.class public final Landroid/net/http/ProxyOptions;
.super Ljava/lang/Object;
.source "ProxyOptions.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/ProxyOptions$AllProxiesFailedBehavior;
    }
.end annotation


# static fields
.field public static final blacklist ALL_PROXIES_FAILED_BEHAVIOR_ALLOW_DIRECT:I = 0x1

.field public static final blacklist ALL_PROXIES_FAILED_BEHAVIOR_DISALLOW_DIRECT:I


# direct methods
.method private constructor blacklist <init>(Ljava/util/List;I)V
    .registers 4
    .param p2, "allProxiesFailedBehavior"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/http/Proxy;",
            ">;I)V"
        }
    .end annotation

    .line 90
    .local p1, "proxyList":Ljava/util/List;, "Ljava/util/List<Landroid/net/http/Proxy;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 91
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method static blacklist apply(Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;Landroid/net/http/ProxyOptions;)V
    .registers 3
    .param p0, "builder"    # Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine$Builder;
    .param p1, "options"    # Landroid/net/http/ProxyOptions;

    .line 97
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public static blacklist fromProxyList(Ljava/util/List;I)Landroid/net/http/ProxyOptions;
    .registers 3
    .param p1, "allProxiesFailedBehavior"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/http/Proxy;",
            ">;I)",
            "Landroid/net/http/ProxyOptions;"
        }
    .end annotation

    .line 85
    .local p0, "proxyList":Ljava/util/List;, "Ljava/util/List<Landroid/net/http/Proxy;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
