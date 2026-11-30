.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$ChipDebugInfo;
.super Ljava/lang/Object;
.source "IWifiChip.java"


# instance fields
.field public driverDescription:Ljava/lang/String;

.field public firmwareDescription:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 544
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 545
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0}, Ljava/lang/String;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$ChipDebugInfo;->driverDescription:Ljava/lang/String;

    .line 546
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0}, Ljava/lang/String;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$ChipDebugInfo;->firmwareDescription:Ljava/lang/String;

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

    .line 556
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$ChipDebugInfo;

    if-eq v2, v3, :cond_11

    return v1

    .line 559
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$ChipDebugInfo;

    .line 560
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$ChipDebugInfo;->driverDescription:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$ChipDebugInfo;->driverDescription:Ljava/lang/String;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1e

    return v1

    .line 563
    :cond_1e
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$ChipDebugInfo;->firmwareDescription:Ljava/lang/String;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$ChipDebugInfo;->firmwareDescription:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_29

    return v1

    :cond_29
    return v0
.end method

.method public final hashCode()I
    .registers 2

    .line 571
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$ChipDebugInfo;->driverDescription:Ljava/lang/String;

    .line 572
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$ChipDebugInfo;->firmwareDescription:Ljava/lang/String;

    .line 573
    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 571
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V
    .registers 23

    move-object/from16 v0, p0

    .line 616
    invoke-virtual/range {p2 .. p4}, Landroid/os/HwBlob;->getString(J)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$ChipDebugInfo;->driverDescription:Ljava/lang/String;

    .line 619
    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    array-length v1, v1

    add-int/lit8 v1, v1, 0x1

    int-to-long v3, v1

    .line 620
    invoke-virtual/range {p2 .. p2}, Landroid/os/HwBlob;->handle()J

    move-result-wide v5

    const/4 v9, 0x0

    move-object/from16 v2, p1

    move-wide/from16 v7, p3

    .line 618
    invoke-virtual/range {v2 .. v9}, Landroid/os/HwParcel;->readEmbeddedBuffer(JJJZ)Landroid/os/HwBlob;

    const-wide/16 v1, 0x10

    add-long v1, p3, v1

    move-object/from16 v3, p2

    .line 623
    invoke-virtual {v3, v1, v2}, Landroid/os/HwBlob;->getString(J)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$ChipDebugInfo;->firmwareDescription:Ljava/lang/String;

    .line 626
    invoke-virtual {v4}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    array-length v0, v0

    add-int/lit8 v0, v0, 0x1

    int-to-long v11, v0

    .line 627
    invoke-virtual {v3}, Landroid/os/HwBlob;->handle()J

    move-result-wide v13

    const/16 v17, 0x0

    move-object/from16 v10, p1

    move-wide v15, v1

    .line 625
    invoke-virtual/range {v10 .. v17}, Landroid/os/HwParcel;->readEmbeddedBuffer(JJJZ)Landroid/os/HwBlob;

    return-void
.end method

.method public final readFromParcel(Landroid/os/HwParcel;)V
    .registers 5

    const-wide/16 v0, 0x20

    .line 589
    invoke-virtual {p1, v0, v1}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v0

    const-wide/16 v1, 0x0

    .line 590
    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$ChipDebugInfo;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 578
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.driverDescription = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 581
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$ChipDebugInfo;->driverDescription:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 582
    const-string v1, ", .firmwareDescription = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 583
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$ChipDebugInfo;->firmwareDescription:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 584
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 585
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
