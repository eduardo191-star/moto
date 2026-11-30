.class public Lcom/android/server/wifi/hotspot2/anqp/ProtocolPortTuple;
.super Ljava/lang/Object;
.source "ProtocolPortTuple.java"


# static fields
.field public static final RAW_BYTE_SIZE:I = 0x4


# instance fields
.field private final mPort:I

.field private final mProtocol:I

.field private final mStatus:I


# direct methods
.method public constructor <init>(III)V
    .registers 4

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput p1, p0, Lcom/android/server/wifi/hotspot2/anqp/ProtocolPortTuple;->mProtocol:I

    .line 53
    iput p2, p0, Lcom/android/server/wifi/hotspot2/anqp/ProtocolPortTuple;->mPort:I

    .line 54
    iput p3, p0, Lcom/android/server/wifi/hotspot2/anqp/ProtocolPortTuple;->mStatus:I

    return-void
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/ProtocolPortTuple;
    .registers 4

    .line 65
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    .line 66
    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    const/4 v2, 0x2

    invoke-static {p0, v1, v2}, Lcom/android/server/wifi/ByteBufferReader;->readInteger(Ljava/nio/ByteBuffer;Ljava/nio/ByteOrder;I)J

    move-result-wide v1

    long-to-int v1, v1

    const v2, 0xffff

    and-int/2addr v1, v2

    .line 68
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p0

    and-int/lit16 p0, p0, 0xff

    .line 69
    new-instance v2, Lcom/android/server/wifi/hotspot2/anqp/ProtocolPortTuple;

    invoke-direct {v2, v0, v1, p0}, Lcom/android/server/wifi/hotspot2/anqp/ProtocolPortTuple;-><init>(III)V

    return-object v2
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 89
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/hotspot2/anqp/ProtocolPortTuple;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 92
    :cond_a
    check-cast p1, Lcom/android/server/wifi/hotspot2/anqp/ProtocolPortTuple;

    .line 93
    iget v1, p0, Lcom/android/server/wifi/hotspot2/anqp/ProtocolPortTuple;->mProtocol:I

    iget v3, p1, Lcom/android/server/wifi/hotspot2/anqp/ProtocolPortTuple;->mProtocol:I

    if-ne v1, v3, :cond_1f

    iget v1, p0, Lcom/android/server/wifi/hotspot2/anqp/ProtocolPortTuple;->mPort:I

    iget v3, p1, Lcom/android/server/wifi/hotspot2/anqp/ProtocolPortTuple;->mPort:I

    if-ne v1, v3, :cond_1f

    iget p0, p0, Lcom/android/server/wifi/hotspot2/anqp/ProtocolPortTuple;->mStatus:I

    iget p1, p1, Lcom/android/server/wifi/hotspot2/anqp/ProtocolPortTuple;->mStatus:I

    if-ne p0, p1, :cond_1f

    return v0

    :cond_1f
    return v2
.end method

.method public hashCode()I
    .registers 3

    .line 100
    iget v0, p0, Lcom/android/server/wifi/hotspot2/anqp/ProtocolPortTuple;->mProtocol:I

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/android/server/wifi/hotspot2/anqp/ProtocolPortTuple;->mPort:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget p0, p0, Lcom/android/server/wifi/hotspot2/anqp/ProtocolPortTuple;->mStatus:I

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 105
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ProtocolTuple{mProtocol="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/hotspot2/anqp/ProtocolPortTuple;->mProtocol:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mPort="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/hotspot2/anqp/ProtocolPortTuple;->mPort:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mStatus="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/wifi/hotspot2/anqp/ProtocolPortTuple;->mStatus:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
