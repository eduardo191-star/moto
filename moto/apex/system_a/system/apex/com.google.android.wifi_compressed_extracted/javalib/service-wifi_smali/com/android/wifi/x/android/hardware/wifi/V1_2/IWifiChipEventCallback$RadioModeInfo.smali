.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$RadioModeInfo;
.super Ljava/lang/Object;
.source "IWifiChipEventCallback.java"


# instance fields
.field public bandInfo:I

.field public ifaceInfos:Ljava/util/ArrayList;

.field public radioId:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 216
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 221
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$RadioModeInfo;->radioId:I

    .line 230
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$RadioModeInfo;->bandInfo:I

    .line 234
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$RadioModeInfo;->ifaceInfos:Ljava/util/ArrayList;

    return-void
.end method

.method public static final readVectorFromParcel(Landroid/os/HwParcel;)Ljava/util/ArrayList;
    .registers 13

    .line 288
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-wide/16 v1, 0x10

    .line 289
    invoke-virtual {p0, v1, v2}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v1

    const-wide/16 v2, 0x8

    .line 292
    invoke-virtual {v1, v2, v3}, Landroid/os/HwBlob;->getInt32(J)I

    move-result v2

    mul-int/lit8 v3, v2, 0x18

    int-to-long v5, v3

    .line 294
    invoke-virtual {v1}, Landroid/os/HwBlob;->handle()J

    move-result-wide v7

    const-wide/16 v9, 0x0

    const/4 v11, 0x1

    move-object v4, p0

    .line 293
    invoke-virtual/range {v4 .. v11}, Landroid/os/HwParcel;->readEmbeddedBuffer(JJJZ)Landroid/os/HwBlob;

    move-result-object p0

    .line 297
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v1, 0x0

    :goto_24
    if-ge v1, v2, :cond_37

    .line 299
    new-instance v3, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$RadioModeInfo;

    invoke-direct {v3}, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$RadioModeInfo;-><init>()V

    mul-int/lit8 v5, v1, 0x18

    int-to-long v5, v5

    .line 300
    invoke-virtual {v3, v4, p0, v5, v6}, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$RadioModeInfo;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    .line 301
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

    .line 244
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$RadioModeInfo;

    if-eq v2, v3, :cond_11

    return v1

    .line 247
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$RadioModeInfo;

    .line 248
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$RadioModeInfo;->radioId:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$RadioModeInfo;->radioId:I

    if-eq v2, v3, :cond_1a

    return v1

    .line 251
    :cond_1a
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$RadioModeInfo;->bandInfo:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$RadioModeInfo;->bandInfo:I

    if-eq v2, v3, :cond_21

    return v1

    .line 254
    :cond_21
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$RadioModeInfo;->ifaceInfos:Ljava/util/ArrayList;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$RadioModeInfo;->ifaceInfos:Ljava/util/ArrayList;

    invoke-static {p0, p1}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2c

    return v1

    :cond_2c
    return v0
.end method

.method public final hashCode()I
    .registers 3

    .line 262
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$RadioModeInfo;->radioId:I

    .line 263
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$RadioModeInfo;->bandInfo:I

    .line 264
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$RadioModeInfo;->ifaceInfos:Ljava/util/ArrayList;

    .line 265
    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 262
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V
    .registers 15

    .line 310
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$RadioModeInfo;->radioId:I

    const-wide/16 v0, 0x4

    add-long/2addr v0, p3

    .line 311
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$RadioModeInfo;->bandInfo:I

    const-wide/16 v0, 0x8

    add-long v7, p3, v0

    const-wide/16 v0, 0x10

    add-long/2addr p3, v0

    .line 313
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p3

    mul-int/lit8 p4, p3, 0x18

    int-to-long v3, p4

    .line 315
    invoke-virtual {p2}, Landroid/os/HwBlob;->handle()J

    move-result-wide v5

    const/4 v9, 0x1

    move-object v2, p1

    .line 314
    invoke-virtual/range {v2 .. v9}, Landroid/os/HwParcel;->readEmbeddedBuffer(JJJZ)Landroid/os/HwBlob;

    move-result-object p1

    .line 318
    iget-object p2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$RadioModeInfo;->ifaceInfos:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->clear()V

    const/4 p2, 0x0

    :goto_2d
    if-ge p2, p3, :cond_42

    .line 320
    new-instance p4, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$IfaceInfo;

    invoke-direct {p4}, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$IfaceInfo;-><init>()V

    mul-int/lit8 v0, p2, 0x18

    int-to-long v0, v0

    .line 321
    invoke-virtual {p4, v2, p1, v0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$IfaceInfo;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    .line 322
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$RadioModeInfo;->ifaceInfos:Ljava/util/ArrayList;

    invoke-virtual {v0, p4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p2, p2, 0x1

    goto :goto_2d

    :cond_42
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 270
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.radioId = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 273
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$RadioModeInfo;->radioId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 274
    const-string v1, ", .bandInfo = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 275
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$RadioModeInfo;->bandInfo:I

    invoke-static {v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiBand;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 276
    const-string v1, ", .ifaceInfos = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 277
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$RadioModeInfo;->ifaceInfos:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 278
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 279
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
