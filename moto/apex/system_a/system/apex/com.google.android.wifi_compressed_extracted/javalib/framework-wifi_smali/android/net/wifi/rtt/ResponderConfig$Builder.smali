.class public final Landroid/net/wifi/rtt/ResponderConfig$Builder;
.super Ljava/lang/Object;
.source "ResponderConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/wifi/rtt/ResponderConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mCenterFreq0:I

.field private blacklist mCenterFreq1:I

.field private blacklist mChannelWidth:I

.field private blacklist mFrequency:I

.field private blacklist mMacAddress:Landroid/net/MacAddress;

.field private blacklist mNtbMaxMeasurementTime:J

.field private blacklist mNtbMinMeasurementTime:J

.field private blacklist mPeerHandle:Landroid/net/wifi/aware/PeerHandle;

.field private blacklist mPreamble:I

.field private blacklist mProximityDetectionConfig:Landroid/net/wifi/rtt/ProximityDetectionConfig;

.field private blacklist mResponderType:I

.field private blacklist mSecureRangingConfig:Landroid/net/wifi/rtt/SecureRangingConfig;

.field private blacklist mSupports80211Mc:Z

.field private blacklist mSupports80211azNtb:Z

.field private blacklist mUsdPeerId:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmCenterFreq0(Landroid/net/wifi/rtt/ResponderConfig$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mCenterFreq0:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmCenterFreq1(Landroid/net/wifi/rtt/ResponderConfig$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mCenterFreq1:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmChannelWidth(Landroid/net/wifi/rtt/ResponderConfig$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mChannelWidth:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmFrequency(Landroid/net/wifi/rtt/ResponderConfig$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mFrequency:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmMacAddress(Landroid/net/wifi/rtt/ResponderConfig$Builder;)Landroid/net/MacAddress;
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mMacAddress:Landroid/net/MacAddress;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNtbMaxMeasurementTime(Landroid/net/wifi/rtt/ResponderConfig$Builder;)J
    .registers 3

    iget-wide v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mNtbMaxMeasurementTime:J

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNtbMinMeasurementTime(Landroid/net/wifi/rtt/ResponderConfig$Builder;)J
    .registers 3

    iget-wide v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mNtbMinMeasurementTime:J

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPeerHandle(Landroid/net/wifi/rtt/ResponderConfig$Builder;)Landroid/net/wifi/aware/PeerHandle;
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPreamble(Landroid/net/wifi/rtt/ResponderConfig$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mPreamble:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmProximityDetectionConfig(Landroid/net/wifi/rtt/ResponderConfig$Builder;)Landroid/net/wifi/rtt/ProximityDetectionConfig;
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mProximityDetectionConfig:Landroid/net/wifi/rtt/ProximityDetectionConfig;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmResponderType(Landroid/net/wifi/rtt/ResponderConfig$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mResponderType:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSecureRangingConfig(Landroid/net/wifi/rtt/ResponderConfig$Builder;)Landroid/net/wifi/rtt/SecureRangingConfig;
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mSecureRangingConfig:Landroid/net/wifi/rtt/SecureRangingConfig;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSupports80211Mc(Landroid/net/wifi/rtt/ResponderConfig$Builder;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mSupports80211Mc:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSupports80211azNtb(Landroid/net/wifi/rtt/ResponderConfig$Builder;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mSupports80211azNtb:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmUsdPeerId(Landroid/net/wifi/rtt/ResponderConfig$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mUsdPeerId:I

    return p0
.end method

.method public constructor whitelist <init>()V
    .registers 3

    .line 889
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 872
    const/4 v0, -0x1

    iput v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mUsdPeerId:I

    .line 873
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mResponderType:I

    .line 874
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mSupports80211Mc:Z

    .line 875
    iput-boolean v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mSupports80211azNtb:Z

    .line 876
    iput v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mChannelWidth:I

    .line 877
    iput v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mFrequency:I

    .line 878
    iput v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mCenterFreq0:I

    .line 879
    iput v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mCenterFreq1:I

    .line 880
    iput v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mPreamble:I

    .line 881
    const-wide/32 v0, 0x3d090

    iput-wide v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mNtbMinMeasurementTime:J

    .line 882
    const-wide/32 v0, 0xe4e1c0

    iput-wide v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mNtbMaxMeasurementTime:J

    .line 883
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mSecureRangingConfig:Landroid/net/wifi/rtt/SecureRangingConfig;

    .line 884
    iput-object v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mProximityDetectionConfig:Landroid/net/wifi/rtt/ProximityDetectionConfig;

    .line 890
    return-void
.end method

.method public constructor blacklist <init>(Landroid/net/wifi/rtt/ResponderConfig;)V
    .registers 4
    .param p1, "config"    # Landroid/net/wifi/rtt/ResponderConfig;

    .line 900
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 872
    const/4 v0, -0x1

    iput v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mUsdPeerId:I

    .line 873
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mResponderType:I

    .line 874
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mSupports80211Mc:Z

    .line 875
    iput-boolean v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mSupports80211azNtb:Z

    .line 876
    iput v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mChannelWidth:I

    .line 877
    iput v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mFrequency:I

    .line 878
    iput v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mCenterFreq0:I

    .line 879
    iput v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mCenterFreq1:I

    .line 880
    iput v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mPreamble:I

    .line 881
    const-wide/32 v0, 0x3d090

    iput-wide v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mNtbMinMeasurementTime:J

    .line 882
    const-wide/32 v0, 0xe4e1c0

    iput-wide v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mNtbMaxMeasurementTime:J

    .line 883
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mSecureRangingConfig:Landroid/net/wifi/rtt/SecureRangingConfig;

    .line 884
    iput-object v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mProximityDetectionConfig:Landroid/net/wifi/rtt/ProximityDetectionConfig;

    .line 901
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 902
    iget-object v0, p1, Landroid/net/wifi/rtt/ResponderConfig;->macAddress:Landroid/net/MacAddress;

    iput-object v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mMacAddress:Landroid/net/MacAddress;

    .line 903
    iget-object v0, p1, Landroid/net/wifi/rtt/ResponderConfig;->peerHandle:Landroid/net/wifi/aware/PeerHandle;

    iput-object v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    .line 904
    iget v0, p1, Landroid/net/wifi/rtt/ResponderConfig;->responderType:I

    iput v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mResponderType:I

    .line 905
    iget-boolean v0, p1, Landroid/net/wifi/rtt/ResponderConfig;->supports80211mc:Z

    iput-boolean v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mSupports80211Mc:Z

    .line 906
    iget-boolean v0, p1, Landroid/net/wifi/rtt/ResponderConfig;->supports80211azNtb:Z

    iput-boolean v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mSupports80211azNtb:Z

    .line 907
    iget v0, p1, Landroid/net/wifi/rtt/ResponderConfig;->channelWidth:I

    iput v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mChannelWidth:I

    .line 908
    iget v0, p1, Landroid/net/wifi/rtt/ResponderConfig;->frequency:I

    iput v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mFrequency:I

    .line 909
    iget v0, p1, Landroid/net/wifi/rtt/ResponderConfig;->centerFreq0:I

    iput v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mCenterFreq0:I

    .line 910
    iget v0, p1, Landroid/net/wifi/rtt/ResponderConfig;->centerFreq1:I

    iput v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mCenterFreq1:I

    .line 911
    iget v0, p1, Landroid/net/wifi/rtt/ResponderConfig;->preamble:I

    iput v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mPreamble:I

    .line 912
    invoke-static {p1}, Landroid/net/wifi/rtt/ResponderConfig;->-$$Nest$fgetmNtbMinMeasurementTime(Landroid/net/wifi/rtt/ResponderConfig;)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mNtbMinMeasurementTime:J

    .line 913
    invoke-static {p1}, Landroid/net/wifi/rtt/ResponderConfig;->-$$Nest$fgetmNtbMaxMeasurementTime(Landroid/net/wifi/rtt/ResponderConfig;)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mNtbMaxMeasurementTime:J

    .line 914
    invoke-static {p1}, Landroid/net/wifi/rtt/ResponderConfig;->-$$Nest$fgetmSecureRangingConfig(Landroid/net/wifi/rtt/ResponderConfig;)Landroid/net/wifi/rtt/SecureRangingConfig;

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mSecureRangingConfig:Landroid/net/wifi/rtt/SecureRangingConfig;

    .line 915
    invoke-static {p1}, Landroid/net/wifi/rtt/ResponderConfig;->-$$Nest$fgetmUsdPeerId(Landroid/net/wifi/rtt/ResponderConfig;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mUsdPeerId:I

    .line 916
    invoke-static {p1}, Landroid/net/wifi/rtt/ResponderConfig;->-$$Nest$fgetmProximityDetectionConfig(Landroid/net/wifi/rtt/ResponderConfig;)Landroid/net/wifi/rtt/ProximityDetectionConfig;

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mProximityDetectionConfig:Landroid/net/wifi/rtt/ProximityDetectionConfig;

    .line 917
    return-void
.end method

.method private blacklist validatePeerIdentifier()V
    .registers 4

    .line 1247
    const/4 v0, 0x0

    .line 1248
    .local v0, "identifierCount":I
    iget-object v1, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mMacAddress:Landroid/net/MacAddress;

    if-eqz v1, :cond_7

    add-int/lit8 v0, v0, 0x1

    .line 1249
    :cond_7
    iget-object v1, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    if-eqz v1, :cond_d

    add-int/lit8 v0, v0, 0x1

    .line 1250
    :cond_d
    iget v1, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mUsdPeerId:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_14

    add-int/lit8 v0, v0, 0x1

    .line 1252
    :cond_14
    const/4 v1, 0x1

    if-ne v0, v1, :cond_18

    .line 1257
    return-void

    .line 1253
    :cond_18
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Invalid ResponderConfig - must specify exactly one of: MAC address, peer handle, or USD peer ID"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method


# virtual methods
.method public whitelist build()Landroid/net/wifi/rtt/ResponderConfig;
    .registers 4

    .line 1227
    invoke-direct {p0}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->validatePeerIdentifier()V

    .line 1228
    iget-boolean v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mSupports80211azNtb:Z

    if-eqz v0, :cond_18

    iget v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mPreamble:I

    invoke-static {v0}, Landroid/net/wifi/rtt/ResponderConfig;->-$$Nest$smisHeSupported(I)Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_18

    .line 1229
    :cond_10
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "IEEE 802.11az responder must support HE preamble"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1233
    :cond_18
    :goto_18
    iget v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mResponderType:I

    const/4 v1, 0x4

    const/4 v2, 0x1

    if-ne v0, v1, :cond_29

    .line 1234
    iput-boolean v2, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mSupports80211Mc:Z

    .line 1235
    const/16 v0, 0x985

    iput v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mFrequency:I

    .line 1236
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mChannelWidth:I

    .line 1237
    iput v2, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mPreamble:I

    .line 1239
    :cond_29
    iget v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mResponderType:I

    if-ne v0, v2, :cond_3a

    iget-object v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mProximityDetectionConfig:Landroid/net/wifi/rtt/ProximityDetectionConfig;

    if-eqz v0, :cond_32

    goto :goto_3a

    .line 1240
    :cond_32
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Proximity detection configuration must be set for STA responder"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1243
    :cond_3a
    :goto_3a
    new-instance v0, Landroid/net/wifi/rtt/ResponderConfig;

    invoke-direct {v0, p0}, Landroid/net/wifi/rtt/ResponderConfig;-><init>(Landroid/net/wifi/rtt/ResponderConfig$Builder;)V

    return-object v0
.end method

.method public whitelist set80211azNtbSupported(Z)Landroid/net/wifi/rtt/ResponderConfig$Builder;
    .registers 2
    .param p1, "supports80211azNtb"    # Z

    .line 1023
    iput-boolean p1, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mSupports80211azNtb:Z

    .line 1024
    return-object p0
.end method

.method public whitelist set80211mcSupported(Z)Landroid/net/wifi/rtt/ResponderConfig$Builder;
    .registers 2
    .param p1, "supports80211mc"    # Z

    .line 1006
    iput-boolean p1, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mSupports80211Mc:Z

    .line 1007
    return-object p0
.end method

.method public whitelist setCenterFreq0Mhz(I)Landroid/net/wifi/rtt/ResponderConfig$Builder;
    .registers 2
    .param p1, "centerFreq0"    # I

    .line 1072
    iput p1, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mCenterFreq0:I

    .line 1073
    return-object p0
.end method

.method public whitelist setCenterFreq1Mhz(I)Landroid/net/wifi/rtt/ResponderConfig$Builder;
    .registers 2
    .param p1, "centerFreq1"    # I

    .line 1090
    iput p1, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mCenterFreq1:I

    .line 1091
    return-object p0
.end method

.method public whitelist setChannelWidth(I)Landroid/net/wifi/rtt/ResponderConfig$Builder;
    .registers 3
    .param p1, "channelWidth"    # I

    .line 1036
    invoke-static {p1}, Landroid/net/wifi/rtt/ResponderConfig;->translateFromScanResultToLocalChannelWidth(I)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mChannelWidth:I

    .line 1037
    return-object p0
.end method

.method public whitelist setFrequencyMhz(I)Landroid/net/wifi/rtt/ResponderConfig$Builder;
    .registers 2
    .param p1, "frequency"    # I

    .line 1054
    iput p1, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mFrequency:I

    .line 1055
    return-object p0
.end method

.method public whitelist setMacAddress(Landroid/net/MacAddress;)Landroid/net/wifi/rtt/ResponderConfig$Builder;
    .registers 2
    .param p1, "macAddress"    # Landroid/net/MacAddress;

    .line 939
    iput-object p1, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mMacAddress:Landroid/net/MacAddress;

    .line 940
    return-object p0
.end method

.method public blacklist setNtbMaxTimeBetweenMeasurementsMicros(J)Landroid/net/wifi/rtt/ResponderConfig$Builder;
    .registers 7
    .param p1, "ntbMaxMeasurementTime"    # J

    .line 1160
    iget-wide v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mNtbMaxMeasurementTime:J

    const-wide/16 v2, 0x2710

    rem-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_27

    .line 1163
    iget-wide v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mNtbMaxMeasurementTime:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1f

    iget-wide v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mNtbMaxMeasurementTime:J

    const-wide v2, 0x138800000L

    cmp-long v0, v0, v2

    if-gez v0, :cond_1f

    .line 1167
    iput-wide p1, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mNtbMaxMeasurementTime:J

    .line 1168
    return-object p0

    .line 1164
    :cond_1f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Should be a non-zero number less than 5242880000 microseconds"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1161
    :cond_27
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Should be a multiple of 10000 microseconds"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist setNtbMinTimeBetweenMeasurementsMicros(J)Landroid/net/wifi/rtt/ResponderConfig$Builder;
    .registers 9
    .param p1, "ntbMinMeasurementTime"    # J

    .line 1136
    iget-wide v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mNtbMinMeasurementTime:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_25

    iget-wide v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mNtbMinMeasurementTime:J

    const-wide/32 v4, 0x19000000

    cmp-long v0, v0, v4

    if-gez v0, :cond_25

    .line 1140
    iget-wide v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mNtbMinMeasurementTime:J

    const-wide/16 v4, 0x64

    rem-long/2addr v0, v4

    cmp-long v0, v0, v2

    if-nez v0, :cond_1d

    .line 1143
    iput-wide p1, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mNtbMinMeasurementTime:J

    .line 1144
    return-object p0

    .line 1141
    :cond_1d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Should be a multiple of 100 microseconds"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1137
    :cond_25
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Should be a non-zero number less than 419430400 microseconds"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist setPeerHandle(Landroid/net/wifi/aware/PeerHandle;)Landroid/net/wifi/rtt/ResponderConfig$Builder;
    .registers 2
    .param p1, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;

    .line 968
    iput-object p1, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    .line 969
    return-object p0
.end method

.method public whitelist setPreamble(I)Landroid/net/wifi/rtt/ResponderConfig$Builder;
    .registers 3
    .param p1, "preamble"    # I

    .line 1103
    invoke-static {p1}, Landroid/net/wifi/rtt/ResponderConfig;->translateFromScanResultToLocalPreamble(I)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mPreamble:I

    .line 1104
    return-object p0
.end method

.method public blacklist setProximityDetectionConfig(Landroid/net/wifi/rtt/ProximityDetectionConfig;)Landroid/net/wifi/rtt/ResponderConfig$Builder;
    .registers 3
    .param p1, "pdConfig"    # Landroid/net/wifi/rtt/ProximityDetectionConfig;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1213
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 1216
    const-string v0, "pdConfig cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1217
    iput-object p1, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mProximityDetectionConfig:Landroid/net/wifi/rtt/ProximityDetectionConfig;

    .line 1218
    return-object p0

    .line 1214
    :cond_e
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist setResponderType(I)Landroid/net/wifi/rtt/ResponderConfig$Builder;
    .registers 5
    .param p1, "responderType"    # I

    .line 1117
    invoke-static {p1}, Landroid/net/wifi/rtt/ResponderConfig;->-$$Nest$smisResponderTypeSupported(I)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1120
    iput p1, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mResponderType:I

    .line 1121
    return-object p0

    .line 1118
    :cond_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "invalid responder type "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setSecureRangingConfig(Landroid/net/wifi/rtt/SecureRangingConfig;)Landroid/net/wifi/rtt/ResponderConfig$Builder;
    .registers 3
    .param p1, "secureRangingConfig"    # Landroid/net/wifi/rtt/SecureRangingConfig;

    .line 1194
    const-string v0, "secureRangingConfig cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1195
    iput-object p1, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mSecureRangingConfig:Landroid/net/wifi/rtt/SecureRangingConfig;

    .line 1196
    return-object p0
.end method

.method public blacklist setUsdPeerId(I)Landroid/net/wifi/rtt/ResponderConfig$Builder;
    .registers 3
    .param p1, "peerId"    # I

    .line 989
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 992
    iput p1, p0, Landroid/net/wifi/rtt/ResponderConfig$Builder;->mUsdPeerId:I

    .line 993
    return-object p0

    .line 990
    :cond_9
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
