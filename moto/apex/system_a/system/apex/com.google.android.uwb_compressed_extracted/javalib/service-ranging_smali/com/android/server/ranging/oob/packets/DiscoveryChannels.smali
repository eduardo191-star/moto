.class public final Lcom/android/server/ranging/oob/packets/DiscoveryChannels;
.super Ljava/lang/Object;
.source "DiscoveryChannels.java"


# instance fields
.field protected final channel1:Z

.field protected final channel11:Z

.field protected final channel153:Z

.field protected final channel157:Z

.field protected final channel161:Z

.field protected final channel165:Z

.field protected final channel36:Z

.field protected final channel40:Z

.field protected final channel44:Z

.field protected final channel48:Z


# direct methods
.method private constructor <init>(Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;)V
    .registers 3

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iget-boolean v0, p1, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->channel1:Z

    iput-boolean v0, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel1:Z

    .line 25
    iget-boolean v0, p1, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->channel11:Z

    iput-boolean v0, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel11:Z

    .line 26
    iget-boolean v0, p1, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->channel36:Z

    iput-boolean v0, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel36:Z

    .line 27
    iget-boolean v0, p1, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->channel40:Z

    iput-boolean v0, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel40:Z

    .line 28
    iget-boolean v0, p1, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->channel44:Z

    iput-boolean v0, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel44:Z

    .line 29
    iget-boolean v0, p1, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->channel48:Z

    iput-boolean v0, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel48:Z

    .line 30
    iget-boolean v0, p1, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->channel153:Z

    iput-boolean v0, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel153:Z

    .line 31
    iget-boolean v0, p1, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->channel157:Z

    iput-boolean v0, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel157:Z

    .line 32
    iget-boolean v0, p1, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->channel161:Z

    iput-boolean v0, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel161:Z

    .line 33
    iget-boolean p1, p1, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->channel165:Z

    iput-boolean p1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel165:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;Lcom/android/server/ranging/oob/packets/DiscoveryChannels-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;-><init>(Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;)V

    return-void
.end method

.method private final fieldWidth()I
    .registers 1

    .line 0
    const/4 p0, 0x2

    return p0
.end method

