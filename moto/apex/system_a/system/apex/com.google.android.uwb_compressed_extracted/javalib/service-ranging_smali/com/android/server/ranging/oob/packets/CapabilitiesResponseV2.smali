.class public final Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;
.super Lcom/android/server/ranging/oob/packets/OobMessage;
.source "CapabilitiesResponseV2.java"


# instance fields
.field protected final capabilities:[Lcom/android/server/ranging/oob/packets/Capabilities;

.field protected final deviceType:Lcom/android/server/ranging/oob/packets/DeviceType;

.field protected final supportedTechnologies:Lcom/android/server/ranging/oob/packets/TechnologySet;

.field protected final supportedTransitioning:Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;


# direct methods
.method public static synthetic $r8$lambda$TChOQkBI97o9DLv6i5DmjLYxatg(Lcom/android/server/ranging/oob/packets/Capabilities;)I
    .registers 1

    .line 80
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/Capabilities;->width()I

    move-result p0

    return p0
.end method

.method private constructor <init>(Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;)V
    .registers 3

    .line 20
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/OobMessage;-><init>(Lcom/android/server/ranging/oob/packets/OobMessage$Builder;)V

    .line 21
    iget-object v0, p1, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;->supportedTechnologies:Lcom/android/server/ranging/oob/packets/TechnologySet;

    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;->supportedTechnologies:Lcom/android/server/ranging/oob/packets/TechnologySet;

    .line 22
    iget-object v0, p1, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;->capabilities:[Lcom/android/server/ranging/oob/packets/Capabilities;

    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;->capabilities:[Lcom/android/server/ranging/oob/packets/Capabilities;

    .line 23
    iget-object v0, p1, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;->supportedTransitioning:Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;

    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;->supportedTransitioning:Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;

    .line 24
    iget-object p1, p1, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;->deviceType:Lcom/android/server/ranging/oob/packets/DeviceType;

    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;->deviceType:Lcom/android/server/ranging/oob/packets/DeviceType;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;-><init>(Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;)V

    return-void
.end method

.method private final fieldWidth()I
    .registers 2

    .line 80
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;->capabilities:[Lcom/android/server/ranging/oob/packets/Capabilities;

    invoke-static {p0}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/stream/IntStream;->sum()I

    move-result p0

    add-int/lit8 p0, p0, 0x5

    return p0
.end method

.method protected static fromPayload(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/OobMessage$Builder;
    .registers 5

    .line 42
    new-instance v0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;

    invoke-direct {v0}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;-><init>()V

    .line 44
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/ranging/oob/packets/TechnologySet;->fromBytes(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/TechnologySet;

    move-result-object v1

    .line 45
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;->setSupportedTechnologies(Lcom/android/server/ranging/oob/packets/TechnologySet;)Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;

    .line 46
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/TechnologySet;->width()I

    move-result v1

    add-int/2addr v2, v1

    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 47
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    add-int/lit8 v1, v1, -0x5

    .line 48
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    :goto_2d
    if-eqz v1, :cond_3c

    .line 50
    invoke-static {p0}, Lcom/android/server/ranging/oob/packets/Capabilities;->fromBytes(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/Capabilities;

    move-result-object v3

    .line 51
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 52
    invoke-virtual {v3}, Lcom/android/server/ranging/oob/packets/Capabilities;->width()I

    move-result v3

    sub-int/2addr v1, v3

    goto :goto_2d

    :cond_3c
    const/4 v1, 0x0

    .line 54
    new-array v1, v1, [Lcom/android/server/ranging/oob/packets/Capabilities;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/server/ranging/oob/packets/Capabilities;

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;->setCapabilities([Lcom/android/server/ranging/oob/packets/Capabilities;)Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;

    .line 55
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    .line 56
    invoke-static {v1}, Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;->fromByte(B)Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;->setSupportedTransitioning(Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;)Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;

    .line 57
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p0

    .line 58
    invoke-static {p0}, Lcom/android/server/ranging/oob/packets/DeviceType;->fromShort(S)Lcom/android/server/ranging/oob/packets/DeviceType;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;->setDeviceType(Lcom/android/server/ranging/oob/packets/DeviceType;)Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2$Builder;

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 122
    :cond_4
    instance-of v1, p1, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;

    const/4 v2, 0x0

    if-eqz v1, :cond_3a

    check-cast p1, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;

    .line 123
    invoke-super {p0, p1}, Lcom/android/server/ranging/oob/packets/OobMessage;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3a

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;->supportedTechnologies:Lcom/android/server/ranging/oob/packets/TechnologySet;

    iget-object v3, p1, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;->supportedTechnologies:Lcom/android/server/ranging/oob/packets/TechnologySet;

    .line 124
    invoke-virtual {v1, v3}, Lcom/android/server/ranging/oob/packets/TechnologySet;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3a

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;->capabilities:[Lcom/android/server/ranging/oob/packets/Capabilities;

    iget-object v3, p1, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;->capabilities:[Lcom/android/server/ranging/oob/packets/Capabilities;

    .line 125
    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3a

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;->supportedTransitioning:Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;

    iget-object v3, p1, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;->supportedTransitioning:Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;

    .line 126
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3a

    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;->deviceType:Lcom/android/server/ranging/oob/packets/DeviceType;

    iget-object p1, p1, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;->deviceType:Lcom/android/server/ranging/oob/packets/DeviceType;

    .line 127
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3a

    return v0

    :cond_3a
    return v2
.end method

.method public getCapabilities()[Lcom/android/server/ranging/oob/packets/Capabilities;
    .registers 1

    .line 88
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;->capabilities:[Lcom/android/server/ranging/oob/packets/Capabilities;

    return-object p0
.end method

.method public getDeviceType()Lcom/android/server/ranging/oob/packets/DeviceType;
    .registers 1

    .line 96
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;->deviceType:Lcom/android/server/ranging/oob/packets/DeviceType;

    return-object p0
.end method

.method public getSupportedTransitioning()Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;
    .registers 1

    .line 92
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;->supportedTransitioning:Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;

    return-object p0
.end method

.method public hashCode()I
    .registers 3

    .line 132
    invoke-super {p0}, Lcom/android/server/ranging/oob/packets/OobMessage;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 133
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;->supportedTechnologies:Lcom/android/server/ranging/oob/packets/TechnologySet;

    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/TechnologySet;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 134
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;->capabilities:[Lcom/android/server/ranging/oob/packets/Capabilities;

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 135
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;->supportedTransitioning:Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 136
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;->deviceType:Lcom/android/server/ranging/oob/packets/DeviceType;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toBytes()[B
    .registers 5

    .line 64
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;->fieldWidth()I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 65
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;->supportedTechnologies:Lcom/android/server/ranging/oob/packets/TechnologySet;

    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/TechnologySet;->toBytes()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    .line 66
    :goto_18
    iget-object v2, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;->capabilities:[Lcom/android/server/ranging/oob/packets/Capabilities;

    array-length v3, v2

    if-ge v1, v3, :cond_29

    .line 67
    aget-object v2, v2, v1

    invoke-virtual {v2}, Lcom/android/server/ranging/oob/packets/Capabilities;->toBytes()[B

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_18

    .line 69
    :cond_29
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;->supportedTransitioning:Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;

    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;->toByte()B

    move-result v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 70
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;->deviceType:Lcom/android/server/ranging/oob/packets/DeviceType;

    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/DeviceType;->toShort()S

    move-result v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 71
    invoke-super {p0, v0}, Lcom/android/server/ranging/oob/packets/OobMessage;->toBytes(Ljava/nio/ByteBuffer;)[B

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 101
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{ supportedTechnologies="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;->supportedTechnologies:Lcom/android/server/ranging/oob/packets/TechnologySet;

    .line 104
    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/TechnologySet;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", capabilities="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;->capabilities:[Lcom/android/server/ranging/oob/packets/Capabilities;

    .line 107
    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", supportedTransitioning[8]="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;->supportedTransitioning:Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;

    .line 110
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", deviceType[16]="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;->deviceType:Lcom/android/server/ranging/oob/packets/DeviceType;

    .line 113
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 116
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;->fieldWidth()I

    move-result v1

    .line 101
    invoke-super {p0, v0, v1}, Lcom/android/server/ranging/oob/packets/OobMessage;->toString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
