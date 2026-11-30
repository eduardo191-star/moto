.class public final Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;
.super Lcom/android/server/ranging/oob/packets/Configuration;
.source "WifiNanRttConfigurationV1.java"


# instance fields
.field protected final deviceRole:Lcom/android/server/ranging/oob/packets/WifiDeviceRole;

.field protected final periodic:Z

.field protected final serviceName:[B


# direct methods
.method private constructor <init>(Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;)V
    .registers 3

    .line 18
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/Configuration;-><init>(Lcom/android/server/ranging/oob/packets/Configuration$Builder;)V

    .line 19
    iget-object v0, p1, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;->serviceName:[B

    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;->serviceName:[B

    .line 20
    iget-object v0, p1, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;->deviceRole:Lcom/android/server/ranging/oob/packets/WifiDeviceRole;

    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;->deviceRole:Lcom/android/server/ranging/oob/packets/WifiDeviceRole;

    .line 21
    iget-boolean p1, p1, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;->periodic:Z

    iput-boolean p1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;->periodic:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;-><init>(Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;)V

    return-void
.end method

.method private final fieldWidth()I
    .registers 1

    .line 73
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;->serviceName:[B

    array-length p0, p0

    add-int/lit8 p0, p0, 0x3

    return p0
.end method

.method protected static fromPayload(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/Configuration$Builder;
    .registers 7

    .line 39
    new-instance v0, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;

    invoke-direct {v0}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;-><init>()V

    .line 40
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    .line 43
    new-array v2, v1, [B

    const/4 v3, 0x0

    move v4, v3

    :goto_d
    if-ge v4, v1, :cond_18

    .line 45
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v5

    aput-byte v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_d

    .line 47
    :cond_18
    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;->setServiceName([B)Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;

    .line 48
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    .line 49
    invoke-static {v1}, Lcom/android/server/ranging/oob/packets/WifiDeviceRole;->fromByte(B)Lcom/android/server/ranging/oob/packets/WifiDeviceRole;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;->setDeviceRole(Lcom/android/server/ranging/oob/packets/WifiDeviceRole;)Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;

    .line 50
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p0

    .line 51
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result p0

    const/4 v1, 0x1

    and-int/2addr p0, v1

    int-to-byte p0, p0

    if-eqz p0, :cond_34

    move v3, v1

    :cond_34
    invoke-virtual {v0, v3}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;->setPeriodic(Z)Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1$Builder;

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 115
    :cond_4
    instance-of v1, p1, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;

    const/4 v2, 0x0

    if-eqz v1, :cond_2c

    check-cast p1, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;

    .line 116
    invoke-super {p0, p1}, Lcom/android/server/ranging/oob/packets/Configuration;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;->serviceName:[B

    iget-object v3, p1, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;->serviceName:[B

    .line 117
    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_2c

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;->deviceRole:Lcom/android/server/ranging/oob/packets/WifiDeviceRole;

    iget-object v3, p1, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;->deviceRole:Lcom/android/server/ranging/oob/packets/WifiDeviceRole;

    .line 118
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    iget-boolean p0, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;->periodic:Z

    iget-boolean p1, p1, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;->periodic:Z

    if-ne p0, p1, :cond_2c

    return v0

    :cond_2c
    return v2
.end method

.method public getDeviceRole()Lcom/android/server/ranging/oob/packets/WifiDeviceRole;
    .registers 1

    .line 81
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;->deviceRole:Lcom/android/server/ranging/oob/packets/WifiDeviceRole;

    return-object p0
.end method

.method public getPeriodic()Z
    .registers 1

    .line 85
    iget-boolean p0, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;->periodic:Z

    return p0
.end method

.method public getServiceName()[B
    .registers 1

    .line 77
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;->serviceName:[B

    return-object p0
.end method

.method public hashCode()I
    .registers 3

    .line 124
    invoke-super {p0}, Lcom/android/server/ranging/oob/packets/Configuration;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 125
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;->serviceName:[B

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([B)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 126
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;->deviceRole:Lcom/android/server/ranging/oob/packets/WifiDeviceRole;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 127
    iget-boolean p0, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;->periodic:Z

    invoke-static {p0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toBytes()[B
    .registers 5

    .line 57
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;->fieldWidth()I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 58
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;->serviceName:[B

    array-length v1, v1

    int-to-byte v1, v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    .line 59
    :goto_16
    iget-object v2, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;->serviceName:[B

    array-length v3, v2

    if-ge v1, v3, :cond_23

    .line 60
    aget-byte v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_16

    .line 62
    :cond_23
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;->deviceRole:Lcom/android/server/ranging/oob/packets/WifiDeviceRole;

    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/WifiDeviceRole;->toByte()B

    move-result v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 63
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;->periodic:Z

    int-to-byte v1, v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 64
    invoke-super {p0, v0}, Lcom/android/server/ranging/oob/packets/Configuration;->toBytes(Ljava/nio/ByteBuffer;)[B

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 90
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{ serviceNameSize[8]=0x"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;->serviceName:[B

    array-length v1, v1

    mul-int/lit8 v1, v1, 0x8

    .line 94
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", serviceName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;->serviceName:[B

    .line 97
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", deviceRole[8]="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;->deviceRole:Lcom/android/server/ranging/oob/packets/WifiDeviceRole;

    .line 100
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", periodic[1]="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;->periodic:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", reserved[7]=..., }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 109
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;->fieldWidth()I

    move-result v1

    .line 90
    invoke-super {p0, v0, v1}, Lcom/android/server/ranging/oob/packets/Configuration;->toString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public width()I
    .registers 2

    .line 69
    invoke-super {p0}, Lcom/android/server/ranging/oob/packets/Configuration;->width()I

    move-result v0

    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/WifiNanRttConfigurationV1;->fieldWidth()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method
