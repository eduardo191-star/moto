.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;
.super Ljava/lang/Object;
.source "NanDataPathRequestInd.java"


# instance fields
.field public appInfo:Ljava/util/ArrayList;

.field public discoverySessionId:B

.field public ndpInstanceId:I

.field public peerDiscMacAddr:[B

.field public securityRequired:Z


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 10
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->discoverySessionId:B

    const/4 v1, 0x6

    .line 15
    new-array v1, v1, [B

    iput-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->peerDiscMacAddr:[B

    .line 19
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->ndpInstanceId:I

    .line 24
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->securityRequired:Z

    .line 32
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->appInfo:Ljava/util/ArrayList;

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

    .line 42
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;

    if-eq v2, v3, :cond_11

    return v1

    .line 45
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;

    .line 46
    iget-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->discoverySessionId:B

    iget-byte v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->discoverySessionId:B

    if-eq v2, v3, :cond_1a

    return v1

    .line 49
    :cond_1a
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->peerDiscMacAddr:[B

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->peerDiscMacAddr:[B

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_25

    return v1

    .line 52
    :cond_25
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->ndpInstanceId:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->ndpInstanceId:I

    if-eq v2, v3, :cond_2c

    return v1

    .line 55
    :cond_2c
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->securityRequired:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->securityRequired:Z

    if-eq v2, v3, :cond_33

    return v1

    .line 58
    :cond_33
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->appInfo:Ljava/util/ArrayList;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->appInfo:Ljava/util/ArrayList;

    invoke-static {p0, p1}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3e

    return v1

    :cond_3e
    return v0
.end method

.method public final hashCode()I
    .registers 5

    .line 66
    iget-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->discoverySessionId:B

    .line 67
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->peerDiscMacAddr:[B

    .line 68
    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->ndpInstanceId:I

    .line 69
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-boolean v3, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->securityRequired:Z

    .line 70
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v3}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->appInfo:Ljava/util/ArrayList;

    .line 71
    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, v2, v3, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 66
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V
    .registers 15

    .line 120
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt8(J)B

    move-result v0

    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->discoverySessionId:B

    const-wide/16 v0, 0x1

    add-long/2addr v0, p3

    .line 123
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->peerDiscMacAddr:[B

    const/4 v3, 0x6

    invoke-virtual {p2, v0, v1, v2, v3}, Landroid/os/HwBlob;->copyToInt8Array(J[BI)V

    const-wide/16 v0, 0x8

    add-long/2addr v0, p3

    .line 126
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getInt32(J)I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->ndpInstanceId:I

    const-wide/16 v0, 0xc

    add-long/2addr v0, p3

    .line 127
    invoke-virtual {p2, v0, v1}, Landroid/os/HwBlob;->getBool(J)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->securityRequired:Z

    const-wide/16 v0, 0x10

    add-long v7, p3, v0

    const-wide/16 v0, 0x18

    add-long/2addr p3, v0

    .line 129
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result p3

    int-to-long v3, p3

    .line 131
    invoke-virtual {p2}, Landroid/os/HwBlob;->handle()J

    move-result-wide v5

    const/4 v9, 0x1

    move-object v2, p1

    .line 130
    invoke-virtual/range {v2 .. v9}, Landroid/os/HwParcel;->readEmbeddedBuffer(JJJZ)Landroid/os/HwBlob;

    move-result-object p1

    .line 134
    iget-object p2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->appInfo:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->clear()V

    const/4 p2, 0x0

    :goto_3d
    if-ge p2, p3, :cond_50

    int-to-long v0, p2

    .line 137
    invoke-virtual {p1, v0, v1}, Landroid/os/HwBlob;->getInt8(J)B

    move-result p4

    .line 138
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->appInfo:Ljava/util/ArrayList;

    invoke-static {p4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p4

    invoke-virtual {v0, p4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p2, p2, 0x1

    goto :goto_3d

    :cond_50
    return-void
.end method

.method public final readFromParcel(Landroid/os/HwParcel;)V
    .registers 5

    const-wide/16 v0, 0x20

    .line 93
    invoke-virtual {p1, v0, v1}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v0

    const-wide/16 v1, 0x0

    .line 94
    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 76
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.discoverySessionId = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 79
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->discoverySessionId:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 80
    const-string v1, ", .peerDiscMacAddr = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->peerDiscMacAddr:[B

    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    const-string v1, ", .ndpInstanceId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->ndpInstanceId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 84
    const-string v1, ", .securityRequired = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->securityRequired:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 86
    const-string v1, ", .appInfo = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDataPathRequestInd;->appInfo:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 88
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
