.class public final Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mData:Ljava/lang/String;

.field public mDataSourceId:Ljava/lang/String;

.field public mFhirResourceId:Ljava/lang/String;

.field public mFhirResourceType:I

.field public mFhirVersion:Ljava/lang/String;

.field public mMedicalResourceType:I


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    .line 1
    if-ne p0, p1, :cond_3

    .line 2
    .line 3
    goto :goto_3d

    .line 4
    :cond_3
    instance-of v0, p1, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;

    .line 5
    .line 6
    if-eqz v0, :cond_3f

    .line 7
    .line 8
    check-cast p1, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;

    .line 9
    .line 10
    iget-object v0, p0, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mDataSourceId:Ljava/lang/String;

    .line 11
    .line 12
    iget-object v1, p1, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mDataSourceId:Ljava/lang/String;

    .line 13
    .line 14
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    if-eqz v0, :cond_3f

    .line 19
    .line 20
    iget v0, p0, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mMedicalResourceType:I

    .line 21
    .line 22
    iget v1, p1, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mMedicalResourceType:I

    .line 23
    .line 24
    if-ne v0, v1, :cond_3f

    .line 25
    .line 26
    iget v0, p0, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mFhirResourceType:I

    .line 27
    .line 28
    iget v1, p1, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mFhirResourceType:I

    .line 29
    .line 30
    if-ne v0, v1, :cond_3f

    .line 31
    .line 32
    iget-object v0, p0, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mFhirResourceId:Ljava/lang/String;

    .line 33
    .line 34
    iget-object v1, p1, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mFhirResourceId:Ljava/lang/String;

    .line 35
    .line 36
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 37
    .line 38
    .line 39
    move-result v0

    .line 40
    if-eqz v0, :cond_3f

    .line 41
    .line 42
    iget-object v0, p0, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mFhirVersion:Ljava/lang/String;

    .line 43
    .line 44
    iget-object v1, p1, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mFhirVersion:Ljava/lang/String;

    .line 45
    .line 46
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 47
    .line 48
    .line 49
    move-result v0

    .line 50
    if-eqz v0, :cond_3f

    .line 51
    .line 52
    iget-object p0, p0, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mData:Ljava/lang/String;

    .line 53
    .line 54
    iget-object p1, p1, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mData:Ljava/lang/String;

    .line 55
    .line 56
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 57
    .line 58
    .line 59
    move-result p0

    .line 60
    if-eqz p0, :cond_3f

    .line 61
    .line 62
    :goto_3d
    const/4 p0, 0x1

    .line 63
    return p0

    .line 64
    :cond_3f
    const/4 p0, 0x0

    .line 65
    return p0
.end method

.method public final hashCode()I
    .registers 7

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mDataSourceId:Ljava/lang/String;

    .line 2
    .line 3
    iget v1, p0, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mMedicalResourceType:I

    .line 4
    .line 5
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    iget v2, p0, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mFhirResourceType:I

    .line 10
    .line 11
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    iget-object v3, p0, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mFhirResourceId:Ljava/lang/String;

    .line 16
    .line 17
    iget-object v4, p0, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mFhirVersion:Ljava/lang/String;

    .line 18
    .line 19
    iget-object v5, p0, Lcom/android/server/healthconnect/phr/UpsertMedicalResourceInternalRequest;->mData:Ljava/lang/String;

    .line 20
    .line 21
    filled-new-array/range {v0 .. v5}, [Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    .line 26
    .line 27
    .line 28
    move-result p0

    .line 29
    return p0
.end method
