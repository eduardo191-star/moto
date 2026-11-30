.class final Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;
.super Lcom/android/server/wifi/entitlement/http/HttpRequest;
.source "AutoValue_HttpRequest.java"


# instance fields
.field private final network:Landroid/net/Network;

.field private final postData:Lorg/json/JSONObject;

.field private final postDataJsonArray:Lorg/json/JSONArray;

.field private final requestMethod:Ljava/lang/String;

.field private final requestProperties:Ljava/util/Map;

.field private final timeoutInSec:I

.field private final url:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONArray;Ljava/util/Map;ILandroid/net/Network;)V
    .registers 8

    .line 36
    invoke-direct {p0}, Lcom/android/server/wifi/entitlement/http/HttpRequest;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;->url:Ljava/lang/String;

    .line 38
    iput-object p2, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;->requestMethod:Ljava/lang/String;

    .line 39
    iput-object p3, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;->postData:Lorg/json/JSONObject;

    .line 40
    iput-object p4, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;->postDataJsonArray:Lorg/json/JSONArray;

    .line 41
    iput-object p5, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;->requestProperties:Ljava/util/Map;

    .line 42
    iput p6, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;->timeoutInSec:I

    .line 43
    iput-object p7, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;->network:Landroid/net/Network;

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONArray;Ljava/util/Map;ILandroid/net/Network;Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest-IA;)V
    .registers 9

    .line 0
    invoke-direct/range {p0 .. p7}, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONArray;Ljava/util/Map;ILandroid/net/Network;)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 101
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/entitlement/http/HttpRequest;

    const/4 v2, 0x0

    if-eqz v1, :cond_65

    .line 102
    check-cast p1, Lcom/android/server/wifi/entitlement/http/HttpRequest;

    .line 103
    iget-object v1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;->url:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/android/server/wifi/entitlement/http/HttpRequest;->url()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_65

    iget-object v1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;->requestMethod:Ljava/lang/String;

    .line 104
    invoke-virtual {p1}, Lcom/android/server/wifi/entitlement/http/HttpRequest;->requestMethod()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_65

    iget-object v1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;->postData:Lorg/json/JSONObject;

    .line 105
    invoke-virtual {p1}, Lcom/android/server/wifi/entitlement/http/HttpRequest;->postData()Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_65

    iget-object v1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;->postDataJsonArray:Lorg/json/JSONArray;

    .line 106
    invoke-virtual {p1}, Lcom/android/server/wifi/entitlement/http/HttpRequest;->postDataJsonArray()Lorg/json/JSONArray;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_65

    iget-object v1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;->requestProperties:Ljava/util/Map;

    .line 107
    invoke-virtual {p1}, Lcom/android/server/wifi/entitlement/http/HttpRequest;->requestProperties()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Map;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_65

    iget v1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;->timeoutInSec:I

    .line 108
    invoke-virtual {p1}, Lcom/android/server/wifi/entitlement/http/HttpRequest;->timeoutInSec()I

    move-result v3

    if-ne v1, v3, :cond_65

    iget-object p0, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;->network:Landroid/net/Network;

    if-nez p0, :cond_5a

    .line 109
    invoke-virtual {p1}, Lcom/android/server/wifi/entitlement/http/HttpRequest;->network()Landroid/net/Network;

    move-result-object p0

    if-nez p0, :cond_65

    goto :goto_64

    :cond_5a
    invoke-virtual {p1}, Lcom/android/server/wifi/entitlement/http/HttpRequest;->network()Landroid/net/Network;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_65

    :goto_64
    return v0

    :cond_65
    return v2
.end method

.method public hashCode()I
    .registers 4

    .line 118
    iget-object v0, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;->url:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const v1, 0xf4243

    xor-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 120
    iget-object v2, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;->requestMethod:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 122
    iget-object v2, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;->postData:Lorg/json/JSONObject;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 124
    iget-object v2, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;->postDataJsonArray:Lorg/json/JSONArray;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 126
    iget-object v2, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;->requestProperties:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 128
    iget v2, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;->timeoutInSec:I

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 130
    iget-object p0, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;->network:Landroid/net/Network;

    if-nez p0, :cond_35

    const/4 p0, 0x0

    goto :goto_39

    :cond_35
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    :goto_39
    xor-int/2addr p0, v0

    return p0
.end method

.method public network()Landroid/net/Network;
    .registers 1

    .line 80
    iget-object p0, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;->network:Landroid/net/Network;

    return-object p0
.end method

.method public postData()Lorg/json/JSONObject;
    .registers 1

    .line 58
    iget-object p0, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;->postData:Lorg/json/JSONObject;

    return-object p0
.end method

.method public postDataJsonArray()Lorg/json/JSONArray;
    .registers 1

    .line 63
    iget-object p0, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;->postDataJsonArray:Lorg/json/JSONArray;

    return-object p0
.end method

.method public requestMethod()Ljava/lang/String;
    .registers 1

    .line 53
    iget-object p0, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;->requestMethod:Ljava/lang/String;

    return-object p0
.end method

.method public requestProperties()Ljava/util/Map;
    .registers 1

    .line 69
    iget-object p0, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;->requestProperties:Ljava/util/Map;

    return-object p0
.end method

.method public timeoutInSec()I
    .registers 1

    .line 74
    iget p0, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;->timeoutInSec:I

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 85
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "HttpRequest{url="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;->url:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", requestMethod="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;->requestMethod:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", postData="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;->postData:Lorg/json/JSONObject;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", postDataJsonArray="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;->postDataJsonArray:Lorg/json/JSONArray;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", requestProperties="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;->requestProperties:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", timeoutInSec="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;->timeoutInSec:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", network="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;->network:Landroid/net/Network;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public url()Ljava/lang/String;
    .registers 1

    .line 48
    iget-object p0, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;->url:Ljava/lang/String;

    return-object p0
.end method
