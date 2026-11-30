.class public Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;
.super Ljava/lang/Object;
.source "UwbRangeDataNtfConfig.java"


# instance fields
.field private final mNtfProximityFar:I

.field private final mNtfProximityNear:I

.field private final mRangeDataNtfConfigType:I


# direct methods
.method private constructor <init>(III)V
    .registers 6

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    sget-object v0, Lcom/android/ranging/uwb/backend/internal/Utils;->SUPPORTED_NTF_CONFIG:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableList;->contains(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "Invalid/Unsupported Range Data Ntf config"

    invoke-static {v0, v1}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    if-gt p2, p3, :cond_16

    const/4 v0, 0x1

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    .line 42
    :goto_17
    const-string v1, "Ntf proximity near cannot be greater than Ntf proximity far"

    invoke-static {v0, v1}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 44
    iput p1, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;->mRangeDataNtfConfigType:I

    .line 45
    iput p2, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;->mNtfProximityNear:I

    .line 46
    iput p3, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;->mNtfProximityFar:I

    return-void
.end method

.method synthetic constructor <init>(IIILcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig-IA;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;-><init>(III)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 100
    :cond_4
    instance-of v1, p1, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 101
    :cond_a
    check-cast p1, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;

    .line 102
    iget v1, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;->mRangeDataNtfConfigType:I

    iget v3, p1, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;->mRangeDataNtfConfigType:I

    if-ne v1, v3, :cond_1f

    iget v1, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;->mNtfProximityNear:I

    iget v3, p1, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;->mNtfProximityNear:I

    if-ne v1, v3, :cond_1f

    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;->mNtfProximityFar:I

    iget p1, p1, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;->mNtfProximityFar:I

    if-ne p0, p1, :cond_1f

    return v0

    :cond_1f
    return v2
.end method

.method public getNtfProximityFar()I
    .registers 1

    .line 58
    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;->mNtfProximityFar:I

    return p0
.end method

.method public getNtfProximityNear()I
    .registers 1

    .line 54
    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;->mNtfProximityNear:I

    return p0
.end method

.method public getRangeDataNtfConfigType()I
    .registers 1

    .line 50
    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;->mRangeDataNtfConfigType:I

    return p0
.end method

.method public hashCode()I
    .registers 3

    .line 109
    iget v0, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;->mRangeDataNtfConfigType:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;->mNtfProximityNear:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;->mNtfProximityFar:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 90
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UwbRangeDataNtfConfig{mRangeDataNtfConfigType="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;->mRangeDataNtfConfigType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mNtfProximityNear="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;->mNtfProximityNear:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mNtfProximityFar="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;->mNtfProximityFar:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
