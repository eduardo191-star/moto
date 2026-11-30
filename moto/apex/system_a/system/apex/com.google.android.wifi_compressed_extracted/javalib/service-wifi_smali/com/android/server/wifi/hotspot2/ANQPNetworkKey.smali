.class public Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;
.super Ljava/lang/Object;
.source "ANQPNetworkKey.java"


# instance fields
.field private final mAnqpDomainID:I

.field private final mBSSID:J

.field private final mHESSID:J

.field private final mSSID:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;JJI)V
    .registers 7

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;->mSSID:Ljava/lang/String;

    .line 39
    iput-wide p2, p0, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;->mBSSID:J

    .line 40
    iput-wide p4, p0, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;->mHESSID:J

    .line 41
    iput p6, p0, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;->mAnqpDomainID:I

    return-void
.end method

.method public static buildKey(Ljava/lang/String;JJI)Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;
    .registers 14

    if-nez p5, :cond_d

    .line 61
    new-instance v0, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move-wide v2, p1

    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;-><init>(Ljava/lang/String;JJI)V

    return-object v0

    :cond_d
    move-object v1, p0

    const-wide/16 p0, 0x0

    cmp-long p0, p3, p0

    if-eqz p0, :cond_1f

    .line 63
    new-instance v0, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    move-wide v4, p3

    move v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;-><init>(Ljava/lang/String;JJI)V

    return-object v0

    :cond_1f
    move v6, p5

    move-object v2, v1

    .line 65
    new-instance v1, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;

    const-wide/16 v3, 0x0

    move v7, v6

    const-wide/16 v5, 0x0

    invoke-direct/range {v1 .. v7}, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;-><init>(Ljava/lang/String;JJI)V

    return-object v1
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 84
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 87
    :cond_a
    check-cast p1, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;

    .line 88
    iget-object v1, p1, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;->mSSID:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;->mSSID:Ljava/lang/String;

    invoke-static {v1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2d

    iget-wide v3, p1, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;->mBSSID:J

    iget-wide v5, p0, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;->mBSSID:J

    cmp-long v1, v3, v5

    if-nez v1, :cond_2d

    iget-wide v3, p1, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;->mHESSID:J

    iget-wide v5, p0, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;->mHESSID:J

    cmp-long v1, v3, v5

    if-nez v1, :cond_2d

    iget p1, p1, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;->mAnqpDomainID:I

    iget p0, p0, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;->mAnqpDomainID:I

    if-ne p1, p0, :cond_2d

    return v0

    :cond_2d
    return v2
.end method

.method public hashCode()I
    .registers 9

    .line 70
    iget-wide v0, p0, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;->mHESSID:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    const/16 v5, 0x20

    const-wide/16 v6, 0x1f

    if-eqz v4, :cond_17

    ushr-long v2, v0, v5

    mul-long/2addr v2, v6

    add-long/2addr v2, v0

    mul-long/2addr v2, v6

    .line 71
    iget p0, p0, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;->mAnqpDomainID:I

    int-to-long v0, p0

    add-long/2addr v2, v0

    long-to-int p0, v2

    return p0

    .line 72
    :cond_17
    iget-wide v0, p0, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;->mBSSID:J

    cmp-long v0, v0, v2

    .line 75
    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;->mSSID:Ljava/lang/String;

    if-eqz v0, :cond_2f

    .line 73
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    int-to-long v0, v0

    iget-wide v2, p0, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;->mBSSID:J

    ushr-long v4, v2, v5

    add-long/2addr v0, v4

    mul-long/2addr v0, v6

    add-long/2addr v0, v2

    long-to-int p0, v0

    return p0

    .line 75
    :cond_2f
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget p0, p0, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;->mAnqpDomainID:I

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 96
    iget-wide v0, p0, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;->mHESSID:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_25

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v1, p0, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;->mHESSID:J

    invoke-static {v1, v2}, Lcom/android/server/wifi/hotspot2/Utils;->macToString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;->mAnqpDomainID:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 98
    :cond_25
    iget-wide v0, p0, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;->mBSSID:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_4d

    .line 99
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v1, p0, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;->mBSSID:J

    invoke-static {v1, v2}, Lcom/android/server/wifi/hotspot2/Utils;->macToString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":<"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;->mSSID:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ">"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 101
    :cond_4d
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;->mSSID:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ">:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/server/wifi/hotspot2/ANQPNetworkKey;->mAnqpDomainID:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
