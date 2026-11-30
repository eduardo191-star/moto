.class final Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse;
.super Lcom/android/server/wifi/entitlement/http/HttpResponse;
.source "AutoValue_HttpResponse.java"


# instance fields
.field private final body:Ljava/lang/String;

.field private final contentType:I

.field private final cookies:Ljava/util/List;

.field private final responseCode:I

.field private final responseMessage:Ljava/lang/String;


# direct methods
.method private constructor <init>(ILjava/lang/String;ILjava/lang/String;Ljava/util/List;)V
    .registers 6

    .line 24
    invoke-direct {p0}, Lcom/android/server/wifi/entitlement/http/HttpResponse;-><init>()V

    .line 25
    iput p1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse;->contentType:I

    .line 26
    iput-object p2, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse;->body:Ljava/lang/String;

    .line 27
    iput p3, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse;->responseCode:I

    .line 28
    iput-object p4, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse;->responseMessage:Ljava/lang/String;

    .line 29
    iput-object p5, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse;->cookies:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(ILjava/lang/String;ILjava/lang/String;Ljava/util/List;Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse-IA;)V
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse;-><init>(ILjava/lang/String;ILjava/lang/String;Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public body()Ljava/lang/String;
    .registers 1

    .line 39
    iget-object p0, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse;->body:Ljava/lang/String;

    return-object p0
.end method

.method public contentType()I
    .registers 1

    .line 34
    iget p0, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse;->contentType:I

    return p0
.end method

.method public cookies()Ljava/util/List;
    .registers 1

    .line 55
    iget-object p0, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse;->cookies:Ljava/util/List;

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 74
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/entitlement/http/HttpResponse;

    const/4 v2, 0x0

    if-eqz v1, :cond_40

    .line 75
    check-cast p1, Lcom/android/server/wifi/entitlement/http/HttpResponse;

    .line 76
    iget v1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse;->contentType:I

    invoke-virtual {p1}, Lcom/android/server/wifi/entitlement/http/HttpResponse;->contentType()I

    move-result v3

    if-ne v1, v3, :cond_40

    iget-object v1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse;->body:Ljava/lang/String;

    .line 77
    invoke-virtual {p1}, Lcom/android/server/wifi/entitlement/http/HttpResponse;->body()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_40

    iget v1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse;->responseCode:I

    .line 78
    invoke-virtual {p1}, Lcom/android/server/wifi/entitlement/http/HttpResponse;->responseCode()I

    move-result v3

    if-ne v1, v3, :cond_40

    iget-object v1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse;->responseMessage:Ljava/lang/String;

    .line 79
    invoke-virtual {p1}, Lcom/android/server/wifi/entitlement/http/HttpResponse;->responseMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_40

    iget-object p0, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse;->cookies:Ljava/util/List;

    .line 80
    invoke-virtual {p1}, Lcom/android/server/wifi/entitlement/http/HttpResponse;->cookies()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_40

    return v0

    :cond_40
    return v2
.end method

.method public hashCode()I
    .registers 4

    .line 89
    iget v0, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse;->contentType:I

    const v1, 0xf4243

    xor-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 91
    iget-object v2, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse;->body:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 93
    iget v2, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse;->responseCode:I

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 95
    iget-object v2, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse;->responseMessage:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 97
    iget-object p0, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse;->cookies:Ljava/util/List;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    xor-int/2addr p0, v0

    return p0
.end method

.method public responseCode()I
    .registers 1

    .line 44
    iget p0, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse;->responseCode:I

    return p0
.end method

.method public responseMessage()Ljava/lang/String;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse;->responseMessage:Ljava/lang/String;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 60
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "HttpResponse{contentType="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse;->contentType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", body="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse;->body:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", responseCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse;->responseCode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", responseMessage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse;->responseMessage:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", cookies="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/entitlement/http/AutoValue_HttpResponse;->cookies:Ljava/util/List;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
