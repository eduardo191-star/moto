.class public Lcom/android/server/wifi/AfcClient;
.super Ljava/lang/Object;
.source "AfcClient.java"


# static fields
.field private static sRequestProperties:Ljava/util/HashMap;

.field private static sServerUrl:Ljava/lang/String;


# instance fields
.field private final mBackgroundHandler:Landroid/os/Handler;

.field private mRequestId:I


# direct methods
.method public static synthetic $r8$lambda$0Y4Ob2d_kBQNxtn5ZPvKjJTEOLE(Lcom/android/server/wifi/AfcClient$Callback;Ljava/lang/Exception;)V
    .registers 4

    .line 131
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Encountered unexpected error when parsing AFC server\'s response."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x4

    invoke-interface {p0, v0, p1}, Lcom/android/server/wifi/AfcClient$Callback;->onFailure(ILjava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$6l0daoXmMZ2q0sh1v5fee7-5ssI(Lcom/android/server/wifi/AfcClient$Callback;Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;)V
    .registers 4

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Encountered Service Entitlement Exception when sending request to server. "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x2

    invoke-interface {p0, v0, p1}, Lcom/android/server/wifi/AfcClient$Callback;->onFailure(ILjava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$91AAUBLlJHDUmp7xtFhZj87ROOs(Lcom/android/server/wifi/AfcClient$Callback;)V
    .registers 3

    const/4 v0, 0x0

    .line 89
    const-string v1, "No Server URL was provided through command line argument. Must provide URL through configure-afc-server wifi shell command."

    invoke-interface {p0, v0, v1}, Lcom/android/server/wifi/AfcClient$Callback;->onFailure(ILjava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$FRu5bxVGRiiCM9_mQN7zL9kbCAc(Lcom/android/server/wifi/AfcClient$Callback;Lcom/android/server/wifi/AfcServerResponse;Lcom/android/server/wifi/AfcLocation;)V
    .registers 3

    .line 120
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/AfcClient$Callback;->onResult(Lcom/android/server/wifi/AfcServerResponse;Lcom/android/server/wifi/AfcLocation;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Gx5BkDdI4yi9Ei4NxuoCijX8OFE(Lcom/android/server/wifi/AfcClient;Lcom/android/server/wifi/entitlement/http/HttpRequest;Landroid/os/Handler;Lcom/android/server/wifi/AfcClient$Callback;Lcom/android/server/wifi/AfcLocation;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/AfcClient;->lambda$queryAfcServer$7(Lcom/android/server/wifi/entitlement/http/HttpRequest;Landroid/os/Handler;Lcom/android/server/wifi/AfcClient$Callback;Lcom/android/server/wifi/AfcLocation;)V

    return-void
.end method

.method public static synthetic $r8$lambda$f77Ahyz9GKF5nTRxp12fsGBg3Wk(Lcom/android/server/wifi/AfcClient$Callback;Lcom/android/server/wifi/AfcServerResponse;)V
    .registers 4

    .line 112
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Response code server error. HttpResponseCode="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 114
    invoke-virtual {p1}, Lcom/android/server/wifi/AfcServerResponse;->getHttpResponseCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", AfcServerResponseCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 116
    invoke-virtual {p1}, Lcom/android/server/wifi/AfcServerResponse;->getAfcResponseCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", Short Description: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    invoke-virtual {p1}, Lcom/android/server/wifi/AfcServerResponse;->getAfcResponseDescription()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    .line 112
    invoke-interface {p0, v0, p1}, Lcom/android/server/wifi/AfcClient$Callback;->onFailure(ILjava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ijg-cMX2SU1DrWw1pONPxM-slCw(Lcom/android/server/wifi/AfcClient$Callback;)V
    .registers 3

    const/4 v0, 0x3

    .line 107
    const-string v1, "Encountered JSON error when parsing AFC server\'s response."

    invoke-interface {p0, v0, v1}, Lcom/android/server/wifi/AfcClient$Callback;->onFailure(ILjava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$u-xRMsdoEDm7z8KIImsK-BgmiyI(Lcom/android/server/wifi/AfcClient$Callback;Lorg/json/JSONException;)V
    .registers 4

    .line 127
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Encountered JSON error when parsing HTTP response."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x3

    invoke-interface {p0, v0, p1}, Lcom/android/server/wifi/AfcClient$Callback;->onFailure(ILjava/lang/String;)V

    return-void
.end method

.method constructor <init>(Landroid/os/Handler;)V
    .registers 3

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 76
    iput v0, p0, Lcom/android/server/wifi/AfcClient;->mRequestId:I

    .line 77
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/server/wifi/AfcClient;->sRequestProperties:Ljava/util/HashMap;

    .line 78
    iput-object p1, p0, Lcom/android/server/wifi/AfcClient;->mBackgroundHandler:Landroid/os/Handler;

    return-void
.end method

.method private getAfcRequestJSONObject(Lcom/android/server/wifi/AfcLocation;)Lorg/json/JSONObject;
    .registers 8

    .line 164
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 165
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 166
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 168
    const-string v3, "requestId"

    iget p0, p0, Lcom/android/server/wifi/AfcClient;->mRequestId:I

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, v3, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 170
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 171
    const-string v3, "serialNumber"

    const-string v4, "ABCDEFG"

    invoke-virtual {p0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 172
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 173
    const-string v4, "nra"

    const-string v5, "FCC"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 174
    const-string v4, "id"

    const-string v5, "EFGHIJK"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 175
    const-string v4, "certificationId"

    invoke-virtual {p0, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 176
    const-string v3, "rulesetIds"

    const-string v4, "US_47_CFR_PART_15_SUBPART_E"

    invoke-virtual {p0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 177
    const-string v3, "deviceDescriptor"

    invoke-virtual {v2, v3, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 179
    invoke-virtual {p1}, Lcom/android/server/wifi/AfcLocation;->toJson()Lorg/json/JSONObject;

    move-result-object p0

    .line 180
    const-string p1, "location"

    invoke-virtual {v2, p1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 182
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    .line 183
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 184
    const-string v3, "lowFrequency"

    const/16 v4, 0x1743

    invoke-virtual {p1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 185
    const-string v3, "highFrequency"

    const/16 v4, 0x1919

    invoke-virtual {p1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 186
    invoke-virtual {p0, p1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 187
    const-string p1, "inquiredFrequencyRange"

    invoke-virtual {v2, p1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const/4 p0, 0x0

    .line 189
    invoke-virtual {v1, p0, v2}, Lorg/json/JSONArray;->put(ILjava/lang/Object;)Lorg/json/JSONArray;

    .line 191
    const-string p0, "version"

    const-string p1, "1.2"

    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 192
    const-string p0, "availableSpectrumInquiryRequests"

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_83
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_83} :catch_84

    return-object v0

    :catch_84
    move-exception p0

    .line 196
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Encountered error when building JSON object: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiAfcClient"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method private getAvailableSpectrumInquiryResponse(Lorg/json/JSONObject;I)Lorg/json/JSONObject;
    .registers 8

    .line 211
    const-string p0, "WifiAfcClient"

    const/4 v0, 0x0

    if-nez p1, :cond_6

    return-object v0

    .line 214
    :cond_6
    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p2

    .line 217
    :try_start_a
    const-string v1, "availableSpectrumInquiryResponses"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 221
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v2, 0x0

    :goto_15
    if-ge v2, v1, :cond_2d

    .line 223
    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 224
    const-string v4, "requestId"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_28

    return-object v3

    :cond_28
    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    :catch_2b
    move-exception p1

    goto :goto_42

    .line 229
    :cond_2d
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Did not find an available spectrum inquiry response with request ID: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_41
    .catch Lorg/json/JSONException; {:try_start_a .. :try_end_41} :catch_2b

    goto :goto_53

    .line 232
    :goto_42
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Error occurred while parsing available spectrum inquiry response: "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_53
    return-object v0
.end method

.method private getHttpResponseCode(Lcom/android/server/wifi/entitlement/http/HttpResponse;)I
    .registers 2

    if-nez p1, :cond_5

    const/16 p0, 0x1f4

    return p0

    .line 242
    :cond_5
    invoke-virtual {p1}, Lcom/android/server/wifi/entitlement/http/HttpResponse;->responseCode()I

    move-result p0

    return p0
.end method

.method private synthetic lambda$queryAfcServer$7(Lcom/android/server/wifi/entitlement/http/HttpRequest;Landroid/os/Handler;Lcom/android/server/wifi/AfcClient$Callback;Lcom/android/server/wifi/AfcLocation;)V
    .registers 7

    .line 99
    :try_start_0
    invoke-static {p1}, Lcom/android/server/wifi/entitlement/http/HttpClient;->request(Lcom/android/server/wifi/entitlement/http/HttpRequest;)Lcom/android/server/wifi/entitlement/http/HttpResponse;

    move-result-object p1

    .line 100
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p1}, Lcom/android/server/wifi/entitlement/http/HttpResponse;->body()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 103
    invoke-direct {p0, p1}, Lcom/android/server/wifi/AfcClient;->getHttpResponseCode(Lcom/android/server/wifi/entitlement/http/HttpResponse;)I

    move-result p1

    iget v1, p0, Lcom/android/server/wifi/AfcClient;->mRequestId:I

    .line 104
    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/AfcClient;->getAvailableSpectrumInquiryResponse(Lorg/json/JSONObject;I)Lorg/json/JSONObject;

    move-result-object v0

    .line 103
    invoke-static {p1, v0}, Lcom/android/server/wifi/AfcServerResponse;->fromSpectrumInquiryResponse(ILorg/json/JSONObject;)Lcom/android/server/wifi/AfcServerResponse;

    move-result-object p1

    if-nez p1, :cond_2e

    .line 107
    new-instance p1, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda2;

    invoke-direct {p1, p3}, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/AfcClient$Callback;)V

    invoke-virtual {p2, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_45

    :catchall_26
    move-exception p1

    goto :goto_6e

    :catch_28
    move-exception p1

    goto :goto_4c

    :catch_2a
    move-exception p1

    goto :goto_5b

    :catch_2c
    move-exception p1

    goto :goto_64

    .line 111
    :cond_2e
    invoke-virtual {p1}, Lcom/android/server/wifi/AfcServerResponse;->getAfcChannelAllowance()Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;

    move-result-object v0

    if-nez v0, :cond_3d

    .line 112
    new-instance p4, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda3;

    invoke-direct {p4, p3, p1}, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/AfcClient$Callback;Lcom/android/server/wifi/AfcServerResponse;)V

    invoke-virtual {p2, p4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_45

    .line 120
    :cond_3d
    new-instance v0, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda4;

    invoke-direct {v0, p3, p1, p4}, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/wifi/AfcClient$Callback;Lcom/android/server/wifi/AfcServerResponse;Lcom/android/server/wifi/AfcLocation;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_45
    .catch Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException; {:try_start_0 .. :try_end_45} :catch_2c
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_45} :catch_2a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_45} :catch_28
    .catchall {:try_start_0 .. :try_end_45} :catchall_26

    .line 136
    :goto_45
    iget p1, p0, Lcom/android/server/wifi/AfcClient;->mRequestId:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/server/wifi/AfcClient;->mRequestId:I

    return-void

    .line 131
    :goto_4c
    :try_start_4c
    new-instance p4, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda7;

    invoke-direct {p4, p3, p1}, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/wifi/AfcClient$Callback;Ljava/lang/Exception;)V

    invoke-virtual {p2, p4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_54
    .catchall {:try_start_4c .. :try_end_54} :catchall_26

    .line 136
    :goto_54
    iget p1, p0, Lcom/android/server/wifi/AfcClient;->mRequestId:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/server/wifi/AfcClient;->mRequestId:I

    goto :goto_6d

    .line 127
    :goto_5b
    :try_start_5b
    new-instance p4, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda6;

    invoke-direct {p4, p3, p1}, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/wifi/AfcClient$Callback;Lorg/json/JSONException;)V

    invoke-virtual {p2, p4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_54

    .line 123
    :goto_64
    new-instance p4, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda5;

    invoke-direct {p4, p3, p1}, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/wifi/AfcClient$Callback;Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;)V

    invoke-virtual {p2, p4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_6c
    .catchall {:try_start_5b .. :try_end_6c} :catchall_26

    goto :goto_54

    :goto_6d
    return-void

    .line 136
    :goto_6e
    iget p2, p0, Lcom/android/server/wifi/AfcClient;->mRequestId:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p0, Lcom/android/server/wifi/AfcClient;->mRequestId:I

    .line 137
    throw p1
.end method


# virtual methods
.method public getAfcHttpRequestObject(Lcom/android/server/wifi/AfcLocation;)Lcom/android/server/wifi/entitlement/http/HttpRequest;
    .registers 6

    .line 146
    invoke-static {}, Lcom/android/server/wifi/entitlement/http/HttpRequest;->builder()Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;

    move-result-object v0

    sget-object v1, Lcom/android/server/wifi/AfcClient;->sServerUrl:Ljava/lang/String;

    .line 147
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;->setUrl(Ljava/lang/String;)Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;

    move-result-object v0

    const-string v1, "POST"

    .line 148
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;->setRequestMethod(Ljava/lang/String;)Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;

    move-result-object v0

    const/16 v1, 0x1e

    .line 149
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;->setTimeoutInSec(I)Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;

    move-result-object v0

    .line 150
    sget-object v1, Lcom/android/server/wifi/AfcClient;->sRequestProperties:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_20
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 151
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 152
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 151
    invoke-virtual {v0, v3, v2}, Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;

    goto :goto_20

    .line 154
    :cond_3c
    invoke-direct {p0, p1}, Lcom/android/server/wifi/AfcClient;->getAfcRequestJSONObject(Lcom/android/server/wifi/AfcLocation;)Lorg/json/JSONObject;

    move-result-object p0

    .line 155
    invoke-virtual {v0, p0}, Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;->setPostData(Lorg/json/JSONObject;)Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;

    .line 156
    invoke-virtual {v0}, Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;->build()Lcom/android/server/wifi/entitlement/http/HttpRequest;

    move-result-object p0

    return-object p0
.end method

.method public queryAfcServer(Lcom/android/server/wifi/AfcLocation;Landroid/os/Handler;Lcom/android/server/wifi/AfcClient$Callback;)V
    .registers 11

    .line 88
    sget-object v0, Lcom/android/server/wifi/AfcClient;->sServerUrl:Ljava/lang/String;

    if-nez v0, :cond_d

    .line 89
    new-instance p0, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda0;

    invoke-direct {p0, p3}, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/AfcClient$Callback;)V

    invoke-virtual {p2, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 96
    :cond_d
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/AfcClient;->getAfcHttpRequestObject(Lcom/android/server/wifi/AfcLocation;)Lcom/android/server/wifi/entitlement/http/HttpRequest;

    move-result-object v2

    .line 97
    iget-object v6, p0, Lcom/android/server/wifi/AfcClient;->mBackgroundHandler:Landroid/os/Handler;

    new-instance v0, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda1;

    move-object v1, p0

    move-object v5, p1

    move-object v3, p2

    move-object v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/AfcClient$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/AfcClient;Lcom/android/server/wifi/entitlement/http/HttpRequest;Landroid/os/Handler;Lcom/android/server/wifi/AfcClient$Callback;Lcom/android/server/wifi/AfcLocation;)V

    invoke-virtual {v6, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setRequestPropertyPairs(Ljava/util/Map;)V
    .registers 2

    .line 259
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    sput-object p0, Lcom/android/server/wifi/AfcClient;->sRequestProperties:Ljava/util/HashMap;

    .line 260
    invoke-virtual {p0, p1}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    return-void
.end method

.method public setServerURL(Ljava/lang/String;)V
    .registers 2

    .line 249
    sput-object p1, Lcom/android/server/wifi/AfcClient;->sServerUrl:Ljava/lang/String;

    return-void
.end method
