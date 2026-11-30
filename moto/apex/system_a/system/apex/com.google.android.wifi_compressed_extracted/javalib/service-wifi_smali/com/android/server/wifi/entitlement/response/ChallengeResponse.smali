.class public Lcom/android/server/wifi/entitlement/response/ChallengeResponse;
.super Lcom/android/server/wifi/entitlement/response/Response;
.source "ChallengeResponse.java"


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 8

    .line 32
    invoke-direct {p0}, Lcom/android/server/wifi/entitlement/response/Response;-><init>()V

    .line 33
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "WifiEntitlement(ChallengeResponse)"

    if-eqz v0, :cond_11

    .line 34
    const-string p0, "Error! Empty responseBody!"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 38
    :cond_11
    :try_start_11
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 39
    :goto_17
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_4b

    .line 40
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_24

    goto :goto_48

    .line 44
    :cond_24
    const-string v4, "message-id"

    const/4 v5, -0x1

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_34

    .line 46
    invoke-virtual {p0, v3}, Lcom/android/server/wifi/entitlement/response/Response;->parse3gppAuthentication(Lorg/json/JSONObject;)V

    goto :goto_48

    :catch_32
    move-exception p0

    goto :goto_4c

    .line 48
    :cond_34
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unexpected Message ID >> "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_48
    .catch Lorg/json/JSONException; {:try_start_11 .. :try_end_48} :catch_32

    :goto_48
    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    :cond_4b
    return-void

    .line 52
    :goto_4c
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "ERROR! not a valid JSONArray String!["

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "]"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method


# virtual methods
.method public getEapAkaChallenge()Ljava/lang/String;
    .registers 1

    .line 57
    iget-object p0, p0, Lcom/android/server/wifi/entitlement/response/Response;->mEapAkaChallenge:Ljava/lang/String;

    return-object p0
.end method
