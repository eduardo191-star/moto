.class final Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest$Builder;
.super Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;
.source "AutoValue_HttpRequest.java"


# instance fields
.field private network:Landroid/net/Network;

.field private postData:Lorg/json/JSONObject;

.field private postDataJsonArray:Lorg/json/JSONArray;

.field private requestMethod:Ljava/lang/String;

.field private requestProperties:Ljava/util/Map;

.field private set$0:B

.field private timeoutInSec:I

.field private url:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 143
    invoke-direct {p0}, Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method autoBuild()Lcom/android/server/wifi/entitlement/http/HttpRequest;
    .registers 12

    .line 198
    iget-byte v0, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest$Builder;->set$0:B

    const/4 v1, 0x1

    if-ne v0, v1, :cond_25

    iget-object v3, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest$Builder;->url:Ljava/lang/String;

    if-eqz v3, :cond_25

    iget-object v4, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest$Builder;->requestMethod:Ljava/lang/String;

    if-eqz v4, :cond_25

    iget-object v5, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest$Builder;->postData:Lorg/json/JSONObject;

    if-eqz v5, :cond_25

    iget-object v6, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest$Builder;->postDataJsonArray:Lorg/json/JSONArray;

    if-eqz v6, :cond_25

    iget-object v7, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest$Builder;->requestProperties:Ljava/util/Map;

    if-nez v7, :cond_1a

    goto :goto_25

    .line 225
    :cond_1a
    new-instance v2, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;

    iget v8, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest$Builder;->timeoutInSec:I

    iget-object v9, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest$Builder;->network:Landroid/net/Network;

    const/4 v10, 0x0

    invoke-direct/range {v2 .. v10}, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lorg/json/JSONArray;Ljava/util/Map;ILandroid/net/Network;Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest-IA;)V

    return-object v2

    .line 204
    :cond_25
    :goto_25
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 205
    iget-object v2, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest$Builder;->url:Ljava/lang/String;

    if-nez v2, :cond_33

    .line 206
    const-string v2, " url"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 208
    :cond_33
    iget-object v2, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest$Builder;->requestMethod:Ljava/lang/String;

    if-nez v2, :cond_3c

    .line 209
    const-string v2, " requestMethod"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 211
    :cond_3c
    iget-object v2, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest$Builder;->postData:Lorg/json/JSONObject;

    if-nez v2, :cond_45

    .line 212
    const-string v2, " postData"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 214
    :cond_45
    iget-object v2, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest$Builder;->postDataJsonArray:Lorg/json/JSONArray;

    if-nez v2, :cond_4e

    .line 215
    const-string v2, " postDataJsonArray"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 217
    :cond_4e
    iget-object v2, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest$Builder;->requestProperties:Ljava/util/Map;

    if-nez v2, :cond_57

    .line 218
    const-string v2, " requestProperties"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 220
    :cond_57
    iget-byte p0, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest$Builder;->set$0:B

    and-int/2addr p0, v1

    if-nez p0, :cond_61

    .line 221
    const-string p0, " timeoutInSec"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 223
    :cond_61
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Missing required properties:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setPostData(Lorg/json/JSONObject;)Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;
    .registers 2

    if-eqz p1, :cond_5

    .line 166
    iput-object p1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest$Builder;->postData:Lorg/json/JSONObject;

    return-object p0

    .line 164
    :cond_5
    const-string p0, "Null postData"

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline7;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setPostDataJsonArray(Lorg/json/JSONArray;)Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;
    .registers 2

    if-eqz p1, :cond_5

    .line 174
    iput-object p1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest$Builder;->postDataJsonArray:Lorg/json/JSONArray;

    return-object p0

    .line 172
    :cond_5
    const-string p0, "Null postDataJsonArray"

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline7;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setRequestMethod(Ljava/lang/String;)Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;
    .registers 2

    if-eqz p1, :cond_5

    .line 158
    iput-object p1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest$Builder;->requestMethod:Ljava/lang/String;

    return-object p0

    .line 156
    :cond_5
    const-string p0, "Null requestMethod"

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline7;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method setRequestProperties(Ljava/util/Map;)Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;
    .registers 2

    if-eqz p1, :cond_5

    .line 182
    iput-object p1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest$Builder;->requestProperties:Ljava/util/Map;

    return-object p0

    .line 180
    :cond_5
    const-string p0, "Null requestProperties"

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline7;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setTimeoutInSec(I)Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;
    .registers 2

    .line 187
    iput p1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest$Builder;->timeoutInSec:I

    .line 188
    iget-byte p1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest$Builder;->set$0:B

    or-int/lit8 p1, p1, 0x1

    int-to-byte p1, p1

    iput-byte p1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest$Builder;->set$0:B

    return-object p0
.end method

.method public setUrl(Ljava/lang/String;)Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;
    .registers 2

    if-eqz p1, :cond_5

    .line 150
    iput-object p1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpRequest$Builder;->url:Ljava/lang/String;

    return-object p0

    .line 148
    :cond_5
    const-string p0, "Null url"

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline7;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method
