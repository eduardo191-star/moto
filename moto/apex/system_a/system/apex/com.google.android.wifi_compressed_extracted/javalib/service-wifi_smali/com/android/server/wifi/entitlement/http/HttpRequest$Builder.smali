.class public abstract Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;
.super Ljava/lang/Object;
.source "HttpRequest.java"


# instance fields
.field private final mRequestProperties:Ljava/util/Map;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;->mRequestProperties:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public addRequestProperty(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;
    .registers 5

    .line 116
    iget-object v0, p0, Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;->mRequestProperties:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    .line 117
    iget-object v0, p0, Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;->mRequestProperties:Ljava/util/Map;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 119
    :cond_12
    iget-object v0, p0, Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;->mRequestProperties:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method abstract autoBuild()Lcom/android/server/wifi/entitlement/http/HttpRequest;
.end method

.method public build()Lcom/android/server/wifi/entitlement/http/HttpRequest;
    .registers 6

    .line 82
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 83
    iget-object v1, p0, Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;->mRequestProperties:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_34

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 85
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    new-instance v4, Ljava/util/ArrayList;

    .line 86
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-direct {v4, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v4}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    .line 84
    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_f

    .line 88
    :cond_34
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;->setRequestProperties(Ljava/util/Map;)Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;

    .line 89
    invoke-virtual {p0}, Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;->autoBuild()Lcom/android/server/wifi/entitlement/http/HttpRequest;

    move-result-object p0

    return-object p0
.end method

.method public abstract setPostData(Lorg/json/JSONObject;)Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;
.end method

.method public abstract setPostDataJsonArray(Lorg/json/JSONArray;)Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;
.end method

.method public abstract setRequestMethod(Ljava/lang/String;)Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;
.end method

.method abstract setRequestProperties(Ljava/util/Map;)Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;
.end method

.method public abstract setTimeoutInSec(I)Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;
.end method

.method public abstract setUrl(Ljava/lang/String;)Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;
.end method
