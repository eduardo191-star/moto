.class final Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;
.super Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;
.source "AutoValue_DexoptResult_DexContainerFileDexoptResult.java"


# instance fields
.field private final abi:Ljava/lang/String;

.field private final actualCompilerFilter:Ljava/lang/String;

.field private final dex2oatCpuTimeMillis:J

.field private final dex2oatWallTimeMillis:J

.field private final dexContainerFile:Ljava/lang/String;

.field private final extendedStatusFlags:I

.field private final externalProfileErrors:Ljava/util/List;

.field private final primaryAbi:Z

.field private final sizeBeforeBytes:J

.field private final sizeBytes:J

.field private final status:I


# direct methods
.method constructor <init>(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;IJJJJILjava/util/List;)V
    .registers 17

    move-object/from16 v0, p15

    .line 44
    invoke-direct {p0}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;-><init>()V

    if-eqz p1, :cond_3c

    .line 48
    iput-object p1, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->dexContainerFile:Ljava/lang/String;

    .line 49
    iput-boolean p2, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->primaryAbi:Z

    if-eqz p3, :cond_34

    .line 53
    iput-object p3, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->abi:Ljava/lang/String;

    if-eqz p4, :cond_2c

    .line 57
    iput-object p4, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->actualCompilerFilter:Ljava/lang/String;

    .line 58
    iput p5, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->status:I

    .line 59
    iput-wide p6, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->dex2oatWallTimeMillis:J

    .line 60
    iput-wide p8, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->dex2oatCpuTimeMillis:J

    .line 61
    iput-wide p10, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->sizeBytes:J

    .line 62
    iput-wide p12, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->sizeBeforeBytes:J

    .line 63
    iput p14, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->extendedStatusFlags:I

    if-eqz v0, :cond_24

    .line 67
    iput-object v0, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->externalProfileErrors:Ljava/util/List;

    return-void

    .line 65
    :cond_24
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null externalProfileErrors"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 55
    :cond_2c
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null actualCompilerFilter"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 51
    :cond_34
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null abi"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 46
    :cond_3c
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null dexContainerFile"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 138
    :cond_4
    instance-of v1, p1, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;

    const/4 v2, 0x0

    if-eqz v1, :cond_7c

    .line 139
    check-cast p1, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;

    .line 140
    iget-object v1, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->dexContainerFile:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->getDexContainerFile()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7c

    iget-boolean v1, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->primaryAbi:Z

    .line 141
    invoke-virtual {p1}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->isPrimaryAbi()Z

    move-result v3

    if-ne v1, v3, :cond_7c

    iget-object v1, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->abi:Ljava/lang/String;

    .line 142
    invoke-virtual {p1}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->getAbi()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7c

    iget-object v1, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->actualCompilerFilter:Ljava/lang/String;

    .line 143
    invoke-virtual {p1}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->getActualCompilerFilter()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7c

    iget v1, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->status:I

    .line 144
    invoke-virtual {p1}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->getStatus()I

    move-result v3

    if-ne v1, v3, :cond_7c

    iget-wide v3, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->dex2oatWallTimeMillis:J

    .line 145
    invoke-virtual {p1}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->getDex2oatWallTimeMillis()J

    move-result-wide v5

    cmp-long v1, v3, v5

    if-nez v1, :cond_7c

    iget-wide v3, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->dex2oatCpuTimeMillis:J

    .line 146
    invoke-virtual {p1}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->getDex2oatCpuTimeMillis()J

    move-result-wide v5

    cmp-long v1, v3, v5

    if-nez v1, :cond_7c

    iget-wide v3, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->sizeBytes:J

    .line 147
    invoke-virtual {p1}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->getSizeBytes()J

    move-result-wide v5

    cmp-long v1, v3, v5

    if-nez v1, :cond_7c

    iget-wide v3, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->sizeBeforeBytes:J

    .line 148
    invoke-virtual {p1}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->getSizeBeforeBytes()J

    move-result-wide v5

    cmp-long v1, v3, v5

    if-nez v1, :cond_7c

    iget v1, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->extendedStatusFlags:I

    .line 149
    invoke-virtual {p1}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->getExtendedStatusFlags()I

    move-result v3

    if-ne v1, v3, :cond_7c

    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->externalProfileErrors:Ljava/util/List;

    .line 150
    invoke-virtual {p1}, Lcom/android/server/art/model/DexoptResult$DexContainerFileDexoptResult;->getExternalProfileErrors()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7c

    return v0

    :cond_7c
    return v2
