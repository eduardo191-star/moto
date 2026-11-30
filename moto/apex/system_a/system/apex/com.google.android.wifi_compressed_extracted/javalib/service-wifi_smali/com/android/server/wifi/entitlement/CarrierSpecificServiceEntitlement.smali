.class public Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;
.super Ljava/lang/Object;
.source "CarrierSpecificServiceEntitlement.java"


# static fields
.field public static final FAILURE_REASON_NAME:[Ljava/lang/String;


# instance fields
.field private mAkaTokenCache:Ljava/lang/String;

.field private final mBackgroundHandler:Landroid/os/Handler;

.field private final mEapAkaHelper:Lcom/android/wifi/x/com/android/libraries/entitlement/EapAkaHelper;

.field private final mHttpRequestBuilder:Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;

.field private final mImsi:Ljava/lang/String;

.field private final mRequestFactory:Lcom/android/server/wifi/entitlement/RequestFactory;


# direct methods
.method public static synthetic $r8$lambda$-i60amk4Ary1hsAfbbQSk24lJYU(Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$Callback;ILjava/util/Optional;)V
    .registers 3

    .line 129
    invoke-virtual {p2}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/server/wifi/entitlement/PseudonymInfo;

    .line 128
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$Callback;->onSuccess(ILcom/android/server/wifi/entitlement/PseudonymInfo;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ALDL35WHvjYHBuGyvXB74AKrRyM(Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;Landroid/os/Handler;Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$Callback;I)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;->lambda$getImsiPseudonym$5(Landroid/os/Handler;Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$Callback;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$Bv9adFCCDvFkVxehvyvk9MerhI0(Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$Callback;ILcom/android/server/wifi/entitlement/TransientException;)V
    .registers 4

    const/4 v0, 0x1

    .line 139
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    .line 138
    invoke-interface {p0, p1, v0, p2}, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$Callback;->onFailure(IILjava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$GTVtSBrYWZHGBOEgSAnW4rjFgs4(Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$Callback;I)V
    .registers 4

    const/4 v0, 0x2

    .line 131
    const-string v1, "No valid pseudonym is received"

    invoke-interface {p0, p1, v0, v1}, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$Callback;->onFailure(IILjava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$OnmfxwCfMUdXtRtz_k9-zCSewnw(Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$Callback;ILcom/android/server/wifi/entitlement/NonTransientException;)V
    .registers 4

    const/4 v0, 0x2

    .line 142
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    .line 141
    invoke-interface {p0, p1, v0, p2}, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$Callback;->onFailure(IILjava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$mp7cmYB6bATjXz1AtityrXAj724(Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$Callback;ILcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;)V
    .registers 4

    const/4 v0, 0x0

    .line 136
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    .line 135
    invoke-interface {p0, p1, v0, p2}, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$Callback;->onFailure(IILjava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 54
    const-string v0, "Transient failure"

    const-string v1, "Non-transient failure"

    const-string v2, "HTTP connection failure"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;->FAILURE_REASON_NAME:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ILjava/lang/String;)V
    .registers 5

    .line 81
    const-class v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {v0, p2}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v0

    .line 82
    invoke-static {p1, p2}, Lcom/android/wifi/x/com/android/libraries/entitlement/EapAkaHelper;->getInstance(Landroid/content/Context;I)Lcom/android/wifi/x/com/android/libraries/entitlement/EapAkaHelper;

    move-result-object p1

    .line 81
    invoke-direct {p0, v0, p1, p3}, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;-><init>(Landroid/telephony/TelephonyManager;Lcom/android/wifi/x/com/android/libraries/entitlement/EapAkaHelper;Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>(Landroid/telephony/TelephonyManager;Lcom/android/wifi/x/com/android/libraries/entitlement/EapAkaHelper;Ljava/lang/String;)V
    .registers 10

    .line 88
    invoke-virtual {p1}, Landroid/telephony/TelephonyManager;->getSubscriberId()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/android/server/wifi/entitlement/RequestFactory;

    invoke-direct {v2, p1}, Lcom/android/server/wifi/entitlement/RequestFactory;-><init>(Landroid/telephony/TelephonyManager;)V

    .line 89
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/BackgroundThread;->getHandler()Landroid/os/Handler;

    move-result-object v5

    move-object v0, p0

    move-object v3, p2

    move-object v4, p3

    .line 88
    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;-><init>(Ljava/lang/String;Lcom/android/server/wifi/entitlement/RequestFactory;Lcom/android/wifi/x/com/android/libraries/entitlement/EapAkaHelper;Ljava/lang/String;Landroid/os/Handler;)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Lcom/android/server/wifi/entitlement/RequestFactory;Lcom/android/wifi/x/com/android/libraries/entitlement/EapAkaHelper;Ljava/lang/String;Landroid/os/Handler;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/MalformedURLException;
        }
    .end annotation

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 98
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 99
    invoke-virtual {v0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v0

    const-string v1, "https"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_49

    .line 102
    iput-object p1, p0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;->mImsi:Ljava/lang/String;

    .line 103
    iput-object p2, p0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;->mRequestFactory:Lcom/android/server/wifi/entitlement/RequestFactory;

    .line 104
    invoke-static {}, Lcom/android/server/wifi/entitlement/http/HttpRequest;->builder()Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;

    move-result-object p1

    .line 105
    invoke-virtual {p1, p4}, Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;->setUrl(Ljava/lang/String;)Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;

    move-result-object p1

    const-string p2, "POST"

    .line 106
    invoke-virtual {p1, p2}, Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;->setRequestMethod(Ljava/lang/String;)Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;

    move-result-object p1

    const-string p2, "Content-Type"

    .line 107
    const-string p4, "application/json"

    invoke-virtual {p1, p2, p4}, Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;

    move-result-object p1

    const-string p2, "Content-Encoding"

    const-string v0, "gzip"

    .line 108
    invoke-virtual {p1, p2, v0}, Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;

    move-result-object p1

    const-string p2, "Accept"

    .line 109
    invoke-virtual {p1, p2, p4}, Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;

    move-result-object p1

    const/16 p2, 0x1e

    .line 110
    invoke-virtual {p1, p2}, Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;->setTimeoutInSec(I)Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;->mHttpRequestBuilder:Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;

    .line 111
    iput-object p3, p0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;->mEapAkaHelper:Lcom/android/wifi/x/com/android/libraries/entitlement/EapAkaHelper;

    .line 112
    iput-object p5, p0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;->mBackgroundHandler:Landroid/os/Handler;

    return-void

    .line 100
    :cond_49
    new-instance p0, Ljava/net/MalformedURLException;

    const-string p1, "The server URL must use HTTPS protocol"

    invoke-direct {p0, p1}, Ljava/net/MalformedURLException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private getAuthenticationChallenge()Ljava/lang/String;
    .registers 4

    .line 234
    iget-object v0, p0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;->mHttpRequestBuilder:Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;

    iget-object p0, p0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;->mRequestFactory:Lcom/android/server/wifi/entitlement/RequestFactory;

    .line 237
    invoke-virtual {p0}, Lcom/android/server/wifi/entitlement/RequestFactory;->createAuthRequest()Lorg/json/JSONArray;

    move-result-object p0

    .line 236
    invoke-virtual {v0, p0}, Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;->setPostDataJsonArray(Lorg/json/JSONArray;)Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;

    move-result-object p0

    .line 237
    invoke-virtual {p0}, Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;->build()Lcom/android/server/wifi/entitlement/http/HttpRequest;

    move-result-object p0

    .line 235
    invoke-static {p0}, Lcom/android/server/wifi/entitlement/http/HttpClient;->request(Lcom/android/server/wifi/entitlement/http/HttpRequest;)Lcom/android/server/wifi/entitlement/http/HttpResponse;

    move-result-object p0

    .line 238
    new-instance v0, Lcom/android/server/wifi/entitlement/response/ChallengeResponse;

    invoke-virtual {p0}, Lcom/android/server/wifi/entitlement/http/HttpResponse;->body()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/server/wifi/entitlement/response/ChallengeResponse;-><init>(Ljava/lang/String;)V

    .line 239
    invoke-virtual {v0}, Lcom/android/server/wifi/entitlement/response/Response;->getAuthResponseCode()I

    move-result p0

    const/16 v1, 0x3eb

    if-eq p0, v1, :cond_55

    const/16 v0, 0x3ec

    if-eq p0, v0, :cond_41

    const/16 v0, 0x457

    if-eq p0, v0, :cond_41

    .line 257
    new-instance v0, Lcom/android/server/wifi/entitlement/NonTransientException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Something wrong when getting authentication challenge! authResponseCode="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/server/wifi/entitlement/NonTransientException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 251
    :cond_41
    new-instance v0, Lcom/android/server/wifi/entitlement/TransientException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Server transient problem! Response code is "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/server/wifi/entitlement/TransientException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 261
    :cond_55
    invoke-virtual {v0}, Lcom/android/server/wifi/entitlement/response/ChallengeResponse;->getEapAkaChallenge()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getImsiPseudonym()Ljava/util/Optional;
    .registers 8

    .line 158
    iget-object v0, p0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;->mAkaTokenCache:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_e

    .line 159
    invoke-direct {p0}, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;->getAuthenticationChallenge()Ljava/lang/String;

    move-result-object v0

    goto :goto_f

    :cond_e
    move-object v0, v1

    .line 162
    :goto_f
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_34

    .line 163
    iget-object v2, p0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;->mEapAkaHelper:Lcom/android/wifi/x/com/android/libraries/entitlement/EapAkaHelper;

    invoke-virtual {v2, v0}, Lcom/android/wifi/x/com/android/libraries/entitlement/EapAkaHelper;->getEapAkaResponse(Ljava/lang/String;)Lcom/android/wifi/x/com/android/libraries/entitlement/EapAkaHelper$EapAkaResponse;

    move-result-object v0

    if-eqz v0, :cond_2c

    .line 167
    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/libraries/entitlement/EapAkaHelper$EapAkaResponse;->response()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_24

    goto :goto_35

    .line 169
    :cond_24
    new-instance p0, Lcom/android/server/wifi/entitlement/TransientException;

    const-string v0, "EAP-AKA Challenge message not valid!"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/entitlement/TransientException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 165
    :cond_2c
    new-instance p0, Lcom/android/server/wifi/entitlement/NonTransientException;

    const-string v0, "Can\'t get the AKA challenge response."

    invoke-direct {p0, v0}, Lcom/android/server/wifi/entitlement/NonTransientException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_34
    move-object v0, v1

    .line 173
    :goto_35
    iget-object v2, p0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;->mHttpRequestBuilder:Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;

    iget-object v3, p0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;->mRequestFactory:Lcom/android/server/wifi/entitlement/RequestFactory;

    iget-object v4, p0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;->mAkaTokenCache:Ljava/lang/String;

    .line 175
    invoke-virtual {v3, v4, v0}, Lcom/android/server/wifi/entitlement/RequestFactory;->createGetImsiPseudonymRequest(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 174
    invoke-virtual {v2, v3}, Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;->setPostDataJsonArray(Lorg/json/JSONArray;)Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;

    move-result-object v2

    .line 176
    invoke-virtual {v2}, Lcom/android/server/wifi/entitlement/http/HttpRequest$Builder;->build()Lcom/android/server/wifi/entitlement/http/HttpRequest;

    move-result-object v2

    .line 173
    invoke-static {v2}, Lcom/android/server/wifi/entitlement/http/HttpClient;->request(Lcom/android/server/wifi/entitlement/http/HttpRequest;)Lcom/android/server/wifi/entitlement/http/HttpResponse;

    move-result-object v2

    .line 178
    new-instance v3, Lcom/android/server/wifi/entitlement/response/GetImsiPseudonymResponse;

    .line 179
    invoke-virtual {v2}, Lcom/android/server/wifi/entitlement/http/HttpResponse;->body()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Lcom/android/server/wifi/entitlement/response/GetImsiPseudonymResponse;-><init>(Ljava/lang/String;)V

    .line 180
    invoke-virtual {v3}, Lcom/android/server/wifi/entitlement/response/Response;->getAuthResponseCode()I

    move-result v2

    const/16 v4, 0x3ec

    const/16 v5, 0x457

    const/16 v6, 0x3e8

    if-eq v2, v6, :cond_9f

    const/16 v0, 0x3ee

    if-eq v2, v0, :cond_97

    if-eq v2, v5, :cond_8f

    const/16 v0, 0x3eb

    if-eq v2, v0, :cond_7c

    if-eq v2, v4, :cond_74

    .line 204
    new-instance p0, Lcom/android/server/wifi/entitlement/NonTransientException;

    const-string v0, "Unknown error!"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/entitlement/NonTransientException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 200
    :cond_74
    new-instance p0, Lcom/android/server/wifi/entitlement/NonTransientException;

    const-string v0, "Invalid request!"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/entitlement/NonTransientException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 190
    :cond_7c
    iget-object v0, p0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;->mAkaTokenCache:Ljava/lang/String;

    if-eqz v0, :cond_87

    .line 194
    iput-object v1, p0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;->mAkaTokenCache:Ljava/lang/String;

    .line 196
    invoke-direct {p0}, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;->getImsiPseudonym()Ljava/util/Optional;

    move-result-object p0

    return-object p0

    .line 191
    :cond_87
    new-instance p0, Lcom/android/server/wifi/entitlement/TransientException;

    const-string v0, "Something is wrong in the server side."

    invoke-direct {p0, v0}, Lcom/android/server/wifi/entitlement/TransientException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 202
    :cond_8f
    new-instance p0, Lcom/android/server/wifi/entitlement/TransientException;

    const-string v0, "Server error!"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/entitlement/TransientException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 198
    :cond_97
    new-instance p0, Lcom/android/server/wifi/entitlement/NonTransientException;

    const-string v0, "Authentication failed!"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/entitlement/NonTransientException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 184
    :cond_9f
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b5

    .line 185
    invoke-virtual {v3}, Lcom/android/server/wifi/entitlement/response/GetImsiPseudonymResponse;->getAkaToken()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b5

    .line 186
    invoke-virtual {v3}, Lcom/android/server/wifi/entitlement/response/GetImsiPseudonymResponse;->getAkaToken()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;->mAkaTokenCache:Ljava/lang/String;

    .line 207
    :cond_b5
    invoke-virtual {v3}, Lcom/android/server/wifi/entitlement/response/GetImsiPseudonymResponse;->getGetImsiPseudonymResponseCode()I

    move-result v0

    if-eq v0, v6, :cond_eb

    if-eq v0, v4, :cond_d7

    if-eq v0, v5, :cond_d7

    const/16 p0, 0x458

    if-eq v0, p0, :cond_d7

    .line 226
    new-instance p0, Lcom/android/server/wifi/entitlement/NonTransientException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Something wrong when getting IMSI pseudonym! Response code is "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/entitlement/NonTransientException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 220
    :cond_d7
    new-instance p0, Lcom/android/server/wifi/entitlement/TransientException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Server transient problem! Response code is "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/entitlement/TransientException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 229
    :cond_eb
    iget-object p0, p0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;->mImsi:Ljava/lang/String;

    invoke-virtual {v3, p0}, Lcom/android/server/wifi/entitlement/response/GetImsiPseudonymResponse;->toPseudonymInfo(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getImsiPseudonym$5(Landroid/os/Handler;Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$Callback;I)V
    .registers 5

    .line 126
    :try_start_0
    invoke-direct {p0}, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;->getImsiPseudonym()Ljava/util/Optional;

    move-result-object p0

    .line 127
    invoke-virtual {p0}, Ljava/util/Optional;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_19

    .line 128
    new-instance v0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$$ExternalSyntheticLambda1;

    invoke-direct {v0, p2, p3, p0}, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$Callback;ILjava/util/Optional;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :catch_13
    move-exception p0

    goto :goto_22

    :catch_15
    move-exception p0

    goto :goto_2b

    :catch_17
    move-exception p0

    goto :goto_34

    .line 131
    :cond_19
    new-instance p0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$$ExternalSyntheticLambda2;

    invoke-direct {p0, p2, p3}, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$Callback;I)V

    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_21
    .catch Lcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException; {:try_start_0 .. :try_end_21} :catch_17
    .catch Lcom/android/server/wifi/entitlement/TransientException; {:try_start_0 .. :try_end_21} :catch_15
    .catch Lcom/android/server/wifi/entitlement/NonTransientException; {:try_start_0 .. :try_end_21} :catch_13

    return-void

    .line 141
    :goto_22
    new-instance v0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$$ExternalSyntheticLambda5;

    invoke-direct {v0, p2, p3, p0}, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$Callback;ILcom/android/server/wifi/entitlement/NonTransientException;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_3c

    .line 138
    :goto_2b
    new-instance v0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$$ExternalSyntheticLambda4;

    invoke-direct {v0, p2, p3, p0}, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$Callback;ILcom/android/server/wifi/entitlement/TransientException;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_3c

    .line 135
    :goto_34
    new-instance v0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$$ExternalSyntheticLambda3;

    invoke-direct {v0, p2, p3, p0}, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$Callback;ILcom/android/wifi/x/com/android/libraries/entitlement/ServiceEntitlementException;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_3c
    return-void
.end method


# virtual methods
.method public getImsiPseudonym(ILandroid/os/Handler;Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$Callback;)V
    .registers 6

    .line 124
    iget-object v0, p0, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;->mBackgroundHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p2, p3, p1}, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;Landroid/os/Handler;Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$Callback;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
