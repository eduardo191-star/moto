.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathConfirmInd;
.super Ljava/lang/Object;
.source "NanDataPathConfirmInd.java"


# instance fields
.field public V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;

.field public channelInfo:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathConfirmInd;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;

    .line 14
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathConfirmInd;->channelInfo:Ljava/util/ArrayList;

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

    .line 24
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathConfirmInd;

    if-eq v2, v3, :cond_11

    return v1

    .line 27
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathConfirmInd;

    .line 28
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathConfirmInd;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathConfirmInd;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1e

    return v1

    .line 31
    :cond_1e
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathConfirmInd;->channelInfo:Ljava/util/ArrayList;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathConfirmInd;->channelInfo:Ljava/util/ArrayList;

    invoke-static {p0, p1}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_29

    return v1

    :cond_29
    return v0
.end method

.method public final hashCode()I
    .registers 2

    .line 39
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathConfirmInd;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;

    .line 40
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathConfirmInd;->channelInfo:Ljava/util/ArrayList;

    .line 41
    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 39
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V
    .registers 15

    .line 84
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathConfirmInd;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    const-wide/16 v0, 0x38

    add-long v7, p3, v0

    const-wide/16 v0, 0x40

    add-long/2addr p3, v0

    .line 86
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p3

    mul-int/lit8 p4, p3, 0xc

    int-to-long v3, p4

    .line 88
    invoke-virtual {p2}, Landroid/os/HwBlob;->handle()J

    move-result-wide v5

    const/4 v9, 0x1

    move-object v2, p1

    .line 87
    invoke-virtual/range {v2 .. v9}, Landroid/os/HwParcel;->readEmbeddedBuffer(JJJZ)Landroid/os/HwBlob;

    move-result-object p1

    .line 91
    iget-object p2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathConfirmInd;->channelInfo:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->clear()V

    const/4 p2, 0x0

    :goto_23
    if-ge p2, p3, :cond_38

    .line 93
    new-instance p4, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathChannelInfo;

    invoke-direct {p4}, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathChannelInfo;-><init>()V

    mul-int/lit8 v0, p2, 0xc

    int-to-long v0, v0

    .line 94
    invoke-virtual {p4, v2, p1, v0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathChannelInfo;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    .line 95
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathConfirmInd;->channelInfo:Ljava/util/ArrayList;

    invoke-virtual {v0, p4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p2, p2, 0x1

    goto :goto_23

    :cond_38
    return-void
.end method

.method public final readFromParcel(Landroid/os/HwParcel;)V
    .registers 5

    const-wide/16 v0, 0x48

    .line 57
    invoke-virtual {p1, v0, v1}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v0

    const-wide/16 v1, 0x0

    .line 58
    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathConfirmInd;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 46
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.V1_0 = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 49
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathConfirmInd;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 50
    const-string v1, ", .channelInfo = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 51
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanDataPathConfirmInd;->channelInfo:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 52
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 53
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
