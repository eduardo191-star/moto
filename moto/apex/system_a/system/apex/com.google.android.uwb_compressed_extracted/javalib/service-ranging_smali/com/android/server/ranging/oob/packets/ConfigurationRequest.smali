.class public final Lcom/android/server/ranging/oob/packets/ConfigurationRequest;
.super Lcom/android/server/ranging/oob/packets/OobMessage;
.source "ConfigurationRequest.java"


# instance fields
.field protected final configs:[Lcom/android/server/ranging/oob/packets/Configuration;

.field protected final technologiesToConfigure:Lcom/android/server/ranging/oob/packets/TechnologySet;

.field protected final technologiesToStart:Lcom/android/server/ranging/oob/packets/TechnologySet;


# direct methods
.method public static synthetic $r8$lambda$RKAulYoOJcEAPSOOq3qqb7KAx4Y(Lcom/android/server/ranging/oob/packets/Configuration;)I
    .registers 1

    .line 77
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/Configuration;->width()I

    move-result p0

    return p0
.end method

.method private constructor <init>(Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;)V
    .registers 3

    .line 19
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/OobMessage;-><init>(Lcom/android/server/ranging/oob/packets/OobMessage$Builder;)V

    .line 20
    iget-object v0, p1, Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;->technologiesToConfigure:Lcom/android/server/ranging/oob/packets/TechnologySet;

    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/ConfigurationRequest;->technologiesToConfigure:Lcom/android/server/ranging/oob/packets/TechnologySet;

    .line 21
    iget-object v0, p1, Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;->technologiesToStart:Lcom/android/server/ranging/oob/packets/TechnologySet;

    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/ConfigurationRequest;->technologiesToStart:Lcom/android/server/ranging/oob/packets/TechnologySet;

    .line 22
    iget-object p1, p1, Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;->configs:[Lcom/android/server/ranging/oob/packets/Configuration;

    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/ConfigurationRequest;->configs:[Lcom/android/server/ranging/oob/packets/Configuration;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;Lcom/android/server/ranging/oob/packets/ConfigurationRequest-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/ConfigurationRequest;-><init>(Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;)V

    return-void
.end method

.method private final fieldWidth()I
    .registers 2

    .line 77
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/ConfigurationRequest;->configs:[Lcom/android/server/ranging/oob/packets/Configuration;

    invoke-static {p0}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/android/server/ranging/oob/packets/ConfigurationRequest$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/server/ranging/oob/packets/ConfigurationRequest$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/stream/IntStream;->sum()I

    move-result p0

    add-int/lit8 p0, p0, 0x4

    return p0
.end method

.method protected static fromPayload(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/OobMessage$Builder;
    .registers 5

    .line 40
    new-instance v0, Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;

    invoke-direct {v0}, Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;-><init>()V

    .line 42
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/ranging/oob/packets/TechnologySet;->fromBytes(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/TechnologySet;

    move-result-object v1

    .line 43
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;->setTechnologiesToConfigure(Lcom/android/server/ranging/oob/packets/TechnologySet;)Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;

    .line 44
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v3

    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/TechnologySet;->width()I

    move-result v1

    add-int/2addr v3, v1

    invoke-virtual {p0, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 46
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/ranging/oob/packets/TechnologySet;->fromBytes(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/TechnologySet;

    move-result-object v1

    .line 47
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;->setTechnologiesToStart(Lcom/android/server/ranging/oob/packets/TechnologySet;)Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;

    .line 48
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/TechnologySet;->width()I

    move-result v1

    add-int/2addr v2, v1

    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 49
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    add-int/lit8 v1, v1, -0x4

    .line 50
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    :goto_48
    if-eqz v1, :cond_57

    .line 52
    invoke-static {p0}, Lcom/android/server/ranging/oob/packets/Configuration;->fromBytes(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/Configuration;

    move-result-object v3

    .line 53
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 54
    invoke-virtual {v3}, Lcom/android/server/ranging/oob/packets/Configuration;->width()I

    move-result v3

    sub-int/2addr v1, v3

    goto :goto_48

    :cond_57
    const/4 p0, 0x0

    .line 56
    new-array p0, p0, [Lcom/android/server/ranging/oob/packets/Configuration;

    invoke-virtual {v2, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/android/server/ranging/oob/packets/Configuration;

    invoke-virtual {v0, p0}, Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;->setConfigs([Lcom/android/server/ranging/oob/packets/Configuration;)Lcom/android/server/ranging/oob/packets/ConfigurationRequest$Builder;

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 112
    :cond_4
    instance-of v1, p1, Lcom/android/server/ranging/oob/packets/ConfigurationRequest;

    const/4 v2, 0x0

    if-eqz v1, :cond_30

    check-cast p1, Lcom/android/server/ranging/oob/packets/ConfigurationRequest;

    .line 113
    invoke-super {p0, p1}, Lcom/android/server/ranging/oob/packets/OobMessage;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_30

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/ConfigurationRequest;->technologiesToConfigure:Lcom/android/server/ranging/oob/packets/TechnologySet;

    iget-object v3, p1, Lcom/android/server/ranging/oob/packets/ConfigurationRequest;->technologiesToConfigure:Lcom/android/server/ranging/oob/packets/TechnologySet;

    .line 114
    invoke-virtual {v1, v3}, Lcom/android/server/ranging/oob/packets/TechnologySet;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_30

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/ConfigurationRequest;->technologiesToStart:Lcom/android/server/ranging/oob/packets/TechnologySet;

    iget-object v3, p1, Lcom/android/server/ranging/oob/packets/ConfigurationRequest;->technologiesToStart:Lcom/android/server/ranging/oob/packets/TechnologySet;

    .line 115
    invoke-virtual {v1, v3}, Lcom/android/server/ranging/oob/packets/TechnologySet;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_30

    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/ConfigurationRequest;->configs:[Lcom/android/server/ranging/oob/packets/Configuration;

    iget-object p1, p1, Lcom/android/server/ranging/oob/packets/ConfigurationRequest;->configs:[Lcom/android/server/ranging/oob/packets/Configuration;

    .line 116
    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_30

    return v0

    :cond_30
    return v2
.end method

.method public getConfigs()[Lcom/android/server/ranging/oob/packets/Configuration;
    .registers 1

    .line 89
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/ConfigurationRequest;->configs:[Lcom/android/server/ranging/oob/packets/Configuration;

    return-object p0
.end method

.method public hashCode()I
    .registers 3

    .line 121
    invoke-super {p0}, Lcom/android/server/ranging/oob/packets/OobMessage;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 122
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/ConfigurationRequest;->technologiesToConfigure:Lcom/android/server/ranging/oob/packets/TechnologySet;

    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/TechnologySet;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 123
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/ConfigurationRequest;->technologiesToStart:Lcom/android/server/ranging/oob/packets/TechnologySet;

    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/TechnologySet;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 124
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/ConfigurationRequest;->configs:[Lcom/android/server/ranging/oob/packets/Configuration;

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toBytes()[B
    .registers 5

    .line 62
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/ConfigurationRequest;->fieldWidth()I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 63
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/ConfigurationRequest;->technologiesToConfigure:Lcom/android/server/ranging/oob/packets/TechnologySet;

    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/TechnologySet;->toBytes()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 64
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/ConfigurationRequest;->technologiesToStart:Lcom/android/server/ranging/oob/packets/TechnologySet;

    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/TechnologySet;->toBytes()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    .line 65
    :goto_21
    iget-object v2, p0, Lcom/android/server/ranging/oob/packets/ConfigurationRequest;->configs:[Lcom/android/server/ranging/oob/packets/Configuration;

    array-length v3, v2

    if-ge v1, v3, :cond_32

    .line 66
    aget-object v2, v2, v1

    invoke-virtual {v2}, Lcom/android/server/ranging/oob/packets/Configuration;->toBytes()[B

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_21

    .line 68
    :cond_32
    invoke-super {p0, v0}, Lcom/android/server/ranging/oob/packets/OobMessage;->toBytes(Ljava/nio/ByteBuffer;)[B

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{ technologiesToConfigure="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/ConfigurationRequest;->technologiesToConfigure:Lcom/android/server/ranging/oob/packets/TechnologySet;

    .line 97
    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/TechnologySet;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", technologiesToStart="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/ConfigurationRequest;->technologiesToStart:Lcom/android/server/ranging/oob/packets/TechnologySet;

    .line 100
    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/TechnologySet;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", configs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/ConfigurationRequest;->configs:[Lcom/android/server/ranging/oob/packets/Configuration;

    .line 103
    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 106
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/ConfigurationRequest;->fieldWidth()I

    move-result v1

    .line 94
    invoke-super {p0, v0, v1}, Lcom/android/server/ranging/oob/packets/OobMessage;->toString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
