.class public Lcom/fingerprints/extension/sensortest/SensorTest;
.super Ljava/lang/Object;
.source "SensorTest.java"


# instance fields
.field public description:Ljava/lang/String;

.field private mLogger:Lcom/fingerprints/extension/util/Logger;

.field private mStream:[B

.field public name:Ljava/lang/String;

.field public rubberStampType:Ljava/lang/String;

.field public waitForFingerDown:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V
    .registers 7
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "description"    # Ljava/lang/String;
    .param p3, "waitForFingerDown"    # Z
    .param p4, "rubberStampType"    # Ljava/lang/String;

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/fingerprints/extension/util/Logger;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorTest;->mLogger:Lcom/fingerprints/extension/util/Logger;

    .line 28
    const/16 v1, 0x101

    new-array v1, v1, [B

    iput-object v1, p0, Lcom/fingerprints/extension/sensortest/SensorTest;->mStream:[B

    .line 70
    const-string v1, "SensorTest"

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->enter(Ljava/lang/String;)V

    .line 71
    iput-object p1, p0, Lcom/fingerprints/extension/sensortest/SensorTest;->name:Ljava/lang/String;

    .line 72
    iput-object p2, p0, Lcom/fingerprints/extension/sensortest/SensorTest;->description:Ljava/lang/String;

    .line 73
    iput-boolean p3, p0, Lcom/fingerprints/extension/sensortest/SensorTest;->waitForFingerDown:Z

    .line 74
    iput-object p4, p0, Lcom/fingerprints/extension/sensortest/SensorTest;->rubberStampType:Ljava/lang/String;

    .line 75
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorTest;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v0, v1}, Lcom/fingerprints/extension/util/Logger;->exit(Ljava/lang/String;)V

    .line 76
    return-void
.end method

.method public constructor <init>([B)V
    .registers 10
    .param p1, "sensor"    # [B

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/fingerprints/extension/util/Logger;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorTest;->mLogger:Lcom/fingerprints/extension/util/Logger;

    .line 28
    const/16 v0, 0x101

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorTest;->mStream:[B

    .line 95
    const/16 v0, 0x40

    .line 96
    .local v0, "FPC_HAL_EXT_SENSORTEST_TEST_NAME_MAX":I
    const/16 v1, 0x80

    .line 97
    .local v1, "FPC_HAL_EXT_SENSORTEST_TEST_DESCRIPTION_MAX":I
    const/16 v2, 0x40

    .line 99
    .local v2, "FPC_HAL_EXT_SENSORTEST_TEST_STAMP_TYPE_MAX":I
    const/4 v3, 0x0

    .line 100
    .local v3, "offset":I
    const/4 v4, 0x0

    aget-byte v5, p1, v4

    const/4 v6, 0x1

    if-eqz v5, :cond_27

    move v5, v6

    goto :goto_28

    :cond_27
    move v5, v4

    :goto_28
    iput-boolean v5, p0, Lcom/fingerprints/extension/sensortest/SensorTest;->waitForFingerDown:Z

    .line 101
    add-int/2addr v3, v6

    .line 102
    new-array v5, v0, [B

    .line 103
    .local v5, "name":[B
    invoke-static {p1, v3, v5, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 104
    invoke-direct {p0, v5, v0}, Lcom/fingerprints/extension/sensortest/SensorTest;->getStringFromBytes([BI)Ljava/lang/String;

    move-result-object v6

    iput-object v6, p0, Lcom/fingerprints/extension/sensortest/SensorTest;->name:Ljava/lang/String;

    .line 106
    add-int/2addr v3, v0

    .line 107
    new-array v6, v1, [B

    .line 108
    .local v6, "description":[B
    invoke-static {p1, v3, v6, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 109
    invoke-direct {p0, v6, v1}, Lcom/fingerprints/extension/sensortest/SensorTest;->getStringFromBytes([BI)Ljava/lang/String;

    move-result-object v7

    iput-object v7, p0, Lcom/fingerprints/extension/sensortest/SensorTest;->description:Ljava/lang/String;

    .line 111
    add-int/2addr v3, v1

    .line 112
    new-array v7, v2, [B

    .line 113
    .local v7, "rubber_stamp_type":[B
    invoke-static {p1, v3, v7, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 114
    invoke-direct {p0, v7, v2}, Lcom/fingerprints/extension/sensortest/SensorTest;->getStringFromBytes([BI)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/fingerprints/extension/sensortest/SensorTest;->rubberStampType:Ljava/lang/String;

    .line 115
    return-void
.end method

.method public static getSingleLength()I
    .registers 4

    .line 79
    const/16 v0, 0x40

    .line 80
    .local v0, "FPC_HAL_EXT_SENSORTEST_TEST_NAME_MAX":I
    const/16 v1, 0x80

    .line 81
    .local v1, "FPC_HAL_EXT_SENSORTEST_TEST_DESCRIPTION_MAX":I
    const/16 v2, 0x40

    .line 82
    .local v2, "FPC_HAL_EXT_SENSORTEST_TEST_STAMP_TYPE_MAX":I
    add-int/lit8 v3, v0, 0x1

    add-int/2addr v3, v1

    add-int/2addr v3, v2

    .line 85
    .local v3, "signalBufferLength":I
    return v3
.end method

.method private getStringFromBytes([BI)Ljava/lang/String;
    .registers 8
    .param p1, "data"    # [B
    .param p2, "size"    # I

    .line 31
    const/4 v0, 0x0

    aget-byte v1, p1, v0

    if-eqz v1, :cond_4a

    if-gtz p2, :cond_8

    goto :goto_4a

    .line 33
    :cond_8
    const/4 v1, 0x0

    .line 34
    .local v1, "len":I
    const/4 v2, 0x1

    if-ne p2, v2, :cond_e

    .line 35
    move v1, p2

    goto :goto_3f

    .line 37
    :cond_e
    div-int/lit8 v2, p2, 0x2

    .line 40
    .local v2, "mid":I
    aget-byte v3, p1, v2

    if-nez v3, :cond_30

    .line 41
    add-int/lit8 v3, v2, -0x1

    aget-byte v3, p1, v3

    if-eqz v3, :cond_1c

    .line 42
    move v1, v2

    .line 43
    goto :goto_3f

    .line 45
    :cond_1c
    add-int/lit8 v3, v2, -0x1

    .local v3, "i":I
    :goto_1e
    if-lez v3, :cond_2f

    .line 46
    aget-byte v4, p1, v3

    if-nez v4, :cond_2c

    add-int/lit8 v4, v3, -0x1

    aget-byte v4, p1, v4

    if-eqz v4, :cond_2c

    .line 47
    move v1, v3

    .line 48
    goto :goto_2f

    .line 45
    :cond_2c
    add-int/lit8 v3, v3, -0x1

    goto :goto_1e

    .end local v3    # "i":I
    :cond_2f
    :goto_2f
    goto :goto_3f

    .line 52
    :cond_30
    add-int/lit8 v3, v2, 0x1

    .local v3, "j":I
    :goto_32
    if-ge v3, p2, :cond_3d

    .line 53
    aget-byte v4, p1, v3

    if-nez v4, :cond_3a

    .line 54
    move v1, v3

    .line 55
    goto :goto_3d

    .line 52
    :cond_3a
    add-int/lit8 v3, v3, 0x1

    goto :goto_32

    .line 58
    .end local v3    # "j":I
    :cond_3d
    :goto_3d
    add-int/lit8 v1, p2, -0x1

    .line 63
    .end local v2    # "mid":I
    :goto_3f
    new-array v2, v1, [B

    .line 64
    .local v2, "finalStringBytes":[B
    invoke-static {p1, v0, v2, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 65
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/lang/String;-><init>([B)V

    return-object v0

    .line 31
    .end local v1    # "len":I
    .end local v2    # "finalStringBytes":[B
    :cond_4a
    :goto_4a
    const-string v0, ""

    return-object v0
.end method

.method public static getTotalLength()I
    .registers 3

    .line 89
    const/16 v0, 0x10

    .line 90
    .local v0, "FPC_HAL_EXT_SENSORTEST_TESTS_MAX":I
    invoke-static {}, Lcom/fingerprints/extension/sensortest/SensorTest;->getSingleLength()I

    move-result v1

    mul-int/2addr v1, v0

    .line 91
    .local v1, "totalBufferLength":I
    add-int/lit8 v2, v1, 0x4

    return v2
.end method


# virtual methods
.method public getStream()[B
    .registers 2

    .line 118
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorTest;->mStream:[B

    return-object v0
.end method

.method public streamTo([B)I
    .registers 11
    .param p1, "sensor"    # [B

    .line 142
    const/16 v0, 0x40

    .line 143
    .local v0, "FPC_HAL_EXT_SENSORTEST_TEST_NAME_MAX":I
    const/16 v1, 0x80

    .line 144
    .local v1, "FPC_HAL_EXT_SENSORTEST_TEST_DESCRIPTION_MAX":I
    const/16 v2, 0x40

    .line 145
    .local v2, "FPC_HAL_EXT_SENSORTEST_TEST_STAMP_TYPE_MAX":I
    const/4 v3, 0x0

    .line 146
    .local v3, "offset":I
    const/4 v4, 0x0

    aget-byte v5, p1, v4

    const/4 v6, 0x1

    if-eqz v5, :cond_f

    move v5, v6

    goto :goto_10

    :cond_f
    move v5, v4

    :goto_10
    iput-boolean v5, p0, Lcom/fingerprints/extension/sensortest/SensorTest;->waitForFingerDown:Z

    .line 147
    add-int/2addr v3, v6

    .line 148
    new-array v5, v0, [B

    .line 149
    .local v5, "name":[B
    invoke-static {p1, v3, v5, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 150
    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, v5}, Ljava/lang/String;-><init>([B)V

    iput-object v6, p0, Lcom/fingerprints/extension/sensortest/SensorTest;->name:Ljava/lang/String;

    .line 152
    add-int/2addr v3, v0

    .line 153
    new-array v6, v1, [B

    .line 154
    .local v6, "description":[B
    invoke-static {p1, v3, v6, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 155
    new-instance v7, Ljava/lang/String;

    invoke-direct {v7, v6}, Ljava/lang/String;-><init>([B)V

    iput-object v7, p0, Lcom/fingerprints/extension/sensortest/SensorTest;->description:Ljava/lang/String;

    .line 157
    add-int/2addr v3, v1

    .line 158
    new-array v7, v2, [B

    .line 159
    .local v7, "rubber_stamp_type":[B
    invoke-static {p1, v3, v7, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 160
    new-instance v8, Ljava/lang/String;

    invoke-direct {v8, v7}, Ljava/lang/String;-><init>([B)V

    iput-object v8, p0, Lcom/fingerprints/extension/sensortest/SensorTest;->rubberStampType:Ljava/lang/String;

    .line 162
    return v4
.end method

.method public toStream()[B
    .registers 9

    .line 122
    const/16 v0, 0x40

    .line 123
    .local v0, "FPC_HAL_EXT_SENSORTEST_TEST_NAME_MAX":I
    const/16 v1, 0x80

    .line 124
    .local v1, "FPC_HAL_EXT_SENSORTEST_TEST_DESCRIPTION_MAX":I
    const/16 v2, 0x40

    .line 125
    .local v2, "FPC_HAL_EXT_SENSORTEST_TEST_STAMP_TYPE_MAX":I
    const/4 v3, 0x0

    .line 127
    .local v3, "offset":I
    iget-boolean v4, p0, Lcom/fingerprints/extension/sensortest/SensorTest;->waitForFingerDown:Z

    invoke-static {v4}, Lcom/fingerprints/extension/util/BytesUtil;->boolToBytes(Z)[B

    move-result-object v4

    iget-object v5, p0, Lcom/fingerprints/extension/sensortest/SensorTest;->mStream:[B

    const/4 v6, 0x0

    const/4 v7, 0x1

    invoke-static {v4, v6, v5, v3, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 129
    add-int/2addr v3, v7

    .line 130
    iget-object v4, p0, Lcom/fingerprints/extension/sensortest/SensorTest;->name:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    iget-object v5, p0, Lcom/fingerprints/extension/sensortest/SensorTest;->mStream:[B

    iget-object v7, p0, Lcom/fingerprints/extension/sensortest/SensorTest;->name:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    invoke-static {v4, v6, v5, v3, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 132
    add-int/2addr v3, v0

    .line 133
    iget-object v4, p0, Lcom/fingerprints/extension/sensortest/SensorTest;->description:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    iget-object v5, p0, Lcom/fingerprints/extension/sensortest/SensorTest;->mStream:[B

    iget-object v7, p0, Lcom/fingerprints/extension/sensortest/SensorTest;->description:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    invoke-static {v4, v6, v5, v3, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 135
    add-int/2addr v3, v1

    .line 136
    iget-object v4, p0, Lcom/fingerprints/extension/sensortest/SensorTest;->rubberStampType:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    iget-object v5, p0, Lcom/fingerprints/extension/sensortest/SensorTest;->mStream:[B

    iget-object v7, p0, Lcom/fingerprints/extension/sensortest/SensorTest;->rubberStampType:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    invoke-static {v4, v6, v5, v3, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 138
    iget-object v4, p0, Lcom/fingerprints/extension/sensortest/SensorTest;->mStream:[B

    return-object v4
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 167
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SensorTest{mLogger="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/SensorTest;->mLogger:Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", name=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/SensorTest;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", description=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/fingerprints/extension/sensortest/SensorTest;->description:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", waitForFingerDown="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v2, p0, Lcom/fingerprints/extension/sensortest/SensorTest;->waitForFingerDown:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", rubberStampType=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/fingerprints/extension/sensortest/SensorTest;->rubberStampType:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
