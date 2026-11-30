.class public final Landroid/net/wifi/rtt/RangingResult;
.super Ljava/lang/Object;
.source "RangingResult.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/wifi/rtt/RangingResult$Builder;,
        Landroid/net/wifi/rtt/RangingResult$RangeResultStatus;
    }
.end annotation


# static fields
.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/net/wifi/rtt/RangingResult;",
            ">;"
        }
    .end annotation
.end field

.field private static final greylist-max-o EMPTY_BYTE_ARRAY:[B

.field public static final blacklist STATUS_BUSY_TRY_LATER:I = 0xc

.field public static final whitelist STATUS_FAIL:I = 0x1

.field public static final whitelist STATUS_RESPONDER_DOES_NOT_SUPPORT_IEEE80211MC:I = 0x2

.field public static final whitelist STATUS_SUCCESS:I = 0x0

.field private static final greylist-max-o TAG:Ljava/lang/String; = "RangingResult"

.field public static final whitelist UNSPECIFIED:I = -0x1


# instance fields
.field private final blacklist mAvailabilityWindowDurationMillis:J

.field private final greylist-max-o mDistanceMm:I

.field private final greylist-max-o mDistanceStdDevMm:I

.field private final blacklist mFrequencyMHz:I

.field private final blacklist mI2rTxLtfRepetitions:I

.field private final blacklist mIs80211azNtbMeasurement:Z

.field private final blacklist mIs80211mcMeasurement:Z

.field private final blacklist mIsLmrDelayed:Z

.field private final blacklist mIsRangingAuthenticated:Z

.field private final blacklist mIsRangingFrameProtected:Z

.field private final blacklist mIsSecureHeLtfEnabled:Z

.field private final greylist-max-o mLci:[B

.field private final greylist-max-o mLcr:[B

.field private final greylist-max-o mMac:Landroid/net/MacAddress;

.field private final blacklist mNominalTimeMillis:J

.field private final blacklist mNtbMaxMeasurementTime:J

.field private final blacklist mNtbMinMeasurementTime:J

.field private final greylist-max-o mNumAttemptedMeasurements:I

.field private final blacklist mNumNtbRepetitionsPerMeasurement:I

.field private final blacklist mNumRxSpatialStreams:I

.field private final greylist-max-o mNumSuccessfulMeasurements:I

.field private final blacklist mNumTxSpatialStreams:I

.field private final blacklist mPacketBw:I

.field private final blacklist mPasnComebackAfterMillis:J

.field private final blacklist mPasnComebackCookie:[B

.field private final greylist-max-o mPeerHandle:Landroid/net/wifi/aware/PeerHandle;

.field private final blacklist mR2iTxLtfRepetitions:I

.field private final blacklist mResponderLocation:Landroid/net/wifi/rtt/ResponderLocation;

.field private final blacklist mRetryAfterDurationMillis:I

.field private final greylist-max-o mRssi:I

.field private final blacklist mSecureHeLtfProtocolVersion:I

.field private final greylist-max-o mStatus:I

.field private final greylist-max-o mTimestamp:J

.field private final blacklist mUsdPeerId:I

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
.method static bridge synthetic blacklist -$$Nest$fgetmAvailabilityWindowDurationMillis(Landroid/net/wifi/rtt/RangingResult;)J
    .registers 3

    iget-wide v0, p0, Landroid/net/wifi/rtt/RangingResult;->mAvailabilityWindowDurationMillis:J

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmDistanceMm(Landroid/net/wifi/rtt/RangingResult;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/RangingResult;->mDistanceMm:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmDistanceStdDevMm(Landroid/net/wifi/rtt/RangingResult;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/RangingResult;->mDistanceStdDevMm:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmFrequencyMHz(Landroid/net/wifi/rtt/RangingResult;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/RangingResult;->mFrequencyMHz:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmI2rTxLtfRepetitions(Landroid/net/wifi/rtt/RangingResult;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/RangingResult;->mI2rTxLtfRepetitions:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIs80211azNtbMeasurement(Landroid/net/wifi/rtt/RangingResult;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/net/wifi/rtt/RangingResult;->mIs80211azNtbMeasurement:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIs80211mcMeasurement(Landroid/net/wifi/rtt/RangingResult;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/net/wifi/rtt/RangingResult;->mIs80211mcMeasurement:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsLmrDelayed(Landroid/net/wifi/rtt/RangingResult;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/net/wifi/rtt/RangingResult;->mIsLmrDelayed:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsRangingAuthenticated(Landroid/net/wifi/rtt/RangingResult;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/net/wifi/rtt/RangingResult;->mIsRangingAuthenticated:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsRangingFrameProtected(Landroid/net/wifi/rtt/RangingResult;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/net/wifi/rtt/RangingResult;->mIsRangingFrameProtected:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsSecureHeLtfEnabled(Landroid/net/wifi/rtt/RangingResult;)Z
    .registers 1

    iget-boolean p0, p0, Landroid/net/wifi/rtt/RangingResult;->mIsSecureHeLtfEnabled:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmLci(Landroid/net/wifi/rtt/RangingResult;)[B
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/rtt/RangingResult;->mLci:[B

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmLcr(Landroid/net/wifi/rtt/RangingResult;)[B
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/rtt/RangingResult;->mLcr:[B

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmMac(Landroid/net/wifi/rtt/RangingResult;)Landroid/net/MacAddress;
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/rtt/RangingResult;->mMac:Landroid/net/MacAddress;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNominalTimeMillis(Landroid/net/wifi/rtt/RangingResult;)J
    .registers 3

    iget-wide v0, p0, Landroid/net/wifi/rtt/RangingResult;->mNominalTimeMillis:J

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNtbMaxMeasurementTime(Landroid/net/wifi/rtt/RangingResult;)J
    .registers 3

    iget-wide v0, p0, Landroid/net/wifi/rtt/RangingResult;->mNtbMaxMeasurementTime:J

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNtbMinMeasurementTime(Landroid/net/wifi/rtt/RangingResult;)J
    .registers 3

    iget-wide v0, p0, Landroid/net/wifi/rtt/RangingResult;->mNtbMinMeasurementTime:J

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNumAttemptedMeasurements(Landroid/net/wifi/rtt/RangingResult;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/RangingResult;->mNumAttemptedMeasurements:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNumNtbRepetitionsPerMeasurement(Landroid/net/wifi/rtt/RangingResult;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/RangingResult;->mNumNtbRepetitionsPerMeasurement:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNumRxSpatialStreams(Landroid/net/wifi/rtt/RangingResult;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/RangingResult;->mNumRxSpatialStreams:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNumSuccessfulMeasurements(Landroid/net/wifi/rtt/RangingResult;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/RangingResult;->mNumSuccessfulMeasurements:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNumTxSpatialStreams(Landroid/net/wifi/rtt/RangingResult;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/RangingResult;->mNumTxSpatialStreams:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPacketBw(Landroid/net/wifi/rtt/RangingResult;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/RangingResult;->mPacketBw:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPasnComebackAfterMillis(Landroid/net/wifi/rtt/RangingResult;)J
    .registers 3

    iget-wide v0, p0, Landroid/net/wifi/rtt/RangingResult;->mPasnComebackAfterMillis:J

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPasnComebackCookie(Landroid/net/wifi/rtt/RangingResult;)[B
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/rtt/RangingResult;->mPasnComebackCookie:[B

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPeerHandle(Landroid/net/wifi/rtt/RangingResult;)Landroid/net/wifi/aware/PeerHandle;
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/rtt/RangingResult;->mPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmR2iTxLtfRepetitions(Landroid/net/wifi/rtt/RangingResult;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/RangingResult;->mR2iTxLtfRepetitions:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmRssi(Landroid/net/wifi/rtt/RangingResult;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/RangingResult;->mRssi:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSecureHeLtfProtocolVersion(Landroid/net/wifi/rtt/RangingResult;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/RangingResult;->mSecureHeLtfProtocolVersion:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmStatus(Landroid/net/wifi/rtt/RangingResult;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmTimestamp(Landroid/net/wifi/rtt/RangingResult;)J
    .registers 3

    iget-wide v0, p0, Landroid/net/wifi/rtt/RangingResult;->mTimestamp:J

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmUsdPeerId(Landroid/net/wifi/rtt/RangingResult;)I
    .registers 1

    iget p0, p0, Landroid/net/wifi/rtt/RangingResult;->mUsdPeerId:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmVendorData(Landroid/net/wifi/rtt/RangingResult;)Ljava/util/List;
    .registers 1

    iget-object p0, p0, Landroid/net/wifi/rtt/RangingResult;->mVendorData:Ljava/util/List;

    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 61
    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Landroid/net/wifi/rtt/RangingResult;->EMPTY_BYTE_ARRAY:[B

    .line 1445
    new-instance v0, Landroid/net/wifi/rtt/RangingResult$1;

    invoke-direct {v0}, Landroid/net/wifi/rtt/RangingResult$1;-><init>()V

    sput-object v0, Landroid/net/wifi/rtt/RangingResult;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/net/wifi/rtt/RangingResult$Builder;)V
    .registers 4
    .param p1, "builder"    # Landroid/net/wifi/rtt/RangingResult$Builder;

    .line 826
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 827
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmStatus(Landroid/net/wifi/rtt/RangingResult$Builder;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    .line 828
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmMac(Landroid/net/wifi/rtt/RangingResult$Builder;)Landroid/net/MacAddress;

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/rtt/RangingResult;->mMac:Landroid/net/MacAddress;

    .line 829
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmPeerHandle(Landroid/net/wifi/rtt/RangingResult$Builder;)Landroid/net/wifi/aware/PeerHandle;

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/rtt/RangingResult;->mPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    .line 830
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmDistanceMm(Landroid/net/wifi/rtt/RangingResult$Builder;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/RangingResult;->mDistanceMm:I

    .line 831
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmDistanceStdDevMm(Landroid/net/wifi/rtt/RangingResult$Builder;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/RangingResult;->mDistanceStdDevMm:I

    .line 832
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmRssi(Landroid/net/wifi/rtt/RangingResult$Builder;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/RangingResult;->mRssi:I

    .line 833
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmNumAttemptedMeasurements(Landroid/net/wifi/rtt/RangingResult$Builder;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/RangingResult;->mNumAttemptedMeasurements:I

    .line 834
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmNumSuccessfulMeasurements(Landroid/net/wifi/rtt/RangingResult$Builder;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/RangingResult;->mNumSuccessfulMeasurements:I

    .line 835
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmLci(Landroid/net/wifi/rtt/RangingResult$Builder;)[B

    move-result-object v0

    if-nez v0, :cond_3c

    sget-object v0, Landroid/net/wifi/rtt/RangingResult;->EMPTY_BYTE_ARRAY:[B

    goto :goto_40

    :cond_3c
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmLci(Landroid/net/wifi/rtt/RangingResult$Builder;)[B

    move-result-object v0

    :goto_40
    iput-object v0, p0, Landroid/net/wifi/rtt/RangingResult;->mLci:[B

    .line 836
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmLcr(Landroid/net/wifi/rtt/RangingResult$Builder;)[B

    move-result-object v0

    if-nez v0, :cond_4b

    sget-object v0, Landroid/net/wifi/rtt/RangingResult;->EMPTY_BYTE_ARRAY:[B

    goto :goto_4f

    :cond_4b
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmLcr(Landroid/net/wifi/rtt/RangingResult$Builder;)[B

    move-result-object v0

    :goto_4f
    iput-object v0, p0, Landroid/net/wifi/rtt/RangingResult;->mLcr:[B

    .line 837
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmResponderLocation(Landroid/net/wifi/rtt/RangingResult$Builder;)Landroid/net/wifi/rtt/ResponderLocation;

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/rtt/RangingResult;->mResponderLocation:Landroid/net/wifi/rtt/ResponderLocation;

    .line 838
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmTimestamp(Landroid/net/wifi/rtt/RangingResult$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/wifi/rtt/RangingResult;->mTimestamp:J

    .line 839
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmRetryAfterDurationMillis(Landroid/net/wifi/rtt/RangingResult$Builder;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/RangingResult;->mRetryAfterDurationMillis:I

    .line 840
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmIs80211mcMeasurement(Landroid/net/wifi/rtt/RangingResult$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/rtt/RangingResult;->mIs80211mcMeasurement:Z

    .line 841
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmFrequencyMHz(Landroid/net/wifi/rtt/RangingResult$Builder;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/RangingResult;->mFrequencyMHz:I

    .line 842
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmPacketBw(Landroid/net/wifi/rtt/RangingResult$Builder;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/RangingResult;->mPacketBw:I

    .line 843
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmIs80211azNtbMeasurement(Landroid/net/wifi/rtt/RangingResult$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/rtt/RangingResult;->mIs80211azNtbMeasurement:Z

    .line 844
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmNtbMinMeasurementTime(Landroid/net/wifi/rtt/RangingResult$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/wifi/rtt/RangingResult;->mNtbMinMeasurementTime:J

    .line 845
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmNtbMaxMeasurementTime(Landroid/net/wifi/rtt/RangingResult$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/wifi/rtt/RangingResult;->mNtbMaxMeasurementTime:J

    .line 846
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmI2rTxLtfRepetitions(Landroid/net/wifi/rtt/RangingResult$Builder;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/RangingResult;->mI2rTxLtfRepetitions:I

    .line 847
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmR2iTxLtfRepetitions(Landroid/net/wifi/rtt/RangingResult$Builder;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/RangingResult;->mR2iTxLtfRepetitions:I

    .line 848
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmNumRxSpatialStreams(Landroid/net/wifi/rtt/RangingResult$Builder;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/RangingResult;->mNumRxSpatialStreams:I

    .line 849
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmNumTxSpatialStreams(Landroid/net/wifi/rtt/RangingResult$Builder;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/RangingResult;->mNumTxSpatialStreams:I

    .line 850
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmVendorData(Landroid/net/wifi/rtt/RangingResult$Builder;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/rtt/RangingResult;->mVendorData:Ljava/util/List;

    .line 851
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmIsRangingAuthenticated(Landroid/net/wifi/rtt/RangingResult$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/rtt/RangingResult;->mIsRangingAuthenticated:Z

    .line 852
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmIsRangingFrameProtected(Landroid/net/wifi/rtt/RangingResult$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/rtt/RangingResult;->mIsRangingFrameProtected:Z

    .line 853
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmIsSecureHeLtfEnabled(Landroid/net/wifi/rtt/RangingResult$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/rtt/RangingResult;->mIsSecureHeLtfEnabled:Z

    .line 854
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmSecureHeLtfProtocolVersion(Landroid/net/wifi/rtt/RangingResult$Builder;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/RangingResult;->mSecureHeLtfProtocolVersion:I

    .line 855
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmPasnComebackCookie(Landroid/net/wifi/rtt/RangingResult$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Landroid/net/wifi/rtt/RangingResult;->mPasnComebackCookie:[B

    .line 856
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmPasnComebackAfterMillis(Landroid/net/wifi/rtt/RangingResult$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/wifi/rtt/RangingResult;->mPasnComebackAfterMillis:J

    .line 857
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmAvailabilityWindowDurationMillis(Landroid/net/wifi/rtt/RangingResult$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/wifi/rtt/RangingResult;->mAvailabilityWindowDurationMillis:J

    .line 858
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmNominalTimeMillis(Landroid/net/wifi/rtt/RangingResult$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/wifi/rtt/RangingResult;->mNominalTimeMillis:J

    .line 859
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmNumNtbRepetitionsPerMeasurement(Landroid/net/wifi/rtt/RangingResult$Builder;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/RangingResult;->mNumNtbRepetitionsPerMeasurement:I

    .line 860
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmIsLmrDelayed(Landroid/net/wifi/rtt/RangingResult$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/wifi/rtt/RangingResult;->mIsLmrDelayed:Z

    .line 861
    invoke-static {p1}, Landroid/net/wifi/rtt/RangingResult$Builder;->-$$Nest$fgetmUsdPeerId(Landroid/net/wifi/rtt/RangingResult$Builder;)I

    move-result v0

    iput v0, p0, Landroid/net/wifi/rtt/RangingResult;->mUsdPeerId:I

    .line 862
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/net/wifi/rtt/RangingResult$Builder;Landroid/net/wifi/rtt/RangingResult-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/net/wifi/rtt/RangingResult;-><init>(Landroid/net/wifi/rtt/RangingResult$Builder;)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 1391
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 9
    .param p1, "o"    # Ljava/lang/Object;

    .line 1545
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    .line 1546
    return v0

    .line 1549
    :cond_4
    instance-of v1, p1, Landroid/net/wifi/rtt/RangingResult;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    .line 1550
    return v2

    .line 1553
    :cond_a
    move-object v1, p1

    check-cast v1, Landroid/net/wifi/rtt/RangingResult;

    .line 1555
    .local v1, "lhs":Landroid/net/wifi/rtt/RangingResult;
    iget v3, p0, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    iget v4, v1, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    if-ne v3, v4, :cond_104

    iget-object v3, p0, Landroid/net/wifi/rtt/RangingResult;->mMac:Landroid/net/MacAddress;

    iget-object v4, v1, Landroid/net/wifi/rtt/RangingResult;->mMac:Landroid/net/MacAddress;

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_104

    iget-object v3, p0, Landroid/net/wifi/rtt/RangingResult;->mPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    iget-object v4, v1, Landroid/net/wifi/rtt/RangingResult;->mPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_104

    iget v3, p0, Landroid/net/wifi/rtt/RangingResult;->mDistanceMm:I

    iget v4, v1, Landroid/net/wifi/rtt/RangingResult;->mDistanceMm:I

    if-ne v3, v4, :cond_104

    iget v3, p0, Landroid/net/wifi/rtt/RangingResult;->mDistanceStdDevMm:I

    iget v4, v1, Landroid/net/wifi/rtt/RangingResult;->mDistanceStdDevMm:I

    if-ne v3, v4, :cond_104

    iget v3, p0, Landroid/net/wifi/rtt/RangingResult;->mRssi:I

    iget v4, v1, Landroid/net/wifi/rtt/RangingResult;->mRssi:I

    if-ne v3, v4, :cond_104

    iget v3, p0, Landroid/net/wifi/rtt/RangingResult;->mNumAttemptedMeasurements:I

    iget v4, v1, Landroid/net/wifi/rtt/RangingResult;->mNumAttemptedMeasurements:I

    if-ne v3, v4, :cond_104

    iget v3, p0, Landroid/net/wifi/rtt/RangingResult;->mNumSuccessfulMeasurements:I

    iget v4, v1, Landroid/net/wifi/rtt/RangingResult;->mNumSuccessfulMeasurements:I

    if-ne v3, v4, :cond_104

    iget-object v3, p0, Landroid/net/wifi/rtt/RangingResult;->mLci:[B

    iget-object v4, v1, Landroid/net/wifi/rtt/RangingResult;->mLci:[B

    .line 1560
    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_104

    iget-object v3, p0, Landroid/net/wifi/rtt/RangingResult;->mLcr:[B

    iget-object v4, v1, Landroid/net/wifi/rtt/RangingResult;->mLcr:[B

    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_104

    iget-wide v3, p0, Landroid/net/wifi/rtt/RangingResult;->mTimestamp:J

    iget-wide v5, v1, Landroid/net/wifi/rtt/RangingResult;->mTimestamp:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_104

    iget v3, p0, Landroid/net/wifi/rtt/RangingResult;->mRetryAfterDurationMillis:I

    iget v4, v1, Landroid/net/wifi/rtt/RangingResult;->mRetryAfterDurationMillis:I

    if-ne v3, v4, :cond_104

    iget-boolean v3, p0, Landroid/net/wifi/rtt/RangingResult;->mIs80211mcMeasurement:Z

    iget-boolean v4, v1, Landroid/net/wifi/rtt/RangingResult;->mIs80211mcMeasurement:Z

    if-ne v3, v4, :cond_104

    iget-object v3, p0, Landroid/net/wifi/rtt/RangingResult;->mResponderLocation:Landroid/net/wifi/rtt/ResponderLocation;

    iget-object v4, v1, Landroid/net/wifi/rtt/RangingResult;->mResponderLocation:Landroid/net/wifi/rtt/ResponderLocation;

    .line 1564
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_104

    iget v3, p0, Landroid/net/wifi/rtt/RangingResult;->mFrequencyMHz:I

    iget v4, v1, Landroid/net/wifi/rtt/RangingResult;->mFrequencyMHz:I

    if-ne v3, v4, :cond_104

    iget v3, p0, Landroid/net/wifi/rtt/RangingResult;->mPacketBw:I

    iget v4, v1, Landroid/net/wifi/rtt/RangingResult;->mPacketBw:I

    if-ne v3, v4, :cond_104

    iget-boolean v3, p0, Landroid/net/wifi/rtt/RangingResult;->mIs80211azNtbMeasurement:Z

    iget-boolean v4, v1, Landroid/net/wifi/rtt/RangingResult;->mIs80211azNtbMeasurement:Z

    if-ne v3, v4, :cond_104

    iget-wide v3, p0, Landroid/net/wifi/rtt/RangingResult;->mNtbMinMeasurementTime:J

    iget-wide v5, v1, Landroid/net/wifi/rtt/RangingResult;->mNtbMinMeasurementTime:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_104

    iget-wide v3, p0, Landroid/net/wifi/rtt/RangingResult;->mNtbMaxMeasurementTime:J

    iget-wide v5, v1, Landroid/net/wifi/rtt/RangingResult;->mNtbMaxMeasurementTime:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_104

    iget v3, p0, Landroid/net/wifi/rtt/RangingResult;->mI2rTxLtfRepetitions:I

    iget v4, v1, Landroid/net/wifi/rtt/RangingResult;->mI2rTxLtfRepetitions:I

    if-ne v3, v4, :cond_104

    iget v3, p0, Landroid/net/wifi/rtt/RangingResult;->mR2iTxLtfRepetitions:I

    iget v4, v1, Landroid/net/wifi/rtt/RangingResult;->mR2iTxLtfRepetitions:I

    if-ne v3, v4, :cond_104

    iget v3, p0, Landroid/net/wifi/rtt/RangingResult;->mNumTxSpatialStreams:I

    iget v4, v1, Landroid/net/wifi/rtt/RangingResult;->mNumTxSpatialStreams:I

    if-ne v3, v4, :cond_104

    iget v3, p0, Landroid/net/wifi/rtt/RangingResult;->mNumRxSpatialStreams:I

    iget v4, v1, Landroid/net/wifi/rtt/RangingResult;->mNumRxSpatialStreams:I

    if-ne v3, v4, :cond_104

    iget-object v3, p0, Landroid/net/wifi/rtt/RangingResult;->mVendorData:Ljava/util/List;

    iget-object v4, v1, Landroid/net/wifi/rtt/RangingResult;->mVendorData:Ljava/util/List;

    .line 1574
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_104

    iget-boolean v3, p0, Landroid/net/wifi/rtt/RangingResult;->mIsRangingAuthenticated:Z

    iget-boolean v4, v1, Landroid/net/wifi/rtt/RangingResult;->mIsRangingAuthenticated:Z

    if-ne v3, v4, :cond_104

    iget-boolean v3, p0, Landroid/net/wifi/rtt/RangingResult;->mIsRangingFrameProtected:Z

    iget-boolean v4, v1, Landroid/net/wifi/rtt/RangingResult;->mIsRangingFrameProtected:Z

    if-ne v3, v4, :cond_104

    iget-boolean v3, p0, Landroid/net/wifi/rtt/RangingResult;->mIsSecureHeLtfEnabled:Z

    .line 1577
    invoke-virtual {v1}, Landroid/net/wifi/rtt/RangingResult;->isSecureHeLtfEnabled()Z

    move-result v4

    if-ne v3, v4, :cond_104

    iget-wide v3, p0, Landroid/net/wifi/rtt/RangingResult;->mPasnComebackAfterMillis:J

    iget-wide v5, v1, Landroid/net/wifi/rtt/RangingResult;->mPasnComebackAfterMillis:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_104

    iget-object v3, p0, Landroid/net/wifi/rtt/RangingResult;->mPasnComebackCookie:[B

    iget-object v4, v1, Landroid/net/wifi/rtt/RangingResult;->mPasnComebackCookie:[B

    .line 1579
    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_104

    iget-wide v3, p0, Landroid/net/wifi/rtt/RangingResult;->mAvailabilityWindowDurationMillis:J

    iget-wide v5, v1, Landroid/net/wifi/rtt/RangingResult;->mAvailabilityWindowDurationMillis:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_104

    iget-wide v3, p0, Landroid/net/wifi/rtt/RangingResult;->mNominalTimeMillis:J

    iget-wide v5, v1, Landroid/net/wifi/rtt/RangingResult;->mNominalTimeMillis:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_104

    iget v3, p0, Landroid/net/wifi/rtt/RangingResult;->mNumNtbRepetitionsPerMeasurement:I

    iget v4, v1, Landroid/net/wifi/rtt/RangingResult;->mNumNtbRepetitionsPerMeasurement:I

    if-ne v3, v4, :cond_104

    iget-boolean v3, p0, Landroid/net/wifi/rtt/RangingResult;->mIsLmrDelayed:Z

    iget-boolean v4, v1, Landroid/net/wifi/rtt/RangingResult;->mIsLmrDelayed:Z

    if-ne v3, v4, :cond_104

    iget v3, p0, Landroid/net/wifi/rtt/RangingResult;->mUsdPeerId:I

    iget v4, v1, Landroid/net/wifi/rtt/RangingResult;->mUsdPeerId:I

    if-ne v3, v4, :cond_104

    goto :goto_105

    :cond_104
    move v0, v2

    .line 1555
    :goto_105
    return v0
.end method

.method public whitelist get80211azInitiatorTxLtfRepetitionsCount()I
    .registers 2

    .line 1184
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mI2rTxLtfRepetitions:I

    return v0
.end method

.method public whitelist get80211azNumberOfRxSpatialStreams()I
    .registers 2

    .line 1206
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mNumRxSpatialStreams:I

    return v0
.end method

.method public whitelist get80211azNumberOfTxSpatialStreams()I
    .registers 2

    .line 1195
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mNumTxSpatialStreams:I

    return v0
.end method

.method public whitelist get80211azResponderTxLtfRepetitionsCount()I
    .registers 2

    .line 1170
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mR2iTxLtfRepetitions:I

    return v0
.end method

.method public blacklist getAvailabilityWindowDurationMillis()J
    .registers 3

    .line 1354
    iget-wide v0, p0, Landroid/net/wifi/rtt/RangingResult;->mAvailabilityWindowDurationMillis:J

    return-wide v0
.end method

.method public whitelist getDistanceMm()I
    .registers 4

    .line 923
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    if-nez v0, :cond_7

    .line 927
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mDistanceMm:I

    return v0

    .line 924
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getDistanceMm(): invoked on an invalid result: getStatus()="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist getDistanceStdDevMm()I
    .registers 4

    .line 941
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    if-nez v0, :cond_7

    .line 945
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mDistanceStdDevMm:I

    return v0

    .line 942
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getDistanceStdDevMm(): invoked on an invalid result: getStatus()="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist getLci()[B
    .registers 4

    .line 1035
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    if-nez v0, :cond_7

    .line 1039
    iget-object v0, p0, Landroid/net/wifi/rtt/RangingResult;->mLci:[B

    return-object v0

    .line 1036
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getLci(): invoked on an invalid result: getStatus()="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist getLcr()[B
    .registers 4

    .line 1052
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    if-nez v0, :cond_7

    .line 1057
    iget-object v0, p0, Landroid/net/wifi/rtt/RangingResult;->mLcr:[B

    return-object v0

    .line 1053
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getReportedLocationCivic(): invoked on an invalid result: getStatus()="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist getMacAddress()Landroid/net/MacAddress;
    .registers 2

    .line 882
    iget-object v0, p0, Landroid/net/wifi/rtt/RangingResult;->mMac:Landroid/net/MacAddress;

    return-object v0
.end method

.method public whitelist getMaxTimeBetweenNtbMeasurementsMicros()J
    .registers 3

    .line 1156
    iget-wide v0, p0, Landroid/net/wifi/rtt/RangingResult;->mNtbMaxMeasurementTime:J

    return-wide v0
.end method

.method public whitelist getMeasurementBandwidth()I
    .registers 4

    .line 1239
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    if-nez v0, :cond_7

    .line 1244
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mPacketBw:I

    return v0

    .line 1240
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getMeasurementBandwidth(): invoked on an invalid result: getStatus()="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist getMeasurementChannelFrequencyMHz()I
    .registers 4

    .line 1219
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    if-nez v0, :cond_7

    .line 1224
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mFrequencyMHz:I

    return v0

    .line 1220
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getMeasurementChannelFrequencyMHz(): invoked on an invalid result: getStatus()= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist getMinTimeBetweenNtbMeasurementsMicros()J
    .registers 3

    .line 1142
    iget-wide v0, p0, Landroid/net/wifi/rtt/RangingResult;->mNtbMinMeasurementTime:J

    return-wide v0
.end method

.method public blacklist getNominalTimeMillis()J
    .registers 3

    .line 1363
    iget-wide v0, p0, Landroid/net/wifi/rtt/RangingResult;->mNominalTimeMillis:J

    return-wide v0
.end method

.method public whitelist getNumAttemptedMeasurements()I
    .registers 4

    .line 974
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    if-nez v0, :cond_7

    .line 979
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mNumAttemptedMeasurements:I

    return v0

    .line 975
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getNumAttemptedMeasurements(): invoked on an invalid result: getStatus()="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getNumNtbRepetitionsPerMeasurement()I
    .registers 2

    .line 1375
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mNumNtbRepetitionsPerMeasurement:I

    return v0
.end method

.method public whitelist getNumSuccessfulMeasurements()I
    .registers 4

    .line 996
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    if-nez v0, :cond_7

    .line 1001
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mNumSuccessfulMeasurements:I

    return v0

    .line 997
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getNumSuccessfulMeasurements(): invoked on an invalid result: getStatus()="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist getPasnComebackAfterMillis()J
    .registers 3

    .line 1331
    iget-wide v0, p0, Landroid/net/wifi/rtt/RangingResult;->mPasnComebackAfterMillis:J

    return-wide v0
.end method

.method public whitelist getPasnComebackCookie()[B
    .registers 2

    .line 1322
    iget-object v0, p0, Landroid/net/wifi/rtt/RangingResult;->mPasnComebackCookie:[B

    return-object v0
.end method

.method public whitelist getPeerHandle()Landroid/net/wifi/aware/PeerHandle;
    .registers 2

    .line 893
    iget-object v0, p0, Landroid/net/wifi/rtt/RangingResult;->mPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    return-object v0
.end method

.method public whitelist getRangingTimestampMillis()J
    .registers 4

    .line 1069
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    if-nez v0, :cond_7

    .line 1074
    iget-wide v0, p0, Landroid/net/wifi/rtt/RangingResult;->mTimestamp:J

    return-wide v0

    .line 1070
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getRangingTimestampMillis(): invoked on an invalid result: getStatus()="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getRetryAfterDurationMillis()I
    .registers 4

    .line 1089
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    const/16 v1, 0xc

    if-ne v0, v1, :cond_9

    .line 1094
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mRetryAfterDurationMillis:I

    return v0

    .line 1090
    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getRetryAfterDurationMillis(): invoked on an invalid result: getStatus()="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist getRssi()I
    .registers 4

    .line 955
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    if-nez v0, :cond_7

    .line 959
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mRssi:I

    return v0

    .line 956
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getRssi(): invoked on an invalid result: getStatus()="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist getSecureHeLtfProtocolVersion()I
    .registers 2

    .line 1306
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mSecureHeLtfProtocolVersion:I

    return v0
.end method

.method public whitelist getStatus()I
    .registers 2

    .line 870
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    return v0
.end method

.method public whitelist getUnverifiedResponderLocation()Landroid/net/wifi/rtt/ResponderLocation;
    .registers 4

    .line 1017
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    if-nez v0, :cond_7

    .line 1022
    iget-object v0, p0, Landroid/net/wifi/rtt/RangingResult;->mResponderLocation:Landroid/net/wifi/rtt/ResponderLocation;

    return-object v0

    .line 1018
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getUnverifiedResponderLocation(): invoked on an invalid result: getStatus()="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getUsdPeerId()I
    .registers 2

    .line 910
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mUsdPeerId:I

    return v0
.end method

.method public whitelist getVendorData()Ljava/util/List;
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/net/wifi/OuiKeyedData;",
            ">;"
        }
    .end annotation

    .line 1258
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1261
    iget-object v0, p0, Landroid/net/wifi/rtt/RangingResult;->mVendorData:Ljava/util/List;

    return-object v0

    .line 1259
    :cond_9
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist test-api hashCode()I
    .registers 37

    .line 1590
    move-object/from16 v0, p0

    iget v1, v0, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, v0, Landroid/net/wifi/rtt/RangingResult;->mMac:Landroid/net/MacAddress;

    iget-object v4, v0, Landroid/net/wifi/rtt/RangingResult;->mPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    iget v1, v0, Landroid/net/wifi/rtt/RangingResult;->mDistanceMm:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v1, v0, Landroid/net/wifi/rtt/RangingResult;->mDistanceStdDevMm:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget v1, v0, Landroid/net/wifi/rtt/RangingResult;->mRssi:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget v1, v0, Landroid/net/wifi/rtt/RangingResult;->mNumAttemptedMeasurements:I

    .line 1591
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget v1, v0, Landroid/net/wifi/rtt/RangingResult;->mNumSuccessfulMeasurements:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    iget-object v1, v0, Landroid/net/wifi/rtt/RangingResult;->mLci:[B

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([B)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    iget-object v1, v0, Landroid/net/wifi/rtt/RangingResult;->mLcr:[B

    .line 1592
    invoke-static {v1}, Ljava/util/Arrays;->hashCode([B)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    iget-object v12, v0, Landroid/net/wifi/rtt/RangingResult;->mResponderLocation:Landroid/net/wifi/rtt/ResponderLocation;

    iget-wide v13, v0, Landroid/net/wifi/rtt/RangingResult;->mTimestamp:J

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    iget v1, v0, Landroid/net/wifi/rtt/RangingResult;->mRetryAfterDurationMillis:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    iget-boolean v1, v0, Landroid/net/wifi/rtt/RangingResult;->mIs80211mcMeasurement:Z

    .line 1593
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v15

    iget v1, v0, Landroid/net/wifi/rtt/RangingResult;->mFrequencyMHz:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    iget v1, v0, Landroid/net/wifi/rtt/RangingResult;->mPacketBw:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    iget-boolean v1, v0, Landroid/net/wifi/rtt/RangingResult;->mIs80211azNtbMeasurement:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v18

    move-object/from16 v19, v2

    iget-wide v1, v0, Landroid/net/wifi/rtt/RangingResult;->mNtbMinMeasurementTime:J

    .line 1594
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    move-object/from16 v20, v1

    iget-wide v1, v0, Landroid/net/wifi/rtt/RangingResult;->mNtbMaxMeasurementTime:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iget v2, v0, Landroid/net/wifi/rtt/RangingResult;->mI2rTxLtfRepetitions:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    iget v2, v0, Landroid/net/wifi/rtt/RangingResult;->mR2iTxLtfRepetitions:I

    .line 1595
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    iget v2, v0, Landroid/net/wifi/rtt/RangingResult;->mNumTxSpatialStreams:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    iget v2, v0, Landroid/net/wifi/rtt/RangingResult;->mNumRxSpatialStreams:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v24

    iget-object v2, v0, Landroid/net/wifi/rtt/RangingResult;->mVendorData:Ljava/util/List;

    move-object/from16 v25, v1

    iget-boolean v1, v0, Landroid/net/wifi/rtt/RangingResult;->mIsRangingAuthenticated:Z

    .line 1596
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v26

    iget-boolean v1, v0, Landroid/net/wifi/rtt/RangingResult;->mIsRangingFrameProtected:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v27

    iget-boolean v1, v0, Landroid/net/wifi/rtt/RangingResult;->mIsSecureHeLtfEnabled:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v28

    move-object/from16 v29, v2

    iget-wide v1, v0, Landroid/net/wifi/rtt/RangingResult;->mPasnComebackAfterMillis:J

    .line 1597
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iget-object v2, v0, Landroid/net/wifi/rtt/RangingResult;->mPasnComebackCookie:[B

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([B)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v30

    move-object/from16 v31, v1

    iget-wide v1, v0, Landroid/net/wifi/rtt/RangingResult;->mAvailabilityWindowDurationMillis:J

    .line 1598
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    move-object/from16 v32, v1

    iget-wide v1, v0, Landroid/net/wifi/rtt/RangingResult;->mNominalTimeMillis:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iget v2, v0, Landroid/net/wifi/rtt/RangingResult;->mNumNtbRepetitionsPerMeasurement:I

    .line 1599
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v33

    iget-boolean v2, v0, Landroid/net/wifi/rtt/RangingResult;->mIsLmrDelayed:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v34

    iget v2, v0, Landroid/net/wifi/rtt/RangingResult;->mUsdPeerId:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v35

    move-object/from16 v2, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v25

    move-object/from16 v25, v29

    move-object/from16 v29, v31

    move-object/from16 v31, v32

    move-object/from16 v32, v1

    filled-new-array/range {v2 .. v35}, [Ljava/lang/Object;

    move-result-object v1

    .line 1590
    invoke-static {v1}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v1

    return v1
.end method

.method public whitelist is80211azNtbMeasurement()Z
    .registers 4

    .line 1124
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    if-nez v0, :cond_7

    .line 1129
    iget-boolean v0, p0, Landroid/net/wifi/rtt/RangingResult;->mIs80211azNtbMeasurement:Z

    return v0

    .line 1125
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "is80211azNtbMeasurement(): invoked on an invalid result: getStatus()="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist is80211mcMeasurement()Z
    .registers 4

    .line 1106
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    if-nez v0, :cond_7

    .line 1111
    iget-boolean v0, p0, Landroid/net/wifi/rtt/RangingResult;->mIs80211mcMeasurement:Z

    return v0

    .line 1107
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "is80211mcMeasurementResult(): invoked on an invalid result: getStatus()="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist isLmrDelayed()Z
    .registers 2

    .line 1386
    iget-boolean v0, p0, Landroid/net/wifi/rtt/RangingResult;->mIsLmrDelayed:Z

    return v0
.end method

.method public whitelist isRangingAuthenticated()Z
    .registers 2

    .line 1271
    iget-boolean v0, p0, Landroid/net/wifi/rtt/RangingResult;->mIsRangingAuthenticated:Z

    return v0
.end method

.method public whitelist isRangingFrameProtected()Z
    .registers 2

    .line 1281
    iget-boolean v0, p0, Landroid/net/wifi/rtt/RangingResult;->mIsRangingFrameProtected:Z

    return v0
.end method

.method public whitelist isSecureHeLtfEnabled()Z
    .registers 2

    .line 1291
    iget-boolean v0, p0, Landroid/net/wifi/rtt/RangingResult;->mIsSecureHeLtfEnabled:Z

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 4

    .line 1502
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RangingResult: [status="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1503
    const-string v1, ", mac="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/net/wifi/rtt/RangingResult;->mMac:Landroid/net/MacAddress;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1504
    const-string v1, ", peerHandle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1505
    iget-object v1, p0, Landroid/net/wifi/rtt/RangingResult;->mPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    if-nez v1, :cond_26

    const-string v1, "<null>"

    goto :goto_2e

    :cond_26
    iget-object v1, p0, Landroid/net/wifi/rtt/RangingResult;->mPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    iget v1, v1, Landroid/net/wifi/aware/PeerHandle;->peerId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 1504
    :goto_2e
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1505
    const-string v1, ", usdPeerId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/rtt/RangingResult;->mUsdPeerId:I

    .line 1506
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1507
    const-string v1, ", distanceMm="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/rtt/RangingResult;->mDistanceMm:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1508
    const-string v1, ", distanceStdDevMm="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/rtt/RangingResult;->mDistanceStdDevMm:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1509
    const-string v1, ", rssi="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/rtt/RangingResult;->mRssi:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1510
    const-string v1, ", numAttemptedMeasurements="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/rtt/RangingResult;->mNumAttemptedMeasurements:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1511
    const-string v1, ", numSuccessfulMeasurements="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/rtt/RangingResult;->mNumSuccessfulMeasurements:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1512
    const-string v1, ", lci="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/net/wifi/rtt/RangingResult;->mLci:[B

    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1513
    const-string v1, ", lcr="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/net/wifi/rtt/RangingResult;->mLcr:[B

    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1514
    const-string v1, ", responderLocation="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/net/wifi/rtt/RangingResult;->mResponderLocation:Landroid/net/wifi/rtt/ResponderLocation;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1515
    const-string v1, ", timestamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/net/wifi/rtt/RangingResult;->mTimestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1516
    const-string v1, ", retryAfterDurationMillis="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/rtt/RangingResult;->mRetryAfterDurationMillis:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1517
    const-string v1, ", is80211mcMeasurement="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/net/wifi/rtt/RangingResult;->mIs80211mcMeasurement:Z

    .line 1518
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1519
    const-string v1, ", frequencyMHz="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/rtt/RangingResult;->mFrequencyMHz:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1520
    const-string v1, ", packetBw="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/rtt/RangingResult;->mPacketBw:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1521
    const-string v1, ", is80211azNtbMeasurement="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/net/wifi/rtt/RangingResult;->mIs80211azNtbMeasurement:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1522
    const-string v1, ", ntbMinMeasurementTimeMicros="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/net/wifi/rtt/RangingResult;->mNtbMinMeasurementTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1523
    const-string v1, ", ntbMaxMeasurementTimeMicros="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/net/wifi/rtt/RangingResult;->mNtbMaxMeasurementTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1524
    const-string v1, ", i2rTxLtfRepetitions="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/rtt/RangingResult;->mI2rTxLtfRepetitions:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1525
    const-string v1, ", r2iTxLtfRepetitions="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/rtt/RangingResult;->mR2iTxLtfRepetitions:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1526
    const-string v1, ", numTxSpatialStreams="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/rtt/RangingResult;->mNumTxSpatialStreams:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1527
    const-string v1, ", numRxSpatialStreams="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/rtt/RangingResult;->mNumRxSpatialStreams:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1528
    const-string v1, ", vendorData="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/net/wifi/rtt/RangingResult;->mVendorData:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1529
    const-string v1, ", isRangingAuthenticated="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/net/wifi/rtt/RangingResult;->mIsRangingAuthenticated:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1530
    const-string v1, ", isRangingFrameProtected="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/net/wifi/rtt/RangingResult;->mIsRangingFrameProtected:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1531
    const-string v1, ", isSecureHeLtfEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/net/wifi/rtt/RangingResult;->mIsSecureHeLtfEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1532
    const-string v1, ", pasnComebackCookie="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/net/wifi/rtt/RangingResult;->mPasnComebackCookie:[B

    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1533
    const-string v1, ", pasnComebackAfterMillis="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/net/wifi/rtt/RangingResult;->mPasnComebackAfterMillis:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1534
    const-string v1, ", availabilityWindowDurationMillis="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/net/wifi/rtt/RangingResult;->mAvailabilityWindowDurationMillis:J

    .line 1535
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1536
    const-string v1, ", nominalTimeMillis="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/net/wifi/rtt/RangingResult;->mNominalTimeMillis:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1537
    const-string v1, ", numNtbRepetitionsPerMeasurement="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/net/wifi/rtt/RangingResult;->mNumNtbRepetitionsPerMeasurement:I

    .line 1538
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1539
    const-string v1, ", isLmrDelayed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/net/wifi/rtt/RangingResult;->mIsLmrDelayed:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1540
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1502
    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 6
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 1396
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mStatus:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1397
    iget-object v0, p0, Landroid/net/wifi/rtt/RangingResult;->mMac:Landroid/net/MacAddress;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_f

    .line 1398
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto :goto_17

    .line 1400
    :cond_f
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1401
    iget-object v0, p0, Landroid/net/wifi/rtt/RangingResult;->mMac:Landroid/net/MacAddress;

    invoke-virtual {v0, p1, p2}, Landroid/net/MacAddress;->writeToParcel(Landroid/os/Parcel;I)V

    .line 1403
    :goto_17
    iget-object v0, p0, Landroid/net/wifi/rtt/RangingResult;->mPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    if-nez v0, :cond_1f

    .line 1404
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    goto :goto_29

    .line 1406
    :cond_1f
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1407
    iget-object v0, p0, Landroid/net/wifi/rtt/RangingResult;->mPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    iget v0, v0, Landroid/net/wifi/aware/PeerHandle;->peerId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1409
    :goto_29
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mDistanceMm:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1410
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mDistanceStdDevMm:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1411
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mRssi:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1412
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mNumAttemptedMeasurements:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1413
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mNumSuccessfulMeasurements:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1414
    iget-object v0, p0, Landroid/net/wifi/rtt/RangingResult;->mLci:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 1415
    iget-object v0, p0, Landroid/net/wifi/rtt/RangingResult;->mLcr:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 1416
    iget-object v0, p0, Landroid/net/wifi/rtt/RangingResult;->mResponderLocation:Landroid/net/wifi/rtt/ResponderLocation;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 1417
    iget-wide v0, p0, Landroid/net/wifi/rtt/RangingResult;->mTimestamp:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 1418
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mRetryAfterDurationMillis:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1419
    iget-boolean v0, p0, Landroid/net/wifi/rtt/RangingResult;->mIs80211mcMeasurement:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1420
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mFrequencyMHz:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1421
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mPacketBw:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1422
    iget-boolean v0, p0, Landroid/net/wifi/rtt/RangingResult;->mIs80211azNtbMeasurement:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1423
    iget-wide v0, p0, Landroid/net/wifi/rtt/RangingResult;->mNtbMinMeasurementTime:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 1424
    iget-wide v0, p0, Landroid/net/wifi/rtt/RangingResult;->mNtbMaxMeasurementTime:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 1425
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mI2rTxLtfRepetitions:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1426
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mR2iTxLtfRepetitions:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1427
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mNumTxSpatialStreams:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1428
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mNumRxSpatialStreams:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1429
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_98

    .line 1430
    iget-object v0, p0, Landroid/net/wifi/rtt/RangingResult;->mVendorData:Ljava/util/List;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeList(Ljava/util/List;)V

    .line 1432
    :cond_98
    iget-boolean v0, p0, Landroid/net/wifi/rtt/RangingResult;->mIsRangingAuthenticated:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1433
    iget-boolean v0, p0, Landroid/net/wifi/rtt/RangingResult;->mIsRangingFrameProtected:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1434
    iget-boolean v0, p0, Landroid/net/wifi/rtt/RangingResult;->mIsSecureHeLtfEnabled:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1435
    iget-wide v0, p0, Landroid/net/wifi/rtt/RangingResult;->mPasnComebackAfterMillis:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 1436
    iget-object v0, p0, Landroid/net/wifi/rtt/RangingResult;->mPasnComebackCookie:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 1437
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mSecureHeLtfProtocolVersion:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1438
    iget-wide v0, p0, Landroid/net/wifi/rtt/RangingResult;->mAvailabilityWindowDurationMillis:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 1439
    iget-wide v0, p0, Landroid/net/wifi/rtt/RangingResult;->mNominalTimeMillis:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 1440
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mNumNtbRepetitionsPerMeasurement:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1441
    iget-boolean v0, p0, Landroid/net/wifi/rtt/RangingResult;->mIsLmrDelayed:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1442
    iget v0, p0, Landroid/net/wifi/rtt/RangingResult;->mUsdPeerId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1443
    return-void
.end method
