.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;
.super Ljava/lang/Object;
.source "StaBackgroundScanParameters.java"


# instance fields
.field public basePeriodInMs:I

.field public buckets:Ljava/util/ArrayList;

.field public maxApPerScan:I

.field public reportThresholdNumScans:I

.field public reportThresholdPercent:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 8
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->basePeriodInMs:I

    .line 14
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->maxApPerScan:I

    .line 19
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->reportThresholdPercent:I

    .line 23
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->reportThresholdNumScans:I

    .line 28
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->buckets:Ljava/util/ArrayList;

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

    .line 38
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;

    if-eq v2, v3, :cond_11

    return v1

    .line 41
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;

    .line 42
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->basePeriodInMs:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->basePeriodInMs:I

    if-eq v2, v3, :cond_1a

    return v1

    .line 45
    :cond_1a
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->maxApPerScan:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->maxApPerScan:I

    if-eq v2, v3, :cond_21

    return v1

    .line 48
    :cond_21
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->reportThresholdPercent:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->reportThresholdPercent:I

    if-eq v2, v3, :cond_28

    return v1

    .line 51
    :cond_28
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->reportThresholdNumScans:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->reportThresholdNumScans:I

    if-eq v2, v3, :cond_2f

    return v1

    .line 54
    :cond_2f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->buckets:Ljava/util/ArrayList;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->buckets:Ljava/util/ArrayList;

    invoke-static {p0, p1}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3a

    return v1

    :cond_3a
    return v0
.end method

.method public final hashCode()I
    .registers 5

    .line 62
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->basePeriodInMs:I

    .line 63
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->maxApPerScan:I

    .line 64
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->reportThresholdPercent:I

    .line 65
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->reportThresholdNumScans:I

    .line 66
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->buckets:Ljava/util/ArrayList;

    .line 67
    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, v2, v3, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 62
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 72
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.basePeriodInMs = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 75
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->basePeriodInMs:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 76
    const-string v1, ", .maxApPerScan = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 77
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->maxApPerScan:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 78
    const-string v1, ", .reportThresholdPercent = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 79
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->reportThresholdPercent:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 80
    const-string v1, ", .reportThresholdNumScans = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->reportThresholdNumScans:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 82
    const-string v1, ", .buckets = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->buckets:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 84
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final writeEmbeddedToBlob(Landroid/os/HwBlob;J)V
    .registers 10

    .line 160
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->basePeriodInMs:I

    invoke-virtual {p1, p2, p3, v0}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0x4

    add-long/2addr v0, p2

    .line 161
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->maxApPerScan:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0x8

    add-long/2addr v0, p2

    .line 162
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->reportThresholdPercent:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0xc

    add-long/2addr v0, p2

    .line 163
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->reportThresholdNumScans:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt32(JI)V

    .line 165
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->buckets:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-wide/16 v1, 0x10

    add-long/2addr v1, p2

    const-wide/16 v3, 0x18

    add-long/2addr v3, p2

    .line 166
    invoke-virtual {p1, v3, v4, v0}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v3, 0x1c

    add-long/2addr p2, v3

    const/4 v3, 0x0

    .line 167
    invoke-virtual {p1, p2, p3, v3}, Landroid/os/HwBlob;->putBool(JZ)V

    .line 168
    new-instance p2, Landroid/os/HwBlob;

    mul-int/lit8 p3, v0, 0x30

    invoke-direct {p2, p3}, Landroid/os/HwBlob;-><init>(I)V

    :goto_3a
    if-ge v3, v0, :cond_4d

    .line 170
    iget-object p3, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->buckets:Ljava/util/ArrayList;

    invoke-virtual {p3, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;

    mul-int/lit8 v4, v3, 0x30

    int-to-long v4, v4

    invoke-virtual {p3, p2, v4, v5}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_3a

    .line 172
    :cond_4d
    invoke-virtual {p1, v1, v2, p2}, Landroid/os/HwBlob;->putBlob(JLandroid/os/HwBlob;)V

    return-void
.end method

.method public final writeToParcel(Landroid/os/HwParcel;)V
    .registers 5

    .line 136
    new-instance v0, Landroid/os/HwBlob;

    const/16 v1, 0x20

    invoke-direct {v0, v1}, Landroid/os/HwBlob;-><init>(I)V

    const-wide/16 v1, 0x0

    .line 137
    invoke-virtual {p0, v0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    .line 138
    invoke-virtual {p1, v0}, Landroid/os/HwParcel;->writeBuffer(Landroid/os/HwBlob;)V

    return-void
.end method
