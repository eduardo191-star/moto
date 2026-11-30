.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanData;
.super Ljava/lang/Object;
.source "StaScanData.java"


# instance fields
.field public bucketsScanned:I

.field public flags:I

.field public results:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 13
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanData;->bucketsScanned:I

    .line 17
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanData;->results:Ljava/util/ArrayList;

    return-void
.end method

.method public static final readVectorFromParcel(Landroid/os/HwParcel;)Ljava/util/ArrayList;
    .registers 13

    .line 71
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-wide/16 v1, 0x10

    .line 72
    invoke-virtual {p0, v1, v2}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v1

    const-wide/16 v2, 0x8

    .line 75
    invoke-virtual {v1, v2, v3}, Landroid/os/HwBlob;->getInt32(J)I

    move-result v2

    mul-int/lit8 v3, v2, 0x18

    int-to-long v5, v3

    .line 77
    invoke-virtual {v1}, Landroid/os/HwBlob;->handle()J

    move-result-wide v7

    const-wide/16 v9, 0x0

    const/4 v11, 0x1

    move-object v4, p0

    .line 76
    invoke-virtual/range {v4 .. v11}, Landroid/os/HwParcel;->readEmbeddedBuffer(JJJZ)Landroid/os/HwBlob;

    move-result-object p0

    .line 80
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v1, 0x0

    :goto_24
    if-ge v1, v2, :cond_37

    .line 82
    new-instance v3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanData;

    invoke-direct {v3}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanData;-><init>()V

    mul-int/lit8 v5, v1, 0x18

    int-to-long v5, v5

    .line 83
    invoke-virtual {v3, v4, p0, v5, v6}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanData;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    .line 84
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_24

    :cond_37
    return-object v0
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

    .line 27
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanData;

    if-eq v2, v3, :cond_11

    return v1

    .line 30
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanData;

    .line 31
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanData;->flags:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanData;->flags:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_26

    return v1

    .line 34
    :cond_26
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanData;->bucketsScanned:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanData;->bucketsScanned:I

    if-eq v2, v3, :cond_2d

    return v1

    .line 37
    :cond_2d
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanData;->results:Ljava/util/ArrayList;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanData;->results:Ljava/util/ArrayList;

    invoke-static {p0, p1}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_38

    return v1

    :cond_38
    return v0
.end method

.method public final hashCode()I
    .registers 3

    .line 45
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanData;->flags:I

    .line 46
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanData;->bucketsScanned:I

    .line 47
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanData;->results:Ljava/util/ArrayList;

    .line 48
    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 45
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V
    .registers 15

    .line 93
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanData;->flags:I

    const-wide/16 v0, 0x4

    add-long/2addr v0, p3

    .line 94
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanData;->bucketsScanned:I

    const-wide/16 v0, 0x8

    add-long v7, p3, v0

    const-wide/16 v0, 0x10

    add-long/2addr p3, v0

    .line 96
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p3

    mul-int/lit8 p4, p3, 0x40

    int-to-long v3, p4

    .line 98
    invoke-virtual {p2}, Landroid/os/HwBlob;->handle()J

    move-result-wide v5

    const/4 v9, 0x1

    move-object v2, p1

    .line 97
    invoke-virtual/range {v2 .. v9}, Landroid/os/HwParcel;->readEmbeddedBuffer(JJJZ)Landroid/os/HwBlob;

    move-result-object p1

    .line 101
    iget-object p2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanData;->results:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->clear()V

    const/4 p2, 0x0

    :goto_2d
    if-ge p2, p3, :cond_42

    .line 103
    new-instance p4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;

    invoke-direct {p4}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;-><init>()V

    mul-int/lit8 v0, p2, 0x40

    int-to-long v0, v0

    .line 104
    invoke-virtual {p4, v2, p1, v0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    .line 105
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanData;->results:Ljava/util/ArrayList;

    invoke-virtual {v0, p4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p2, p2, 0x1

    goto :goto_2d

    :cond_42
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 53
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.flags = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 56
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanData;->flags:I

    invoke-static {v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanDataFlagMask;->dumpBitfield(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    const-string v1, ", .bucketsScanned = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 58
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanData;->bucketsScanned:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 59
    const-string v1, ", .results = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 60
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanData;->results:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 61
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 62
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
