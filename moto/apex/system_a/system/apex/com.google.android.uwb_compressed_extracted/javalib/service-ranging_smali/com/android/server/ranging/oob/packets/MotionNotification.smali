.class public final Lcom/android/server/ranging/oob/packets/MotionNotification;
.super Lcom/android/server/ranging/oob/packets/OobMessage;
.source "MotionNotification.java"


# instance fields
.field protected final motion:Lcom/android/server/ranging/oob/packets/Motion;


# direct methods
.method private constructor <init>(Lcom/android/server/ranging/oob/packets/MotionNotification$Builder;)V
    .registers 2

    .line 15
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/OobMessage;-><init>(Lcom/android/server/ranging/oob/packets/OobMessage$Builder;)V

    .line 16
    iget-object p1, p1, Lcom/android/server/ranging/oob/packets/MotionNotification$Builder;->motion:Lcom/android/server/ranging/oob/packets/Motion;

    iput-object p1, p0, Lcom/android/server/ranging/oob/packets/MotionNotification;->motion:Lcom/android/server/ranging/oob/packets/Motion;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/ranging/oob/packets/MotionNotification$Builder;Lcom/android/server/ranging/oob/packets/MotionNotification-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/packets/MotionNotification;-><init>(Lcom/android/server/ranging/oob/packets/MotionNotification$Builder;)V

    return-void
.end method

.method private final fieldWidth()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method protected static fromPayload(Ljava/nio/ByteBuffer;)Lcom/android/server/ranging/oob/packets/OobMessage$Builder;
    .registers 2

    .line 33
    new-instance v0, Lcom/android/server/ranging/oob/packets/MotionNotification$Builder;

    invoke-direct {v0}, Lcom/android/server/ranging/oob/packets/MotionNotification$Builder;-><init>()V

    .line 34
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p0

    .line 35
    invoke-static {p0}, Lcom/android/server/ranging/oob/packets/Motion;->fromByte(B)Lcom/android/server/ranging/oob/packets/Motion;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/server/ranging/oob/packets/MotionNotification$Builder;->setMotion(Lcom/android/server/ranging/oob/packets/Motion;)Lcom/android/server/ranging/oob/packets/MotionNotification$Builder;

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 67
    :cond_4
    instance-of v1, p1, Lcom/android/server/ranging/oob/packets/MotionNotification;

    const/4 v2, 0x0

    if-eqz v1, :cond_1c

    check-cast p1, Lcom/android/server/ranging/oob/packets/MotionNotification;

    .line 68
    invoke-super {p0, p1}, Lcom/android/server/ranging/oob/packets/OobMessage;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c

    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/MotionNotification;->motion:Lcom/android/server/ranging/oob/packets/Motion;

    iget-object p1, p1, Lcom/android/server/ranging/oob/packets/MotionNotification;->motion:Lcom/android/server/ranging/oob/packets/Motion;

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1c

    return v0

    :cond_1c
    return v2
.end method

.method public hashCode()I
    .registers 2

    .line 73
    invoke-super {p0}, Lcom/android/server/ranging/oob/packets/OobMessage;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 74
    iget-object p0, p0, Lcom/android/server/ranging/oob/packets/MotionNotification;->motion:Lcom/android/server/ranging/oob/packets/Motion;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toBytes()[B
    .registers 3

    .line 41
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/MotionNotification;->fieldWidth()I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 42
    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/MotionNotification;->motion:Lcom/android/server/ranging/oob/packets/Motion;

    invoke-virtual {v1}, Lcom/android/server/ranging/oob/packets/Motion;->toByte()B

    move-result v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 43
    invoke-super {p0, v0}, Lcom/android/server/ranging/oob/packets/OobMessage;->toBytes(Ljava/nio/ByteBuffer;)[B

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 61
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{ motion[8]="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/ranging/oob/packets/MotionNotification;->motion:Lcom/android/server/ranging/oob/packets/Motion;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/MotionNotification;->fieldWidth()I

    move-result v1

    invoke-super {p0, v0, v1}, Lcom/android/server/ranging/oob/packets/OobMessage;->toString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
