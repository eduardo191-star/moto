.class public final Landroid/ranging/DlTdoaMeasurement$Builder;
.super Ljava/lang/Object;
.source "DlTdoaMeasurement.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/ranging/DlTdoaMeasurement;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mActiveRangingRoundIndexes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mAnchorCfo:F

.field private blacklist mAnchorLocationData:[B

.field private blacklist mAzimuth:Ljava/lang/Float;

.field private blacklist mAzimuthFom:Ljava/lang/Integer;

.field private blacklist mBlockIndex:I

.field private blacklist mCfo:F

.field private blacklist mElevation:Ljava/lang/Float;

.field private blacklist mElevationFom:Ljava/lang/Integer;

.field private blacklist mInitiatorReplyTime:J

.field private blacklist mInitiatorResponderTof:I

.field private blacklist mMessageControl:I

.field private blacklist mMessageType:I

.field private blacklist mNLoS:I

.field private blacklist mResponderReplyTime:J

.field private blacklist mRoundIndex:I

.field private blacklist mRssi:Ljava/lang/Float;

.field private blacklist mRxTimestamp:J

.field private blacklist mTxTimestamp:J


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmActiveRangingRoundIndexes(Landroid/ranging/DlTdoaMeasurement$Builder;)Ljava/util/List;
    .registers 1

    iget-object p0, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mActiveRangingRoundIndexes:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmAnchorCfo(Landroid/ranging/DlTdoaMeasurement$Builder;)F
    .registers 1

    iget p0, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mAnchorCfo:F

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmAnchorLocationData(Landroid/ranging/DlTdoaMeasurement$Builder;)[B
    .registers 1

    iget-object p0, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mAnchorLocationData:[B

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmAzimuth(Landroid/ranging/DlTdoaMeasurement$Builder;)Ljava/lang/Float;
    .registers 1

    iget-object p0, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mAzimuth:Ljava/lang/Float;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmAzimuthFom(Landroid/ranging/DlTdoaMeasurement$Builder;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mAzimuthFom:Ljava/lang/Integer;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmBlockIndex(Landroid/ranging/DlTdoaMeasurement$Builder;)I
    .registers 1

    iget p0, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mBlockIndex:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmCfo(Landroid/ranging/DlTdoaMeasurement$Builder;)F
    .registers 1

    iget p0, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mCfo:F

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmElevation(Landroid/ranging/DlTdoaMeasurement$Builder;)Ljava/lang/Float;
    .registers 1

    iget-object p0, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mElevation:Ljava/lang/Float;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmElevationFom(Landroid/ranging/DlTdoaMeasurement$Builder;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mElevationFom:Ljava/lang/Integer;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmInitiatorReplyTime(Landroid/ranging/DlTdoaMeasurement$Builder;)J
    .registers 3

    iget-wide v0, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mInitiatorReplyTime:J

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmInitiatorResponderTof(Landroid/ranging/DlTdoaMeasurement$Builder;)I
    .registers 1

    iget p0, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mInitiatorResponderTof:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmMessageControl(Landroid/ranging/DlTdoaMeasurement$Builder;)I
    .registers 1

    iget p0, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mMessageControl:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmMessageType(Landroid/ranging/DlTdoaMeasurement$Builder;)I
    .registers 1

    iget p0, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mMessageType:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNLoS(Landroid/ranging/DlTdoaMeasurement$Builder;)I
    .registers 1

    iget p0, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mNLoS:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmResponderReplyTime(Landroid/ranging/DlTdoaMeasurement$Builder;)J
    .registers 3

    iget-wide v0, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mResponderReplyTime:J

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmRoundIndex(Landroid/ranging/DlTdoaMeasurement$Builder;)I
    .registers 1

    iget p0, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mRoundIndex:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmRssi(Landroid/ranging/DlTdoaMeasurement$Builder;)Ljava/lang/Float;
    .registers 1

    iget-object p0, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mRssi:Ljava/lang/Float;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmRxTimestamp(Landroid/ranging/DlTdoaMeasurement$Builder;)J
    .registers 3

    iget-wide v0, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mRxTimestamp:J

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmTxTimestamp(Landroid/ranging/DlTdoaMeasurement$Builder;)J
    .registers 3

    iget-wide v0, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mTxTimestamp:J

    return-wide v0
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 823
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist build()Landroid/ranging/DlTdoaMeasurement;
    .registers 3

    .line 971
    new-instance v0, Landroid/ranging/DlTdoaMeasurement;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/ranging/DlTdoaMeasurement;-><init>(Landroid/ranging/DlTdoaMeasurement$Builder;Landroid/ranging/DlTdoaMeasurement-IA;)V

    return-object v0
.end method

.method public blacklist setActiveRangingRoundIndexes(Ljava/util/List;)Landroid/ranging/DlTdoaMeasurement$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)",
            "Landroid/ranging/DlTdoaMeasurement$Builder;"
        }
    .end annotation

    .line 935
    .local p1, "activeRangingRoundIndexes":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    iput-object p1, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mActiveRangingRoundIndexes:Ljava/util/List;

    .line 936
    return-object p0
.end method

.method public blacklist setAnchorCfo(F)Landroid/ranging/DlTdoaMeasurement$Builder;
    .registers 2
    .param p1, "anchorCfo"    # F

    .line 898
    iput p1, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mAnchorCfo:F

    .line 899
    return-object p0
.end method

.method public blacklist setAnchorLocationData([B)Landroid/ranging/DlTdoaMeasurement$Builder;
    .registers 2
    .param p1, "anchorLocationData"    # [B

    .line 928
    iput-object p1, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mAnchorLocationData:[B

    .line 929
    return-object p0
.end method

.method public blacklist setAzimuth(F)Landroid/ranging/DlTdoaMeasurement$Builder;
    .registers 3
    .param p1, "azimuth"    # F

    .line 947
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mAzimuth:Ljava/lang/Float;

    .line 948
    return-object p0
.end method

.method public blacklist setAzimuthFom(I)Landroid/ranging/DlTdoaMeasurement$Builder;
    .registers 3
    .param p1, "azimuthFom"    # I

    .line 959
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mAzimuthFom:Ljava/lang/Integer;

    .line 960
    return-object p0
.end method

.method public blacklist setBlockIndex(I)Landroid/ranging/DlTdoaMeasurement$Builder;
    .registers 2
    .param p1, "blockIndex"    # I

    .line 868
    iput p1, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mBlockIndex:I

    .line 869
    return-object p0
.end method

.method public blacklist setCfo(F)Landroid/ranging/DlTdoaMeasurement$Builder;
    .registers 2
    .param p1, "cfo"    # F

    .line 904
    iput p1, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mCfo:F

    .line 905
    return-object p0
.end method

.method public blacklist setElevation(F)Landroid/ranging/DlTdoaMeasurement$Builder;
    .registers 3
    .param p1, "elevation"    # F

    .line 953
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mElevation:Ljava/lang/Float;

    .line 954
    return-object p0
.end method

.method public blacklist setElevationFom(I)Landroid/ranging/DlTdoaMeasurement$Builder;
    .registers 3
    .param p1, "elevationFom"    # I

    .line 965
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mElevationFom:Ljava/lang/Integer;

    .line 966
    return-object p0
.end method

.method public blacklist setInitiatorReplyTime(J)Landroid/ranging/DlTdoaMeasurement$Builder;
    .registers 3
    .param p1, "initiatorReplyTime"    # J

    .line 910
    iput-wide p1, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mInitiatorReplyTime:J

    .line 911
    return-object p0
.end method

.method public blacklist setInitiatorResponderTof(I)Landroid/ranging/DlTdoaMeasurement$Builder;
    .registers 2
    .param p1, "initiatorResponderTof"    # I

    .line 922
    iput p1, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mInitiatorResponderTof:I

    .line 923
    return-object p0
.end method

.method public blacklist setMessageControl(I)Landroid/ranging/DlTdoaMeasurement$Builder;
    .registers 2
    .param p1, "messageControl"    # I

    .line 862
    iput p1, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mMessageControl:I

    .line 863
    return-object p0
.end method

.method public blacklist setMessageType(I)Landroid/ranging/DlTdoaMeasurement$Builder;
    .registers 2
    .param p1, "messageType"    # I

    .line 846
    iput p1, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mMessageType:I

    .line 847
    return-object p0
.end method

.method public blacklist setNlos(I)Landroid/ranging/DlTdoaMeasurement$Builder;
    .registers 2
    .param p1, "nlos"    # I

    .line 880
    iput p1, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mNLoS:I

    .line 881
    return-object p0
.end method

.method public blacklist setResponderReplyTime(J)Landroid/ranging/DlTdoaMeasurement$Builder;
    .registers 3
    .param p1, "responderReplyTime"    # J

    .line 916
    iput-wide p1, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mResponderReplyTime:J

    .line 917
    return-object p0
.end method

.method public blacklist setRoundIndex(I)Landroid/ranging/DlTdoaMeasurement$Builder;
    .registers 2
    .param p1, "roundIndex"    # I

    .line 874
    iput p1, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mRoundIndex:I

    .line 875
    return-object p0
.end method

.method public blacklist setRssi(F)Landroid/ranging/DlTdoaMeasurement$Builder;
    .registers 3
    .param p1, "rssi"    # F

    .line 941
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mRssi:Ljava/lang/Float;

    .line 942
    return-object p0
.end method

.method public blacklist setRxTimestamp(J)Landroid/ranging/DlTdoaMeasurement$Builder;
    .registers 3
    .param p1, "rxTimestamp"    # J

    .line 892
    iput-wide p1, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mRxTimestamp:J

    .line 893
    return-object p0
.end method

.method public blacklist setTxTimestamp(J)Landroid/ranging/DlTdoaMeasurement$Builder;
    .registers 3
    .param p1, "txTimestamp"    # J

    .line 886
    iput-wide p1, p0, Landroid/ranging/DlTdoaMeasurement$Builder;->mTxTimestamp:J

    .line 887
    return-object p0
.end method
