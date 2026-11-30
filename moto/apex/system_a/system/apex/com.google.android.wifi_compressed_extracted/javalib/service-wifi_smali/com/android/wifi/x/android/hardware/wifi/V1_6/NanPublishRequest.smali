.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;
.super Ljava/lang/Object;
.source "NanPublishRequest.java"


# instance fields
.field public autoAcceptDataPathRequests:Z

.field public baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;

.field public publishType:I

.field public txType:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;

    const/4 v0, 0x0

    .line 12
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->publishType:I

    .line 18
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->txType:I

    .line 25
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->autoAcceptDataPathRequests:Z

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

    .line 35
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;

    if-eq v2, v3, :cond_11

    return v1

    .line 38
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;

    .line 39
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1e

    return v1

    .line 42
    :cond_1e
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->publishType:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->publishType:I

    if-eq v2, v3, :cond_25

    return v1

    .line 45
    :cond_25
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->txType:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->txType:I

    if-eq v2, v3, :cond_2c

    return v1

    .line 48
    :cond_2c
    iget-boolean p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->autoAcceptDataPathRequests:Z

    iget-boolean p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->autoAcceptDataPathRequests:Z

    if-eq p0, p1, :cond_33

    return v1

    :cond_33
    return v0
.end method

.method public final hashCode()I
    .registers 4

    .line 56
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;

    .line 57
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->publishType:I

    .line 58
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->txType:I

    .line 59
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-boolean p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->autoAcceptDataPathRequests:Z

    .line 60
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 56
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 65
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.baseConfigs = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 68
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 69
    const-string v1, ", .publishType = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->publishType:I

    invoke-static {v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanPublishType;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 71
    const-string v1, ", .txType = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 72
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->txType:I

    invoke-static {v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanTxType;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    const-string v1, ", .autoAcceptDataPathRequests = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 74
    iget-boolean p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->autoAcceptDataPathRequests:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 75
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 76
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final writeEmbeddedToBlob(Landroid/os/HwBlob;J)V
    .registers 7

    .line 138
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    const-wide/16 v0, 0xc0

    add-long/2addr v0, p2

    .line 139
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->publishType:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0xc4

    add-long/2addr v0, p2

    .line 140
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->txType:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0xc8

    add-long/2addr p2, v0

    .line 141
    iget-boolean p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->autoAcceptDataPathRequests:Z

    invoke-virtual {p1, p2, p3, p0}, Landroid/os/HwBlob;->putBool(JZ)V

    return-void
.end method

.method public final writeToParcel(Landroid/os/HwParcel;)V
    .registers 5

    .line 114
    new-instance v0, Landroid/os/HwBlob;

    const/16 v1, 0xd0

    invoke-direct {v0, v1}, Landroid/os/HwBlob;-><init>(I)V

    const-wide/16 v1, 0x0

    .line 115
    invoke-virtual {p0, v0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanPublishRequest;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    .line 116
    invoke-virtual {p1, v0}, Landroid/os/HwParcel;->writeBuffer(Landroid/os/HwBlob;)V

    return-void
.end method
