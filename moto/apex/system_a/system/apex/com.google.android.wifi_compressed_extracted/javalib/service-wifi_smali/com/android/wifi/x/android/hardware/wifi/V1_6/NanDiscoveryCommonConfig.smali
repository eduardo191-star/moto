.class public final Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;
.super Ljava/lang/Object;
.source "NanDiscoveryCommonConfig.java"


# instance fields
.field public configRangingIndications:I

.field public disableDiscoveryTerminationIndication:Z

.field public disableFollowupReceivedIndication:Z

.field public disableMatchExpirationIndication:Z

.field public discoveryCount:B

.field public discoveryMatchIndicator:I

.field public discoveryWindowPeriod:S

.field public distanceEgressCm:S

.field public distanceIngressCm:S

.field public extendedServiceSpecificInfo:Ljava/util/ArrayList;

.field public rangingIntervalMsec:I

.field public rangingRequired:Z

.field public rxMatchFilter:Ljava/util/ArrayList;

.field public securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

.field public serviceName:Ljava/util/ArrayList;

.field public serviceSpecificInfo:Ljava/util/ArrayList;

.field public sessionId:B

.field public ttlSec:S

.field public txMatchFilter:Ljava/util/ArrayList;

.field public useRssiThreshold:Z


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 12
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->sessionId:B

    .line 17
    iput-short v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->ttlSec:S

    .line 24
    iput-short v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->discoveryWindowPeriod:S

    .line 30
    iput-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->discoveryCount:B

    .line 38
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->serviceName:Ljava/util/ArrayList;

    .line 43
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->discoveryMatchIndicator:I

    .line 50
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->serviceSpecificInfo:Ljava/util/ArrayList;

    .line 57
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->extendedServiceSpecificInfo:Ljava/util/ArrayList;

    .line 67
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->rxMatchFilter:Ljava/util/ArrayList;

    .line 77
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->txMatchFilter:Ljava/util/ArrayList;

    .line 84
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->useRssiThreshold:Z

    .line 90
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->disableDiscoveryTerminationIndication:Z

    .line 94
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->disableMatchExpirationIndication:Z

    .line 99
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->disableFollowupReceivedIndication:Z

    .line 105
    new-instance v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    invoke-direct {v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;-><init>()V

    iput-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    .line 116
    iput-boolean v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->rangingRequired:Z

    .line 123
    iput v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->rangingIntervalMsec:I

    .line 135
    iput-short v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->distanceIngressCm:S

    .line 136
    iput-short v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->distanceEgressCm:S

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

    .line 146
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;

    if-eq v2, v3, :cond_11

    return v1

    .line 149
    :cond_11
    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;

    .line 150
    iget-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->sessionId:B

    iget-byte v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->sessionId:B

    if-eq v2, v3, :cond_1a

    return v1

    .line 153
    :cond_1a
    iget-short v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->ttlSec:S

    iget-short v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->ttlSec:S

    if-eq v2, v3, :cond_21

    return v1

    .line 156
    :cond_21
    iget-short v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->discoveryWindowPeriod:S

    iget-short v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->discoveryWindowPeriod:S

    if-eq v2, v3, :cond_28

    return v1

    .line 159
    :cond_28
    iget-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->discoveryCount:B

    iget-byte v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->discoveryCount:B

    if-eq v2, v3, :cond_2f

    return v1

    .line 162
    :cond_2f
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->serviceName:Ljava/util/ArrayList;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->serviceName:Ljava/util/ArrayList;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3a

    return v1

    .line 165
    :cond_3a
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->discoveryMatchIndicator:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->discoveryMatchIndicator:I

    if-eq v2, v3, :cond_41

    return v1

    .line 168
    :cond_41
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->serviceSpecificInfo:Ljava/util/ArrayList;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->serviceSpecificInfo:Ljava/util/ArrayList;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4c

    return v1

    .line 171
    :cond_4c
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->extendedServiceSpecificInfo:Ljava/util/ArrayList;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->extendedServiceSpecificInfo:Ljava/util/ArrayList;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_57

    return v1

    .line 174
    :cond_57
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->rxMatchFilter:Ljava/util/ArrayList;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->rxMatchFilter:Ljava/util/ArrayList;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_62

    return v1

    .line 177
    :cond_62
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->txMatchFilter:Ljava/util/ArrayList;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->txMatchFilter:Ljava/util/ArrayList;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6d

    return v1

    .line 180
    :cond_6d
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->useRssiThreshold:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->useRssiThreshold:Z

    if-eq v2, v3, :cond_74

    return v1

    .line 183
    :cond_74
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->disableDiscoveryTerminationIndication:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->disableDiscoveryTerminationIndication:Z

    if-eq v2, v3, :cond_7b

    return v1

    .line 186
    :cond_7b
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->disableMatchExpirationIndication:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->disableMatchExpirationIndication:Z

    if-eq v2, v3, :cond_82

    return v1

    .line 189
    :cond_82
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->disableFollowupReceivedIndication:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->disableFollowupReceivedIndication:Z

    if-eq v2, v3, :cond_89

    return v1

    .line 192
    :cond_89
    iget-object v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_94

    return v1

    .line 195
    :cond_94
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->rangingRequired:Z

    iget-boolean v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->rangingRequired:Z

    if-eq v2, v3, :cond_9b

    return v1

    .line 198
    :cond_9b
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->rangingIntervalMsec:I

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->rangingIntervalMsec:I

    if-eq v2, v3, :cond_a2

    return v1

    .line 201
    :cond_a2
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->configRangingIndications:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->configRangingIndications:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/os/HidlSupport;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b5

    return v1

    .line 204
    :cond_b5
    iget-short v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->distanceIngressCm:S

    iget-short v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->distanceIngressCm:S

    if-eq v2, v3, :cond_bc

    return v1

    .line 207
    :cond_bc
    iget-short p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->distanceEgressCm:S

    iget-short p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->distanceEgressCm:S

    if-eq p0, p1, :cond_c3

    return v1

    :cond_c3
    return v0
.end method

.method public final hashCode()I
    .registers 23

    move-object/from16 v0, p0

    .line 215
    iget-byte v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->sessionId:B

    .line 216
    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-short v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->ttlSec:S

    .line 217
    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-short v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->discoveryWindowPeriod:S

    .line 218
    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-byte v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->discoveryCount:B

    .line 219
    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->serviceName:Ljava/util/ArrayList;

    .line 220
    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->discoveryMatchIndicator:I

    .line 221
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget-object v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->serviceSpecificInfo:Ljava/util/ArrayList;

    .line 222
    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget-object v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->extendedServiceSpecificInfo:Ljava/util/ArrayList;

    .line 223
    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    iget-object v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->rxMatchFilter:Ljava/util/ArrayList;

    .line 224
    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    iget-object v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->txMatchFilter:Ljava/util/ArrayList;

    .line 225
    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    iget-boolean v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->useRssiThreshold:Z

    .line 226
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    iget-boolean v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->disableDiscoveryTerminationIndication:Z

    .line 227
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    iget-boolean v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->disableMatchExpirationIndication:Z

    .line 228
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    iget-boolean v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->disableFollowupReceivedIndication:Z

    .line 229
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    iget-object v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    .line 230
    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    iget-boolean v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->rangingRequired:Z

    .line 231
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    iget v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->rangingIntervalMsec:I

    .line 232
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    iget v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->configRangingIndications:I

    .line 233
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    iget-short v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->distanceIngressCm:S

    .line 234
    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-static {v1}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    iget-short v0, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->distanceEgressCm:S

    .line 235
    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    invoke-static {v0}, Landroid/os/HidlSupport;->deepHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    filled-new-array/range {v2 .. v21}, [Ljava/lang/Object;

    move-result-object v0

    .line 215
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 240
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{.sessionId = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 243
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->sessionId:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 244
    const-string v1, ", .ttlSec = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 245
    iget-short v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->ttlSec:S

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 246
    const-string v1, ", .discoveryWindowPeriod = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 247
    iget-short v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->discoveryWindowPeriod:S

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 248
    const-string v1, ", .discoveryCount = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 249
    iget-byte v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->discoveryCount:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 250
    const-string v1, ", .serviceName = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 251
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->serviceName:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 252
    const-string v1, ", .discoveryMatchIndicator = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 253
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->discoveryMatchIndicator:I

    invoke-static {v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanMatchAlg;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 254
    const-string v1, ", .serviceSpecificInfo = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 255
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->serviceSpecificInfo:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 256
    const-string v1, ", .extendedServiceSpecificInfo = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 257
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->extendedServiceSpecificInfo:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 258
    const-string v1, ", .rxMatchFilter = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 259
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->rxMatchFilter:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 260
    const-string v1, ", .txMatchFilter = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 261
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->txMatchFilter:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 262
    const-string v1, ", .useRssiThreshold = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 263
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->useRssiThreshold:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 264
    const-string v1, ", .disableDiscoveryTerminationIndication = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 265
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->disableDiscoveryTerminationIndication:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 266
    const-string v1, ", .disableMatchExpirationIndication = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 267
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->disableMatchExpirationIndication:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 268
    const-string v1, ", .disableFollowupReceivedIndication = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 269
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->disableFollowupReceivedIndication:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 270
    const-string v1, ", .securityConfig = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 271
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 272
    const-string v1, ", .rangingRequired = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 273
    iget-boolean v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->rangingRequired:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 274
    const-string v1, ", .rangingIntervalMsec = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 275
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->rangingIntervalMsec:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 276
    const-string v1, ", .configRangingIndications = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 277
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->configRangingIndications:I

    invoke-static {v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/NanRangingIndication;->dumpBitfield(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 278
    const-string v1, ", .distanceIngressCm = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 279
    iget-short v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->distanceIngressCm:S

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 280
    const-string v1, ", .distanceEgressCm = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 281
    iget-short p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->distanceEgressCm:S

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 282
    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 283
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final writeEmbeddedToBlob(Landroid/os/HwBlob;J)V
    .registers 13

    .line 421
    iget-byte v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->sessionId:B

    invoke-virtual {p1, p2, p3, v0}, Landroid/os/HwBlob;->putInt8(JB)V

    const-wide/16 v0, 0x2

    add-long/2addr v0, p2

    .line 422
    iget-short v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->ttlSec:S

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt16(JS)V

    const-wide/16 v0, 0x4

    add-long/2addr v0, p2

    .line 423
    iget-short v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->discoveryWindowPeriod:S

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt16(JS)V

    const-wide/16 v0, 0x6

    add-long/2addr v0, p2

    .line 424
    iget-byte v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->discoveryCount:B

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt8(JB)V

    .line 426
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->serviceName:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-wide/16 v1, 0x8

    add-long/2addr v1, p2

    const-wide/16 v3, 0x10

    add-long/2addr v3, p2

    .line 427
    invoke-virtual {p1, v3, v4, v0}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v3, 0x14

    add-long/2addr v3, p2

    const/4 v5, 0x0

    .line 428
    invoke-virtual {p1, v3, v4, v5}, Landroid/os/HwBlob;->putBool(JZ)V

    .line 429
    new-instance v3, Landroid/os/HwBlob;

    invoke-direct {v3, v0}, Landroid/os/HwBlob;-><init>(I)V

    move v4, v5

    :goto_39
    if-ge v4, v0, :cond_4e

    int-to-long v6, v4

    .line 431
    iget-object v8, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->serviceName:Ljava/util/ArrayList;

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Byte;

    invoke-virtual {v8}, Ljava/lang/Byte;->byteValue()B

    move-result v8

    invoke-virtual {v3, v6, v7, v8}, Landroid/os/HwBlob;->putInt8(JB)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_39

    .line 433
    :cond_4e
    invoke-virtual {p1, v1, v2, v3}, Landroid/os/HwBlob;->putBlob(JLandroid/os/HwBlob;)V

    const-wide/16 v0, 0x18

    add-long/2addr v0, p2

    .line 435
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->discoveryMatchIndicator:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt32(JI)V

    .line 437
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->serviceSpecificInfo:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-wide/16 v1, 0x20

    add-long/2addr v1, p2

    const-wide/16 v3, 0x28

    add-long/2addr v3, p2

    .line 438
    invoke-virtual {p1, v3, v4, v0}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v3, 0x2c

    add-long/2addr v3, p2

    .line 439
    invoke-virtual {p1, v3, v4, v5}, Landroid/os/HwBlob;->putBool(JZ)V

    .line 440
    new-instance v3, Landroid/os/HwBlob;

    invoke-direct {v3, v0}, Landroid/os/HwBlob;-><init>(I)V

    move v4, v5

    :goto_74
    if-ge v4, v0, :cond_89

    int-to-long v6, v4

    .line 442
    iget-object v8, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->serviceSpecificInfo:Ljava/util/ArrayList;

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Byte;

    invoke-virtual {v8}, Ljava/lang/Byte;->byteValue()B

    move-result v8

    invoke-virtual {v3, v6, v7, v8}, Landroid/os/HwBlob;->putInt8(JB)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_74

    .line 444
    :cond_89
    invoke-virtual {p1, v1, v2, v3}, Landroid/os/HwBlob;->putBlob(JLandroid/os/HwBlob;)V

    .line 447
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->extendedServiceSpecificInfo:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-wide/16 v1, 0x30

    add-long/2addr v1, p2

    const-wide/16 v3, 0x38

    add-long/2addr v3, p2

    .line 448
    invoke-virtual {p1, v3, v4, v0}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v3, 0x3c

    add-long/2addr v3, p2

    .line 449
    invoke-virtual {p1, v3, v4, v5}, Landroid/os/HwBlob;->putBool(JZ)V

    .line 450
    new-instance v3, Landroid/os/HwBlob;

    invoke-direct {v3, v0}, Landroid/os/HwBlob;-><init>(I)V

    move v4, v5

    :goto_a7
    if-ge v4, v0, :cond_bc

    int-to-long v6, v4

    .line 452
    iget-object v8, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->extendedServiceSpecificInfo:Ljava/util/ArrayList;

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Byte;

    invoke-virtual {v8}, Ljava/lang/Byte;->byteValue()B

    move-result v8

    invoke-virtual {v3, v6, v7, v8}, Landroid/os/HwBlob;->putInt8(JB)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_a7

    .line 454
    :cond_bc
    invoke-virtual {p1, v1, v2, v3}, Landroid/os/HwBlob;->putBlob(JLandroid/os/HwBlob;)V

    .line 457
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->rxMatchFilter:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-wide/16 v1, 0x40

    add-long/2addr v1, p2

    const-wide/16 v3, 0x48

    add-long/2addr v3, p2

    .line 458
    invoke-virtual {p1, v3, v4, v0}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v3, 0x4c

    add-long/2addr v3, p2

    .line 459
    invoke-virtual {p1, v3, v4, v5}, Landroid/os/HwBlob;->putBool(JZ)V

    .line 460
    new-instance v3, Landroid/os/HwBlob;

    invoke-direct {v3, v0}, Landroid/os/HwBlob;-><init>(I)V

    move v4, v5

    :goto_da
    if-ge v4, v0, :cond_ef

    int-to-long v6, v4

    .line 462
    iget-object v8, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->rxMatchFilter:Ljava/util/ArrayList;

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Byte;

    invoke-virtual {v8}, Ljava/lang/Byte;->byteValue()B

    move-result v8

    invoke-virtual {v3, v6, v7, v8}, Landroid/os/HwBlob;->putInt8(JB)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_da

    .line 464
    :cond_ef
    invoke-virtual {p1, v1, v2, v3}, Landroid/os/HwBlob;->putBlob(JLandroid/os/HwBlob;)V

    .line 467
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->txMatchFilter:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-wide/16 v1, 0x50

    add-long/2addr v1, p2

    const-wide/16 v3, 0x58

    add-long/2addr v3, p2

    .line 468
    invoke-virtual {p1, v3, v4, v0}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v3, 0x5c

    add-long/2addr v3, p2

    .line 469
    invoke-virtual {p1, v3, v4, v5}, Landroid/os/HwBlob;->putBool(JZ)V

    .line 470
    new-instance v3, Landroid/os/HwBlob;

    invoke-direct {v3, v0}, Landroid/os/HwBlob;-><init>(I)V

    :goto_10c
    if-ge v5, v0, :cond_121

    int-to-long v6, v5

    .line 472
    iget-object v4, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->txMatchFilter:Ljava/util/ArrayList;

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Byte;

    invoke-virtual {v4}, Ljava/lang/Byte;->byteValue()B

    move-result v4

    invoke-virtual {v3, v6, v7, v4}, Landroid/os/HwBlob;->putInt8(JB)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_10c

    .line 474
    :cond_121
    invoke-virtual {p1, v1, v2, v3}, Landroid/os/HwBlob;->putBlob(JLandroid/os/HwBlob;)V

    const-wide/16 v0, 0x60

    add-long/2addr v0, p2

    .line 476
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->useRssiThreshold:Z

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putBool(JZ)V

    const-wide/16 v0, 0x61

    add-long/2addr v0, p2

    .line 477
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->disableDiscoveryTerminationIndication:Z

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putBool(JZ)V

    const-wide/16 v0, 0x62

    add-long/2addr v0, p2

    .line 478
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->disableMatchExpirationIndication:Z

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putBool(JZ)V

    const-wide/16 v0, 0x63

    add-long/2addr v0, p2

    .line 479
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->disableFollowupReceivedIndication:Z

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putBool(JZ)V

    .line 480
    iget-object v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->securityConfig:Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;

    const-wide/16 v1, 0x68

    add-long/2addr v1, p2

    invoke-virtual {v0, p1, v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDataPathSecurityConfig;->writeEmbeddedToBlob(Landroid/os/HwBlob;J)V

    const-wide/16 v0, 0xb0

    add-long/2addr v0, p2

    .line 481
    iget-boolean v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->rangingRequired:Z

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putBool(JZ)V

    const-wide/16 v0, 0xb4

    add-long/2addr v0, p2

    .line 482
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->rangingIntervalMsec:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0xb8

    add-long/2addr v0, p2

    .line 483
    iget v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->configRangingIndications:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt32(JI)V

    const-wide/16 v0, 0xbc

    add-long/2addr v0, p2

    .line 484
    iget-short v2, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->distanceIngressCm:S

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/HwBlob;->putInt16(JS)V

    const-wide/16 v0, 0xbe

    add-long/2addr p2, v0

    .line 485
    iget-short p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/NanDiscoveryCommonConfig;->distanceEgressCm:S

    invoke-virtual {p1, p2, p3, p0}, Landroid/os/HwBlob;->putInt16(JS)V

    return-void
.end method
