.class public final Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$AcsFrequencyRange;
.super Ljava/lang/Object;
.source "IHostapd.java"


# instance fields
.field public end:I

.field public start:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 374
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 378
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$AcsFrequencyRange;->start:I

    .line 382
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$AcsFrequencyRange;->end:I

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

    .line 392
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$AcsFrequencyRange;

    if-eq v2, v3, :cond_11

    return v1

    .line 395
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$AcsFrequencyRange;

    .line 396
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$AcsFrequencyRange;->start:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$AcsFrequencyRange;->start:I

    if-eq v2, v3, :cond_1a

    return v1

    .line 399
    :cond_1a
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$AcsFrequencyRange;->end:I

    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$AcsFrequencyRange;->end:I

    if-eq p0, p1, :cond_21

    return v1

    :cond_21
    return v0
.end method

.method public final hashCode()I
    .registers 2

    .line 407
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$AcsFrequencyRange;->start:I

    .line 408
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$AcsFrequencyRange;->end:I

    .line 409
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 407
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 414
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.start = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 417
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$AcsFrequencyRange;->start:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 418
    const-string v1, ", .end = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 419
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$AcsFrequencyRange;->end:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 420
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 421
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final writeEmbeddedToBlob(Landroid/os/HwBlob;J)V
    .registers 6

    .line 481
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$AcsFrequencyRange;->start:I

    invoke-virtual {p1, p2, p3, v0}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0x4

    add-long/2addr p2, v0

    .line 482
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_2/IHostapd$AcsFrequencyRange;->end:I

    invoke-virtual {p1, p2, p3, p0}, Landroid/os/HwBlob;->putInt32(JI)V

    return-void
.end method
