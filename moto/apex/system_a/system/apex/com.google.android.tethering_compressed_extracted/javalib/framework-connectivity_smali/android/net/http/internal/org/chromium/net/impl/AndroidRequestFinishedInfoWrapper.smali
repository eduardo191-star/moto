.class Landroid/net/http/internal/org/chromium/net/impl/AndroidRequestFinishedInfoWrapper;
.super Landroid/net/http/internal/org/chromium/net/impl/RequestFinishedInfoImpl;
.source "AndroidRequestFinishedInfoWrapper.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String;

.field private static blacklist sListenerSupportLimitedLogged:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 24
    const-class v0, Landroid/net/http/internal/org/chromium/net/impl/RequestFinishedInfoImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidRequestFinishedInfoWrapper;->TAG:Ljava/lang/String;

    return-void
.end method

.method private constructor blacklist <init>(Ljava/lang/String;Ljava/util/Collection;Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Metrics;ILandroid/net/http/internal/org/chromium/net/UrlResponseInfo;Landroid/net/http/internal/org/chromium/net/CronetException;)V
    .registers 7
    .param p1, "url"    # Ljava/lang/String;
    .param p3, "metrics"    # Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Metrics;
    .param p4, "finishedReason"    # I
    .param p5, "responseInfo"    # Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;
    .param p6, "exception"    # Landroid/net/http/internal/org/chromium/net/CronetException;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Ljava/lang/Object;",
            ">;",
            "Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Metrics;",
            "I",
            "Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;",
            "Landroid/net/http/internal/org/chromium/net/CronetException;",
            ")V"
        }
    .end annotation

    .line 35
    .local p2, "annotations":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/Object;>;"
    invoke-direct/range {p0 .. p6}, Landroid/net/http/internal/org/chromium/net/impl/RequestFinishedInfoImpl;-><init>(Ljava/lang/String;Ljava/util/Collection;Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Metrics;ILandroid/net/http/internal/org/chromium/net/UrlResponseInfo;Landroid/net/http/internal/org/chromium/net/CronetException;)V

    .line 36
    return-void
.end method

.method static blacklist reportFinished(Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;Ljava/lang/String;Ljava/util/Collection;Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;ILandroid/net/http/internal/org/chromium/net/UrlResponseInfo;Landroid/net/http/internal/org/chromium/net/CronetException;)V
    .registers 14
    .param p0, "engine"    # Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;
    .param p1, "url"    # Ljava/lang/String;
    .param p3, "listener"    # Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;
    .param p4, "finishedReason"    # I
    .param p5, "responseInfo"    # Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;
    .param p6, "exception"    # Landroid/net/http/internal/org/chromium/net/CronetException;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;",
            "Ljava/lang/String;",
            "Ljava/util/Collection<",
            "Ljava/lang/Object;",
            ">;",
            "Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;",
            "I",
            "Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;",
            "Landroid/net/http/internal/org/chromium/net/CronetException;",
            ")V"
        }
    .end annotation

    .line 58
    .local p2, "annotations":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/Object;>;"
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidRequestFinishedInfoWrapper;

    .line 62
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;->empty()Landroid/net/http/internal/org/chromium/net/impl/CronetMetrics;

    move-result-object v3

    move-object v1, p1

    move-object v2, p2

    move v4, p4

    move-object v5, p5

    move-object v6, p6

    .end local p1    # "url":Ljava/lang/String;
    .end local p2    # "annotations":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/Object;>;"
    .end local p4    # "finishedReason":I
    .end local p5    # "responseInfo":Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;
    .end local p6    # "exception":Landroid/net/http/internal/org/chromium/net/CronetException;
    .local v1, "url":Ljava/lang/String;
    .local v2, "annotations":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/Object;>;"
    .local v4, "finishedReason":I
    .local v5, "responseInfo":Landroid/net/http/internal/org/chromium/net/UrlResponseInfo;
    .local v6, "exception":Landroid/net/http/internal/org/chromium/net/CronetException;
    invoke-direct/range {v0 .. v6}, Landroid/net/http/internal/org/chromium/net/impl/AndroidRequestFinishedInfoWrapper;-><init>(Ljava/lang/String;Ljava/util/Collection;Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Metrics;ILandroid/net/http/internal/org/chromium/net/UrlResponseInfo;Landroid/net/http/internal/org/chromium/net/CronetException;)V

    .line 66
    .local v0, "requestInfo":Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo;
    invoke-virtual {p0, v0, p3}, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpEngineWrapper;->reportRequestFinished(Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo;Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;)V

    .line 67
    return-void
.end method


# virtual methods
.method public blacklist getMetrics()Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Metrics;
    .registers 3

    .line 40
    sget-boolean v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidRequestFinishedInfoWrapper;->sListenerSupportLimitedLogged:Z

    if-nez v0, :cond_e

    .line 41
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidRequestFinishedInfoWrapper;->TAG:Ljava/lang/String;

    const-string v1, "RequestFinishedInfo.getMetrics() is unsupported when HttpEngineNativeProvider is used. The Metrics object will return null values."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 45
    const/4 v0, 0x1

    sput-boolean v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidRequestFinishedInfoWrapper;->sListenerSupportLimitedLogged:Z

    .line 47
    :cond_e
    invoke-super {p0}, Landroid/net/http/internal/org/chromium/net/impl/RequestFinishedInfoImpl;->getMetrics()Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Metrics;

    move-result-object v0

    return-object v0
.end method
