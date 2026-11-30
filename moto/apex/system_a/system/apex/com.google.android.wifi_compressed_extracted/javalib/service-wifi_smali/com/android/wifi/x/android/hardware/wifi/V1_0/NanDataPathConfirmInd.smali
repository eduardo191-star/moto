.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;
.super Ljava/lang/Object;
.source "NanDataPathConfirmInd.java"


# instance fields
.field public appInfo:Ljava/util/ArrayList;

.field public dataPathSetupSuccess:Z

.field public ndpInstanceId:I

.field public peerNdiMacAddr:[B

.field public status:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 8
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->ndpInstanceId:I

    .line 12
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->dataPathSetupSuccess:Z

    const/4 v0, 0x6

    .line 16
    new-array v0, v0, [B

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->peerNdiMacAddr:[B

    .line 24
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->appInfo:Ljava/util/ArrayList;

    .line 28
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->status:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;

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

    .line 38
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;

    if-eq v2, v3, :cond_11

    return v1

    .line 41
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;

    .line 42
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->ndpInstanceId:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->ndpInstanceId:I

    if-eq v2, v3, :cond_1a

    return v1

    .line 45
    :cond_1a
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->dataPathSetupSuccess:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->dataPathSetupSuccess:Z

    if-eq v2, v3, :cond_21

    return v1

    .line 48
    :cond_21
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->peerNdiMacAddr:[B

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->peerNdiMacAddr:[B

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2c

    return v1

    .line 51
    :cond_2c
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->appInfo:Ljava/util/ArrayList;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->appInfo:Ljava/util/ArrayList;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_37

    return v1

    .line 54
    :cond_37
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->status:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->status:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;

    invoke-static {p0, p1}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_42

    return v1

    :cond_42
    return v0
.end method

.method public final hashCode()I
    .registers 5

    .line 62
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->ndpInstanceId:I

    .line 63
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->dataPathSetupSuccess:Z

    .line 64
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->peerNdiMacAddr:[B

    .line 65
    invoke-static {v2}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->appInfo:Ljava/util/ArrayList;

    .line 66
    invoke-static {v3}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->status:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;

    .line 67
    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, v2, v3, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 62
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V
    .registers 15

    .line 116
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->ndpInstanceId:I

    const-wide/16 v0, 0x4

    add-long/2addr v0, p3

    .line 117
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getBool(J)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->dataPathSetupSuccess:Z

    const-wide/16 v0, 0x5

    add-long/2addr v0, p3

    .line 120
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->peerNdiMacAddr:[B

    const/4 v3, 0x6

    invoke-virtual {p2, v0, v1, v2, v3}, Landroid/os/HwBlob;->copyToInt8Array(J[BI)V

    const-wide/16 v0, 0x10

    add-long v7, p3, v0

    const-wide/16 v0, 0x18

    add-long/2addr v0, p3

    .line 124
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result v0

    int-to-long v3, v0

    .line 126
    invoke-virtual {p2}, Landroid/os/HwBlob;->handle()J

    move-result-wide v5

    const/4 v9, 0x1

    move-object v2, p1

    .line 125
    invoke-virtual/range {v2 .. v9}, Landroid/os/HwParcel;->readEmbeddedBuffer(JJJZ)Landroid/os/HwBlob;

    move-result-object p1

    .line 129
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->appInfo:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    const/4 v1, 0x0

    :goto_34
    if-ge v1, v0, :cond_47

    int-to-long v3, v1

    .line 132
    invoke-virtual {p1, v3, v4}, Landroid/os/HwBlob;->getInt8(J)B

    move-result v3

    .line 133
    iget-object v4, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->appInfo:Ljava/util/ArrayList;

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_34

    .line 136
    :cond_47
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->status:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;

    const-wide/16 v0, 0x20

    add-long/2addr p3, v0

    invoke-virtual {p0, v2, p2, p3, p4}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    return-void
.end method

.method public final readFromParcel(Landroid/os/HwParcel;)V
    .registers 5

    const-wide/16 v0, 0x38

    .line 89
    invoke-virtual {p1, v0, v1}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v0

    const-wide/16 v1, 0x0

    .line 90
    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 72
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.ndpInstanceId = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 75
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->ndpInstanceId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 76
    const-string v1, ", .dataPathSetupSuccess = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 77
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->dataPathSetupSuccess:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 78
    const-string v1, ", .peerNdiMacAddr = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 79
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->peerNdiMacAddr:[B

    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 80
    const-string v1, ", .appInfo = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->appInfo:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 82
    const-string v1, ", .status = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathConfirmInd;->status:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiNanStatus;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 84
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
