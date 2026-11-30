.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;
.super Ljava/lang/Object;
.source "NanDebugConfig.java"


# instance fields
.field public clusterIdBottomRangeVal:S

.field public clusterIdTopRangeVal:S

.field public discoveryChannelMhzVal:[I

.field public hopCountForceVal:B

.field public intfAddrVal:[B

.field public ouiVal:I

.field public randomFactorForceVal:B

.field public useBeaconsInBandVal:[Z

.field public useSdfInBandVal:[Z

.field public validClusterIdVals:Z

.field public validDiscoveryChannelVal:Z

.field public validHopCountForceVal:Z

.field public validIntfAddrVal:Z

.field public validOuiVal:Z

.field public validRandomFactorForceVal:Z

.field public validUseBeaconsInBandVal:Z

.field public validUseSdfInBandVal:Z


# direct methods
.method public constructor <init>()V
    .registers 4

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 11
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validClusterIdVals:Z

    .line 12
    iput-short v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->clusterIdBottomRangeVal:S

    .line 13
    iput-short v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->clusterIdTopRangeVal:S

    .line 19
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validIntfAddrVal:Z

    const/4 v1, 0x6

    .line 20
    new-array v1, v1, [B

    iput-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->intfAddrVal:[B

    .line 25
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validOuiVal:Z

    .line 26
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->ouiVal:I

    .line 32
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validRandomFactorForceVal:Z

    .line 33
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->randomFactorForceVal:B

    .line 40
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validHopCountForceVal:Z

    .line 41
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->hopCountForceVal:B

    .line 46
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validDiscoveryChannelVal:Z

    const/4 v1, 0x3

    .line 47
    new-array v2, v1, [I

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->discoveryChannelMhzVal:[I

    .line 52
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validUseBeaconsInBandVal:Z

    .line 53
    new-array v2, v1, [Z

    iput-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->useBeaconsInBandVal:[Z

    .line 58
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validUseSdfInBandVal:Z

    .line 59
    new-array v0, v1, [Z

    iput-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->useSdfInBandVal:[Z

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

    .line 69
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;

    if-eq v2, v3, :cond_11

    return v1

    .line 72
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;

    .line 73
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validClusterIdVals:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validClusterIdVals:Z

    if-eq v2, v3, :cond_1a

    return v1

    .line 76
    :cond_1a
    iget-short v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->clusterIdBottomRangeVal:S

    iget-short v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->clusterIdBottomRangeVal:S

    if-eq v2, v3, :cond_21

    return v1

    .line 79
    :cond_21
    iget-short v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->clusterIdTopRangeVal:S

    iget-short v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->clusterIdTopRangeVal:S

    if-eq v2, v3, :cond_28

    return v1

    .line 82
    :cond_28
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validIntfAddrVal:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validIntfAddrVal:Z

    if-eq v2, v3, :cond_2f

    return v1

    .line 85
    :cond_2f
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->intfAddrVal:[B

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->intfAddrVal:[B

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3a

    return v1

    .line 88
    :cond_3a
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validOuiVal:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validOuiVal:Z

    if-eq v2, v3, :cond_41

    return v1

    .line 91
    :cond_41
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->ouiVal:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->ouiVal:I

    if-eq v2, v3, :cond_48

    return v1

    .line 94
    :cond_48
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validRandomFactorForceVal:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validRandomFactorForceVal:Z

    if-eq v2, v3, :cond_4f

    return v1

    .line 97
    :cond_4f
    iget-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->randomFactorForceVal:B

    iget-byte v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->randomFactorForceVal:B

    if-eq v2, v3, :cond_56

    return v1

    .line 100
    :cond_56
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validHopCountForceVal:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validHopCountForceVal:Z

    if-eq v2, v3, :cond_5d

    return v1

    .line 103
    :cond_5d
    iget-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->hopCountForceVal:B

    iget-byte v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->hopCountForceVal:B

    if-eq v2, v3, :cond_64

    return v1

    .line 106
    :cond_64
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validDiscoveryChannelVal:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validDiscoveryChannelVal:Z

    if-eq v2, v3, :cond_6b

    return v1

    .line 109
    :cond_6b
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->discoveryChannelMhzVal:[I

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->discoveryChannelMhzVal:[I

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_76

    return v1

    .line 112
    :cond_76
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validUseBeaconsInBandVal:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validUseBeaconsInBandVal:Z

    if-eq v2, v3, :cond_7d

    return v1

    .line 115
    :cond_7d
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->useBeaconsInBandVal:[Z

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->useBeaconsInBandVal:[Z

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_88

    return v1

    .line 118
    :cond_88
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validUseSdfInBandVal:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validUseSdfInBandVal:Z

    if-eq v2, v3, :cond_8f

    return v1

    .line 121
    :cond_8f
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->useSdfInBandVal:[Z

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->useSdfInBandVal:[Z

    invoke-static {p0, p1}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_9a

    return v1

    :cond_9a
    return v0
.end method

.method public final hashCode()I
    .registers 20

    move-object/from16 v0, p0

    .line 129
    iget-boolean v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validClusterIdVals:Z

    .line 130
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-short v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->clusterIdBottomRangeVal:S

    .line 131
    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-short v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->clusterIdTopRangeVal:S

    .line 132
    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-boolean v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validIntfAddrVal:Z

    .line 133
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->intfAddrVal:[B

    .line 134
    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget-boolean v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validOuiVal:Z

    .line 135
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->ouiVal:I

    .line 136
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget-boolean v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validRandomFactorForceVal:Z

    .line 137
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    iget-byte v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->randomFactorForceVal:B

    .line 138
    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    iget-boolean v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validHopCountForceVal:Z

    .line 139
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    iget-byte v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->hopCountForceVal:B

    .line 140
    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    iget-boolean v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validDiscoveryChannelVal:Z

    .line 141
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    iget-object v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->discoveryChannelMhzVal:[I

    .line 142
    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    iget-boolean v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validUseBeaconsInBandVal:Z

    .line 143
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    iget-object v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->useBeaconsInBandVal:[Z

    .line 144
    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    iget-boolean v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validUseSdfInBandVal:Z

    .line 145
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    iget-object v0, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->useSdfInBandVal:[Z

    .line 146
    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    filled-new-array/range {v2 .. v18}, [Ljava/lang/Object;

    move-result-object v0

    .line 129
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 151
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.validClusterIdVals = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 154
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validClusterIdVals:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 155
    const-string v1, ", .clusterIdBottomRangeVal = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 156
    iget-short v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->clusterIdBottomRangeVal:S

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 157
    const-string v1, ", .clusterIdTopRangeVal = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 158
    iget-short v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->clusterIdTopRangeVal:S

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 159
    const-string v1, ", .validIntfAddrVal = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 160
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validIntfAddrVal:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 161
    const-string v1, ", .intfAddrVal = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 162
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->intfAddrVal:[B

    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 163
    const-string v1, ", .validOuiVal = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 164
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validOuiVal:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 165
    const-string v1, ", .ouiVal = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 166
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->ouiVal:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 167
    const-string v1, ", .validRandomFactorForceVal = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 168
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validRandomFactorForceVal:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 169
    const-string v1, ", .randomFactorForceVal = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 170
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->randomFactorForceVal:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 171
    const-string v1, ", .validHopCountForceVal = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 172
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validHopCountForceVal:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 173
    const-string v1, ", .hopCountForceVal = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 174
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->hopCountForceVal:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 175
    const-string v1, ", .validDiscoveryChannelVal = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 176
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validDiscoveryChannelVal:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 177
    const-string v1, ", .discoveryChannelMhzVal = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 178
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->discoveryChannelMhzVal:[I

    invoke-static {v1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 179
    const-string v1, ", .validUseBeaconsInBandVal = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 180
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validUseBeaconsInBandVal:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 181
    const-string v1, ", .useBeaconsInBandVal = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 182
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->useBeaconsInBandVal:[Z

    invoke-static {v1}, Ljava/util/Arrays;->toString([Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 183
    const-string v1, ", .validUseSdfInBandVal = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 184
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validUseSdfInBandVal:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 185
    const-string v1, ", .useSdfInBandVal = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 186
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->useSdfInBandVal:[Z

    invoke-static {p0}, Ljava/util/Arrays;->toString([Z)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 187
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 188
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final writeEmbeddedToBlob(Landroid/os/HwBlob;J)V
    .registers 10

    .line 279
    iget-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validClusterIdVals:Z

    invoke-virtual {p1, p2, p3, v0}, Landroid/os/HwBlob;->putBool(JZ)V

    const-wide/16 v0, 0x2

    add-long/2addr v0, p2

    .line 280
    iget-short v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->clusterIdBottomRangeVal:S

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt16(JS)V

    const-wide/16 v0, 0x4

    add-long/2addr v0, p2

    .line 281
    iget-short v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->clusterIdTopRangeVal:S

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt16(JS)V

    const-wide/16 v0, 0x6

    add-long/2addr v0, p2

    .line 282
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validIntfAddrVal:Z

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putBool(JZ)V

    const-wide/16 v0, 0x7

    add-long/2addr v0, p2

    .line 285
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->intfAddrVal:[B

    .line 287
    const-string v3, "Array element is not of the expected length"

    if-eqz v2, :cond_aa

    array-length v4, v2

    const/4 v5, 0x6

    if-ne v4, v5, :cond_aa

    .line 291
    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt8Array(J[B)V

    const-wide/16 v0, 0xd

    add-long/2addr v0, p2

    .line 294
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validOuiVal:Z

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putBool(JZ)V

    const-wide/16 v0, 0x10

    add-long/2addr v0, p2

    .line 295
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->ouiVal:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0x14

    add-long/2addr v0, p2

    .line 296
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validRandomFactorForceVal:Z

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putBool(JZ)V

    const-wide/16 v0, 0x15

    add-long/2addr v0, p2

    .line 297
    iget-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->randomFactorForceVal:B

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt8(JB)V

    const-wide/16 v0, 0x16

    add-long/2addr v0, p2

    .line 298
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validHopCountForceVal:Z

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putBool(JZ)V

    const-wide/16 v0, 0x17

    add-long/2addr v0, p2

    .line 299
    iget-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->hopCountForceVal:B

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt8(JB)V

    const-wide/16 v0, 0x18

    add-long/2addr v0, p2

    .line 300
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validDiscoveryChannelVal:Z

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putBool(JZ)V

    const-wide/16 v0, 0x1c

    add-long/2addr v0, p2

    .line 303
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->discoveryChannelMhzVal:[I

    if-eqz v2, :cond_a6

    .line 305
    array-length v4, v2

    const/4 v5, 0x3

    if-ne v4, v5, :cond_a6

    .line 309
    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt32Array(J[I)V

    const-wide/16 v0, 0x28

    add-long/2addr v0, p2

    .line 312
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validUseBeaconsInBandVal:Z

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putBool(JZ)V

    const-wide/16 v0, 0x29

    add-long/2addr v0, p2

    .line 315
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->useBeaconsInBandVal:[Z

    if-eqz v2, :cond_a2

    .line 317
    array-length v4, v2

    if-ne v4, v5, :cond_a2

    .line 321
    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putBoolArray(J[Z)V

    const-wide/16 v0, 0x2c

    add-long/2addr v0, p2

    .line 324
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->validUseSdfInBandVal:Z

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putBool(JZ)V

    const-wide/16 v0, 0x2d

    add-long/2addr p2, v0

    .line 327
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_4/NanDebugConfig;->useSdfInBandVal:[Z

    if-eqz p0, :cond_9e

    .line 329
    array-length v0, p0

    if-ne v0, v5, :cond_9e

    .line 333
    invoke-virtual {p1, p2, p3, p0}, Landroid/os/HwBlob;->putBoolArray(J[Z)V

    return-void

    .line 330
    :cond_9e
    invoke-static {v3}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 318
    :cond_a2
    invoke-static {v3}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 306
    :cond_a6
    invoke-static {v3}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 288
    :cond_aa
    invoke-static {v3}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method
