.class public abstract Lcom/android/server/ranging/oob/packets/OobMessage;
.super Ljava/lang/Object;
.source "OobMessage.java"


# instance fields
.field protected final id:Lcom/android/server/ranging/oob/packets/MessageId;

.field protected final version:Lcom/android/server/ranging/oob/packets/Version;


# direct methods
.method protected constructor <init>(Lcom/android/server/ranging/oob/packets/OobMessage$Builder;)V
    .registers 3

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iget-object v0, p1, Lcom/android/server/ranging/oob/packets/OobMessage$Builder;->version:Lcom/android/server/ranging/oob/packets/Version;

    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/OobMessage;->version:Lcom/android/server/ranging/oob/packets/Version;

    .line 26
    iget-object p1, p1, Lcom/android/server/ranging/oob/packets/OobMessage$Builder;->id:Lcom/android/server/ranging/oob/packets/MessageId;

    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/OobMessage;->id:Lcom/android/server/ranging/oob/packets/MessageId;

    return-void
.end method

.method private final fieldWidth()I
    .registers 1

    .line 0
    const/4 p0, 0x2

    return p0
.end method

.method protected static fromBytes(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/OobMessage;
    .registers 7

    .line 34
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    .line 35
    invoke-static {v0}, Lcom/android/server/ranging/oob/packets/Version;->fromByte(B)Lcom/android/server/ranging/oob/packets/Version;

    move-result-object v0

    .line 36
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    .line 37
    invoke-static {v1}, Lcom/android/server/ranging/oob/packets/MessageId;->fromByte(B)Lcom/android/server/ranging/oob/packets/MessageId;

    move-result-object v1

    .line 39
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v3

    const/4 v4, 0x2

    sub-int/2addr v3, v4

    invoke-virtual {p0, v2, v3}, Ljava/nio/ByteBuffer;->slice(II)Ljava/nio/ByteBuffer;

    move-result-object v2

    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 40
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v3

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->limit()I

    move-result v5

    add-int/2addr v3, v5

    invoke-virtual {p0, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 42
    sget-object p0, Lcom/android/server/ranging/oob/packets/MessageId;->CapabilitiesRequest:Lcom/android/server/ranging/oob/packets/MessageId$CapabilitiesRequest;

    invoke-virtual {v1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_44

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->limit()I

    move-result p0

    if-ne p0, v4, :cond_44

    .line 43
    invoke-static {v2}, Lcom/android/server/ranging/oob/packets/CapabilitiesRequest;->fromPayload(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/OobMessage$Builder;

    move-result-object p0

    goto/16 :goto_c5

    .line 44
    :cond_44
    sget-object p0, Lcom/android/server/ranging/oob/packets/Version;->V1:Lcom/android/server/ranging/oob/packets/Version$V1;

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5a

    sget-object p0, Lcom/android/server/ranging/oob/packets/MessageId;->CapabilitiesResponse:Lcom/android/server/ranging/oob/packets/MessageId$CapabilitiesResponse;

    invoke-virtual {v1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5a

    .line 45
    invoke-static {v2}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV1;->fromPayload(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/OobMessage$Builder;

    move-result-object p0

    goto/16 :goto_c5

    .line 46
    :cond_5a
    sget-object p0, Lcom/android/server/ranging/oob/packets/MessageId;->CapabilitiesResponse:Lcom/android/server/ranging/oob/packets/MessageId$CapabilitiesResponse;

    invoke-virtual {v1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_67

    .line 47
    invoke-static {v2}, Lcom/android/server/ranging/oob/packets/CapabilitiesResponseV2;->fromPayload(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/OobMessage$Builder;

    move-result-object p0

    goto :goto_c5

    .line 48
    :cond_67
    sget-object p0, Lcom/android/server/ranging/oob/packets/MessageId;->ConfigurationRequest:Lcom/android/server/ranging/oob/packets/MessageId$ConfigurationRequest;

    invoke-virtual {v1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_74

    .line 49
    invoke-static {v2}, Lcom/android/server/ranging/oob/packets/ConfigurationRequest;->fromPayload(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/OobMessage$Builder;

    move-result-object p0

    goto :goto_c5

    .line 50
    :cond_74
    sget-object p0, Lcom/android/server/ranging/oob/packets/MessageId;->ConfigurationResponse:Lcom/android/server/ranging/oob/packets/MessageId$ConfigurationResponse;

    invoke-virtual {v1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_87

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->limit()I

    move-result p0

    if-ne p0, v4, :cond_87

    .line 51
    invoke-static {v2}, Lcom/android/server/ranging/oob/packets/ConfigurationResponse;->fromPayload(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/OobMessage$Builder;

    move-result-object p0

    goto :goto_c5

    .line 52
    :cond_87
    sget-object p0, Lcom/android/server/ranging/oob/packets/MessageId;->StopRequest:Lcom/android/server/ranging/oob/packets/MessageId$StopRequest;

    invoke-virtual {v1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9a

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->limit()I

    move-result p0

    if-ne p0, v4, :cond_9a

    .line 53
    invoke-static {v2}, Lcom/android/server/ranging/oob/packets/StopRequest;->fromPayload(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/OobMessage$Builder;

    move-result-object p0

    goto :goto_c5

    .line 54
    :cond_9a
    sget-object p0, Lcom/android/server/ranging/oob/packets/MessageId;->StopResponse:Lcom/android/server/ranging/oob/packets/MessageId$StopResponse;

    invoke-virtual {v1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_ad

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->limit()I

    move-result p0

    if-ne p0, v4, :cond_ad

    .line 55
    invoke-static {v2}, Lcom/android/server/ranging/oob/packets/StopResponse;->fromPayload(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/OobMessage$Builder;

    move-result-object p0

    goto :goto_c5

    .line 56
    :cond_ad
    sget-object p0, Lcom/android/server/ranging/oob/packets/MessageId;->MotionNotification:Lcom/android/server/ranging/oob/packets/MessageId$MotionNotification;

    invoke-virtual {v1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c1

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->limit()I

    move-result p0

    const/4 v3, 0x1

    if-ne p0, v3, :cond_c1

    .line 57
    invoke-static {v2}, Lcom/android/server/ranging/oob/packets/MotionNotification;->fromPayload(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/OobMessage$Builder;

    move-result-object p0

    goto :goto_c5

    .line 59
    :cond_c1
    invoke-static {v2}, Lcom/android/server/ranging/oob/packets/UnknownOobMessage;->fromPayload(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/OobMessage$Builder;

    move-result-object p0

    .line 61
    :goto_c5
    iput-object v0, p0, Lcom/android/server/ranging/oob/packets/OobMessage$Builder;->version:Lcom/android/server/ranging/oob/packets/Version;

    .line 62
    iput-object v1, p0, Lcom/android/server/ranging/oob/packets/OobMessage$Builder;->id:Lcom/android/server/ranging/oob/packets/MessageId;

    .line 63
    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/OobMessage$Builder;->build()Lcom/android/server/ranging/oob/packets/OobMessage;

    move-result-object p0

    return-object p0
.end method

.method public static fromBytes([B)Lcom/android/server/ranging/oob/packets/OobMessage;
    .registers 2

    .line 30
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/ranging/oob/packets/OobMessage;->fromBytes(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/OobMessage;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 111
    :cond_4
    instance-of v1, p1, Lcom/android/server/ranging/oob/packets/OobMessage;

    const/4 v2, 0x0

    if-eqz v1, :cond_20

    check-cast p1, Lcom/android/server/ranging/oob/packets/OobMessage;

    .line 112
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/OobMessage;->version:Lcom/android/server/ranging/oob/packets/Version;

    iget-object v3, p1, Lcom/android/server/ranging/oob/packets/OobMessage;->version:Lcom/android/server/ranging/oob/packets/Version;

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20

    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/OobMessage;->id:Lcom/android/server/ranging/oob/packets/MessageId;

    iget-object p1, p1, Lcom/android/server/ranging/oob/packets/OobMessage;->id:Lcom/android/server/ranging/oob/packets/MessageId;

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_20

    return v0

    :cond_20
    return v2
.end method

.method public getId()Lcom/android/server/ranging/oob/packets/MessageId;
    .registers 1

    .line 91
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/OobMessage;->id:Lcom/android/server/ranging/oob/packets/MessageId;

    return-object p0
.end method

.method public getVersion()Lcom/android/server/ranging/oob/packets/Version;
    .registers 1

    .line 87
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/OobMessage;->version:Lcom/android/server/ranging/oob/packets/Version;

    return-object p0
.end method

.method public hashCode()I
    .registers 2

    .line 117
    iget-object v0, p0, Lcom/android/server/ranging/oob/packets/OobMessage;->version:Lcom/android/server/ranging/oob/packets/Version;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 118
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/OobMessage;->id:Lcom/android/server/ranging/oob/packets/MessageId;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public abstract toBytes()[B
.end method

.method protected toBytes(Ljava/nio/ByteBuffer;)[B
    .registers 4

    .line 69
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 71
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/OobMessage;->fieldWidth()I

    move-result v0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    add-int/2addr v0, v1

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 72
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/OobMessage;->version:Lcom/android/server/ranging/oob/packets/Version;

    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/Version;->toByte()B

    move-result v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 73
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/OobMessage;->id:Lcom/android/server/ranging/oob/packets/MessageId;

    invoke-virtual {p0}, Lcom/android/server/ranging/oob/packets/MessageId;->toByte()B

    move-result p0

    invoke-virtual {v0, p0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 74
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 75
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0
.end method

.method protected toString(Ljava/lang/String;I)Ljava/lang/String;
    .registers 4

    .line 95
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "OobMessage{ version[8]="

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/ranging/oob/packets/OobMessage;->version:Lcom/android/server/ranging/oob/packets/Version;

    .line 97
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", id[8]="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/OobMessage;->id:Lcom/android/server/ranging/oob/packets/MessageId;

    .line 100
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ", payload="

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ", }"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
