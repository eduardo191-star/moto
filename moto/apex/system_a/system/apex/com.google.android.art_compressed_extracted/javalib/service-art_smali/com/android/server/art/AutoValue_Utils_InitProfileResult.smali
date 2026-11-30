.class final Lcom/android/server/art/AutoValue_Utils_InitProfileResult;
.super Lcom/android/server/art/Utils$InitProfileResult;
.source "AutoValue_Utils_InitProfileResult.java"


# instance fields
.field private final externalProfileErrors:Ljava/util/List;

.field private final isOtherReadable:Z

.field private final profile:Lcom/android/server/art/ProfilePath;


# direct methods
.method constructor <init>(Lcom/android/server/art/ProfilePath;ZLjava/util/List;)V
    .registers 4

    .line 21
    invoke-direct {p0}, Lcom/android/server/art/Utils$InitProfileResult;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/android/server/art/AutoValue_Utils_InitProfileResult;->profile:Lcom/android/server/art/ProfilePath;

    .line 23
    iput-boolean p2, p0, Lcom/android/server/art/AutoValue_Utils_InitProfileResult;->isOtherReadable:Z

    if-eqz p3, :cond_c

    .line 27
    iput-object p3, p0, Lcom/android/server/art/AutoValue_Utils_InitProfileResult;->externalProfileErrors:Ljava/util/List;

    return-void

    .line 25
    :cond_c
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null externalProfileErrors"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 61
    :cond_4
    instance-of v1, p1, Lcom/android/server/art/Utils$InitProfileResult;

    const/4 v2, 0x0

    if-eqz v1, :cond_35

    .line 62
    check-cast p1, Lcom/android/server/art/Utils$InitProfileResult;

    .line 63
    iget-object v1, p0, Lcom/android/server/art/AutoValue_Utils_InitProfileResult;->profile:Lcom/android/server/art/ProfilePath;

    if-nez v1, :cond_16

    invoke-virtual {p1}, Lcom/android/server/art/Utils$InitProfileResult;->profile()Lcom/android/server/art/ProfilePath;

    move-result-object v1

    if-nez v1, :cond_35

    goto :goto_20

    :cond_16
    invoke-virtual {p1}, Lcom/android/server/art/Utils$InitProfileResult;->profile()Lcom/android/server/art/ProfilePath;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35

    :goto_20
    iget-boolean v1, p0, Lcom/android/server/art/AutoValue_Utils_InitProfileResult;->isOtherReadable:Z

    .line 64
    invoke-virtual {p1}, Lcom/android/server/art/Utils$InitProfileResult;->isOtherReadable()Z

    move-result v3

    if-ne v1, v3, :cond_35

    iget-object p0, p0, Lcom/android/server/art/AutoValue_Utils_InitProfileResult;->externalProfileErrors:Ljava/util/List;

    .line 65
    invoke-virtual {p1}, Lcom/android/server/art/Utils$InitProfileResult;->externalProfileErrors()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_35

    return v0

    :cond_35
    return v2
.end method

.method externalProfileErrors()Ljava/util/List;
    .registers 1

    .line 44
    iget-object p0, p0, Lcom/android/server/art/AutoValue_Utils_InitProfileResult;->externalProfileErrors:Ljava/util/List;

    return-object p0
.end method

.method public hashCode()I
    .registers 4

    .line 74
    iget-object v0, p0, Lcom/android/server/art/AutoValue_Utils_InitProfileResult;->profile:Lcom/android/server/art/ProfilePath;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_a
    const v1, 0xf4243

    xor-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 76
    iget-boolean v2, p0, Lcom/android/server/art/AutoValue_Utils_InitProfileResult;->isOtherReadable:Z

    if-eqz v2, :cond_16

    const/16 v2, 0x4cf

    goto :goto_18

    :cond_16
    const/16 v2, 0x4d5

    :goto_18
    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 78
    iget-object p0, p0, Lcom/android/server/art/AutoValue_Utils_InitProfileResult;->externalProfileErrors:Ljava/util/List;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    xor-int/2addr p0, v0

    return p0
.end method

.method isOtherReadable()Z
    .registers 1

    .line 38
    iget-boolean p0, p0, Lcom/android/server/art/AutoValue_Utils_InitProfileResult;->isOtherReadable:Z

    return p0
.end method

.method profile()Lcom/android/server/art/ProfilePath;
    .registers 1

    .line 33
    iget-object p0, p0, Lcom/android/server/art/AutoValue_Utils_InitProfileResult;->profile:Lcom/android/server/art/ProfilePath;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 49
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "InitProfileResult{profile="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/art/AutoValue_Utils_InitProfileResult;->profile:Lcom/android/server/art/ProfilePath;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", isOtherReadable="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/art/AutoValue_Utils_InitProfileResult;->isOtherReadable:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", externalProfileErrors="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/art/AutoValue_Utils_InitProfileResult;->externalProfileErrors:Ljava/util/List;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
