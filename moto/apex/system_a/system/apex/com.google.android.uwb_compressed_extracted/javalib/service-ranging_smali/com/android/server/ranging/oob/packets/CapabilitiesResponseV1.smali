.class public final Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1;
.super Lcom/android/server/ranging/oob/packets/OobMessage;
.source "CapabilitiesResponseV1.java"


# instance fields
.field protected final capabilities:[Lcom/android/server/ranging/oob/packets/Capabilities;

.field protected final supportedTechnologies:Lcom/android/server/ranging/oob/packets/TechnologySet;


# direct methods
.method public static synthetic $r8$lambda$OtXWCQgwZaonjmvScrgDJ4732zc(Lcom/android/server/ranging/oob/packets/Capabilities;)I
    .registers 1

    .line 70
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/Capabilities;->width()I

    move-result p0

    return p0
.end method

.method private constructor <init>(Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1$Builder;)V
    .registers 3

    .line 18
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/OobMessage;-><init>(Lcom/android/server/ranging/oob/packets/OobMessage$Builder;)V

    .line 19
    iget-object v0, p1, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1$Builder;->supportedTechnologies:Lcom/android/server/ranging/oob/packets/TechnologySet;

    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1;->supportedTechnologies:Lcom/android/server/ranging/oob/packets/TechnologySet;

    .line 20
    iget-object p1, p1, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1$Builder;->capabilities:[Lcom/android/server/ranging/oob/packets/Capabilities;

    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1;->capabilities:[Lcom/android/server/ranging/oob/packets/Capabilities;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1$Builder;Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1;-><init>(Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1$Builder;)V

    return-void
.end method

.method private final fieldWidth()I
    .registers 2

    .line 70
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1;->capabilities:[Lcom/android/server/ranging/oob/packets/Capabilities;

    invoke-static {p0}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/stream/IntStream;->sum()I

    move-result p0

    add-int/lit8 p0, p0, 0x2

    return p0
.end method

.method protected static fromPayload(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/OobMessage$Builder;
    .registers 5

    .line 38
    new-instance v0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1$Builder;

    invoke-direct {v0}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1$Builder;-><init>()V

    .line 40
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/ranging/oob/packets/TechnologySet;->fromBytes(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/TechnologySet;

    move-result-object v1

    .line 41
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1$Builder;->setSupportedTechnologies(Lcom/android/server/ranging/oob/packets/TechnologySet;)Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1$Builder;

    .line 42
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/TechnologySet;->width()I

    move-result v1

    add-int/2addr v2, v1

    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 43
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    add-int/lit8 v1, v1, -0x2

    .line 44
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    :goto_2d
    if-eqz v1, :cond_3c

    .line 46
    invoke-static {p0}, Lcom/android/server/ranging/oob/packets/Capabilities;->fromBytes(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/Capabilities;

    move-result-object v3

    .line 47
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 48
    invoke-virtual {v3}, Lcom/android/server/ranging/oob/packets/Capabilities;->width()I

    move-result v3

    sub-int/2addr v1, v3

    goto :goto_2d

    :cond_3c
    const/4 p0, 0x0

    .line 50
    new-array p0, p0, [Lcom/android/server/ranging/oob/packets/Capabilities;

    invoke-virtual {v2, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/android/server/ranging/oob/packets/Capabilities;

    invoke-virtual {v0, p0}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1$Builder;->setCapabilities([Lcom/android/server/ranging/oob/packets/Capabilities;)Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1$Builder;

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 98
    :cond_4
    instance-of v1, p1, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1;

    const/4 v2, 0x0

    if-eqz v1, :cond_26

    check-cast p1, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1;

    .line 99
    invoke-super {p0, p1}, Lcom/android/server/ranging/oob/packets/OobMessage;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_26

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1;->supportedTechnologies:Lcom/android/server/ranging/oob/packets/TechnologySet;

    iget-object v3, p1, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1;->supportedTechnologies:Lcom/android/server/ranging/oob/packets/TechnologySet;

    .line 100
    invoke-virtual {v1, v3}, Lcom/android/server/ranging/oob/packets/TechnologySet;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_26

    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1;->capabilities:[Lcom/android/server/ranging/oob/packets/Capabilities;

    iget-object p1, p1, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1;->capabilities:[Lcom/android/server/ranging/oob/packets/Capabilities;

    .line 101
    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_26

    return v0

    :cond_26
    return v2
.end method

.method public getCapabilities()[Lcom/android/server/ranging/oob/packets/Capabilities;
    .registers 1

    .line 78
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1;->capabilities:[Lcom/android/server/ranging/oob/packets/Capabilities;

    return-object p0
.end method

.method public hashCode()I
    .registers 3

    .line 106
    invoke-super {p0}, Lcom/android/server/ranging/oob/packets/OobMessage;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 107
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1;->supportedTechnologies:Lcom/android/server/ranging/oob/packets/TechnologySet;

    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/TechnologySet;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 108
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1;->capabilities:[Lcom/android/server/ranging/oob/packets/Capabilities;

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toBytes()[B
    .registers 5

    .line 56
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1;->fieldWidth()I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 57
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1;->supportedTechnologies:Lcom/android/server/ranging/oob/packets/TechnologySet;

    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/TechnologySet;->toBytes()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    .line 58
    :goto_18
    iget-object v2, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1;->capabilities:[Lcom/android/server/ranging/oob/packets/Capabilities;

    array-length v3, v2

    if-ge v1, v3, :cond_29

    .line 59
    aget-object v2, v2, v1

    invoke-virtual {v2}, Lcom/android/server/ranging/oob/packets/Capabilities;->toBytes()[B

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_18

    .line 61
    :cond_29
    invoke-super {p0, v0}, Lcom/android/server/ranging/oob/packets/OobMessage;->toBytes(Ljava/nio/ByteBuffer;)[B

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 83
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{ supportedTechnologies="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1;->supportedTechnologies:Lcom/android/server/ranging/oob/packets/TechnologySet;

    .line 86
    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/TechnologySet;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", capabilities="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1;->capabilities:[Lcom/android/server/ranging/oob/packets/Capabilities;

    .line 89
    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 92
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1;->fieldWidth()I

    move-result v1

    .line 83
    invoke-super {p0, v0, v1}, Lcom/android/server/ranging/oob/packets/OobMessage;->toString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
