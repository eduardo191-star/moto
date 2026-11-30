.class public final Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/DppResponderBootstrapInfo;
.super Ljava/lang/Object;
.source "DppResponderBootstrapInfo.java"


# instance fields
.field public bootstrapId:I

.field public listenChannel:I

.field public uri:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 8
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/DppResponderBootstrapInfo;->bootstrapId:I

    .line 12
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/DppResponderBootstrapInfo;->listenChannel:I

    .line 17
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0}, Ljava/lang/String;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/DppResponderBootstrapInfo;->uri:Ljava/lang/String;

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

    .line 27
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/DppResponderBootstrapInfo;

    if-eq v2, v3, :cond_11

    return v1

    .line 30
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/DppResponderBootstrapInfo;

    .line 31
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/DppResponderBootstrapInfo;->bootstrapId:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/DppResponderBootstrapInfo;->bootstrapId:I

    if-eq v2, v3, :cond_1a

    return v1

    .line 34
    :cond_1a
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/DppResponderBootstrapInfo;->listenChannel:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/DppResponderBootstrapInfo;->listenChannel:I

    if-eq v2, v3, :cond_21

    return v1

    .line 37
    :cond_21
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/DppResponderBootstrapInfo;->uri:Ljava/lang/String;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/DppResponderBootstrapInfo;->uri:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2c

    return v1

    :cond_2c
    return v0
.end method

.method public final hashCode()I
    .registers 3

    .line 45
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/DppResponderBootstrapInfo;->bootstrapId:I

    .line 46
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/DppResponderBootstrapInfo;->listenChannel:I

    .line 47
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/DppResponderBootstrapInfo;->uri:Ljava/lang/String;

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

    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/DppResponderBootstrapInfo;->bootstrapId:I

    const-wide/16 v0, 0x4

    add-long/2addr v0, p3

    .line 94
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/DppResponderBootstrapInfo;->listenChannel:I

    const-wide/16 v0, 0x8

    add-long v7, p3, v0

    .line 95
    invoke-virtual {p2, v7, v8}, Landroid/os/HwBlob;->getString(J)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/DppResponderBootstrapInfo;->uri:Ljava/lang/String;

    .line 98
    invoke-virtual {p3}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    array-length p0, p0

    add-int/lit8 p0, p0, 0x1

    int-to-long v3, p0

    .line 99
    invoke-virtual {p2}, Landroid/os/HwBlob;->handle()J

    move-result-wide v5

    const/4 v9, 0x0

    move-object v2, p1

    .line 97
    invoke-virtual/range {v2 .. v9}, Landroid/os/HwParcel;->readEmbeddedBuffer(JJJZ)Landroid/os/HwBlob;

    return-void
.end method

.method public final readFromParcel(Landroid/os/HwParcel;)V
    .registers 5

    const-wide/16 v0, 0x18

    .line 66
    invoke-virtual {p1, v0, v1}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v0

    const-wide/16 v1, 0x0

    .line 67
    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/DppResponderBootstrapInfo;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 53
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.bootstrapId = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 56
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/DppResponderBootstrapInfo;->bootstrapId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 57
    const-string v1, ", .listenChannel = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 58
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/DppResponderBootstrapInfo;->listenChannel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 59
    const-string v1, ", .uri = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 60
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/DppResponderBootstrapInfo;->uri:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 61
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 62
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
