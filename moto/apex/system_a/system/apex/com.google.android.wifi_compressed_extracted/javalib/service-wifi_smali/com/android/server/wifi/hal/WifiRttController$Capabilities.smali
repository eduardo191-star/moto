.class public Lcom/android/server/wifi/hal/WifiRttController$Capabilities;
.super Ljava/lang/Object;
.source "WifiRttController.java"


# instance fields
.field public akmsSupported:I

.field public azBwSupported:I

.field public azPreambleSupported:I

.field public bwSupported:I

.field public cipherSuitesSupported:I

.field public lciSupported:Z

.field public lcrSupported:Z

.field public maxSupportedSecureHeLtfProtocolVersion:I

.field public mcVersion:B

.field public ntbInitiatorSupported:Z

.field public ntbResponderSupported:Z

.field public oneSidedRttSupported:Z

.field public preambleSupported:I

.field public rangingFrameProtectionSupported:Z

.field public responderSupported:Z

.field public rttFtmSupported:Z

.field public secureHeLtfSupported:Z


# direct methods
.method public constructor <init>(Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;)V
    .registers 4

    .line 169
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 170
    iget-boolean v0, p1, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->rttOneSidedSupported:Z

    iput-boolean v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->oneSidedRttSupported:Z

    .line 171
    iget-boolean v0, p1, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->lciSupported:Z

    iput-boolean v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->lciSupported:Z

    .line 172
    iget-boolean v0, p1, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->lcrSupported:Z

    iput-boolean v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->lcrSupported:Z

    .line 173
    iget-boolean v0, p1, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->responderSupported:Z

    iput-boolean v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->responderSupported:Z

    .line 174
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->preambleSupport:I

    iput v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->preambleSupported:I

    .line 175
    iget-byte v0, p1, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->mcVersion:B

    iput-byte v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->mcVersion:B

    .line 176
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->bwSupport:I

    iput v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->bwSupported:I

    .line 177
    iget-boolean v0, p1, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->rttFtmSupported:Z

    iput-boolean v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->rttFtmSupported:Z

    .line 178
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->azPreambleSupport:I

    iput v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->azPreambleSupported:I

    .line 179
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->azBwSupport:I

    iput v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->azBwSupported:I

    .line 180
    iget-boolean v0, p1, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->ntbInitiatorSupported:Z

    iput-boolean v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->ntbInitiatorSupported:Z

    .line 181
    iget-boolean v0, p1, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->ntbResponderSupported:Z

    iput-boolean v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->ntbResponderSupported:Z

    .line 182
    iget-boolean v0, p1, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->secureHeLtfSupported:Z

    iput-boolean v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->secureHeLtfSupported:Z

    .line 183
    iget-boolean v0, p1, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->rangingFrameProtectionSupported:Z

    iput-boolean v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->rangingFrameProtectionSupported:Z

    .line 184
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->maxSupportedSecureHeLtfProtocolVersion:I

    iput v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->maxSupportedSecureHeLtfProtocolVersion:I

    .line 186
    iget-wide v0, p1, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->akmsSupported:J

    invoke-static {v0, v1}, Lcom/android/server/wifi/hal/WifiRttController;->-$$Nest$smconvertAkmsToFramework(J)I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->akmsSupported:I

    .line 187
    iget-wide v0, p1, Lcom/android/wifi/x/android/hardware/wifi/RttCapabilities;->cipherSuitesSupported:J

    invoke-static {v0, v1}, Lcom/android/server/wifi/hal/WifiRttController;->-$$Nest$smconvertCiphersToFramework(J)I

    move-result p1

    iput p1, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->cipherSuitesSupported:I

    return-void
.end method

.method public constructor <init>(Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttCapabilities;)V
    .registers 3

    .line 136
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 137
    iget-boolean v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttCapabilities;->rttOneSidedSupported:Z

    iput-boolean v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->oneSidedRttSupported:Z

    .line 138
    iget-boolean v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttCapabilities;->lciSupported:Z

    iput-boolean v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->lciSupported:Z

    .line 139
    iget-boolean v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttCapabilities;->lcrSupported:Z

    iput-boolean v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->lcrSupported:Z

    .line 140
    iget-boolean v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttCapabilities;->responderSupported:Z

    iput-boolean v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->responderSupported:Z

    .line 141
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttCapabilities;->preambleSupport:I

    iput v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->preambleSupported:I

    .line 142
    iget-byte v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttCapabilities;->mcVersion:B

    iput-byte v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->mcVersion:B

    .line 143
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttCapabilities;->bwSupport:I

    iput v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->bwSupported:I

    .line 144
    iget-boolean p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/RttCapabilities;->rttFtmSupported:Z

    iput-boolean p1, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->rttFtmSupported:Z

    return-void
.end method

.method public constructor <init>(Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttCapabilities;)V
    .registers 3

    .line 147
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 148
    iget-boolean v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttCapabilities;->rttOneSidedSupported:Z

    iput-boolean v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->oneSidedRttSupported:Z

    .line 149
    iget-boolean v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttCapabilities;->lciSupported:Z

    iput-boolean v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->lciSupported:Z

    .line 150
    iget-boolean v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttCapabilities;->lcrSupported:Z

    iput-boolean v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->lcrSupported:Z

    .line 151
    iget-boolean v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttCapabilities;->responderSupported:Z

    iput-boolean v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->responderSupported:Z

    .line 152
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttCapabilities;->preambleSupport:I

    iput v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->preambleSupported:I

    .line 153
    iget-byte v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttCapabilities;->mcVersion:B

    iput-byte v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->mcVersion:B

    .line 154
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttCapabilities;->bwSupport:I

    iput v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->bwSupported:I

    .line 155
    iget-boolean p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_4/RttCapabilities;->rttFtmSupported:Z

    iput-boolean p1, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->rttFtmSupported:Z

    return-void
.end method

.method public constructor <init>(Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;)V
    .registers 3

    .line 158
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 159
    iget-boolean v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->rttOneSidedSupported:Z

    iput-boolean v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->oneSidedRttSupported:Z

    .line 160
    iget-boolean v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->lciSupported:Z

    iput-boolean v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->lciSupported:Z

    .line 161
    iget-boolean v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->lcrSupported:Z

    iput-boolean v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->lcrSupported:Z

    .line 162
    iget-boolean v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->responderSupported:Z

    iput-boolean v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->responderSupported:Z

    .line 163
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->preambleSupport:I

    iput v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->preambleSupported:I

    .line 164
    iget-byte v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->mcVersion:B

    iput-byte v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->mcVersion:B

    .line 165
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->bwSupport:I

    iput v0, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->bwSupported:I

    .line 166
    iget-boolean p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/RttCapabilities;->rttFtmSupported:Z

    iput-boolean p1, p0, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->rttFtmSupported:Z

    return-void
.end method
