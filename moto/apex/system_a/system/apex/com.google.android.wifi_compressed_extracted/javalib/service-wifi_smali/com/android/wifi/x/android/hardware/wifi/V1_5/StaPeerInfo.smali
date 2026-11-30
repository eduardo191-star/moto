.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaPeerInfo;
.super Ljava/lang/Object;
.source "StaPeerInfo.java"


# instance fields
.field public chanUtil:S

.field public rateStats:Ljava/util/ArrayList;

.field public staCount:S


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 8
    iput-short v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaPeerInfo;->staCount:S

    .line 14
    iput-short v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaPeerInfo;->chanUtil:S

    .line 18
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaPeerInfo;->rateStats:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-nez p1, :cond_8

    return v1

    .line 28
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaPeerInfo;

    if-eq v2, v3, :cond_11

    return v1

    .line 31
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaPeerInfo;

    .line 32
    iget-short v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaPeerInfo;->staCount:S

    iget-short v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaPeerInfo;->staCount:S

    if-eq v2, v3, :cond_1a

    return v1

    .line 35
    :cond_1a
    iget-short v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaPeerInfo;->chanUtil:S

    iget-short v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaPeerInfo;->chanUtil:S

    if-eq v2, v3, :cond_21

    return v1

    .line 38
    :cond_21
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaPeerInfo;->rateStats:Ljava/util/ArrayList;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaPeerInfo;->rateStats:Ljava/util/ArrayList;

    invoke-static {p0, p1}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2c

    return v1

    :cond_2c
    return v0
.end method

.method public final hashCode()I
    .registers 3

    .line 46
    iget-short v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaPeerInfo;->staCount:S

    .line 47
    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-short v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaPeerInfo;->chanUtil:S

    .line 48
    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaPeerInfo;->rateStats:Ljava/util/ArrayList;

    .line 49
    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 46
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V
    .registers 15

    .line 94
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt16(J)S

    move-result v0

    iput-short v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaPeerInfo;->staCount:S

    const-wide/16 v0, 0x2

    add-long/2addr v0, p3

    .line 95
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt16(J)S

    move-result v0

    iput-short v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaPeerInfo;->chanUtil:S

    const-wide/16 v0, 0x8

    add-long v7, p3, v0

    const-wide/16 v0, 0x10

    add-long/2addr p3, v0

    .line 97
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p3

    mul-int/lit8 p4, p3, 0x24

    int-to-long v3, p4

    .line 99
    invoke-virtual {p2}, Landroid/os/HwBlob;->handle()J

    move-result-wide v5

    const/4 v9, 0x1

    move-object v2, p1

    .line 98
    invoke-virtual/range {v2 .. v9}, Landroid/os/HwParcel;->readEmbeddedBuffer(JJJZ)Landroid/os/HwBlob;

    move-result-object p1

    .line 102
    iget-object p2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaPeerInfo;->rateStats:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->clear()V

    const/4 p2, 0x0

    :goto_2d
    if-ge p2, p3, :cond_42

    .line 104
    new-instance p4, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaRateStat;

    invoke-direct {p4}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaRateStat;-><init>()V

    mul-int/lit8 v0, p2, 0x24

    int-to-long v0, v0

    .line 105
    invoke-virtual {p4, v2, p1, v0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaRateStat;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    .line 106
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaPeerInfo;->rateStats:Ljava/util/ArrayList;

    invoke-virtual {v0, p4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p2, p2, 0x1

    goto :goto_2d

    :cond_42
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 54
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.staCount = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 57
    iget-short v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaPeerInfo;->staCount:S

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 58
    const-string v1, ", .chanUtil = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    iget-short v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaPeerInfo;->chanUtil:S

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 60
    const-string v1, ", .rateStats = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 61
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaPeerInfo;->rateStats:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 62
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 63
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
