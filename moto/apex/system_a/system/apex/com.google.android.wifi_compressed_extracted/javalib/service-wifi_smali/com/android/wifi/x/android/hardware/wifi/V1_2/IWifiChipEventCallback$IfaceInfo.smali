.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$IfaceInfo;
.super Ljava/lang/Object;
.source "IWifiChipEventCallback.java"


# instance fields
.field public channel:I

.field public name:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 98
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0}, Ljava/lang/String;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$IfaceInfo;->name:Ljava/lang/String;

    const/4 v0, 0x0

    .line 102
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$IfaceInfo;->channel:I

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

    .line 112
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$IfaceInfo;

    if-eq v2, v3, :cond_11

    return v1

    .line 115
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$IfaceInfo;

    .line 116
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$IfaceInfo;->name:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$IfaceInfo;->name:Ljava/lang/String;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1e

    return v1

    .line 119
    :cond_1e
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$IfaceInfo;->channel:I

    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$IfaceInfo;->channel:I

    if-eq p0, p1, :cond_25

    return v1

    :cond_25
    return v0
.end method

.method public final hashCode()I
    .registers 2

    .line 127
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$IfaceInfo;->name:Ljava/lang/String;

    .line 128
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$IfaceInfo;->channel:I

    .line 129
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 127
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V
    .registers 14

    .line 172
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getString(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$IfaceInfo;->name:Ljava/lang/String;

    .line 175
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    array-length v0, v0

    add-int/lit8 v0, v0, 0x1

    int-to-long v2, v0

    .line 176
    invoke-virtual {p2}, Landroid/os/HwBlob;->handle()J

    move-result-wide v4

    const/4 v8, 0x0

    move-object v1, p1

    move-wide v6, p3

    .line 174
    invoke-virtual/range {v1 .. v8}, Landroid/os/HwParcel;->readEmbeddedBuffer(JJJZ)Landroid/os/HwBlob;

    const-wide/16 p3, 0x10

    add-long/2addr p3, v6

    .line 179
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p1

    iput p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$IfaceInfo;->channel:I

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 134
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.name = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 137
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$IfaceInfo;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 138
    const-string v1, ", .channel = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 139
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback$IfaceInfo;->channel:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 140
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 141
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
