.class public Lcom/android/server/wifi/entitlement/response/GetImsiPseudonymResponse;
.super Lcom/android/server/wifi/entitlement/response/Response;
.source "GetImsiPseudonymResponse.java"


# static fields
.field static final JSON_KEY_IMSI_PSEUDONYM:Ljava/lang/String; = "imsi-pseudonym"

.field public static final JSON_KEY_REFRESH_INTERVAL:Ljava/lang/String; = "refresh-interval"


# instance fields
.field private mGetImsiPseudonymResponseCode:I

.field private mImsiPseudonym:Ljava/lang/String;

.field private mRefreshInterval:I


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 8

    .line 49
    invoke-direct {p0}, Lcom/android/server/wifi/entitlement/response/Response;-><init>()V

    .line 50
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "WifiEntitlement(GetImsiPseudonymResponse)"

    if-eqz v0, :cond_11

    .line 51
    const-string p0, "Error! Empty responseBody!"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 55
    :cond_11
    :try_start_11
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 56
    :goto_17
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_52

    .line 57
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_24

    goto :goto_4f

    .line 61
    :cond_24
    const-string v4, "message-id"

    const/4 v5, -0x1

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    const/4 v5, 0x1

    if-eq v4, v5, :cond_4c

    const/4 v5, 0x2

    if-eq v4, v5, :cond_48

    .line 70
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unexpected Message ID >> "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4f

    :catch_46
    move-exception p0

    goto :goto_53

    .line 67
    :cond_48
    invoke-direct {p0, v3}, Lcom/android/server/wifi/entitlement/response/GetImsiPseudonymResponse;->parseGetImsiPseudonym(Lorg/json/JSONObject;)V

    goto :goto_4f

    .line 64
    :cond_4c
    invoke-virtual {p0, v3}, Lcom/android/server/wifi/entitlement/response/Response;->parse3gppAuthentication(Lorg/json/JSONObject;)V
    :try_end_4f
    .catch Lorg/json/JSONException; {:try_start_11 .. :try_end_4f} :catch_46

    :goto_4f
    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    :cond_52
    return-void

    .line 74
    :goto_53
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

.method private parseGetImsiPseudonym(Lorg/json/JSONObject;)V
    .registers 5

    .line 79
    const-string v0, "response-code"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/entitlement/response/GetImsiPseudonymResponse;->mGetImsiPseudonymResponseCode:I

    .line 80
    const-string v0, "imsi-pseudonym"

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/entitlement/response/GetImsiPseudonymResponse;->mImsiPseudonym:Ljava/lang/String;

    .line 81
    const-string v0, "refresh-interval"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/android/server/wifi/entitlement/response/GetImsiPseudonymResponse;->mRefreshInterval:I

    return-void
.end method


# virtual methods
.method public getAkaToken()Ljava/lang/String;
    .registers 1

    .line 103
    iget-object p0, p0, Lcom/android/server/wifi/entitlement/response/Response;->mAkaToken:Ljava/lang/String;

    return-object p0
.end method

.method public getGetImsiPseudonymResponseCode()I
    .registers 1

    .line 107
    iget p0, p0, Lcom/android/server/wifi/entitlement/response/GetImsiPseudonymResponse;->mGetImsiPseudonymResponseCode:I

    return p0
.end method

.method public toPseudonymInfo(Ljava/lang/String;)Ljava/util/Optional;
    .registers 8

    .line 87
    iget v0, p0, Lcom/android/server/wifi/entitlement/response/Response;->mAuthResponseCode:I

    const/16 v1, 0x3e8

    if-ne v0, v1, :cond_31

    iget v0, p0, Lcom/android/server/wifi/entitlement/response/GetImsiPseudonymResponse;->mGetImsiPseudonymResponseCode:I

    if-ne v0, v1, :cond_31

    .line 90
    iget-object v0, p0, Lcom/android/server/wifi/entitlement/response/GetImsiPseudonymResponse;->mImsiPseudonym:Ljava/lang/String;

    if-eqz v0, :cond_31

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x3fc

    if-gt v0, v1, :cond_31

    .line 91
    iget v0, p0, Lcom/android/server/wifi/entitlement/response/GetImsiPseudonymResponse;->mRefreshInterval:I

    if-gtz v0, :cond_22

    .line 92
    new-instance v0, Lcom/android/server/wifi/entitlement/PseudonymInfo;

    iget-object p0, p0, Lcom/android/server/wifi/entitlement/response/GetImsiPseudonymResponse;->mImsiPseudonym:Ljava/lang/String;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wifi/entitlement/PseudonymInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_32

    .line 94
    :cond_22
    new-instance v0, Lcom/android/server/wifi/entitlement/PseudonymInfo;

    iget-object v1, p0, Lcom/android/server/wifi/entitlement/response/GetImsiPseudonymResponse;->mImsiPseudonym:Ljava/lang/String;

    iget p0, p0, Lcom/android/server/wifi/entitlement/response/GetImsiPseudonymResponse;->mRefreshInterval:I

    int-to-long v2, p0

    const-wide/32 v4, 0x36ee80

    mul-long/2addr v2, v4

    invoke-direct {v0, v1, p1, v2, v3}, Lcom/android/server/wifi/entitlement/PseudonymInfo;-><init>(Ljava/lang/String;Ljava/lang/String;J)V

    goto :goto_32

    :cond_31
    const/4 v0, 0x0

    .line 98
    :goto_32
    invoke-static {v0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    return-object p0
.end method
