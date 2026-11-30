.class public final Landroid/net/wifi/rtt/RangingResult$Builder;
.super Ljava/lang/Object;
.source "RangingResult.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/wifi/rtt/RangingResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mAvailabilityWindowDurationMillis:J

.field private blacklist mDistanceMm:I

.field private blacklist mDistanceStdDevMm:I

.field private blacklist mFrequencyMHz:I

.field private blacklist mI2rTxLtfRepetitions:I

.field private blacklist mIs80211azNtbMeasurement:Z

.field private blacklist mIs80211mcMeasurement:Z

.field private blacklist mIsLmrDelayed:Z

.field private blacklist mIsRangingAuthenticated:Z

.field private blacklist mIsRangingFrameProtected:Z

.field private blacklist mIsSecureHeLtfEnabled:Z

.field private blacklist mLci:[B

.field private blacklist mLcr:[B

.field private blacklist mMac:Landroid/net/MacAddress;

.field private blacklist mNominalTimeMillis:J

.field private blacklist mNtbMaxMeasurementTime:J

.field private blacklist mNtbMinMeasurementTime:J

.field private blacklist mNumAttemptedMeasurements:I

.field private blacklist mNumNtbRepetitionsPerMeasurement:I

.field private blacklist mNumRxSpatialStreams:I

.field private blacklist mNumSuccessfulMeasurements:I

.field private blacklist mNumTxSpatialStreams:I

.field private blacklist mPacketBw:I

.field private blacklist mPasnComebackAfterMillis:J

.field private blacklist mPasnComebackCookie:[B

.field private blacklist mPeerHandle:Landroid/net/wifi/aware/PeerHandle;

.field private blacklist mR2iTxLtfRepetitions:I

.field private blacklist mResponderLocation:Landroid/net/wifi/rtt/ResponderLocation;

.field private blacklist mRetryAfterDurationMillis:I

.field private blacklist mRssi:I

.field private blacklist mSecureHeLtfProtocolVersion:I

.field private blacklist mStatus:I

.field private blacklist mTimestamp:J

.field private blacklist mUsdPeerId:I

.field private blacklist mVendorData:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/net/wifi/OuiKeyedData;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmAvailabilityWindowDurationMillis(Landroid/net/wifi/rtt/RangingResult$Builder;)J
    .registers 3

    iget-wide v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mAvailabilityWindowDurationMillis:J

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmDistanceMm(Landroid/net/wifi/rtt/RangingResult$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mDistanceMm:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmDistanceStdDevMm(Landroid/net/wifi/rtt/RangingResult$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mDistanceStdDevMm:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmFrequencyMHz(Landroid/net/wifi/rtt/RangingResult$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mFrequencyMHz:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmI2rTxLtfRepetitions(Landroid/net/wifi/rtt/RangingResult$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mI2rTxLtfRepetitions:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIs80211azNtbMeasurement(Landroid/net/wifi/rtt/RangingResult$Builder;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mIs80211azNtbMeasurement:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIs80211mcMeasurement(Landroid/net/wifi/rtt/RangingResult$Builder;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mIs80211mcMeasurement:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsLmrDelayed(Landroid/net/wifi/rtt/RangingResult$Builder;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mIsLmrDelayed:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsRangingAuthenticated(Landroid/net/wifi/rtt/RangingResult$Builder;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mIsRangingAuthenticated:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsRangingFrameProtected(Landroid/net/wifi/rtt/RangingResult$Builder;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mIsRangingFrameProtected:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsSecureHeLtfEnabled(Landroid/net/wifi/rtt/RangingResult$Builder;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mIsSecureHeLtfEnabled:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmLci(Landroid/net/wifi/rtt/RangingResult$Builder;)[B
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mLci:[B

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmLcr(Landroid/net/wifi/rtt/RangingResult$Builder;)[B
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mLcr:[B

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmMac(Landroid/net/wifi/rtt/RangingResult$Builder;)Landroid/net/MacAddress;
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mMac:Landroid/net/MacAddress;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNominalTimeMillis(Landroid/net/wifi/rtt/RangingResult$Builder;)J
    .registers 3

    iget-wide v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNominalTimeMillis:J

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNtbMaxMeasurementTime(Landroid/net/wifi/rtt/RangingResult$Builder;)J
    .registers 3

    iget-wide v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNtbMaxMeasurementTime:J

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNtbMinMeasurementTime(Landroid/net/wifi/rtt/RangingResult$Builder;)J
    .registers 3

    iget-wide v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNtbMinMeasurementTime:J

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNumAttemptedMeasurements(Landroid/net/wifi/rtt/RangingResult$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNumAttemptedMeasurements:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNumNtbRepetitionsPerMeasurement(Landroid/net/wifi/rtt/RangingResult$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNumNtbRepetitionsPerMeasurement:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNumRxSpatialStreams(Landroid/net/wifi/rtt/RangingResult$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNumRxSpatialStreams:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNumSuccessfulMeasurements(Landroid/net/wifi/rtt/RangingResult$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNumSuccessfulMeasurements:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNumTxSpatialStreams(Landroid/net/wifi/rtt/RangingResult$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNumTxSpatialStreams:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPacketBw(Landroid/net/wifi/rtt/RangingResult$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mPacketBw:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPasnComebackAfterMillis(Landroid/net/wifi/rtt/RangingResult$Builder;)J
    .registers 3

    iget-wide v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mPasnComebackAfterMillis:J

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPasnComebackCookie(Landroid/net/wifi/rtt/RangingResult$Builder;)[B
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mPasnComebackCookie:[B

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPeerHandle(Landroid/net/wifi/rtt/RangingResult$Builder;)Landroid/net/wifi/aware/PeerHandle;
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmR2iTxLtfRepetitions(Landroid/net/wifi/rtt/RangingResult$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mR2iTxLtfRepetitions:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmResponderLocation(Landroid/net/wifi/rtt/RangingResult$Builder;)Landroid/net/wifi/rtt/ResponderLocation;
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mResponderLocation:Landroid/net/wifi/rtt/ResponderLocation;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmRetryAfterDurationMillis(Landroid/net/wifi/rtt/RangingResult$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mRetryAfterDurationMillis:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmRssi(Landroid/net/wifi/rtt/RangingResult$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mRssi:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSecureHeLtfProtocolVersion(Landroid/net/wifi/rtt/RangingResult$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mSecureHeLtfProtocolVersion:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmStatus(Landroid/net/wifi/rtt/RangingResult$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mStatus:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmTimestamp(Landroid/net/wifi/rtt/RangingResult$Builder;)J
    .registers 3

    iget-wide v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mTimestamp:J

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmUsdPeerId(Landroid/net/wifi/rtt/RangingResult$Builder;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mUsdPeerId:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmVendorData(Landroid/net/wifi/rtt/RangingResult$Builder;)Ljava/util/List;
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mVendorData:Ljava/util/List;

    return-object p0
.end method

.method public constructor whitelist <init>()V
    .registers 7

    .line 188
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 148
    const/4 v0, 0x1

    iput v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mStatus:I

    .line 149
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mMac:Landroid/net/MacAddress;

    .line 150
    iput-object v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    .line 151
    const/4 v1, 0x0

    iput v1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mDistanceMm:I

    .line 152
    iput v1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mDistanceStdDevMm:I

    .line 153
    const/16 v2, -0x7f

    iput v2, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mRssi:I

    .line 154
    iput v1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNumAttemptedMeasurements:I

    .line 155
    iput v1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNumSuccessfulMeasurements:I

    .line 156
    iput-object v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mLci:[B

    .line 157
    iput-object v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mLcr:[B

    .line 158
    iput-object v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mResponderLocation:Landroid/net/wifi/rtt/ResponderLocation;

    .line 159
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mTimestamp:J

    .line 160
    iput v1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mRetryAfterDurationMillis:I

    .line 161
    iput-boolean v1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mIs80211mcMeasurement:Z

    .line 162
    const/4 v2, -0x1

    iput v2, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mFrequencyMHz:I

    .line 163
    iput v2, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mPacketBw:I

    .line 164
    iput-boolean v1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mIs80211azNtbMeasurement:Z

    .line 165
    const-wide/16 v3, -0x1

    iput-wide v3, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNtbMinMeasurementTime:J

    .line 166
    iput-wide v3, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNtbMaxMeasurementTime:J

    .line 167
    iput v2, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mI2rTxLtfRepetitions:I

    .line 168
    iput v2, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mR2iTxLtfRepetitions:I

    .line 169
    iput v2, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNumTxSpatialStreams:I

    .line 170
    iput v2, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNumRxSpatialStreams:I

    .line 171
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v5

    iput-object v5, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mVendorData:Ljava/util/List;

    .line 176
    iput-object v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mPasnComebackCookie:[B

    .line 177
    iput-wide v3, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mPasnComebackAfterMillis:J

    .line 178
    iput-wide v3, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mAvailabilityWindowDurationMillis:J

    .line 179
    iput-wide v3, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNominalTimeMillis:J

    .line 180
    iput v1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNumNtbRepetitionsPerMeasurement:I

    .line 181
    iput-boolean v1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mIsLmrDelayed:Z

    .line 182
    iput v2, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mUsdPeerId:I

    .line 188
    return-void
.end method

.method public constructor blacklist <init>(Landroid/net/wifi/rtt/RangingResult;)V
    .registers 8
    .param p1, "other"    # Landroid/net/wifi/rtt/RangingResult;

    .line 195
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 148
    const/4 v0, 0x1

    iput v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mStatus:I

    .line 149
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mMac:Landroid/net/MacAddress;

    .line 150
    iput-object v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    .line 151
    const/4 v1, 0x0

    iput v1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mDistanceMm:I

    .line 152
    iput v1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mDistanceStdDevMm:I

    .line 153
    const/16 v2, -0x7f

    iput v2, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mRssi:I

    .line 154
    iput v1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNumAttemptedMeasurements:I

    .line 155
    iput v1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNumSuccessfulMeasurements:I

    .line 156
    iput-object v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mLci:[B

    .line 157
    iput-object v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mLcr:[B

    .line 158
    iput-object v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mResponderLocation:Landroid/net/wifi/rtt/ResponderLocation;

    .line 159
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mTimestamp:J

    .line 160
    iput v1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mRetryAfterDurationMillis:I

    .line 161
    iput-boolean v1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mIs80211mcMeasurement:Z

    .line 162
    const/4 v2, -0x1

    iput v2, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mFrequencyMHz:I

    .line 163
    iput v2, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mPacketBw:I

    .line 164
    iput-boolean v1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mIs80211azNtbMeasurement:Z

    .line 165
    const-wide/16 v3, -0x1

    iput-wide v3, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNtbMinMeasurementTime:J

    .line 166
    iput-wide v3, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNtbMaxMeasurementTime:J

    .line 167
    iput v2, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mI2rTxLtfRepetitions:I

    .line 168
    iput v2, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mR2iTxLtfRepetitions:I

    .line 169
    iput v2, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNumTxSpatialStreams:I

    .line 170
    iput v2, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNumRxSpatialStreams:I

    .line 171
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v5

    iput-object v5, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mVendorData:Ljava/util/List;

    .line 176
    iput-object v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mPasnComebackCookie:[B

    .line 177
    iput-wide v3, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mPasnComebackAfterMillis:J

    .line 178
    iput-wide v3, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mAvailabilityWindowDurationMillis:J

    .line 179
    iput-wide v3, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNominalTimeMillis:J

    .line 180
    iput v1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNumNtbRepetitionsPerMeasurement:I

    .line 181
    iput-boolean v1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mIsLmrDelayed:Z

    .line 182
    iput v2, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mUsdPeerId:I

    .line 196
    if-nez p1, :cond_59

    .line 197
    const-string v0, "RangingResult"

    const-string v1, "Cannot provide a null RangingResult"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    return-void

    .line 201
    :cond_59
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmStatus(Landroid/net/wifi/rtt/RangingResult;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mStatus:I

    .line 202
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmMac(Landroid/net/wifi/rtt/RangingResult;)Landroid/net/MacAddress;

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mMac:Landroid/net/MacAddress;

    .line 203
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmPeerHandle(Landroid/net/wifi/rtt/RangingResult;)Landroid/net/wifi/aware/PeerHandle;

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    .line 204
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmDistanceMm(Landroid/net/wifi/rtt/RangingResult;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mDistanceMm:I

    .line 205
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmDistanceStdDevMm(Landroid/net/wifi/rtt/RangingResult;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mDistanceStdDevMm:I

    .line 206
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmRssi(Landroid/net/wifi/rtt/RangingResult;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mRssi:I

    .line 207
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmNumAttemptedMeasurements(Landroid/net/wifi/rtt/RangingResult;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNumAttemptedMeasurements:I

    .line 208
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmNumSuccessfulMeasurements(Landroid/net/wifi/rtt/RangingResult;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNumSuccessfulMeasurements:I

    .line 209
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmLci(Landroid/net/wifi/rtt/RangingResult;)[B

    move-result-object v0

    if-eqz v0, :cond_9b

    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmLci(Landroid/net/wifi/rtt/RangingResult;)[B

    move-result-object v0

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mLci:[B

    .line 210
    :cond_9b
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmLcr(Landroid/net/wifi/rtt/RangingResult;)[B

    move-result-object v0

    if-eqz v0, :cond_ad

    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmLcr(Landroid/net/wifi/rtt/RangingResult;)[B

    move-result-object v0

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mLcr:[B

    .line 211
    :cond_ad
    new-instance v0, Landroid/net/wifi/rtt/ResponderLocation;

    iget-object v1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mLci:[B

    iget-object v2, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mLcr:[B

    invoke-direct {v0, v1, v2}, Landroid/net/wifi/rtt/ResponderLocation;-><init>([B[B)V

    iput-object v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mResponderLocation:Landroid/net/wifi/rtt/ResponderLocation;

    .line 212
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmTimestamp(Landroid/net/wifi/rtt/RangingResult;)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mTimestamp:J

    .line 213
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmIs80211mcMeasurement(Landroid/net/wifi/rtt/RangingResult;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mIs80211mcMeasurement:Z

    .line 214
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmFrequencyMHz(Landroid/net/wifi/rtt/RangingResult;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mFrequencyMHz:I

    .line 215
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmPacketBw(Landroid/net/wifi/rtt/RangingResult;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mPacketBw:I

    .line 216
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmIs80211azNtbMeasurement(Landroid/net/wifi/rtt/RangingResult;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mIs80211azNtbMeasurement:Z

    .line 217
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmNtbMinMeasurementTime(Landroid/net/wifi/rtt/RangingResult;)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNtbMinMeasurementTime:J

    .line 218
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmNtbMaxMeasurementTime(Landroid/net/wifi/rtt/RangingResult;)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNtbMaxMeasurementTime:J

    .line 219
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmI2rTxLtfRepetitions(Landroid/net/wifi/rtt/RangingResult;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mI2rTxLtfRepetitions:I

    .line 220
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmR2iTxLtfRepetitions(Landroid/net/wifi/rtt/RangingResult;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mR2iTxLtfRepetitions:I

    .line 221
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmNumTxSpatialStreams(Landroid/net/wifi/rtt/RangingResult;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNumTxSpatialStreams:I

    .line 222
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmNumRxSpatialStreams(Landroid/net/wifi/rtt/RangingResult;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNumRxSpatialStreams:I

    .line 223
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmIsRangingAuthenticated(Landroid/net/wifi/rtt/RangingResult;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mIsRangingAuthenticated:Z

    .line 224
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmIsRangingFrameProtected(Landroid/net/wifi/rtt/RangingResult;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mIsRangingFrameProtected:Z

    .line 225
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmIsSecureHeLtfEnabled(Landroid/net/wifi/rtt/RangingResult;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mIsSecureHeLtfEnabled:Z

    .line 226
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmSecureHeLtfProtocolVersion(Landroid/net/wifi/rtt/RangingResult;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mSecureHeLtfProtocolVersion:I

    .line 227
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmPasnComebackCookie(Landroid/net/wifi/rtt/RangingResult;)[B

    move-result-object v0

    if-eqz v0, :cond_12a

    .line 228
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmPasnComebackCookie(Landroid/net/wifi/rtt/RangingResult;)[B

    move-result-object v0

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mPasnComebackCookie:[B

    .line 229
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmPasnComebackAfterMillis(Landroid/net/wifi/rtt/RangingResult;)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mPasnComebackAfterMillis:J

    .line 231
    :cond_12a
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmAvailabilityWindowDurationMillis(Landroid/net/wifi/rtt/RangingResult;)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mAvailabilityWindowDurationMillis:J

    .line 232
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmNominalTimeMillis(Landroid/net/wifi/rtt/RangingResult;)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNominalTimeMillis:J

    .line 233
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmNumNtbRepetitionsPerMeasurement(Landroid/net/wifi/rtt/RangingResult;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNumNtbRepetitionsPerMeasurement:I

    .line 234
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmIsLmrDelayed(Landroid/net/wifi/rtt/RangingResult;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mIsLmrDelayed:Z

    .line 235
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmUsdPeerId(Landroid/net/wifi/rtt/RangingResult;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mUsdPeerId:I

    .line 236
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult;->-$$Nest$fgetmVendorData(Landroid/net/wifi/rtt/RangingResult;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mVendorData:Ljava/util/List;

    .line 237
    return-void
.end method

.method private blacklist validatePeerIdentifier()V
    .registers 3

    .line 818
    iget-object v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mMac:Landroid/net/MacAddress;

    if-nez v0, :cond_16

    iget-object v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    if-nez v0, :cond_16

    iget v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mUsdPeerId:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_e

    goto :goto_16

    .line 819
    :cond_e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Either MAC address, Peer handle, or USD Peer ID is needed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 822
    :cond_16
    :goto_16
    return-void
.end method


# virtual methods
.method public whitelist build()Landroid/net/wifi/rtt/RangingResult;
    .registers 3

    .line 808
    invoke-direct {p0}, Landroid/net/wifi/rtt/RangingResult$Builder;->validatePeerIdentifier()V

    .line 809
    iget-boolean v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mIs80211azNtbMeasurement:Z

    if-eqz v0, :cond_14

    iget-boolean v0, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mIs80211mcMeasurement:Z

    if-nez v0, :cond_c

    goto :goto_14

    .line 810
    :cond_c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "A ranging result cannot use both IEEE 802.11mc and IEEE 802.11az measurements simultaneously"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 814
    :cond_14
    :goto_14
    new-instance v0, Landroid/net/wifi/rtt/RangingResult;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/net/wifi/rtt/RangingResult;-><init>(Landroid/net/wifi/rtt/RangingResult$Builder;Landroid/net/wifi/rtt/RangingResult-IA;)V

    return-object v0
.end method

.method public whitelist set80211azInitiatorTxLtfRepetitionsCount(I)Landroid/net/wifi/rtt/RangingResult$Builder;
    .registers 2
    .param p1, "i2rTxLtfRepetitions"    # I

    .line 541
    iput p1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mI2rTxLtfRepetitions:I

    .line 542
    return-object p0
.end method

.method public whitelist set80211azNtbMeasurement(Z)Landroid/net/wifi/rtt/RangingResult$Builder;
    .registers 2
    .param p1, "is80211azNtbMeasurement"    # Z

    .line 499
    iput-boolean p1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mIs80211azNtbMeasurement:Z

    .line 500
    return-object p0
.end method

.method public whitelist set80211azNumberOfRxSpatialStreams(I)Landroid/net/wifi/rtt/RangingResult$Builder;
    .registers 2
    .param p1, "numRxSpatialStreams"    # I

    .line 583
    iput p1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNumRxSpatialStreams:I

    .line 584
    return-object p0
.end method

.method public whitelist set80211azNumberOfTxSpatialStreams(I)Landroid/net/wifi/rtt/RangingResult$Builder;
    .registers 2
    .param p1, "numTxSpatialStreams"    # I

    .line 569
    iput p1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNumTxSpatialStreams:I

    .line 570
    return-object p0
.end method

.method public whitelist set80211azResponderTxLtfRepetitionsCount(I)Landroid/net/wifi/rtt/RangingResult$Builder;
    .registers 2
    .param p1, "r2iTxLtfRepetitions"    # I

    .line 555
    iput p1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mR2iTxLtfRepetitions:I

    .line 556
    return-object p0
.end method

.method public whitelist set80211mcMeasurement(Z)Landroid/net/wifi/rtt/RangingResult$Builder;
    .registers 2
    .param p1, "is80211mcMeasurement"    # Z

    .line 453
    iput-boolean p1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mIs80211mcMeasurement:Z

    .line 454
    return-object p0
.end method

.method public blacklist setAvailabilityWindowDurationMillis(J)Landroid/net/wifi/rtt/RangingResult$Builder;
    .registers 5
    .param p1, "availabilityWindowDurationMillis"    # J

    .line 713
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gez v0, :cond_15

    const-wide/16 v0, -0x1

    cmp-long v0, p1, v0

    if-nez v0, :cond_d

    goto :goto_15

    .line 715
    :cond_d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Availability window duration must be a non-negative value"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 718
    :cond_15
    :goto_15
    iput-wide p1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mAvailabilityWindowDurationMillis:J

    .line 719
    return-object p0
.end method

.method public whitelist setDistanceMm(I)Landroid/net/wifi/rtt/RangingResult$Builder;
    .registers 2
    .param p1, "distanceMm"    # I

    .line 290
    iput p1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mDistanceMm:I

    .line 291
    return-object p0
.end method

.method public whitelist setDistanceStdDevMm(I)Landroid/net/wifi/rtt/RangingResult$Builder;
    .registers 2
    .param p1, "distanceStdDevMm"    # I

    .line 304
    iput p1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mDistanceStdDevMm:I

    .line 305
    return-object p0
.end method

.method public whitelist setLci([B)Landroid/net/wifi/rtt/RangingResult$Builder;
    .registers 2
    .param p1, "lci"    # [B

    .line 362
    iput-object p1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mLci:[B

    .line 363
    return-object p0
.end method

.method public whitelist setLcr([B)Landroid/net/wifi/rtt/RangingResult$Builder;
    .registers 2
    .param p1, "lcr"    # [B

    .line 382
    iput-object p1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mLcr:[B

    .line 383
    return-object p0
.end method

.method public blacklist setLmrDelayed(Z)Landroid/net/wifi/rtt/RangingResult$Builder;
    .registers 2
    .param p1, "isLmrDelayed"    # Z

    .line 781
    iput-boolean p1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mIsLmrDelayed:Z

    .line 782
    return-object p0
.end method

.method public whitelist setMacAddress(Landroid/net/MacAddress;)Landroid/net/wifi/rtt/RangingResult$Builder;
    .registers 2
    .param p1, "macAddress"    # Landroid/net/MacAddress;

    .line 262
    iput-object p1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mMac:Landroid/net/MacAddress;

    .line 263
    return-object p0
.end method

.method public whitelist setMaxTimeBetweenNtbMeasurementsMicros(J)Landroid/net/wifi/rtt/RangingResult$Builder;
    .registers 3
    .param p1, "ntbMaxMeasurementTime"    # J

    .line 527
    iput-wide p1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNtbMaxMeasurementTime:J

    .line 528
    return-object p0
.end method

.method public whitelist setMeasurementBandwidth(I)Landroid/net/wifi/rtt/RangingResult$Builder;
    .registers 2
    .param p1, "measurementBandwidth"    # I

    .line 482
    iput p1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mPacketBw:I

    .line 483
    return-object p0
.end method

.method public whitelist setMeasurementChannelFrequencyMHz(I)Landroid/net/wifi/rtt/RangingResult$Builder;
    .registers 2
    .param p1, "frequencyMHz"    # I

    .line 468
    iput p1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mFrequencyMHz:I

    .line 469
    return-object p0
.end method

.method public whitelist setMinTimeBetweenNtbMeasurementsMicros(J)Landroid/net/wifi/rtt/RangingResult$Builder;
    .registers 3
    .param p1, "ntbMinMeasurementTime"    # J

    .line 513
    iput-wide p1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNtbMinMeasurementTime:J

    .line 514
    return-object p0
.end method

.method public blacklist setNominalTimeMillis(J)Landroid/net/wifi/rtt/RangingResult$Builder;
    .registers 5
    .param p1, "nominalTimeMillis"    # J

    .line 734
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gez v0, :cond_15

    const-wide/16 v0, -0x1

    cmp-long v0, p1, v0

    if-nez v0, :cond_d

    goto :goto_15

    .line 735
    :cond_d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Nominal time between windows must be a non-negative value"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 738
    :cond_15
    :goto_15
    iput-wide p1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNominalTimeMillis:J

    .line 739
    return-object p0
.end method

.method public whitelist setNumAttemptedMeasurements(I)Landroid/net/wifi/rtt/RangingResult$Builder;
    .registers 2
    .param p1, "numAttemptedMeasurements"    # I

    .line 331
    iput p1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNumAttemptedMeasurements:I

    .line 332
    return-object p0
.end method

.method public blacklist setNumNtbRepetitionsPerMeasurement(I)Landroid/net/wifi/rtt/RangingResult$Builder;
    .registers 4
    .param p1, "numNtbRepetitionsPerMeasurement"    # I

    .line 758
    if-ltz p1, :cond_5

    .line 762
    iput p1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNumNtbRepetitionsPerMeasurement:I

    .line 763
    return-object p0

    .line 759
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "The number of NTB repetitions must be a non-negative value"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setNumSuccessfulMeasurements(I)Landroid/net/wifi/rtt/RangingResult$Builder;
    .registers 2
    .param p1, "numSuccessfulMeasurements"    # I

    .line 345
    iput p1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mNumSuccessfulMeasurements:I

    .line 346
    return-object p0
.end method

.method public whitelist setPasnComebackAfterMillis(J)Landroid/net/wifi/rtt/RangingResult$Builder;
    .registers 3
    .param p1, "comebackAfterMillis"    # J

    .line 696
    iput-wide p1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mPasnComebackAfterMillis:J

    .line 697
    return-object p0
.end method

.method public whitelist setPasnComebackCookie([B)Landroid/net/wifi/rtt/RangingResult$Builder;
    .registers 2
    .param p1, "pasnComebackCookie"    # [B

    .line 681
    iput-object p1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mPasnComebackCookie:[B

    .line 682
    return-object p0
.end method

.method public whitelist setPeerHandle(Landroid/net/wifi/aware/PeerHandle;)Landroid/net/wifi/rtt/RangingResult$Builder;
    .registers 2
    .param p1, "peerHandle"    # Landroid/net/wifi/aware/PeerHandle;

    .line 277
    iput-object p1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    .line 278
    return-object p0
.end method

.method public whitelist setRangingAuthenticated(Z)Landroid/net/wifi/rtt/RangingResult$Builder;
    .registers 2
    .param p1, "isRangingAuthenticated"    # Z

    .line 620
    iput-boolean p1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mIsRangingAuthenticated:Z

    .line 621
    return-object p0
.end method

.method public whitelist setRangingFrameProtected(Z)Landroid/net/wifi/rtt/RangingResult$Builder;
    .registers 2
    .param p1, "isRangingFrameProtected"    # Z

    .line 634
    iput-boolean p1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mIsRangingFrameProtected:Z

    .line 635
    return-object p0
.end method

.method public whitelist setRangingTimestampMillis(J)Landroid/net/wifi/rtt/RangingResult$Builder;
    .registers 3
    .param p1, "timestamp"    # J

    .line 416
    iput-wide p1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mTimestamp:J

    .line 417
    return-object p0
.end method

.method public blacklist setRetryAfterDurationMillis(I)Landroid/net/wifi/rtt/RangingResult$Builder;
    .registers 4
    .param p1, "durationMs"    # I

    .line 433
    if-ltz p1, :cond_5

    .line 436
    iput p1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mRetryAfterDurationMillis:I

    .line 437
    return-object p0

    .line 434
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "durationMs cannot be negative"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setRssi(I)Landroid/net/wifi/rtt/RangingResult$Builder;
    .registers 2
    .param p1, "rssi"    # I

    .line 317
    iput p1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mRssi:I

    .line 318
    return-object p0
.end method

.method public whitelist setSecureHeLtfEnabled(Z)Landroid/net/wifi/rtt/RangingResult$Builder;
    .registers 2
    .param p1, "isSecureHeLtfEnabled"    # Z

    .line 647
    iput-boolean p1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mIsSecureHeLtfEnabled:Z

    .line 648
    return-object p0
.end method

.method public whitelist setSecureHeLtfProtocolVersion(I)Landroid/net/wifi/rtt/RangingResult$Builder;
    .registers 2
    .param p1, "secureHeLtfProtocolVersion"    # I

    .line 667
    iput p1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mSecureHeLtfProtocolVersion:I

    .line 668
    return-object p0
.end method

.method public whitelist setStatus(I)Landroid/net/wifi/rtt/RangingResult$Builder;
    .registers 2
    .param p1, "status"    # I

    .line 249
    iput p1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mStatus:I

    .line 250
    return-object p0
.end method

.method public whitelist setUnverifiedResponderLocation(Landroid/net/wifi/rtt/ResponderLocation;)Landroid/net/wifi/rtt/RangingResult$Builder;
    .registers 2
    .param p1, "responderLocation"    # Landroid/net/wifi/rtt/ResponderLocation;

    .line 400
    iput-object p1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mResponderLocation:Landroid/net/wifi/rtt/ResponderLocation;

    .line 401
    return-object p0
.end method

.method public blacklist setUsdPeerId(I)Landroid/net/wifi/rtt/RangingResult$Builder;
    .registers 4
    .param p1, "usdPeerId"    # I

    .line 794
    if-gez p1, :cond_e

    const/4 v0, -0x1

    if-ne p1, v0, :cond_6

    goto :goto_e

    .line 795
    :cond_6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Peer ID must be non-negative or UNSPECIFIED"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 797
    :cond_e
    :goto_e
    iput p1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mUsdPeerId:I

    .line 798
    return-object p0
.end method

.method public whitelist setVendorData(Ljava/util/List;)Landroid/net/wifi/rtt/RangingResult$Builder;
    .registers 4
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/wifi/OuiKeyedData;",
            ">;)",
            "Landroid/net/wifi/rtt/RangingResult$Builder;"
        }
    .end annotation

    .line 600
    .local p1, "vendorData":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/OuiKeyedData;>;"
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 603
    if-eqz p1, :cond_b

    .line 606
    iput-object p1, p0, Landroid/net/wifi/rtt/RangingResult$Builder;->mVendorData:Ljava/util/List;

    .line 607
    return-object p0

    .line 604
    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "setVendorData received a null value"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 601
    :cond_13
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
