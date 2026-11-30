.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;
.super Ljava/lang/Object;
.source "NanEnableRequest.java"


# instance fields
.field public configParams:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;

.field public debugConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDebugConfig;

.field public hopCountMax:B

.field public operateInBand:[Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    .line 8
    new-array v0, v0, [Z

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;->operateInBand:[Z

    const/4 v0, 0x0

    .line 12
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;->hopCountMax:B

    .line 17
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;->configParams:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;

    .line 21
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDebugConfig;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDebugConfig;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;->debugConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDebugConfig;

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

    .line 31
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;

    if-eq v2, v3, :cond_11

    return v1

    .line 34
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;

    .line 35
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;->operateInBand:[Z

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;->operateInBand:[Z

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1e

    return v1

    .line 38
    :cond_1e
    iget-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;->hopCountMax:B

    iget-byte v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;->hopCountMax:B

    if-eq v2, v3, :cond_25

    return v1

    .line 41
    :cond_25
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;->configParams:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;->configParams:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_30

    return v1

    .line 44
    :cond_30
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;->debugConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDebugConfig;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;->debugConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDebugConfig;

    invoke-static {p0, p1}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3b

    return v1

    :cond_3b
    return v0
.end method

.method public final hashCode()I
    .registers 4

    .line 52
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;->operateInBand:[Z

    .line 53
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;->hopCountMax:B

    .line 54
    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;->configParams:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;

    .line 55
    invoke-static {v2}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;->debugConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDebugConfig;

    .line 56
    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 52
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 61
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.operateInBand = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 64
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;->operateInBand:[Z

    invoke-static {v1}, Ljava/util/Arrays;->toString([Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    const-string v1, ", .hopCountMax = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 66
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;->hopCountMax:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 67
    const-string v1, ", .configParams = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;->configParams:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 69
    const-string v1, ", .debugConfigs = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;->debugConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDebugConfig;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 71
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 72
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final writeEmbeddedToBlob(Landroid/os/HwBlob;J)V
    .registers 7

    .line 140
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;->operateInBand:[Z

    if-eqz v0, :cond_24

    .line 142
    array-length v1, v0

    const/4 v2, 0x2

    if-ne v1, v2, :cond_24

    .line 146
    invoke-virtual {p1, p2, p3, v0}, Landroid/os/HwBlob;->putBoolArray(J[Z)V

    const-wide/16 v0, 0x2

    add-long/2addr v0, p2

    .line 149
    iget-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;->hopCountMax:B

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt8(JB)V

    .line 150
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;->configParams:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;

    const-wide/16 v1, 0x4

    add-long/2addr v1, p2

    invoke-virtual {v0, p1, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanConfigRequest;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    .line 151
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;->debugConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDebugConfig;

    const-wide/16 v0, 0x24

    add-long/2addr p2, v0

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDebugConfig;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    return-void

    .line 143
    :cond_24
    const-string p0, "Array element is not of the expected length"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public final writeToParcel(Landroid/os/HwParcel;)V
    .registers 5

    .line 114
    new-instance v0, Landroid/os/HwBlob;

    const/16 v1, 0x50

    invoke-direct {v0, v1}, Landroid/os/HwBlob;-><init>(I)V

    const-wide/16 v1, 0x0

    .line 115
    invoke-virtual {p0, v0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanEnableRequest;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    .line 116
    invoke-virtual {p1, v0}, Landroid/os/HwParcel;->writeBuffer(Landroid/os/HwBlob;)V

    return-void
.end method
