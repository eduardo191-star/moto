.class public abstract Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;
.super Ljava/lang/Object;
.source "HttpResponse.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method abstract autoBuild()Lcom/android/server/wifi/entitlement/http/HttpResponse;
.end method

.method public build()Lcom/android/server/wifi/entitlement/http/HttpResponse;
    .registers 3

    .line 70
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p0}, Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;->cookies()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;->setCookies(Ljava/util/List;)Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;

    .line 71
    invoke-virtual {p0}, Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;->autoBuild()Lcom/android/server/wifi/entitlement/http/HttpResponse;

    move-result-object p0

    return-object p0
.end method

.method abstract cookies()Ljava/util/List;
.end method

.method public abstract setBody(Ljava/lang/String;)Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;
.end method

.method public abstract setContentType(I)Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;
.end method

.method public abstract setCookies(Ljava/util/List;)Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;
.end method

.method public abstract setResponseCode(I)Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;
.end method

.method public abstract setResponseMessage(Ljava/lang/String;)Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;
.end method
