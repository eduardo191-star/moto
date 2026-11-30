.class public abstract Lcom/android/server/ranging/oob/packets/Capabilities;
.super Ljava/lang/Object;
.source "Capabilities.java"


# instance fields
.field protected final technology:Lcom/android/server/ranging/oob/packets/Technology;


# direct methods
.method protected constructor <init>(Lcom/android/server/ranging/oob/packets/Capabilities$Builder;)V
    .registers 2

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iget-object p1, p1, Lcom/android/server/ranging/oob/packets/Capabilities$Builder;->technology:Lcom/android/server/ranging/oob/packets/Technology;

    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/Capabilities;->technology:Lcom/android/server/ranging/oob/packets/Technology;

    return-void
.end method

.method private final fieldWidth()I
    .registers 1

    .line 0
    const/4 p0, 0x2

    return p0
.end method

.method protected static fromBytes(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/Capabilities;
    .registers 5

    .line 30
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    .line 31
    invoke-static {v0}, Lcom/android/server/ranging/oob/packets/Technology;->fromByte(B)Lcom/android/server/ranging/oob/packets/Technology;

    move-result-object v0

    .line 32
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    add-int/lit8 v1, v1, -0x2

    .line 34
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    invoke-virtual {p0, v2, v1}, Ljava/nio/ByteBuffer;->slice(II)Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 35
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 37
    sget-object p0, Lcom/android/server/ranging/oob/packets/Technology;->Uwb:Lcom/android/server/ranging/oob/packets/Technology$Uwb;

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3d

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->limit()I

    move-result p0

    const/16 v2, 0x12

    if-ne p0, v2, :cond_3d

    .line 38
    invoke-static {v1}, Lcom/android/server/ranging/oob/packets/UwbCapabilities;->fromPayload(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/Capabilities$Builder;

    move-result-object p0

    goto :goto_9d

    .line 39
    :cond_3d
    sget-object p0, Lcom/android/server/ranging/oob/packets/Technology;->BleCs:Lcom/android/server/ranging/oob/packets/Technology$BleCs;

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_51

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->limit()I

    move-result p0

    const/4 v2, 0x7

    if-ne p0, v2, :cond_51

    .line 40
    invoke-static {v1}, Lcom/android/server/ranging/oob/packets/BleCsCapabilities;->fromPayload(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/Capabilities$Builder;

    move-result-object p0

    goto :goto_9d

    .line 41
    :cond_51
    sget-object p0, Lcom/android/server/ranging/oob/packets/Technology;->WifiNanRtt:Lcom/android/server/ranging/oob/packets/Technology$WifiNanRtt;

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_65

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v2

    const/4 v3, 0x4

    if-ne v2, v3, :cond_65

    .line 42
    invoke-static {v1}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV1;->fromPayload(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/Capabilities$Builder;

    move-result-object p0

    goto :goto_9d

    .line 43
    :cond_65
    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_70

    .line 44
    invoke-static {v1}, Lcom/android/server/ranging/oob/packets/WifiNanRttCapabilitiesV3;->fromPayload(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/Capabilities$Builder;

    move-result-object p0

    goto :goto_9d

    .line 45
    :cond_70
    sget-object p0, Lcom/android/server/ranging/oob/packets/Technology;->BleRssi:Lcom/android/server/ranging/oob/packets/Technology$BleRssi;

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_84

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->limit()I

    move-result p0

    const/4 v2, 0x6

    if-ne p0, v2, :cond_84

    .line 46
    invoke-static {v1}, Lcom/android/server/ranging/oob/packets/BleRssiCapabilities;->fromPayload(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/Capabilities$Builder;

    move-result-object p0

    goto :goto_9d

    .line 47
    :cond_84
    sget-object p0, Lcom/android/server/ranging/oob/packets/Technology;->WifiPd:Lcom/android/server/ranging/oob/packets/Technology$WifiPd;

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_99

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->limit()I

    move-result p0

    const/16 v2, 0x10

    if-ne p0, v2, :cond_99

    .line 48
    invoke-static {v1}, Lcom/android/server/ranging/oob/packets/WifiPdCapabilities;->fromPayload(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/Capabilities$Builder;

    move-result-object p0

    goto :goto_9d

    .line 50
    :cond_99
    invoke-static {v1}, Lcom/android/server/ranging/oob/packets/UnknownCapabilities;->fromPayload(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/Capabilities$Builder;

    move-result-object p0

    .line 52
    :goto_9d
    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/Capabilities$Builder;->technology:Lcom/android/server/ranging/oob/packets/Technology;

    .line 53
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/Capabilities$Builder;->build()Lcom/android/server/ranging/oob/packets/Capabilities;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 3

    if-ne p0, p1, :cond_4

    const/4 p0, 0x1

    return p0

    .line 100
    :cond_4
    instance-of v0, p1, Lcom/android/server/ranging/oob/packets/Capabilities;

    if-eqz v0, :cond_13

    check-cast p1, Lcom/android/server/ranging/oob/packets/Capabilities;

    .line 101
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/Capabilities;->technology:Lcom/android/server/ranging/oob/packets/Technology;

    iget-object p1, p1, Lcom/android/server/ranging/oob/packets/Capabilities;->technology:Lcom/android/server/ranging/oob/packets/Technology;

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_13
    const/4 p0, 0x0

    return p0
.end method

.method public getTechnology()Lcom/android/server/ranging/oob/packets/Technology;
    .registers 1

    .line 77
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/Capabilities;->technology:Lcom/android/server/ranging/oob/packets/Technology;

    return-object p0
.end method

.method public hashCode()I
    .registers 1

    .line 106
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/Capabilities;->technology:Lcom/android/server/ranging/oob/packets/Technology;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public abstract toBytes()[B
.end method

.method protected toBytes(Ljava/nio/ByteBuffer;)[B
    .registers 4

    .line 59
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 61
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/Capabilities;->fieldWidth()I

    move-result v0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    add-int/2addr v0, v1

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 62
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/Capabilities;->technology:Lcom/android/server/ranging/oob/packets/Technology;

    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/Technology;->toByte()B

    move-result p0

    invoke-virtual {v0, p0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 63
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result p0

    add-int/lit8 p0, p0, 0x2

    int-to-byte p0, p0

    invoke-virtual {v0, p0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 64
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 65
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0
.end method

.method protected toString(Ljava/lang/String;I)Ljava/lang/String;
    .registers 5

    .line 81
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Capabilities{ technology[8]="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/Capabilities;->technology:Lcom/android/server/ranging/oob/packets/Technology;

    .line 83
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ", payloadSize[8]="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 86
    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "(+2), payload="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ", }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected width()I
    .registers 1

    .line 69
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/Capabilities;->fieldWidth()I

    move-result p0

    return p0
.end method
