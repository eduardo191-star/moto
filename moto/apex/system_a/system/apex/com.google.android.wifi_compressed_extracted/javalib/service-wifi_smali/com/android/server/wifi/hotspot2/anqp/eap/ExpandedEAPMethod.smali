.class public Lcom/android/server/wifi/hotspot2/anqp/eap/ExpandedEAPMethod;
.super Lcom/android/server/wifi/hotspot2/anqp/eap/AuthParam;
.source "ExpandedEAPMethod.java"


# instance fields
.field private final mVendorID:I

.field private final mVendorType:J


# direct methods
.method public constructor <init>(IIJ)V
    .registers 5

    .line 43
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/anqp/eap/AuthParam;-><init>(I)V

    .line 44
    iput p2, p0, Lcom/android/server/wifi/hotspot2/anqp/eap/ExpandedEAPMethod;->mVendorID:I

    .line 45
    iput-wide p3, p0, Lcom/android/server/wifi/hotspot2/anqp/eap/ExpandedEAPMethod;->mVendorType:J

    return-void
.end method

.method public static parse(Ljava/nio/ByteBuffer;IZ)Lcom/android/server/wifi/hotspot2/anqp/eap/ExpandedEAPMethod;
    .registers 5

    const/4 v0, 0x7

    if-ne p1, v0, :cond_1e

    .line 66
    sget-object p1, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    const/4 v0, 0x3

    invoke-static {p0, p1, v0}, Lcom/android/server/wifi/ByteBufferReader;->readInteger(Ljava/nio/ByteBuffer;Ljava/nio/ByteOrder;I)J

    move-result-wide v0

    long-to-int v0, v0

    const v1, 0xffffff

    and-int/2addr v0, v1

    const/4 v1, 0x4

    .line 68
    invoke-static {p0, p1, v1}, Lcom/android/server/wifi/ByteBufferReader;->readInteger(Ljava/nio/ByteBuffer;Ljava/nio/ByteOrder;I)J

    move-result-wide p0

    if-eqz p2, :cond_17

    goto :goto_18

    :cond_17
    const/4 v1, 0x1

    .line 73
    :goto_18
    new-instance p2, Lcom/android/server/wifi/hotspot2/anqp/eap/ExpandedEAPMethod;

    invoke-direct {p2, v1, v0, p0, p1}, Lcom/android/server/wifi/hotspot2/anqp/eap/ExpandedEAPMethod;-><init>(IIJ)V

    return-object p2

    .line 61
    :cond_1e
    const-string p0, "Invalid length value: "

    invoke-static {p0, p1}, Lcom/android/server/wifi/hotspot2/anqp/I18Name$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 7

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 89
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/hotspot2/anqp/eap/ExpandedEAPMethod;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 92
    :cond_a
    check-cast p1, Lcom/android/server/wifi/hotspot2/anqp/eap/ExpandedEAPMethod;

    .line 93
    iget v1, p0, Lcom/android/server/wifi/hotspot2/anqp/eap/ExpandedEAPMethod;->mVendorID:I

    iget v3, p1, Lcom/android/server/wifi/hotspot2/anqp/eap/ExpandedEAPMethod;->mVendorID:I

    if-ne v1, v3, :cond_1b

    iget-wide v3, p0, Lcom/android/server/wifi/hotspot2/anqp/eap/ExpandedEAPMethod;->mVendorType:J

    iget-wide p0, p1, Lcom/android/server/wifi/hotspot2/anqp/eap/ExpandedEAPMethod;->mVendorType:J

    cmp-long p0, v3, p0

    if-nez p0, :cond_1b

    return v0

    :cond_1b
    return v2
.end method

.method public hashCode()I
    .registers 4

    .line 98
    iget v0, p0, Lcom/android/server/wifi/hotspot2/anqp/eap/ExpandedEAPMethod;->mVendorID:I

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/android/server/wifi/hotspot2/anqp/eap/ExpandedEAPMethod;->mVendorType:J

    long-to-int p0, v1

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 103
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ExpandedEAPMethod{mVendorID="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/hotspot2/anqp/eap/ExpandedEAPMethod;->mVendorID:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " mVendorType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/wifi/hotspot2/anqp/eap/ExpandedEAPMethod;->mVendorType:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
