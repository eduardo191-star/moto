.class public Lcom/android/server/wifi/entitlement/RequestFactory;
.super Ljava/lang/Object;
.source "RequestFactory.java"


# static fields
.field static final DEVICE_TYPE_SIM:I = 0x0

.field static final JSON_KEY_AKA_CHALLENGE_RSP:Ljava/lang/String; = "aka-challenge-rsp"

.field static final JSON_KEY_AKA_TOKEN:Ljava/lang/String; = "aka-token"

.field static final JSON_KEY_DEVICE_ID:Ljava/lang/String; = "device-id"

.field static final JSON_KEY_DEVICE_NAME:Ljava/lang/String; = "device-name"

.field static final JSON_KEY_DEVICE_TYPE:Ljava/lang/String; = "device-type"

.field static final JSON_KEY_IMSI_EAP:Ljava/lang/String; = "imsi-eap"

.field static final JSON_KEY_MESSAGE_ID:Ljava/lang/String; = "message-id"

.field static final JSON_KEY_METHOD:Ljava/lang/String; = "method"

.field static final JSON_KEY_OS_TYPE:Ljava/lang/String; = "os-type"

.field static final METHOD_3GPP_AUTHENTICATION:Ljava/lang/String; = "3gppAuthentication"

.field static final METHOD_GET_IMSI_PSEUDONYM:Ljava/lang/String; = "getImsiPseudonym"

.field static final OS_TYPE_ANDROID:I


# instance fields
.field private final mTelephonyManager:Landroid/telephony/TelephonyManager;


# direct methods
.method public constructor <init>(Landroid/telephony/TelephonyManager;)V
    .registers 2

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    iput-object p1, p0, Lcom/android/server/wifi/entitlement/RequestFactory;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    return-void
.end method

.method private getImeiSv()Ljava/lang/String;
    .registers 4

    .line 113
    iget-object v0, p0, Lcom/android/server/wifi/entitlement/RequestFactory;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getImei()Ljava/lang/String;

    move-result-object v0

    .line 114
    iget-object p0, p0, Lcom/android/server/wifi/entitlement/RequestFactory;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getDeviceSoftwareVersion()Ljava/lang/String;

    move-result-object p0

    .line 115
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_45

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_19

    goto :goto_45

    .line 118
    :cond_19
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xe

    if-le v1, v2, :cond_26

    const/4 v1, 0x0

    .line 119
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 121
    :cond_26
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 122
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    const/4 v0, 0x2

    invoke-static {p0, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_45
    :goto_45
    const/4 p0, 0x0

    return-object p0
.end method

.method private getImsiEap()Ljava/lang/String;
    .registers 4

    .line 150
    iget-object v0, p0, Lcom/android/server/wifi/entitlement/RequestFactory;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSubscriberId()Ljava/lang/String;

    move-result-object v0

    .line 151
    iget-object p0, p0, Lcom/android/server/wifi/entitlement/RequestFactory;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getSimOperator()Ljava/lang/String;

    move-result-object p0

    if-eqz v0, :cond_2d

    if-eqz p0, :cond_2d

    .line 152
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x5

    if-ge v1, v2, :cond_18

    goto :goto_2d

    :cond_18
    const/4 v1, 0x0

    const/4 v2, 0x3

    .line 155
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 156
    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 157
    const-string v2, "0%s@nai.epc.mnc%s.mcc%s.3gppnetwork.org"

    filled-new-array {v0, p0, v1}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v2, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2d
    :goto_2d
    const/4 p0, 0x0

    return-object p0
.end method

.method private makeAuthenticationRequest(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 6

    const/4 v0, 0x1

    .line 127
    const-string v1, "3gppAuthentication"

    .line 128
    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/entitlement/RequestFactory;->makeBaseRequest(ILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 129
    invoke-direct {p0}, Lcom/android/server/wifi/entitlement/RequestFactory;->getImeiSv()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_44

    .line 134
    const-string v2, "device-id"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 135
    const-string v1, "device-type"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 136
    const-string v1, "os-type"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 137
    const-string v1, "device-name"

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 138
    const-string v1, "imsi-eap"

    invoke-direct {p0}, Lcom/android/server/wifi/entitlement/RequestFactory;->getImsiEap()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 139
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_38

    .line 140
    const-string p0, "aka-token"

    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 142
    :cond_38
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_43

    .line 143
    const-string p0, "aka-challenge-rsp"

    invoke-virtual {v0, p0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_43
    return-object v0

    .line 132
    :cond_44
    new-instance p0, Lcom/android/server/wifi/entitlement/TransientException;

    const-string p1, "IMEISV is null."

    invoke-direct {p0, p1}, Lcom/android/server/wifi/entitlement/TransientException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private makeBaseRequest(ILjava/lang/String;)Lorg/json/JSONObject;
    .registers 4

    .line 105
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 106
    const-string v0, "message-id"

    invoke-virtual {p0, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 107
    const-string p1, "method"

    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object p0
.end method

.method private makeGetImsiPseudonymRequest()Lorg/json/JSONObject;
    .registers 3

    const/4 v0, 0x2

    .line 161
    const-string v1, "getImsiPseudonym"

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/entitlement/RequestFactory;->makeBaseRequest(ILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public createAuthRequest()Lorg/json/JSONArray;
    .registers 4

    .line 79
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    const/4 v1, 0x0

    .line 81
    :try_start_6
    invoke-direct {p0, v1, v1}, Lcom/android/server/wifi/entitlement/RequestFactory;->makeAuthenticationRequest(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {v0, p0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_d
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_d} :catch_e

    return-object v0

    :catch_e
    move-exception p0

    .line 83
    new-instance v0, Lcom/android/server/wifi/entitlement/TransientException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "createAuthRequest failed!"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/server/wifi/entitlement/TransientException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public createGetImsiPseudonymRequest(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;
    .registers 4

    .line 94
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 96
    :try_start_5
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/entitlement/RequestFactory;->makeAuthenticationRequest(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 97
    invoke-direct {p0}, Lcom/android/server/wifi/entitlement/RequestFactory;->makeGetImsiPseudonymRequest()Lorg/json/JSONObject;

    move-result-object p0

    invoke-virtual {v0, p0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_13
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_13} :catch_14

    return-object v0

    :catch_14
    move-exception p0

    .line 99
    new-instance p1, Lcom/android/server/wifi/entitlement/TransientException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "createGetImsiPseudonymRequest failed!"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lcom/android/server/wifi/entitlement/TransientException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