.method protected static fromBytes(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/DiscoveryChannels;
    .registers 6

    .line 41
    new-instance v0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;

    invoke-direct {v0}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;-><init>()V

    .line 42
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    .line 43
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v2

    const/4 v3, 0x1

    and-int/2addr v2, v3

    int-to-byte v2, v2

    const/4 v4, 0x0

    if-eqz v2, :cond_15

    move v2, v3

    goto :goto_16

    :cond_15
    move v2, v4

    :goto_16
    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->setChannel1(Z)Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;

    .line 44
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v2

    ushr-int/2addr v2, v3

    and-int/2addr v2, v3

    int-to-byte v2, v2

    if-eqz v2, :cond_24

    move v2, v3

    goto :goto_25

    :cond_24
    move v2, v4

    :goto_25
    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->setChannel11(Z)Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;

    .line 45
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v2

    ushr-int/lit8 v2, v2, 0x2

    and-int/2addr v2, v3

    int-to-byte v2, v2

    if-eqz v2, :cond_34

    move v2, v3

    goto :goto_35

    :cond_34
    move v2, v4

    :goto_35
    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->setChannel36(Z)Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;

    .line 46
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v2

    ushr-int/lit8 v2, v2, 0x3

    and-int/2addr v2, v3

    int-to-byte v2, v2

    if-eqz v2, :cond_44

    move v2, v3

    goto :goto_45

    :cond_44
    move v2, v4

    :goto_45
    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->setChannel40(Z)Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;

    .line 47
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v2

    ushr-int/lit8 v2, v2, 0x4

    and-int/2addr v2, v3

    int-to-byte v2, v2

    if-eqz v2, :cond_54

    move v2, v3

    goto :goto_55

    :cond_54
    move v2, v4

    :goto_55
    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->setChannel44(Z)Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;

    .line 48
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v2

    ushr-int/lit8 v2, v2, 0x5

    and-int/2addr v2, v3

    int-to-byte v2, v2

    if-eqz v2, :cond_64

    move v2, v3

    goto :goto_65

    :cond_64
    move v2, v4

    :goto_65
    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->setChannel48(Z)Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;

    .line 49
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v2

    ushr-int/lit8 v2, v2, 0x6

    and-int/2addr v2, v3

    int-to-byte v2, v2

    if-eqz v2, :cond_74

    move v2, v3

    goto :goto_75

    :cond_74
    move v2, v4

    :goto_75
    invoke-virtual {v0, v2}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->setChannel153(Z)Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;

    .line 50
    invoke-static {v1}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v1

    ushr-int/lit8 v1, v1, 0x7

    and-int/2addr v1, v3

    int-to-byte v1, v1

    if-eqz v1, :cond_84

    move v1, v3

    goto :goto_85

    :cond_84
    move v1, v4

    :goto_85
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->setChannel157(Z)Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;

    .line 51
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p0

    .line 52
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result v1

    and-int/2addr v1, v3

    int-to-byte v1, v1

    if-eqz v1, :cond_96

    move v1, v3

    goto :goto_97

    :cond_96
    move v1, v4

    :goto_97
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->setChannel161(Z)Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;

    .line 53
    invoke-static {p0}, Ljava/lang/Byte;->toUnsignedInt(B)I

    move-result p0

    ushr-int/2addr p0, v3

    and-int/2addr p0, v3

    int-to-byte p0, p0

    if-eqz p0, :cond_a4

    goto :goto_a5

    :cond_a4
    move v3, v4

    :goto_a5
    invoke-virtual {v0, v3}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->setChannel165(Z)Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;

    .line 54
    invoke-virtual {v0}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels$Builder;->build()Lcom/android/server/ranging/oob/packets/DiscoveryChannels;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 163
    :cond_4
    instance-of v1, p1, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;

    const/4 v2, 0x0

    if-eqz v1, :cond_48

    check-cast p1, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;

    .line 164
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel1:Z

    iget-boolean v3, p1, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel1:Z

    if-ne v1, v3, :cond_48

    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel11:Z

    iget-boolean v3, p1, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel11:Z

    if-ne v1, v3, :cond_48

    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel36:Z

    iget-boolean v3, p1, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel36:Z

    if-ne v1, v3, :cond_48

    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel40:Z

    iget-boolean v3, p1, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel40:Z

    if-ne v1, v3, :cond_48

    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel44:Z

    iget-boolean v3, p1, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel44:Z

    if-ne v1, v3, :cond_48

    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel48:Z

    iget-boolean v3, p1, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel48:Z

    if-ne v1, v3, :cond_48

    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel153:Z

    iget-boolean v3, p1, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel153:Z

    if-ne v1, v3, :cond_48

    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel157:Z

    iget-boolean v3, p1, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel157:Z

    if-ne v1, v3, :cond_48

    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel161:Z

    iget-boolean v3, p1, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel161:Z

    if-ne v1, v3, :cond_48

    iget-boolean p0, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel165:Z

    iget-boolean p1, p1, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel165:Z

    if-ne p0, p1, :cond_48

    return v0

    :cond_48
    return v2
.end method

.method public getChannel1()Z
    .registers 1

    .line 82
    iget-boolean p0, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel1:Z

    return p0
.end method

.method public getChannel11()Z
    .registers 1

    .line 86
    iget-boolean p0, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel11:Z

    return p0
.end method

.method public getChannel153()Z
    .registers 1

    .line 106
    iget-boolean p0, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel153:Z

    return p0
.end method

.method public getChannel157()Z
    .registers 1

    .line 110
    iget-boolean p0, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel157:Z

    return p0
.end method

.method public getChannel161()Z
    .registers 1

    .line 114
    iget-boolean p0, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel161:Z

    return p0
.end method

.method public getChannel165()Z
    .registers 1

    .line 118
    iget-boolean p0, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel165:Z

    return p0
.end method

.method public getChannel36()Z
    .registers 1

    .line 90
    iget-boolean p0, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel36:Z

    return p0
.end method

.method public getChannel40()Z
    .registers 1

    .line 94
    iget-boolean p0, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel40:Z

    return p0
.end method

.method public getChannel44()Z
    .registers 1

    .line 98
    iget-boolean p0, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel44:Z

    return p0
.end method

.method public getChannel48()Z
    .registers 1

    .line 102
    iget-boolean p0, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel48:Z

    return p0
.end method

.method public hashCode()I
    .registers 3

    .line 178
    iget-boolean v0, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel1:Z

    invoke-static {v0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 179
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel11:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 180
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel36:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 181
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel40:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 182
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel44:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 183
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel48:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 184
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel153:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 185
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel157:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 186
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel161:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 187
    iget-boolean p0, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel165:Z

    invoke-static {p0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toBytes()[B
    .registers 4

    .line 58
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->fieldWidth()I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 61
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel1:Z

    .line 62
    iget-boolean v2, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel11:Z

    shl-int/lit8 v2, v2, 0x1

    or-int/2addr v1, v2

    .line 63
    iget-boolean v2, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel36:Z

    shl-int/lit8 v2, v2, 0x2

    or-int/2addr v1, v2

    .line 64
    iget-boolean v2, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel40:Z

    shl-int/lit8 v2, v2, 0x3

    or-int/2addr v1, v2

    .line 65
    iget-boolean v2, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel44:Z

    shl-int/lit8 v2, v2, 0x4

    or-int/2addr v1, v2

    .line 66
    iget-boolean v2, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel48:Z

    shl-int/lit8 v2, v2, 0x5

    or-int/2addr v1, v2

    .line 67
    iget-boolean v2, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel153:Z

    shl-int/lit8 v2, v2, 0x6

    or-int/2addr v1, v2

    .line 68
    iget-boolean v2, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel157:Z

    shl-int/lit8 v2, v2, 0x7

    or-int/2addr v1, v2

    int-to-byte v1, v1

    .line 59
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 69
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel161:Z

    iget-boolean p0, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel165:Z

    shl-int/lit8 p0, p0, 0x1

    or-int/2addr p0, v1

    int-to-byte p0, p0

    invoke-virtual {v0, p0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 70
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DiscoveryChannels{ channel1[1]="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 125
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel1:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", channel11[1]="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 128
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel11:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", channel36[1]="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 131
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel36:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", channel40[1]="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 134
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel40:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", channel44[1]="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 137
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel44:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", channel48[1]="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 140
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel48:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", channel153[1]="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 143
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel153:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", channel157[1]="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 146
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel157:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", channel161[1]="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 149
    iget-boolean v1, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel161:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", channel165[1]="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 152
    iget-boolean p0, p0, Lcom/android/server/ranging/oob/packets/DiscoveryChannels;->channel165:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ", reserved[6]=..., }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public width()I
    .registers 1

    .line 0
    const/4 p0, 0x2

    return p0
.end method
