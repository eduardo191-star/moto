.class public Lcom/fingerprints/extension/sensortest/SensorTestInput;
.super Ljava/lang/Object;
.source "SensorTestInput.java"


# instance fields
.field private mLogger:Lcom/fingerprints/extension/util/Logger;

.field private mStream:[B

.field public testLimitsKeyValuePair:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 4
    .param p1, "testLimitsKeyValuePair"    # Ljava/lang/String;

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    new-instance v0, Lcom/fingerprints/extension/util/Logger;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/fingerprints/extension/util/Logger;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorTestInput;->mLogger:Lcom/fingerprints/extension/util/Logger;

    .line 18
    const/16 v0, 0x100

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorTestInput;->mStream:[B

    .line 21
    iput-object p1, p0, Lcom/fingerprints/extension/sensortest/SensorTestInput;->testLimitsKeyValuePair:Ljava/lang/String;

    .line 22
    return-void
.end method


# virtual methods
.method public getLength()I
    .registers 2

    .line 39
    const/16 v0, 0x100

    .line 40
    .local v0, "FPC_HAL_EXT_SENSORTEST_TEST_INPUT_MAX":I
    return v0
.end method

.method public getStream()[B
    .registers 2

    .line 35
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorTestInput;->mStream:[B

    return-object v0
.end method

.method public streamTo([B)I
    .registers 5
    .param p1, "s"    # [B

    .line 30
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorTestInput;->testLimitsKeyValuePair:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/SensorTestInput;->mStream:[B

    array-length v1, v1

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 31
    return v2
.end method

.method public toStream()[B
    .registers 5

    .line 25
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorTestInput;->testLimitsKeyValuePair:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/SensorTestInput;->mStream:[B

    iget-object v2, p0, Lcom/fingerprints/extension/sensortest/SensorTestInput;->testLimitsKeyValuePair:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 26
    iget-object v0, p0, Lcom/fingerprints/extension/sensortest/SensorTestInput;->mStream:[B

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SensorTestInput{testLimitsKeyValuePair=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/fingerprints/extension/sensortest/SensorTestInput;->testLimitsKeyValuePair:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
