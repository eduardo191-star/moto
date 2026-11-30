.class public final Lcom/android/server/healthconnect/phr/ReadMedicalResourcesInternalResponse;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mMedicalResources:Ljava/util/List;

.field public mPageToken:Ljava/lang/String;

.field public mRemainingCount:I


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    .line 1
    const/4 v0, 0x1

    .line 2
    if-ne p0, p1, :cond_4

    .line 3
    .line 4
    return v0

    .line 5
    :cond_4
    instance-of v1, p1, Lcom/android/server/healthconnect/phr/ReadMedicalResourcesInternalResponse;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    if-eqz v1, :cond_26

    .line 9
    .line 10
    check-cast p1, Lcom/android/server/healthconnect/phr/ReadMedicalResourcesInternalResponse;

    .line 11
    .line 12
    iget-object v1, p0, Lcom/android/server/healthconnect/phr/ReadMedicalResourcesInternalResponse;->mPageToken:Ljava/lang/String;

    .line 13
    .line 14
    iget-object v3, p1, Lcom/android/server/healthconnect/phr/ReadMedicalResourcesInternalResponse;->mPageToken:Ljava/lang/String;

    .line 15
    .line 16
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 17
    .line 18
    .line 19
    move-result v1

    .line 20
    if-eqz v1, :cond_26

    .line 21
    .line 22
    iget-object v1, p0, Lcom/android/server/healthconnect/phr/ReadMedicalResourcesInternalResponse;->mMedicalResources:Ljava/util/List;

    .line 23
    .line 24
    iget-object v3, p1, Lcom/android/server/healthconnect/phr/ReadMedicalResourcesInternalResponse;->mMedicalResources:Ljava/util/List;

    .line 25
    .line 26
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    move-result v1

    .line 30
    if-eqz v1, :cond_26

    .line 31
    .line 32
    iget p0, p0, Lcom/android/server/healthconnect/phr/ReadMedicalResourcesInternalResponse;->mRemainingCount:I

    .line 33
    .line 34
    iget p1, p1, Lcom/android/server/healthconnect/phr/ReadMedicalResourcesInternalResponse;->mRemainingCount:I

    .line 35
    .line 36
    if-ne p0, p1, :cond_26

    .line 37
    .line 38
    return v0

    .line 39
    :cond_26
    return v2
.end method

.method public final hashCode()I
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/phr/ReadMedicalResourcesInternalResponse;->mPageToken:Ljava/lang/String;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/phr/ReadMedicalResourcesInternalResponse;->mMedicalResources:Ljava/util/List;

    .line 4
    .line 5
    iget p0, p0, Lcom/android/server/healthconnect/phr/ReadMedicalResourcesInternalResponse;->mRemainingCount:I

    .line 6
    .line 7
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    return p0
.end method
