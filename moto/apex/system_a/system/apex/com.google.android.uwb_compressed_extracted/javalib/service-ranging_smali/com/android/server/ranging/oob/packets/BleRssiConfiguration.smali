.class public final Lcom/android/server/ranging/oob/packets/BleRssiConfiguration;
.super Lcom/android/server/ranging/oob/packets/Configuration;
.source "BleRssiConfiguration.java"


# instance fields
.field protected final address:[B


# direct methods
.method private constructor <init>(Lcom/android/server/ranging/oob/packets/BleRssiConfiguration$Builder;)V
    .registers 2

    .line 16
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/Configuration;-><init>(Lcom/android/server/ranging/oob/packets/Configuration$Builder;)V

    .line 17
    iget-object p1, p1, Lcom/android/server/ranging/oob/packets/BleRssiConfiguration$Builder;->address:[B

    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/BleRssiConfiguration;->address:[B

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/ranging/oob/packets/BleRssiConfiguration$Builder;Lcom/android/server/ranging/oob/packets/BleRssiConfiguration-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/BleRssiConfiguration;-><init>(Lcom/android/server/ranging/oob/packets/BleRssiConfiguration$Builder;)V

    return-void
.end method

.method private final fieldWidth()I
    .registers 1

    .line 0
    const/4 p0, 0x6

    return p0
.end method

.method protected static fromPayload(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/Configuration$Builder;
    .registers 6

    .line 35
    new-instance v0, Lcom/android/server/ranging/oob/packets/BleRssiConfiguration$Builder;

    invoke-direct {v0}, Lcom/android/server/ranging/oob/packets/BleRssiConfiguration$Builder;-><init>()V

    const/4 v1, 0x6

    .line 37
    new-array v2, v1, [B

    const/4 v3, 0x0

    :goto_9
    if-ge v3, v1, :cond_14

    .line 39
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    aput-byte v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    .line 41
    :cond_14
    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/BleRssiConfiguration$Builder;->setAddress([B)Lcom/android/server/ranging/oob/packets/BleRssiConfiguration$Builder;

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 76
    :cond_4
    instance-of v1, p1, Lcom/android/server/ranging/oob/packets/BleRssiConfiguration;

    const/4 v2, 0x0

    if-eqz v1, :cond_1c

    check-cast p1, Lcom/android/server/ranging/oob/packets/BleRssiConfiguration;

    .line 77
    invoke-super {p0, p1}, Lcom/android/server/ranging/oob/packets/Configuration;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c

    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/BleRssiConfiguration;->address:[B

    iget-object p1, p1, Lcom/android/server/ranging/oob/packets/BleRssiConfiguration;->address:[B

    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    if-eqz p0, :cond_1c

    return v0

    :cond_1c
    return v2
.end method

.method public hashCode()I
    .registers 2

    .line 82
    invoke-super {p0}, Lcom/android/server/ranging/oob/packets/Configuration;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 83
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/BleRssiConfiguration;->address:[B

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([B)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toBytes()[B
    .registers 5

    .line 47
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/BleRssiConfiguration;->fieldWidth()I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v1, 0x0

    .line 48
    :goto_f
    iget-object v2, p0, Lcom/android/server/ranging/oob/packets/BleRssiConfiguration;->address:[B

    array-length v3, v2

    if-ge v1, v3, :cond_1c

    .line 49
    aget-byte v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 51
    :cond_1c
    invoke-super {p0, v0}, Lcom/android/server/ranging/oob/packets/Configuration;->toBytes(Ljava/nio/ByteBuffer;)[B

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 69
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{ address="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/BleRssiConfiguration;->address:[B

    .line 70
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/BleRssiConfiguration;->fieldWidth()I

    move-result v1

    .line 69
    invoke-super {p0, v0, v1}, Lcom/android/server/ranging/oob/packets/Configuration;->toString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public width()I
    .registers 1

    .line 0
    const/16 p0, 0x8

    return p0
.end method
