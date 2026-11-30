.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;
.super Ljava/lang/Object;
.source "StaBackgroundScanBucketParameters.java"


# instance fields
.field public band:I

.field public bucketIdx:I

.field public eventReportScheme:I

.field public exponentialBase:I

.field public exponentialMaxPeriodInMs:I

.field public exponentialStepCount:I

.field public frequencies:Ljava/util/ArrayList;

.field public periodInMs:I


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 9
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->bucketIdx:I

    .line 14
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->band:I

    .line 20
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->frequencies:Ljava/util/ArrayList;

    .line 25
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->periodInMs:I

    .line 38
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->exponentialMaxPeriodInMs:I

    .line 42
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->exponentialBase:I

    .line 47
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->exponentialStepCount:I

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

    .line 57
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;

    if-eq v2, v3, :cond_11

    return v1

    .line 60
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;

    .line 61
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->bucketIdx:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->bucketIdx:I

    if-eq v2, v3, :cond_1a

    return v1

    .line 64
    :cond_1a
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->band:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->band:I

    if-eq v2, v3, :cond_21

    return v1

    .line 67
    :cond_21
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->frequencies:Ljava/util/ArrayList;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->frequencies:Ljava/util/ArrayList;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2c

    return v1

    .line 70
    :cond_2c
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->periodInMs:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->periodInMs:I

    if-eq v2, v3, :cond_33

    return v1

    .line 73
    :cond_33
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->eventReportScheme:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->eventReportScheme:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_46

    return v1

    .line 76
    :cond_46
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->exponentialMaxPeriodInMs:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->exponentialMaxPeriodInMs:I

    if-eq v2, v3, :cond_4d

    return v1

    .line 79
    :cond_4d
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->exponentialBase:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->exponentialBase:I

    if-eq v2, v3, :cond_54

    return v1

    .line 82
    :cond_54
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->exponentialStepCount:I

    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->exponentialStepCount:I

    if-eq p0, p1, :cond_5b

    return v1

    :cond_5b
    return v0
.end method

.method public final hashCode()I
    .registers 10

    .line 90
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->bucketIdx:I

    .line 91
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->band:I

    .line 92
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->frequencies:Ljava/util/ArrayList;

    .line 93
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->periodInMs:I

    .line 94
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->eventReportScheme:I

    .line 95
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->exponentialMaxPeriodInMs:I

    .line 96
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->exponentialBase:I

    .line 97
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->exponentialStepCount:I

    .line 98
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array/range {v1 .. v8}, [Ljava/lang/Object;

    move-result-object p0

    .line 90
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 103
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.bucketIdx = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 106
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->bucketIdx:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 107
    const-string v1, ", .band = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 108
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->band:I

    invoke-static {v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiBand;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 109
    const-string v1, ", .frequencies = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 110
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->frequencies:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 111
    const-string v1, ", .periodInMs = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 112
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->periodInMs:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 113
    const-string v1, ", .eventReportScheme = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->eventReportScheme:I

    invoke-static {v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketEventReportSchemeMask;->dumpBitfield(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 115
    const-string v1, ", .exponentialMaxPeriodInMs = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 116
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->exponentialMaxPeriodInMs:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 117
    const-string v1, ", .exponentialBase = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 118
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->exponentialBase:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 119
    const-string v1, ", .exponentialStepCount = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 120
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->exponentialStepCount:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 121
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 122
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final writeEmbeddedToBlob(Landroid/os/HwBlob;J)V
    .registers 12

    .line 200
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->bucketIdx:I

    invoke-virtual {p1, p2, p3, v0}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0x4

    add-long/2addr v0, p2

    .line 201
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->band:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt32(JI)V

    .line 203
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->frequencies:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-wide/16 v1, 0x8

    add-long/2addr v1, p2

    const-wide/16 v3, 0x10

    add-long/2addr v3, p2

    .line 204
    invoke-virtual {p1, v3, v4, v0}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v3, 0x14

    add-long/2addr v3, p2

    const/4 v5, 0x0

    .line 205
    invoke-virtual {p1, v3, v4, v5}, Landroid/os/HwBlob;->putBool(JZ)V

    .line 206
    new-instance v3, Landroid/os/HwBlob;

    mul-int/lit8 v4, v0, 0x4

    invoke-direct {v3, v4}, Landroid/os/HwBlob;-><init>(I)V

    :goto_2a
    if-ge v5, v0, :cond_41

    mul-int/lit8 v4, v5, 0x4

    int-to-long v6, v4

    .line 208
    iget-object v4, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->frequencies:Ljava/util/ArrayList;

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v3, v6, v7, v4}, Landroid/os/HwBlob;->putInt32(JI)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_2a

    .line 210
    :cond_41
    invoke-virtual {p1, v1, v2, v3}, Landroid/os/HwBlob;->putBlob(JLandroid/os/HwBlob;)V

    const-wide/16 v0, 0x18

    add-long/2addr v0, p2

    .line 212
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->periodInMs:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0x1c

    add-long/2addr v0, p2

    .line 213
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->eventReportScheme:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0x20

    add-long/2addr v0, p2

    .line 214
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->exponentialMaxPeriodInMs:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0x24

    add-long/2addr v0, p2

    .line 215
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->exponentialBase:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0x28

    add-long/2addr p2, v0

    .line 216
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->exponentialStepCount:I

    invoke-virtual {p1, p2, p3, p0}, Landroid/os/HwBlob;->putInt32(JI)V

    return-void
.end method
