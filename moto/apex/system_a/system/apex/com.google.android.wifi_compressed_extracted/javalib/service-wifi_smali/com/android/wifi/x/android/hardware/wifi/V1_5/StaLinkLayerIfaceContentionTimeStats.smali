.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;
.super Ljava/lang/Object;
.source "StaLinkLayerIfaceContentionTimeStats.java"


# instance fields
.field public contentionNumSamples:I

.field public contentionTimeAvgInUsec:I

.field public contentionTimeMaxInUsec:I

.field public contentionTimeMinInUsec:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 9
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMinInUsec:I

    .line 14
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMaxInUsec:I

    .line 19
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeAvgInUsec:I

    .line 23
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionNumSamples:I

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

    .line 33
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    if-eq v2, v3, :cond_11

    return v1

    .line 36
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    .line 37
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMinInUsec:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMinInUsec:I

    if-eq v2, v3, :cond_1a

    return v1

    .line 40
    :cond_1a
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMaxInUsec:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMaxInUsec:I

    if-eq v2, v3, :cond_21

    return v1

    .line 43
    :cond_21
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeAvgInUsec:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeAvgInUsec:I

    if-eq v2, v3, :cond_28

    return v1

    .line 46
    :cond_28
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionNumSamples:I

    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionNumSamples:I

    if-eq p0, p1, :cond_2f

    return v1

    :cond_2f
    return v0
.end method

.method public final hashCode()I
    .registers 4

    .line 54
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMinInUsec:I

    .line 55
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMaxInUsec:I

    .line 56
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeAvgInUsec:I

    .line 57
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionNumSamples:I

    .line 58
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 54
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V
    .registers 7

    .line 105
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMinInUsec:I

    const-wide/16 v0, 0x4

    add-long/2addr v0, p3

    .line 106
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMaxInUsec:I

    const-wide/16 v0, 0x8

    add-long/2addr v0, p3

    .line 107
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeAvgInUsec:I

    const-wide/16 v0, 0xc

    add-long/2addr p3, v0

    .line 108
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionNumSamples:I

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 63
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.contentionTimeMinInUsec = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 66
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMinInUsec:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 67
    const-string v1, ", .contentionTimeMaxInUsec = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMaxInUsec:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 69
    const-string v1, ", .contentionTimeAvgInUsec = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeAvgInUsec:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 71
    const-string v1, ", .contentionNumSamples = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 72
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionNumSamples:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 73
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 74
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
