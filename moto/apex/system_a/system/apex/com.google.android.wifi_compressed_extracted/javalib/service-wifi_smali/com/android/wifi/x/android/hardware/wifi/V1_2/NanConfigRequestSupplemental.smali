.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;
.super Ljava/lang/Object;
.source "NanConfigRequestSupplemental.java"


# instance fields
.field public discoveryBeaconIntervalMs:I

.field public enableDiscoveryWindowEarlyTermination:Z

.field public enableRanging:Z

.field public numberOfSpatialStreamsInDiscovery:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 14
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->discoveryBeaconIntervalMs:I

    .line 22
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->numberOfSpatialStreamsInDiscovery:I

    .line 28
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->enableDiscoveryWindowEarlyTermination:Z

    .line 33
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->enableRanging:Z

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

    .line 43
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;

    if-eq v2, v3, :cond_11

    return v1

    .line 46
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;

    .line 47
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->discoveryBeaconIntervalMs:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->discoveryBeaconIntervalMs:I

    if-eq v2, v3, :cond_1a

    return v1

    .line 50
    :cond_1a
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->numberOfSpatialStreamsInDiscovery:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->numberOfSpatialStreamsInDiscovery:I

    if-eq v2, v3, :cond_21

    return v1

    .line 53
    :cond_21
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->enableDiscoveryWindowEarlyTermination:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->enableDiscoveryWindowEarlyTermination:Z

    if-eq v2, v3, :cond_28

    return v1

    .line 56
    :cond_28
    iget-boolean p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->enableRanging:Z

    iget-boolean p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->enableRanging:Z

    if-eq p0, p1, :cond_2f

    return v1

    :cond_2f
    return v0
.end method

.method public final hashCode()I
    .registers 4

    .line 64
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->discoveryBeaconIntervalMs:I

    .line 65
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->numberOfSpatialStreamsInDiscovery:I

    .line 66
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->enableDiscoveryWindowEarlyTermination:Z

    .line 67
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v2}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-boolean p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->enableRanging:Z

    .line 68
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 64
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 73
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.discoveryBeaconIntervalMs = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 76
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->discoveryBeaconIntervalMs:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 77
    const-string v1, ", .numberOfSpatialStreamsInDiscovery = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 78
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->numberOfSpatialStreamsInDiscovery:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 79
    const-string v1, ", .enableDiscoveryWindowEarlyTermination = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 80
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->enableDiscoveryWindowEarlyTermination:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 81
    const-string v1, ", .enableRanging = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    iget-boolean p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->enableRanging:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 83
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 84
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final writeEmbeddedToBlob(Landroid/os/HwBlob;J)V
    .registers 7

    .line 146
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->discoveryBeaconIntervalMs:I

    invoke-virtual {p1, p2, p3, v0}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0x4

    add-long/2addr v0, p2

    .line 147
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->numberOfSpatialStreamsInDiscovery:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0x8

    add-long/2addr v0, p2

    .line 148
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->enableDiscoveryWindowEarlyTermination:Z

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putBool(JZ)V

    const-wide/16 v0, 0x9

    add-long/2addr p2, v0

    .line 149
    iget-boolean p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->enableRanging:Z

    invoke-virtual {p1, p2, p3, p0}, Landroid/os/HwBlob;->putBool(JZ)V

    return-void
.end method

.method public final writeToParcel(Landroid/os/HwParcel;)V
    .registers 5

    .line 122
    new-instance v0, Landroid/os/HwBlob;

    const/16 v1, 0xc

    invoke-direct {v0, v1}, Landroid/os/HwBlob;-><init>(I)V

    const-wide/16 v1, 0x0

    .line 123
    invoke-virtual {p0, v0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_2/NanConfigRequestSupplemental;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    .line 124
    invoke-virtual {p1, v0}, Landroid/os/HwParcel;->writeBuffer(Landroid/os/HwBlob;)V

    return-void
.end method
