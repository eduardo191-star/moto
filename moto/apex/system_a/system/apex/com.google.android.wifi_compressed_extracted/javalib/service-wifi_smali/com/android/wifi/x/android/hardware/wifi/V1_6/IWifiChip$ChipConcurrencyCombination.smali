.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombination;
.super Ljava/lang/Object;
.source "IWifiChip.java"


# instance fields
.field public limits:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 315
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 316
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombination;->limits:Ljava/util/ArrayList;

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

    .line 326
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombination;

    if-eq v2, v3, :cond_11

    return v1

    .line 329
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombination;

    .line 330
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombination;->limits:Ljava/util/ArrayList;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombination;->limits:Ljava/util/ArrayList;

    invoke-static {p0, p1}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1e

    return v1

    :cond_1e
    return v0
.end method

.method public final hashCode()I
    .registers 1

    .line 338
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombination;->limits:Ljava/util/ArrayList;

    .line 339
    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 338
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V
    .registers 15

    const-wide/16 v0, 0x8

    add-long/2addr v0, p3

    .line 381
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result v0

    mul-int/lit8 v1, v0, 0x18

    int-to-long v3, v1

    .line 383
    invoke-virtual {p2}, Landroid/os/HwBlob;->handle()J

    move-result-wide v5

    const/4 v9, 0x1

    move-object v2, p1

    move-wide v7, p3

    .line 382
    invoke-virtual/range {v2 .. v9}, Landroid/os/HwParcel;->readEmbeddedBuffer(JJJZ)Landroid/os/HwBlob;

    move-result-object p1

    .line 386
    iget-object p2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombination;->limits:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->clear()V

    const/4 p2, 0x0

    :goto_1b
    if-ge p2, v0, :cond_30

    .line 388
    new-instance p3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;

    invoke-direct {p3}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;-><init>()V

    mul-int/lit8 p4, p2, 0x18

    int-to-long v3, p4

    .line 389
    invoke-virtual {p3, v2, p1, v3, v4}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    .line 390
    iget-object p4, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombination;->limits:Ljava/util/ArrayList;

    invoke-virtual {p4, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p2, p2, 0x1

    goto :goto_1b

    :cond_30
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 344
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.limits = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 347
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombination;->limits:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 348
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 349
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
