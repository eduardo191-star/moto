.class public abstract Lcom/android/server/wifi/entitlement/http/HttpResponse;
.super Ljava/lang/Object;
.source "HttpResponse.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static builder()Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;
    .registers 3

    .line 107
    new-instance v0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse$Builder;

    invoke-direct {v0}, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse$Builder;-><init>()V

    const/4 v1, -0x1

    .line 108
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse$Builder;->setContentType(I)Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;

    move-result-object v0

    .line 109
    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;->setBody(Ljava/lang/String;)Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;

    move-result-object v0

    const/4 v2, 0x0

    .line 110
    invoke-virtual {v0, v2}, Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;->setResponseCode(I)Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;

    move-result-object v0

    .line 111
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;->setResponseMessage(Ljava/lang/String;)Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;

    move-result-object v0

    .line 112
    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;->setCookies(Ljava/util/List;)Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public abstract body()Ljava/lang/String;
.end method

.method public abstract contentType()I
.end method

.method public abstract cookies()Ljava/util/List;
.end method

.method public abstract responseCode()I
.end method

.method public abstract responseMessage()Ljava/lang/String;
.end method
