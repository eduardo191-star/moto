.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;
.super Ljava/lang/Object;
.source "IWifiChip.java"


# instance fields
.field public maxIfaces:I

.field public types:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 164
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 165
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;->types:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 166
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;->maxIfaces:I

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

    .line 176
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;

    if-eq v2, v3, :cond_11

    return v1

    .line 179
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;

    .line 180
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;->types:Ljava/util/ArrayList;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;->types:Ljava/util/ArrayList;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1e

    return v1

    .line 183
    :cond_1e
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;->maxIfaces:I

    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;->maxIfaces:I

    if-eq p0, p1, :cond_25

    return v1

    :cond_25
    return v0
.end method

.method public final hashCode()I
    .registers 2

    .line 191
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;->types:Ljava/util/ArrayList;

    .line 192
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;->maxIfaces:I

    .line 193
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 191
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V
    .registers 15

    const-wide/16 v0, 0x8

    add-long/2addr v0, p3

    .line 237
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result v0

    mul-int/lit8 v1, v0, 0x4

    int-to-long v3, v1

    .line 239
    invoke-virtual {p2}, Landroid/os/HwBlob;->handle()J

    move-result-wide v5

    const/4 v9, 0x1

    move-object v2, p1

    move-wide v7, p3

    .line 238
    invoke-virtual/range {v2 .. v9}, Landroid/os/HwParcel;->readEmbeddedBuffer(JJJZ)Landroid/os/HwBlob;

    move-result-object p1

    .line 242
    iget-object p3, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;->types:Ljava/util/ArrayList;

    invoke-virtual {p3}, Ljava/util/ArrayList;->clear()V

    const/4 p3, 0x0

    :goto_1b
    if-ge p3, v0, :cond_30

    mul-int/lit8 p4, p3, 0x4

    int-to-long v1, p4

    .line 245
    invoke-virtual {p1, v1, v2}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p4

    .line 246
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;->types:Ljava/util/ArrayList;

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-virtual {v1, p4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p3, p3, 0x1

    goto :goto_1b

    :cond_30
    const-wide/16 p3, 0x10

    add-long/2addr p3, v7

    .line 249
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;->maxIfaces:I

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 198
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.types = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 201
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;->types:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 202
    const-string v1, ", .maxIfaces = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 203
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;->maxIfaces:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 204
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 205
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
