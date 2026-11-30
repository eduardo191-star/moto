.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRxPacketFateReport;
.super Ljava/lang/Object;
.source "WifiDebugRxPacketFateReport.java"


# instance fields
.field public fate:I

.field public frameInfo:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 5
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRxPacketFateReport;->fate:I

    .line 6
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRxPacketFateReport;->frameInfo:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;

    return-void
.end method

.method public static final readVectorFromParcel(Landroid/os/HwParcel;)Ljava/util/ArrayList;
    .registers 13

    .line 54
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-wide/16 v1, 0x10

    .line 55
    invoke-virtual {p0, v1, v2}, Landroid/os/HwParcel;->readBuffer(J)Landroid/os/HwBlob;

    move-result-object v1

    const-wide/16 v2, 0x8

    .line 58
    invoke-virtual {v1, v2, v3}, Landroid/os/HwBlob;->getInt32(J)I

    move-result v2

    mul-int/lit8 v3, v2, 0x38

    int-to-long v5, v3

    .line 60
    invoke-virtual {v1}, Landroid/os/HwBlob;->handle()J

    move-result-wide v7

    const-wide/16 v9, 0x0

    const/4 v11, 0x1

    move-object v4, p0

    .line 59
    invoke-virtual/range {v4 .. v11}, Landroid/os/HwParcel;->readEmbeddedBuffer(JJJZ)Landroid/os/HwBlob;

    move-result-object p0

    .line 63
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v1, 0x0

    :goto_24
    if-ge v1, v2, :cond_37

    .line 65
    new-instance v3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRxPacketFateReport;

    invoke-direct {v3}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRxPacketFateReport;-><init>()V

    mul-int/lit8 v5, v1, 0x38

    int-to-long v5, v5

    .line 66
    invoke-virtual {v3, v4, p0, v5, v6}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRxPacketFateReport;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    .line 67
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

    .line 16
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRxPacketFateReport;

    if-eq v2, v3, :cond_11

    return v1

    .line 19
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRxPacketFateReport;

    .line 20
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRxPacketFateReport;->fate:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRxPacketFateReport;->fate:I

    if-eq v2, v3, :cond_1a

    return v1

    .line 23
    :cond_1a
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRxPacketFateReport;->frameInfo:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRxPacketFateReport;->frameInfo:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;

    invoke-static {p0, p1}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_25

    return v1

    :cond_25
    return v0
.end method

.method public final hashCode()I
    .registers 2

    .line 31
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRxPacketFateReport;->fate:I

    .line 32
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRxPacketFateReport;->frameInfo:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;

    .line 33
    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 31
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V
    .registers 7

    .line 76
    invoke-virtual {p2, p3, p4}, Landroid/os/HwBlob;->getInt32(J)I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRxPacketFateReport;->fate:I

    .line 77
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRxPacketFateReport;->frameInfo:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;

    const-wide/16 v0, 0x8

    add-long/2addr p3, v0

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->readEmbeddedFromParcel(Landroid/os/HwParcel;Landroid/os/HwBlob;J)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 38
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.fate = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 41
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRxPacketFateReport;->fate:I

    invoke-static {v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRxPacketFate;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 42
    const-string v1, ", .frameInfo = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 43
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRxPacketFateReport;->frameInfo:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 44
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 45
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
