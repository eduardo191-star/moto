.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;
.super Ljava/lang/Object;
.source "NanSubscribeRequest.java"


# instance fields
.field public baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

.field public intfAddr:Ljava/util/ArrayList;

.field public isSsiRequiredForMatch:Z

.field public shouldUseSrf:Z

.field public srfRespondIfInAddressSet:Z

.field public srfType:I

.field public subscribeType:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

    const/4 v0, 0x0

    .line 12
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->subscribeType:I

    .line 18
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->srfType:I

    .line 25
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->srfRespondIfInAddressSet:Z

    .line 31
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->shouldUseSrf:Z

    .line 38
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->isSsiRequiredForMatch:Z

    .line 44
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->intfAddr:Ljava/util/ArrayList;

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

    .line 54
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;

    if-eq v2, v3, :cond_11

    return v1

    .line 57
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;

    .line 58
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1e

    return v1

    .line 61
    :cond_1e
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->subscribeType:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->subscribeType:I

    if-eq v2, v3, :cond_25

    return v1

    .line 64
    :cond_25
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->srfType:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->srfType:I

    if-eq v2, v3, :cond_2c

    return v1

    .line 67
    :cond_2c
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->srfRespondIfInAddressSet:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->srfRespondIfInAddressSet:Z

    if-eq v2, v3, :cond_33

    return v1

    .line 70
    :cond_33
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->shouldUseSrf:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->shouldUseSrf:Z

    if-eq v2, v3, :cond_3a

    return v1

    .line 73
    :cond_3a
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->isSsiRequiredForMatch:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->isSsiRequiredForMatch:Z

    if-eq v2, v3, :cond_41

    return v1

    .line 76
    :cond_41
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->intfAddr:Ljava/util/ArrayList;

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->intfAddr:Ljava/util/ArrayList;

    invoke-static {p0, p1}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4c

    return v1

    :cond_4c
    return v0
.end method

.method public final hashCode()I
    .registers 9

    .line 84
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

    .line 85
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->subscribeType:I

    .line 86
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->srfType:I

    .line 87
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->srfRespondIfInAddressSet:Z

    .line 88
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->shouldUseSrf:Z

    .line 89
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->isSsiRequiredForMatch:Z

    .line 90
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->intfAddr:Ljava/util/ArrayList;

    .line 91
    invoke-static {p0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array/range {v1 .. v7}, [Ljava/lang/Object;

    move-result-object p0

    .line 84
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 96
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.baseConfigs = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 99
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 100
    const-string v1, ", .subscribeType = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 101
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->subscribeType:I

    invoke-static {v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeType;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    const-string v1, ", .srfType = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->srfType:I

    invoke-static {v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSrfType;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 104
    const-string v1, ", .srfRespondIfInAddressSet = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 105
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->srfRespondIfInAddressSet:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 106
    const-string v1, ", .shouldUseSrf = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 107
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->shouldUseSrf:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 108
    const-string v1, ", .isSsiRequiredForMatch = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 109
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->isSsiRequiredForMatch:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 110
    const-string v1, ", .intfAddr = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 111
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->intfAddr:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 112
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 113
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final writeEmbeddedToBlob(Landroid/os/HwBlob;J)V
    .registers 12

    .line 194
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->baseConfigs:Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanDiscoveryCommonConfig;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    const-wide/16 v0, 0xb0

    add-long/2addr v0, p2

    .line 195
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->subscribeType:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0xb4

    add-long/2addr v0, p2

    .line 196
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->srfType:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0xb8

    add-long/2addr v0, p2

    .line 197
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->srfRespondIfInAddressSet:Z

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putBool(JZ)V

    const-wide/16 v0, 0xb9

    add-long/2addr v0, p2

    .line 198
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->shouldUseSrf:Z

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putBool(JZ)V

    const-wide/16 v0, 0xba

    add-long/2addr v0, p2

    .line 199
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->isSsiRequiredForMatch:Z

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putBool(JZ)V

    .line 201
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->intfAddr:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-wide/16 v1, 0xc0

    add-long/2addr v1, p2

    const-wide/16 v3, 0xc8

    add-long/2addr v3, p2

    .line 202
    invoke-virtual {p1, v3, v4, v0}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v3, 0xcc

    add-long/2addr p2, v3

    const/4 v3, 0x0

    .line 203
    invoke-virtual {p1, p2, p3, v3}, Landroid/os/HwBlob;->putBool(JZ)V

    .line 204
    new-instance p2, Landroid/os/HwBlob;

    mul-int/lit8 p3, v0, 0x6

    invoke-direct {p2, p3}, Landroid/os/HwBlob;-><init>(I)V

    :goto_4a
    if-ge v3, v0, :cond_69

    mul-int/lit8 p3, v3, 0x6

    int-to-long v4, p3

    .line 208
    iget-object p3, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->intfAddr:Ljava/util/ArrayList;

    invoke-virtual {p3, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [B

    if-eqz p3, :cond_63

    .line 210
    array-length v6, p3

    const/4 v7, 0x6

    if-ne v6, v7, :cond_63

    .line 214
    invoke-virtual {p2, v4, v5, p3}, Landroid/os/HwBlob;->putInt8Array(J[B)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_4a

    .line 211
    :cond_63
    const-string p0, "Array element is not of the expected length"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 218
    :cond_69
    invoke-virtual {p1, v1, v2, p2}, Landroid/os/HwBlob;->putBlob(JLandroid/os/HwBlob;)V

    return-void
.end method

.method public final writeToParcel(Landroid/os/HwParcel;)V
    .registers 5

    .line 170
    new-instance v0, Landroid/os/HwBlob;

    const/16 v1, 0xd0

    invoke-direct {v0, v1}, Landroid/os/HwBlob;-><init>(I)V

    const-wide/16 v1, 0x0

    .line 171
    invoke-virtual {p0, v0, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanSubscribeRequest;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    .line 172
    invoke-virtual {p1, v0}, Landroid/os/HwParcel;->writeBuffer(Landroid/os/HwBlob;)V

    return-void
.end method
