.class public final Lcom/android/server/ranging/oob/packets/UnknownConfiguration;
.super Lcom/android/server/ranging/oob/packets/Configuration;
.source "UnknownConfiguration.java"


# instance fields
.field protected final payload:[B


# direct methods
.method private constructor <init>(Lcom/android/server/ranging/oob/packets/UnknownConfiguration$Builder;)V
    .registers 2

    .line 16
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/Configuration;-><init>(Lcom/android/server/ranging/oob/packets/Configuration$Builder;)V

    .line 17
    iget-object p1, p1, Lcom/android/server/ranging/oob/packets/UnknownConfiguration$Builder;->payload:[B

    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/UnknownConfiguration;->payload:[B

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/ranging/oob/packets/UnknownConfiguration$Builder;Lcom/android/server/ranging/oob/packets/UnknownConfiguration-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/UnknownConfiguration;-><init>(Lcom/android/server/ranging/oob/packets/UnknownConfiguration$Builder;)V

    return-void
.end method

.method private final fieldWidth()I
    .registers 1

    .line 57
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/UnknownConfiguration;->payload:[B

    array-length p0, p0

    return p0
.end method

.method protected static fromPayload(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/Configuration$Builder;
    .registers 4

    .line 35
    new-instance v0, Lcom/android/server/ranging/oob/packets/UnknownConfiguration$Builder;

    invoke-direct {v0}, Lcom/android/server/ranging/oob/packets/UnknownConfiguration$Builder;-><init>()V

    .line 36
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v2

    invoke-virtual {p0, v1, v2}, Ljava/nio/ByteBuffer;->slice(II)Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 37
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    new-array v2, v2, [B

    .line 38
    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 39
    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/UnknownConfiguration$Builder;->setPayload([B)Lcom/android/server/ranging/oob/packets/UnknownConfiguration$Builder;

    .line 40
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    add-int/2addr v2, v1

    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 73
    :cond_4
    instance-of v1, p1, Lcom/android/server/ranging/oob/packets/UnknownConfiguration;

    const/4 v2, 0x0

    if-eqz v1, :cond_1c

    check-cast p1, Lcom/android/server/ranging/oob/packets/UnknownConfiguration;

    .line 74
    invoke-super {p0, p1}, Lcom/android/server/ranging/oob/packets/Configuration;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c

    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/UnknownConfiguration;->payload:[B

    iget-object p1, p1, Lcom/android/server/ranging/oob/packets/UnknownConfiguration;->payload:[B

    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    if-eqz p0, :cond_1c

    return v0

    :cond_1c
    return v2
.end method

.method public hashCode()I
    .registers 2

    .line 79
    invoke-super {p0}, Lcom/android/server/ranging/oob/packets/Configuration;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 80
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/UnknownConfiguration;->payload:[B

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([B)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toBytes()[B
    .registers 3

    .line 46
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/UnknownConfiguration;->fieldWidth()I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 47
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/UnknownConfiguration;->payload:[B

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 48
    invoke-super {p0, v0}, Lcom/android/server/ranging/oob/packets/Configuration;->toBytes(Ljava/nio/ByteBuffer;)[B

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 66
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{ payload="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/UnknownConfiguration;->payload:[B

    .line 67
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/UnknownConfiguration;->fieldWidth()I

    move-result v1

    .line 66
    invoke-super {p0, v0, v1}, Lcom/android/server/ranging/oob/packets/Configuration;->toString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public width()I
    .registers 2

    .line 53
    invoke-super {p0}, Lcom/android/server/ranging/oob/packets/Configuration;->width()I

    move-result v0

    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/UnknownConfiguration;->fieldWidth()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method
