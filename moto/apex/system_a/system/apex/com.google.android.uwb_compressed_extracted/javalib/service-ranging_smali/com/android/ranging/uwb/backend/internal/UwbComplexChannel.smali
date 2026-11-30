.class public Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;
.super Ljava/lang/Object;
.source "UwbComplexChannel.java"


# instance fields
.field private final mChannel:I

.field private final mPreambleIndex:I


# direct methods
.method public constructor <init>(II)V
    .registers 5

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    sget-object v0, Lcom/android/ranging/uwb/backend/internal/Utils;->SUPPORTED_CHANNELS:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableList;->contains(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "Invalid channel number."

    invoke-static {v0, v1}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 41
    sget-object v0, Lcom/android/ranging/uwb/backend/internal/Utils;->SUPPORTED_BPRF_PREAMBLE_INDEX:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    .line 42
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2d

    sget-object v0, Lcom/android/ranging/uwb/backend/internal/Utils;->SUPPORTED_HPRF_PREAMBLE_INDEX:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    .line 43
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2b

    goto :goto_2d

    :cond_2b
    const/4 v0, 0x0

    goto :goto_2e

    :cond_2d
    :goto_2d
    const/4 v0, 0x1

    :goto_2e
    const-string v1, "Invalid preamble index."

    .line 41
    invoke-static {v0, v1}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 45
    iput p1, p0, Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;->mChannel:I

    .line 46
    iput p2, p0, Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;->mPreambleIndex:I

    return-void
.end method


# virtual methods
.method public encode()I
    .registers 5

    .line 68
    iget v0, p0, Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;->mPreambleIndex:I

    const/16 v1, 0xc

    const/4 v2, 0x1

    if-gt v0, v1, :cond_15

    .line 70
    sget-object v0, Lcom/android/ranging/uwb/backend/internal/Utils;->SUPPORTED_BPRF_PREAMBLE_INDEX:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    .line 71
    invoke-static {v0}, Lcom/android/x/ranging/com/google/common/primitives/Ints;->toArray(Ljava/util/Collection;)[I

    move-result-object v0

    iget v1, p0, Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;->mPreambleIndex:I

    invoke-static {v0, v1}, Ljava/util/Arrays;->binarySearch([II)I

    move-result v0

    const/4 v1, 0x0

    goto :goto_22

    .line 74
    :cond_15
    sget-object v0, Lcom/android/ranging/uwb/backend/internal/Utils;->SUPPORTED_HPRF_PREAMBLE_INDEX:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    .line 75
    invoke-static {v0}, Lcom/android/x/ranging/com/google/common/primitives/Ints;->toArray(Ljava/util/Collection;)[I

    move-result-object v0

    iget v1, p0, Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;->mPreambleIndex:I

    invoke-static {v0, v1}, Ljava/util/Arrays;->binarySearch([II)I

    move-result v0

    move v1, v2

    .line 79
    :goto_22
    sget-object v3, Lcom/android/ranging/uwb/backend/internal/Utils;->SUPPORTED_CHANNELS:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    invoke-static {v3}, Lcom/android/x/ranging/com/google/common/primitives/Ints;->toArray(Ljava/util/Collection;)[I

    move-result-object v3

    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;->mChannel:I

    shl-int/lit8 p0, p0, 0x4

    invoke-static {v3, p0}, Ljava/util/Arrays;->binarySearch([II)I

    move-result p0

    shl-int/2addr v0, v2

    or-int/2addr p0, v0

    or-int/2addr p0, v1

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 97
    :cond_4
    instance-of v1, p1, Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 98
    :cond_a
    check-cast p1, Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;

    .line 99
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;->getChannel()I

    move-result v1

    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;->getChannel()I

    move-result v3

    if-ne v1, v3, :cond_21

    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;->getPreambleIndex()I

    move-result p0

    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;->getPreambleIndex()I

    move-result p1

    if-ne p0, p1, :cond_21

    return v0

    :cond_21
    return v2
.end method

.method public getChannel()I
    .registers 1

    .line 51
    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;->mChannel:I

    return p0
.end method

.method public getPreambleIndex()I
    .registers 1

    .line 56
    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;->mPreambleIndex:I

    return p0
.end method

.method public hashCode()I
    .registers 2

    .line 104
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;->getChannel()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;->getPreambleIndex()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UwbComplexChannel{mChannel="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;->mChannel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mPreambleIndex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;->mPreambleIndex:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
