.class public Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;
.super Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;
.source "HSWanMetricsElement.java"


# static fields
.field public static final AT_CAPACITY_MASK:I = 0x8

.field public static final EXPECTED_BUFFER_SIZE:I = 0xd

.field public static final LINK_STATUS_MASK:I = 0x3

.field public static final SYMMETRIC_LINK_MASK:I = 0x4


# instance fields
.field private final mAtCapacity:Z

.field private final mDownlinkLoad:I

.field private final mDownlinkSpeed:J

.field private final mLMD:I

.field private final mStatus:I

.field private final mSymmetric:Z

.field private final mUplinkLoad:I

.field private final mUplinkSpeed:J


# direct methods
.method public constructor <init>(IZZJJIII)V
    .registers 12

    .line 71
    sget-object v0, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->HSWANMetrics:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;-><init>(Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;)V

    .line 72
    iput p1, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mStatus:I

    .line 73
    iput-boolean p2, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mSymmetric:Z

    .line 74
    iput-boolean p3, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mAtCapacity:Z

    .line 75
    iput-wide p4, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mDownlinkSpeed:J

    .line 76
    iput-wide p6, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mUplinkSpeed:J

    .line 77
    iput p8, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mDownlinkLoad:I

    .line 78
    iput p9, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mUplinkLoad:I

    .line 79
    iput p10, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mLMD:I

    return-void
.end method

.method public static parse(Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;
    .registers 13

    .line 91
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/16 v1, 0xd

    if-ne v0, v1, :cond_4d

    .line 95
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit8 v2, v0, 0x3

    and-int/lit8 v1, v0, 0x4

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_17

    move v1, v3

    move v3, v4

    goto :goto_18

    :cond_17
    move v1, v3

    :goto_18
    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_1d

    goto :goto_1e

    :cond_1d
    move v4, v1

    .line 99
    :goto_1e
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    const/4 v1, 0x4

    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/ByteBufferReader;->readInteger(Ljava/nio/ByteBuffer;Ljava/nio/ByteOrder;I)J

    move-result-wide v5

    const-wide v7, 0xffffffffL

    and-long/2addr v5, v7

    .line 101
    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/ByteBufferReader;->readInteger(Ljava/nio/ByteBuffer;Ljava/nio/ByteOrder;I)J

    move-result-wide v9

    and-long/2addr v7, v9

    .line 103
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v9, v1, 0xff

    .line 104
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/lit16 v10, v1, 0xff

    const/4 v1, 0x2

    .line 105
    invoke-static {p0, v0, v1}, Lcom/android/server/wifi/ByteBufferReader;->readInteger(Ljava/nio/ByteBuffer;Ljava/nio/ByteOrder;I)J

    move-result-wide v0

    long-to-int p0, v0

    const v0, 0xffff

    and-int v11, p0, v0

    .line 106
    new-instance v1, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;

    invoke-direct/range {v1 .. v11}, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;-><init>(IZZJJIII)V

    return-object v1

    .line 92
    :cond_4d
    new-instance v0, Ljava/net/ProtocolException;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unexpected buffer size: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/net/ProtocolException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 162
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 165
    :cond_a
    check-cast p1, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;

    .line 166
    iget v1, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mStatus:I

    iget v3, p1, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mStatus:I

    if-ne v1, v3, :cond_41

    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mSymmetric:Z

    iget-boolean v3, p1, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mSymmetric:Z

    if-ne v1, v3, :cond_41

    iget-boolean v1, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mAtCapacity:Z

    iget-boolean v3, p1, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mAtCapacity:Z

    if-ne v1, v3, :cond_41

    iget-wide v3, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mDownlinkSpeed:J

    iget-wide v5, p1, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mDownlinkSpeed:J

    cmp-long v1, v3, v5

    if-nez v1, :cond_41

    iget-wide v3, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mUplinkSpeed:J

    iget-wide v5, p1, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mUplinkSpeed:J

    cmp-long v1, v3, v5

    if-nez v1, :cond_41

    iget v1, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mDownlinkLoad:I

    iget v3, p1, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mDownlinkLoad:I

    if-ne v1, v3, :cond_41

    iget v1, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mUplinkLoad:I

    iget v3, p1, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mUplinkLoad:I

    if-ne v1, v3, :cond_41

    iget p0, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mLMD:I

    iget p1, p1, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mLMD:I

    if-ne p0, p1, :cond_41

    return v0

    :cond_41
    return v2
.end method

.method public getStatus()I
    .registers 1

    .line 111
    iget p0, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mStatus:I

    return p0
.end method

.method public hashCode()I
    .registers 5

    .line 178
    iget v0, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mStatus:I

    int-to-long v0, v0

    iget-wide v2, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mDownlinkSpeed:J

    add-long/2addr v0, v2

    iget-wide v2, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mUplinkSpeed:J

    add-long/2addr v0, v2

    iget v2, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mDownlinkLoad:I

    int-to-long v2, v2

    add-long/2addr v0, v2

    iget v2, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mUplinkLoad:I

    int-to-long v2, v2

    add-long/2addr v0, v2

    iget p0, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mLMD:I

    int-to-long v2, p0

    add-long/2addr v0, v2

    long-to-int p0, v0

    return p0
.end method

.method public isAtCapacity()Z
    .registers 1

    .line 119
    iget-boolean p0, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mAtCapacity:Z

    return p0
.end method

.method public isElementInitialized()Z
    .registers 5

    .line 149
    iget v0, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mStatus:I

    if-nez v0, :cond_28

    iget-boolean v0, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mAtCapacity:Z

    if-nez v0, :cond_28

    iget-boolean v0, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mSymmetric:Z

    if-nez v0, :cond_28

    iget v0, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mDownlinkLoad:I

    if-nez v0, :cond_28

    iget-wide v0, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mDownlinkSpeed:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_28

    iget v0, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mUplinkLoad:I

    if-nez v0, :cond_28

    iget-wide v0, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mUplinkSpeed:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_28

    iget p0, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mLMD:I

    if-nez p0, :cond_28

    const/4 p0, 0x0

    return p0

    :cond_28
    const/4 p0, 0x1

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 15

    .line 184
    iget v0, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mStatus:I

    .line 186
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-boolean v0, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mSymmetric:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iget-boolean v0, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mAtCapacity:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    iget-wide v4, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mDownlinkSpeed:J

    .line 187
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    iget-wide v5, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mUplinkSpeed:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    iget v0, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mDownlinkLoad:I

    int-to-double v6, v0

    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    mul-double/2addr v6, v8

    const-wide/high16 v10, 0x4070000000000000L    # 256.0

    div-double/2addr v6, v10

    .line 188
    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    iget v0, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mUplinkLoad:I

    int-to-double v12, v0

    mul-double/2addr v12, v8

    div-double/2addr v12, v10

    .line 189
    invoke-static {v12, v13}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    iget p0, p0, Lcom/android/server/wifi/hotspot2/anqp/HSWanMetricsElement;->mLMD:I

    .line 190
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array/range {v1 .. v8}, [Ljava/lang/Object;

    move-result-object p0

    .line 184
    const-string v0, "HSWanMetrics{mStatus=%s, mSymmetric=%s, mAtCapacity=%s, mDlSpeed=%d, mUlSpeed=%d, mDlLoad=%f, mUlLoad=%f, mLMD=%d}"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
