.class public abstract Lcom/android/server/wifi/entitlement/http/HttpRequest;
.super Ljava/lang/Object;
.source "HttpRequest.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static builder()Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;
    .registers 2

    .line 156
    new-instance v0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest$Builder;

    invoke-direct {v0}, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest$Builder;-><init>()V

    .line 157
    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest$Builder;->setUrl(Ljava/lang/String;)Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;

    move-result-object v0

    .line 158
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;->setRequestMethod(Ljava/lang/String;)Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;

    move-result-object v0

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 159
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;->setPostData(Lorg/json/JSONObject;)Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;

    move-result-object v0

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 160
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;->setPostDataJsonArray(Lorg/json/JSONArray;)Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;

    move-result-object v0

    const/16 v1, 0x1e

    .line 161
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;->setTimeoutInSec(I)Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public abstract network()Landroid/net/Network;
.end method

.method public abstract postData()Lorg/json/JSONObject;
.end method

.method public abstract postDataJsonArray()Lorg/json/JSONArray;
.end method

.method public abstract requestMethod()Ljava/lang/String;
.end method

.method public abstract requestProperties()Ljava/util/Map;
.end method

.method public abstract timeoutInSec()I
.end method

.method public abstract url()Ljava/lang/String;
.end method
