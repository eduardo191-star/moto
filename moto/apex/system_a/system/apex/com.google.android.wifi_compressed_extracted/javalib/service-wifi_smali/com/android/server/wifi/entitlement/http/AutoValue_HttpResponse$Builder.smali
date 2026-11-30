.class final Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse$Builder;
.super Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;
.source "AutoValue_HttpResponse.java"


# instance fields
.field private body:Ljava/lang/String;

.field private contentType:I

.field private cookies:Ljava/util/List;

.field private responseCode:I

.field private responseMessage:Ljava/lang/String;

.field private set$0:B


# direct methods
.method constructor <init>()V
    .registers 1

    .line 108
    invoke-direct {p0}, Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method autoBuild()Lcom/android/server/wifi/entitlement/http/HttpResponse;
    .registers 10

    .line 155
    iget-byte v0, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse$Builder;->set$0:B

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1d

    iget-object v4, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse$Builder;->body:Ljava/lang/String;

    if-eqz v4, :cond_1d

    iget-object v6, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse$Builder;->responseMessage:Ljava/lang/String;

    if-eqz v6, :cond_1d

    iget-object v7, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse$Builder;->cookies:Ljava/util/List;

    if-nez v7, :cond_12

    goto :goto_1d

    .line 177
    :cond_12
    new-instance v2, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse;

    iget v3, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse$Builder;->contentType:I

    iget v5, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse$Builder;->responseCode:I

    const/4 v8, 0x0

    invoke-direct/range {v2 .. v8}, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse;-><init>(ILjava/lang/String;ILjava/lang/String;Ljava/util/List;Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse-IA;)V

    return-object v2

    .line 159
    :cond_1d
    :goto_1d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 160
    iget-byte v1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse$Builder;->set$0:B

    and-int/lit8 v1, v1, 0x1

    if-nez v1, :cond_2d

    .line 161
    const-string v1, " contentType"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 163
    :cond_2d
    iget-object v1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse$Builder;->body:Ljava/lang/String;

    if-nez v1, :cond_36

    .line 164
    const-string v1, " body"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 166
    :cond_36
    iget-byte v1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse$Builder;->set$0:B

    and-int/lit8 v1, v1, 0x2

    if-nez v1, :cond_41

    .line 167
    const-string v1, " responseCode"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 169
    :cond_41
    iget-object v1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse$Builder;->responseMessage:Ljava/lang/String;

    if-nez v1, :cond_4a

    .line 170
    const-string v1, " responseMessage"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 172
    :cond_4a
    iget-object p0, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse$Builder;->cookies:Ljava/util/List;

    if-nez p0, :cond_53

    .line 173
    const-string p0, " cookies"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 175
    :cond_53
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

.method cookies()Ljava/util/List;
    .registers 1

    .line 148
    iget-object p0, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse$Builder;->cookies:Ljava/util/List;

    if-eqz p0, :cond_5

    return-object p0

    .line 149
    :cond_5
    const-string p0, "Property \"cookies\" has not been set"

    invoke-static {p0}, Lcom/android/server/wifi/WifiInjector$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setBody(Ljava/lang/String;)Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;
    .registers 2

    if-eqz p1, :cond_5

    .line 121
    iput-object p1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse$Builder;->body:Ljava/lang/String;

    return-object p0

    .line 119
    :cond_5
    const-string p0, "Null body"

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline7;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setContentType(I)Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;
    .registers 2

    .line 112
    iput p1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse$Builder;->contentType:I

    .line 113
    iget-byte p1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse$Builder;->set$0:B

    or-int/lit8 p1, p1, 0x1

    int-to-byte p1, p1

    iput-byte p1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse$Builder;->set$0:B

    return-object p0
.end method

.method public setCookies(Ljava/util/List;)Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;
    .registers 2

    if-eqz p1, :cond_5

    .line 143
    iput-object p1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse$Builder;->cookies:Ljava/util/List;

    return-object p0

    .line 141
    :cond_5
    const-string p0, "Null cookies"

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline7;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setResponseCode(I)Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;
    .registers 2

    .line 126
    iput p1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse$Builder;->responseCode:I

    .line 127
    iget-byte p1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse$Builder;->set$0:B

    or-int/lit8 p1, p1, 0x2

    int-to-byte p1, p1

    iput-byte p1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse$Builder;->set$0:B

    return-object p0
.end method

.method public setResponseMessage(Ljava/lang/String;)Lcom/android/server/wifi/entitlement/http/HttpResponse$Builder;
    .registers 2

    if-eqz p1, :cond_5

    .line 135
    iput-object p1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse$Builder;->responseMessage:Ljava/lang/String;

    return-object p0

    .line 133
    :cond_5
    const-string p0, "Null responseMessage"

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline7;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method
