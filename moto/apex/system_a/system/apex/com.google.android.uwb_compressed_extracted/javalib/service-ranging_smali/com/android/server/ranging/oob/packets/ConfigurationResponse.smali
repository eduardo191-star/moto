.class public final Lcom/android/server/ranging/oob/packets/ConfigurationResponse;
.super Lcom/android/server/ranging/oob/packets/OobMessage;
.source "ConfigurationResponse.java"


# instance fields
.field protected final configuredTechnologies:Lcom/android/server/ranging/oob/packets/TechnologySet;


# direct methods
.method private constructor <init>(Lcom/android/server/ranging/oob/packets/ConfigurationResponse$Builder;)V
    .registers 2

    .line 15
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/OobMessage;-><init>(Lcom/android/server/ranging/oob/packets/OobMessage$Builder;)V

    .line 16
    iget-object p1, p1, Lcom/android/server/ranging/oob/packets/ConfigurationResponse$Builder;->configuredTechnologies:Lcom/android/server/ranging/oob/packets/TechnologySet;

    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/ConfigurationResponse;->configuredTechnologies:Lcom/android/server/ranging/oob/packets/TechnologySet;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/ranging/oob/packets/ConfigurationResponse$Builder;Lcom/android/server/ranging/oob/packets/ConfigurationResponse-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/ConfigurationResponse;-><init>(Lcom/android/server/ranging/oob/packets/ConfigurationResponse$Builder;)V

    return-void
.end method

.method private final fieldWidth()I
    .registers 1

    .line 0
    const/4 p0, 0x2

    return p0
.end method

.method protected static fromPayload(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/OobMessage$Builder;
    .registers 4

    .line 34
    new-instance v0, Lcom/android/server/ranging/oob/packets/ConfigurationResponse$Builder;

    invoke-direct {v0}, Lcom/android/server/ranging/oob/packets/ConfigurationResponse$Builder;-><init>()V

    .line 36
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/ranging/oob/packets/TechnologySet;->fromBytes(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/TechnologySet;

    move-result-object v1

    .line 37
    invoke-virtual {v0, v1}, Lcom/android/server/ranging/oob/packets/ConfigurationResponse$Builder;->setConfiguredTechnologies(Lcom/android/server/ranging/oob/packets/TechnologySet;)Lcom/android/server/ranging/oob/packets/ConfigurationResponse$Builder;

    .line 38
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/TechnologySet;->width()I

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

    .line 72
    :cond_4
    instance-of v1, p1, Lcom/android/server/ranging/oob/packets/ConfigurationResponse;

    const/4 v2, 0x0

    if-eqz v1, :cond_1c

    check-cast p1, Lcom/android/server/ranging/oob/packets/ConfigurationResponse;

    .line 73
    invoke-super {p0, p1}, Lcom/android/server/ranging/oob/packets/OobMessage;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c

    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/ConfigurationResponse;->configuredTechnologies:Lcom/android/server/ranging/oob/packets/TechnologySet;

    iget-object p1, p1, Lcom/android/server/ranging/oob/packets/ConfigurationResponse;->configuredTechnologies:Lcom/android/server/ranging/oob/packets/TechnologySet;

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/oob/packets/TechnologySet;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1c

    return v0

    :cond_1c
    return v2
.end method

.method public hashCode()I
    .registers 2

    .line 78
    invoke-super {p0}, Lcom/android/server/ranging/oob/packets/OobMessage;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 79
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/ConfigurationResponse;->configuredTechnologies:Lcom/android/server/ranging/oob/packets/TechnologySet;

    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/TechnologySet;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toBytes()[B
    .registers 3

    .line 44
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/ConfigurationResponse;->fieldWidth()I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 45
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/ConfigurationResponse;->configuredTechnologies:Lcom/android/server/ranging/oob/packets/TechnologySet;

    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/TechnologySet;->toBytes()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 46
    invoke-super {p0, v0}, Lcom/android/server/ranging/oob/packets/OobMessage;->toBytes(Ljava/nio/ByteBuffer;)[B

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 64
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{ configuredTechnologies="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/ConfigurationResponse;->configuredTechnologies:Lcom/android/server/ranging/oob/packets/TechnologySet;

    .line 65
    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/TechnologySet;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 66
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/ConfigurationResponse;->fieldWidth()I

    move-result v1

    .line 64
    invoke-super {p0, v0, v1}, Lcom/android/server/ranging/oob/packets/OobMessage;->toString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
