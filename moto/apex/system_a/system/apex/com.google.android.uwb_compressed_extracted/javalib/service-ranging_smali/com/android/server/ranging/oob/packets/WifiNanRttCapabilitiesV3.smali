.class public final Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;
.super Lcom/android/server/ranging/oob/packets/Capabilities;
.source "WifiNanRttCapabilitiesV3.java"


# instance fields
.field protected final bandInfo:[Lcom/android/server/ranging/oob/packets/WifiBandInfo;

.field protected final features:B

.field protected final periodic:Z

.field protected final securityMethod:Lcom/android/server/ranging/oob/packets/WiFiSecurityMethod;


# direct methods
.method private constructor <init>(Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;)V
    .registers 3

    .line 19
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/Capabilities;-><init>(Lcom/android/server/ranging/oob/packets/Capabilities$Builder;)V

    .line 20
    iget-byte v0, p1, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;->features:B

    iput-byte v0, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;->features:B

    .line 21
    iget-boolean v0, p1, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;->periodic:Z

    iput-boolean v0, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;->periodic:Z

    .line 22
    iget-object v0, p1, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;->securityMethod:Lcom/android/server/ranging/oob/packets/WiFiSecurityMethod;

    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;->securityMethod:Lcom/android/server/ranging/oob/packets/WiFiSecurityMethod;

    .line 23
    iget-object p1, p1, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;->bandInfo:[Lcom/android/server/ranging/oob/packets/WifiBandInfo;

    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;->bandInfo:[Lcom/android/server/ranging/oob/packets/WifiBandInfo;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;-><init>(Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;)V

    return-void
.end method

.method private final fieldWidth()I
    .registers 1

    .line 77
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;->bandInfo:[Lcom/android/server/ranging/oob/packets/WifiBandInfo;

    array-length p0, p0

    mul-int/lit8 p0, p0, 0x3

    add-int/lit8 p0, p0, 0x6

    return p0
.end method

.method protected static fromPayload(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/Capabilities$Builder;
    .registers 6

    .line 41
    new-instance v0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;

    invoke-direct {v0}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;-><init>()V

    .line 42
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    .line 43
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;->setFeatures(B)Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;

    .line 44
    invoke-static {p0}, Lcom/android/server/ranging/oob/packets/Utils;->get24(Ljava/nio/ByteBuffer;)I

    move-result v1

    const/4 v2, 0x1

    and-int/2addr v1, v2

    int-to-byte v1, v1

    const/4 v3, 0x0

    if-eqz v1, :cond_17

    goto :goto_18

    :cond_17
    move v2, v3

    .line 45
    :goto_18
    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;->setPeriodic(Z)Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;

    .line 46
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    .line 48
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    .line 49
    invoke-static {v2}, Lcom/android/server/ranging/oob/packets/WiFiSecurityMethod;->fromByte(B)Lcom/android/server/ranging/oob/packets/WiFiSecurityMethod;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;->setSecurityMethod(Lcom/android/server/ranging/oob/packets/WiFiSecurityMethod;)Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;

    .line 50
    new-array v2, v1, [Lcom/android/server/ranging/oob/packets/WifiBandInfo;

    :goto_2c
    if-ge v3, v1, :cond_37

    .line 52
    invoke-static {p0}, Lcom/android/server/ranging/oob/packets/WifiBandInfo;->fromBytes(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/WifiBandInfo;

    move-result-object v4

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_2c

    .line 54
    :cond_37
    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;->setBandInfo([Lcom/android/server/ranging/oob/packets/WifiBandInfo;)Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3$Builder;

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 127
    :cond_4
    instance-of v1, p1, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;

    const/4 v2, 0x0

    if-eqz v1, :cond_32

    check-cast p1, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;

    .line 128
    invoke-super {p0, p1}, Lcom/android/server/ranging/oob/packets/Capabilities;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_32

    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;->features:B

    iget-byte v3, p1, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;->features:B

    if-ne v1, v3, :cond_32

    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;->periodic:Z

    iget-boolean v3, p1, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;->periodic:Z

    if-ne v1, v3, :cond_32

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;->securityMethod:Lcom/android/server/ranging/oob/packets/WiFiSecurityMethod;

    iget-object v3, p1, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;->securityMethod:Lcom/android/server/ranging/oob/packets/WiFiSecurityMethod;

    .line 131
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_32

    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;->bandInfo:[Lcom/android/server/ranging/oob/packets/WifiBandInfo;

    iget-object p1, p1, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;->bandInfo:[Lcom/android/server/ranging/oob/packets/WifiBandInfo;

    .line 132
    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_32

    return v0

    :cond_32
    return v2
.end method

.method public getPeriodic()Z
    .registers 1

    .line 85
    iget-boolean p0, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;->periodic:Z

    return p0
.end method

.method public hashCode()I
    .registers 3

    .line 137
    invoke-super {p0}, Lcom/android/server/ranging/oob/packets/Capabilities;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 138
    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;->features:B

    invoke-static {v1}, Ljava/lang/Byte;->hashCode(B)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 139
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;->periodic:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 140
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;->securityMethod:Lcom/android/server/ranging/oob/packets/WiFiSecurityMethod;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 141
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;->bandInfo:[Lcom/android/server/ranging/oob/packets/WifiBandInfo;

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toBytes()[B
    .registers 5

    .line 60
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;->fieldWidth()I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 61
    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;->features:B

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 62
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;->periodic:Z

    invoke-static {v0, v1}, Lcom/android/server/ranging/oob/packets/Utils;->put24(Ljava/nio/ByteBuffer;I)V

    .line 63
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;->bandInfo:[Lcom/android/server/ranging/oob/packets/WifiBandInfo;

    array-length v1, v1

    int-to-byte v1, v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 64
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;->securityMethod:Lcom/android/server/ranging/oob/packets/WiFiSecurityMethod;

    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/WiFiSecurityMethod;->toByte()B

    move-result v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    .line 65
    :goto_29
    iget-object v2, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;->bandInfo:[Lcom/android/server/ranging/oob/packets/WifiBandInfo;

    array-length v3, v2

    if-ge v1, v3, :cond_3a

    .line 66
    aget-object v2, v2, v1

    invoke-virtual {v2}, Lcom/android/server/ranging/oob/packets/WifiBandInfo;->toBytes()[B

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_29

    .line 68
    :cond_3a
    invoke-super {p0, v0}, Lcom/android/server/ranging/oob/packets/Capabilities;->toBytes(Ljava/nio/ByteBuffer;)[B

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 98
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{ features[8]=0x"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-byte v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;->features:B

    .line 102
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", periodic[1]="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 105
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;->periodic:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", reserved[23]=..., bandInfoCount[8]=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;->bandInfo:[Lcom/android/server/ranging/oob/packets/WifiBandInfo;

    array-length v1, v1

    .line 112
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", securityMethod[8]="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;->securityMethod:Lcom/android/server/ranging/oob/packets/WiFiSecurityMethod;

    .line 115
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", bandInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;->bandInfo:[Lcom/android/server/ranging/oob/packets/WifiBandInfo;

    .line 118
    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 121
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;->fieldWidth()I

    move-result v1

    .line 98
    invoke-super {p0, v0, v1}, Lcom/android/server/ranging/oob/packets/Capabilities;->toString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public width()I
    .registers 2

    .line 73
    invoke-super {p0}, Lcom/android/server/ranging/oob/packets/Capabilities;->width()I

    move-result v0

    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;->fieldWidth()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method
