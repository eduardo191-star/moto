.class public abstract Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback;
.super Ljava/lang/Object;
.source "Proxy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/net/Proxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "HttpConnectCallback"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback$Request;,
        Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback$OnResponseReceivedAction;
    }
.end annotation


# static fields
.field public static final blacklist RESPONSE_ACTION_CLOSE:I = 0x0

.field public static final blacklist RESPONSE_ACTION_PROCEED:I = 0x1


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist onBeforeRequest(Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback$Request;)V
    .registers 2
    .param p1, "request"    # Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback$Request;

    .line 126
    invoke-virtual {p0, p1}, Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback;->onBeforeTunnelRequest(Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback$Request;)V

    .line 127
    return-void
.end method

.method public blacklist onBeforeTunnelRequest()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 177
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "At least one overload of onBeforeTunnelRequest must be overridden"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist onBeforeTunnelRequest(Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback$Request;)V
    .registers 9
    .param p1, "request"    # Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback$Request;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 139
    nop

    .line 140
    :try_start_1
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback;->onBeforeTunnelRequest()Ljava/util/List;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_41

    .line 141
    .local v0, "headers":Ljava/util/List;, "Ljava/util/List<Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;>;"
    if-nez v0, :cond_d

    .line 149
    if-eqz p1, :cond_c

    invoke-virtual {p1}, Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback$Request;->close()V

    .line 142
    :cond_c
    return-void

    .line 144
    :cond_d
    :try_start_d
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 145
    .local v1, "convertedHeaders":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;>;"
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_16
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_38

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 146
    .local v3, "header":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v4, Landroid/util/Pair;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-direct {v4, v5, v6}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 147
    nop

    .end local v3    # "header":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    goto :goto_16

    .line 148
    :cond_38
    invoke-virtual {p1, v1}, Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback$Request;->proceed(Ljava/util/List;)V
    :try_end_3b
    .catchall {:try_start_d .. :try_end_3b} :catchall_41

    .line 149
    .end local v0    # "headers":Ljava/util/List;, "Ljava/util/List<Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;>;"
    .end local v1    # "convertedHeaders":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;>;"
    if-eqz p1, :cond_40

    invoke-virtual {p1}, Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback$Request;->close()V

    .line 150
    :cond_40
    return-void

    .line 139
    :catchall_41
    move-exception v0

    if-eqz p1, :cond_4c

    :try_start_44
    invoke-virtual {p1}, Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback$Request;->close()V
    :try_end_47
    .catchall {:try_start_44 .. :try_end_47} :catchall_48

    goto :goto_4c

    :catchall_48
    move-exception v1

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4c
    :goto_4c
    throw v0
.end method

.method public blacklist onResponseReceived(Ljava/util/List;I)I
    .registers 9
    .param p2, "statusCode"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;I)I"
        }
    .end annotation

    .line 204
    .local p1, "responseHeaders":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 205
    .local v0, "convertedResponseHeaders":Ljava/util/List;, "Ljava/util/List<Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_26

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/util/Pair;

    .line 206
    .local v2, "header":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v3, Ljava/util/AbstractMap$SimpleImmutableEntry;

    iget-object v4, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v5, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    invoke-direct {v3, v4, v5}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 208
    .end local v2    # "header":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;"
    goto :goto_9

    .line 209
    :cond_26
    invoke-virtual {p0, v0, p2}, Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback;->onTunnelHeadersReceived(Ljava/util/List;I)Z

    move-result v1

    if-eqz v1, :cond_2e

    .line 210
    const/4 v1, 0x1

    goto :goto_2f

    .line 211
    :cond_2e
    const/4 v1, 0x0

    .line 209
    :goto_2f
    return v1
.end method

.method public blacklist onTunnelHeadersReceived(Ljava/util/List;I)Z
    .registers 5
    .param p2, "statusCode"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;I)Z"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 267
    .local p1, "responseHeaders":Ljava/util/List;, "Ljava/util/List<Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "At least one of onResponseReceived or onTunnelHeadersReceived must be overriden"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