.end method

.method public getAbi()Ljava/lang/String;
    .registers 1

    .line 84
    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->abi:Ljava/lang/String;

    return-object p0
.end method

.method public getActualCompilerFilter()Ljava/lang/String;
    .registers 1

    .line 90
    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->actualCompilerFilter:Ljava/lang/String;

    return-object p0
.end method

.method public getDex2oatCpuTimeMillis()J
    .registers 3

    .line 108
    iget-wide v0, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->dex2oatCpuTimeMillis:J

    return-wide v0
.end method

.method public getDex2oatWallTimeMillis()J
    .registers 3

    .line 102
    iget-wide v0, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->dex2oatWallTimeMillis:J

    return-wide v0
.end method

.method public getDexContainerFile()Ljava/lang/String;
    .registers 1

    .line 73
    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->dexContainerFile:Ljava/lang/String;

    return-object p0
.end method

.method public getExtendedStatusFlags()I
    .registers 1

    .line 124
    iget p0, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->extendedStatusFlags:I

    return p0
.end method

.method public getExternalProfileErrors()Ljava/util/List;
    .registers 1

    .line 130
    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->externalProfileErrors:Ljava/util/List;

    return-object p0
.end method

.method public getSizeBeforeBytes()J
    .registers 3

    .line 118
    iget-wide v0, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->sizeBeforeBytes:J

    return-wide v0
.end method

.method public getSizeBytes()J
    .registers 3

    .line 113
    iget-wide v0, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->sizeBytes:J

    return-wide v0
.end method

.method public getStatus()I
    .registers 1

    .line 96
    iget p0, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->status:I

    return p0
.end method

.method public hashCode()I
    .registers 8

    .line 159
    iget-object v0, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->dexContainerFile:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const v1, 0xf4243

    xor-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 161
    iget-boolean v2, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->primaryAbi:Z

    if-eqz v2, :cond_12

    const/16 v2, 0x4cf

    goto :goto_14

    :cond_12
    const/16 v2, 0x4d5

    :goto_14
    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 163
    iget-object v2, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->abi:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 165
    iget-object v2, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->actualCompilerFilter:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 167
    iget v2, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->status:I

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 169
    iget-wide v2, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->dex2oatWallTimeMillis:J

    const/16 v4, 0x20

    ushr-long v5, v2, v4

    xor-long/2addr v2, v5

    long-to-int v2, v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 171
    iget-wide v2, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->dex2oatCpuTimeMillis:J

    ushr-long v5, v2, v4

    xor-long/2addr v2, v5

    long-to-int v2, v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 173
    iget-wide v2, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->sizeBytes:J

    ushr-long v5, v2, v4

    xor-long/2addr v2, v5

    long-to-int v2, v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 175
    iget-wide v2, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->sizeBeforeBytes:J

    ushr-long v4, v2, v4

    xor-long/2addr v2, v4

    long-to-int v2, v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 177
    iget v2, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->extendedStatusFlags:I

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 179
    iget-object p0, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->externalProfileErrors:Ljava/util/List;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    xor-int/2addr p0, v0

    return p0
.end method

.method public isPrimaryAbi()Z
    .registers 1

    .line 78
    iget-boolean p0, p0, Lcom/android/server/art/model/AutoValue_DexoptResult_DexContainerFileDexoptResult;->primaryAbi:Z

    return p0
.end method
