.class public abstract Landroid/net/http/HttpEngine;
.super Ljava/lang/Object;
.source "HttpEngine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/HttpEngine$Builder;
    }
.end annotation


# static fields
.field private static blacklist TAG:Ljava/lang/String;

.field private static blacklist sPreloaded:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 59
    const-class v0, Landroid/net/http/HttpEngine;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/http/HttpEngine;->TAG:Ljava/lang/String;

    .line 60
    const/4 v0, 0x0

    sput-boolean v0, Landroid/net/http/HttpEngine;->sPreloaded:Z

    return-void
.end method

.method protected constructor blacklist <init>()V
    .registers 1

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist builder(Landroid/content/Context;)Landroid/net/http/HttpEngine$Builder;
    .registers 2
    .param p0, "context"    # Landroid/content/Context;

    .line 122
    new-instance v0, Landroid/net/http/HttpEngine$Builder;

    invoke-direct {v0, p0}, Landroid/net/http/HttpEngine$Builder;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public static whitelist getVersionString()Ljava/lang/String;
    .registers 1

    .line 646
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/ApiVersion;->getCronetVersion()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist preload()V
    .registers 7
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 75
    sget-boolean v0, Landroid/net/http/HttpEngine;->sPreloaded:Z

    if-nez v0, :cond_47

    .line 79
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->preload()V

    .line 80
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "android.net.http.internal.org.chromium.net.CronetEngine"

    const-string v2, "android.net.http.CronetEngineWrapper"

    const-string v3, "android.net.http.internal.org.chromium.net.impl.CronetUrlRequestContext"

    const-string v4, "android.net.http.internal.org.chromium.net.impl.CronetUrlRequest"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 82
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 88
    .local v0, "essentialClasses":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    sget-object v1, Landroid/net/http/HttpEngineJavaClasses;->ALL_CLASSES:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_20
    const/4 v4, 0x1

    if-ge v3, v2, :cond_44

    aget-object v5, v1, v3

    .line 95
    .local v5, "clazz":Ljava/lang/String;
    const/4 v6, 0x0

    :try_start_26
    invoke-static {v5, v4, v6}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;
    :try_end_29
    .catch Ljava/lang/ClassNotFoundException; {:try_start_26 .. :try_end_29} :catch_2a

    .line 110
    goto :goto_31

    .line 96
    :catch_2a
    move-exception v4

    .line 102
    .local v4, "e":Ljava/lang/ClassNotFoundException;
    invoke-virtual {v0, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_34

    .line 88
    .end local v4    # "e":Ljava/lang/ClassNotFoundException;
    .end local v5    # "clazz":Ljava/lang/String;
    :goto_31
    add-int/lit8 v3, v3, 0x1

    goto :goto_20

    .line 103
    .restart local v4    # "e":Ljava/lang/ClassNotFoundException;
    .restart local v5    # "clazz":Ljava/lang/String;
    :cond_34
    new-instance v1, Ljava/lang/IllegalStateException;

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v2

    .line 104
    const-string v3, "Essential class \'%s\' not found. This could indicate a problem with optimizer stripping important classes."

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 112
    .end local v4    # "e":Ljava/lang/ClassNotFoundException;
    .end local v5    # "clazz":Ljava/lang/String;
    :cond_44
    sput-boolean v4, Landroid/net/http/HttpEngine;->sPreloaded:Z

    .line 113
    return-void

    .line 76
    .end local v0    # "essentialClasses":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    :cond_47
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "HttpEngine already preloaded"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public whitelist bindToNetwork(Landroid/net/Network;)V
    .registers 2
    .param p1, "network"    # Landroid/net/Network;

    .line 667
    return-void
.end method

.method public abstract whitelist createUrlStreamHandlerFactory()Ljava/net/URLStreamHandlerFactory;
.end method

.method public abstract whitelist newBidirectionalStreamBuilder(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/net/http/BidirectionalStream$Callback;)Landroid/net/http/BidirectionalStream$Builder;
.end method

.method public abstract whitelist newUrlRequestBuilder(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/net/http/UrlRequest$Callback;)Landroid/net/http/UrlRequest$Builder;
.end method

.method public abstract whitelist openConnection(Ljava/net/URL;)Ljava/net/URLConnection;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract whitelist shutdown()V
.end method
