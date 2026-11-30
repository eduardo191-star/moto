.class public final Landroid/ranging/DlTdoaMeasurement;
.super Ljava/lang/Object;
.source "DlTdoaMeasurement.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/ranging/DlTdoaMeasurement$Builder;,
        Landroid/ranging/DlTdoaMeasurement$Wgs84Location;,
        Landroid/ranging/DlTdoaMeasurement$RelativeLocation;,
        Landroid/ranging/DlTdoaMeasurement$AnchorLocationPresenceType;,
        Landroid/ranging/DlTdoaMeasurement$RxTimestampLength;,
        Landroid/ranging/DlTdoaMeasurement$TxTimestampLength;,
        Landroid/ranging/DlTdoaMeasurement$NLoSType;,
        Landroid/ranging/DlTdoaMeasurement$DlTdoaMessageType;
    }
.end annotation


# static fields
.field public static final blacklist ANCHOR_LOCATION_NOT_PRESENT:I = 0x0

.field public static final blacklist ANCHOR_LOCATION_RELATIVE:I = 0x2

.field public static final blacklist ANCHOR_LOCATION_WGS84:I = 0x1

.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/ranging/DlTdoaMeasurement;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist MESSAGE_TYPE_FINAL_DTM:I = 0x2

.field public static final blacklist MESSAGE_TYPE_POLL_DTM:I = 0x0

.field public static final blacklist MESSAGE_TYPE_RESPONSE_DTM:I = 0x1

.field public static final blacklist NLOS_LOS:I = 0x0

.field public static final blacklist NLOS_NLOS:I = 0x1

.field public static final blacklist NLOS_UNABLE_TO_DETERMINE:I = 0xff

.field public static final blacklist TIMESTAMP_LEN_40:I = 0x0

.field public static final blacklist TIMESTAMP_LEN_64:I = 0x1


# instance fields
.field private final blacklist mActiveRangingRoundIndexes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mAnchorCfo:F

.field private final blacklist mAnchorLocationData:[B

.field private final blacklist mAzimuth:Ljava/lang/Float;

.field private final blacklist mAzimuthFom:Ljava/lang/Integer;

.field private final blacklist mBlockIndex:I

.field private final blacklist mCfo:F

.field private final blacklist mElevation:Ljava/lang/Float;

.field private final blacklist mElevationFom:Ljava/lang/Integer;

.field private final blacklist mInitiatorReplyTime:J

.field private final blacklist mInitiatorResponderTof:I

.field private final blacklist mMessageControl:I

.field private final blacklist mMessageType:I

.field private final blacklist mNLoS:I

.field private final blacklist mResponderReplyTime:J

.field private final blacklist mRoundIndex:I

.field private final blacklist mRssi:Ljava/lang/Float;

.field private final blacklist mRxTimestamp:J

.field private final blacklist mTxTimestamp:J


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 571
    new-instance v0, Landroid/ranging/DlTdoaMeasurement$1;

    invoke-direct {v0}, Landroid/ranging/DlTdoaMeasurement$1;-><init>()V

    sput-object v0, Landroid/ranging/DlTdoaMeasurement;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 549
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 550
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/DlTdoaMeasurement;->mMessageType:I

    .line 551
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/DlTdoaMeasurement;->mMessageControl:I

    .line 552
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/DlTdoaMeasurement;->mBlockIndex:I

    .line 553
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/DlTdoaMeasurement;->mRoundIndex:I

    .line 554
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/DlTdoaMeasurement;->mNLoS:I

    .line 555
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/ranging/DlTdoaMeasurement;->mTxTimestamp:J

    .line 556
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/ranging/DlTdoaMeasurement;->mRxTimestamp:J

    .line 557
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v0

    iput v0, p0, Landroid/ranging/DlTdoaMeasurement;->mAnchorCfo:F

    .line 558
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v0

    iput v0, p0, Landroid/ranging/DlTdoaMeasurement;->mCfo:F

    .line 559
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/ranging/DlTdoaMeasurement;->mInitiatorReplyTime:J

    .line 560
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/ranging/DlTdoaMeasurement;->mResponderReplyTime:J

    .line 561
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/DlTdoaMeasurement;->mInitiatorResponderTof:I

    .line 562
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mAnchorLocationData:[B

    .line 563
    const-class v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readArrayList(Ljava/lang/ClassLoader;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mActiveRangingRoundIndexes:Ljava/util/List;

    .line 564
    const-class v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    iput-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mRssi:Ljava/lang/Float;

    .line 565
    const-class v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    iput-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mAzimuth:Ljava/lang/Float;

    .line 566
    const-class v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    iput-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mElevation:Ljava/lang/Float;

    .line 567
    const-class v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    iput-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mAzimuthFom:Ljava/lang/Integer;

    .line 568
    const-class v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    iput-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mElevationFom:Ljava/lang/Integer;

    .line 569
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/ranging/DlTdoaMeasurement-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/ranging/DlTdoaMeasurement;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor blacklist <init>(Landroid/ranging/DlTdoaMeasurement$Builder;)V
    .registers 4
    .param p1, "builder"    # Landroid/ranging/DlTdoaMeasurement$Builder;

    .line 141
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 142
    invoke-static {p1}, Landroid/ranging/DlTdoaMeasurement$Builder;->-$$Nest$fgetmMessageType(Landroid/ranging/DlTdoaMeasurement$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/DlTdoaMeasurement;->mMessageType:I

    .line 143
    invoke-static {p1}, Landroid/ranging/DlTdoaMeasurement$Builder;->-$$Nest$fgetmMessageControl(Landroid/ranging/DlTdoaMeasurement$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/DlTdoaMeasurement;->mMessageControl:I

    .line 144
    invoke-static {p1}, Landroid/ranging/DlTdoaMeasurement$Builder;->-$$Nest$fgetmBlockIndex(Landroid/ranging/DlTdoaMeasurement$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/DlTdoaMeasurement;->mBlockIndex:I

    .line 145
    invoke-static {p1}, Landroid/ranging/DlTdoaMeasurement$Builder;->-$$Nest$fgetmRoundIndex(Landroid/ranging/DlTdoaMeasurement$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/DlTdoaMeasurement;->mRoundIndex:I

    .line 146
    invoke-static {p1}, Landroid/ranging/DlTdoaMeasurement$Builder;->-$$Nest$fgetmNLoS(Landroid/ranging/DlTdoaMeasurement$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/DlTdoaMeasurement;->mNLoS:I

    .line 147
    invoke-static {p1}, Landroid/ranging/DlTdoaMeasurement$Builder;->-$$Nest$fgetmTxTimestamp(Landroid/ranging/DlTdoaMeasurement$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/ranging/DlTdoaMeasurement;->mTxTimestamp:J

    .line 148
    invoke-static {p1}, Landroid/ranging/DlTdoaMeasurement$Builder;->-$$Nest$fgetmRxTimestamp(Landroid/ranging/DlTdoaMeasurement$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/ranging/DlTdoaMeasurement;->mRxTimestamp:J

    .line 149
    invoke-static {p1}, Landroid/ranging/DlTdoaMeasurement$Builder;->-$$Nest$fgetmAnchorCfo(Landroid/ranging/DlTdoaMeasurement$Builder;)F

    move-result v0

    iput v0, p0, Landroid/ranging/DlTdoaMeasurement;->mAnchorCfo:F

    .line 150
    invoke-static {p1}, Landroid/ranging/DlTdoaMeasurement$Builder;->-$$Nest$fgetmCfo(Landroid/ranging/DlTdoaMeasurement$Builder;)F

    move-result v0

    iput v0, p0, Landroid/ranging/DlTdoaMeasurement;->mCfo:F

    .line 151
    invoke-static {p1}, Landroid/ranging/DlTdoaMeasurement$Builder;->-$$Nest$fgetmInitiatorReplyTime(Landroid/ranging/DlTdoaMeasurement$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/ranging/DlTdoaMeasurement;->mInitiatorReplyTime:J

    .line 152
    invoke-static {p1}, Landroid/ranging/DlTdoaMeasurement$Builder;->-$$Nest$fgetmResponderReplyTime(Landroid/ranging/DlTdoaMeasurement$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/ranging/DlTdoaMeasurement;->mResponderReplyTime:J

    .line 153
    invoke-static {p1}, Landroid/ranging/DlTdoaMeasurement$Builder;->-$$Nest$fgetmInitiatorResponderTof(Landroid/ranging/DlTdoaMeasurement$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/DlTdoaMeasurement;->mInitiatorResponderTof:I

    .line 154
    invoke-static {p1}, Landroid/ranging/DlTdoaMeasurement$Builder;->-$$Nest$fgetmAnchorLocationData(Landroid/ranging/DlTdoaMeasurement$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mAnchorLocationData:[B

    .line 155
    invoke-static {p1}, Landroid/ranging/DlTdoaMeasurement$Builder;->-$$Nest$fgetmActiveRangingRoundIndexes(Landroid/ranging/DlTdoaMeasurement$Builder;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mActiveRangingRoundIndexes:Ljava/util/List;

    .line 156
    invoke-static {p1}, Landroid/ranging/DlTdoaMeasurement$Builder;->-$$Nest$fgetmRssi(Landroid/ranging/DlTdoaMeasurement$Builder;)Ljava/lang/Float;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mRssi:Ljava/lang/Float;

    .line 157
    invoke-static {p1}, Landroid/ranging/DlTdoaMeasurement$Builder;->-$$Nest$fgetmAzimuth(Landroid/ranging/DlTdoaMeasurement$Builder;)Ljava/lang/Float;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mAzimuth:Ljava/lang/Float;

    .line 158
    invoke-static {p1}, Landroid/ranging/DlTdoaMeasurement$Builder;->-$$Nest$fgetmElevation(Landroid/ranging/DlTdoaMeasurement$Builder;)Ljava/lang/Float;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mElevation:Ljava/lang/Float;

    .line 159
    invoke-static {p1}, Landroid/ranging/DlTdoaMeasurement$Builder;->-$$Nest$fgetmAzimuthFom(Landroid/ranging/DlTdoaMeasurement$Builder;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mAzimuthFom:Ljava/lang/Integer;

    .line 160
    invoke-static {p1}, Landroid/ranging/DlTdoaMeasurement$Builder;->-$$Nest$fgetmElevationFom(Landroid/ranging/DlTdoaMeasurement$Builder;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mElevationFom:Ljava/lang/Integer;

    .line 161
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/ranging/DlTdoaMeasurement$Builder;Landroid/ranging/DlTdoaMeasurement-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/ranging/DlTdoaMeasurement;-><init>(Landroid/ranging/DlTdoaMeasurement$Builder;)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 523
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 9
    .param p1, "o"    # Ljava/lang/Object;

    .line 611
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 612
    :cond_4
    instance-of v1, p1, Landroid/ranging/DlTdoaMeasurement;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 613
    :cond_a
    move-object v1, p1

    check-cast v1, Landroid/ranging/DlTdoaMeasurement;

    .line 614
    .local v1, "that":Landroid/ranging/DlTdoaMeasurement;
    iget v3, p0, Landroid/ranging/DlTdoaMeasurement;->mMessageType:I

    iget v4, v1, Landroid/ranging/DlTdoaMeasurement;->mMessageType:I

    if-ne v3, v4, :cond_ac

    iget v3, p0, Landroid/ranging/DlTdoaMeasurement;->mMessageControl:I

    iget v4, v1, Landroid/ranging/DlTdoaMeasurement;->mMessageControl:I

    if-ne v3, v4, :cond_ac

    iget v3, p0, Landroid/ranging/DlTdoaMeasurement;->mBlockIndex:I

    iget v4, v1, Landroid/ranging/DlTdoaMeasurement;->mBlockIndex:I

    if-ne v3, v4, :cond_ac

    iget v3, p0, Landroid/ranging/DlTdoaMeasurement;->mRoundIndex:I

    iget v4, v1, Landroid/ranging/DlTdoaMeasurement;->mRoundIndex:I

    if-ne v3, v4, :cond_ac

    iget v3, p0, Landroid/ranging/DlTdoaMeasurement;->mNLoS:I

    iget v4, v1, Landroid/ranging/DlTdoaMeasurement;->mNLoS:I

    if-ne v3, v4, :cond_ac

    iget-wide v3, p0, Landroid/ranging/DlTdoaMeasurement;->mTxTimestamp:J

    iget-wide v5, v1, Landroid/ranging/DlTdoaMeasurement;->mTxTimestamp:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_ac

    iget-wide v3, p0, Landroid/ranging/DlTdoaMeasurement;->mRxTimestamp:J

    iget-wide v5, v1, Landroid/ranging/DlTdoaMeasurement;->mRxTimestamp:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_ac

    iget v3, v1, Landroid/ranging/DlTdoaMeasurement;->mAnchorCfo:F

    iget v4, p0, Landroid/ranging/DlTdoaMeasurement;->mAnchorCfo:F

    .line 621
    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-nez v3, :cond_ac

    iget v3, v1, Landroid/ranging/DlTdoaMeasurement;->mCfo:F

    iget v4, p0, Landroid/ranging/DlTdoaMeasurement;->mCfo:F

    .line 622
    invoke-static {v3, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-nez v3, :cond_ac

    iget-wide v3, p0, Landroid/ranging/DlTdoaMeasurement;->mInitiatorReplyTime:J

    iget-wide v5, v1, Landroid/ranging/DlTdoaMeasurement;->mInitiatorReplyTime:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_ac

    iget-wide v3, p0, Landroid/ranging/DlTdoaMeasurement;->mResponderReplyTime:J

    iget-wide v5, v1, Landroid/ranging/DlTdoaMeasurement;->mResponderReplyTime:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_ac

    iget v3, p0, Landroid/ranging/DlTdoaMeasurement;->mInitiatorResponderTof:I

    iget v4, v1, Landroid/ranging/DlTdoaMeasurement;->mInitiatorResponderTof:I

    if-ne v3, v4, :cond_ac

    iget-object v3, p0, Landroid/ranging/DlTdoaMeasurement;->mAnchorLocationData:[B

    iget-object v4, v1, Landroid/ranging/DlTdoaMeasurement;->mAnchorLocationData:[B

    .line 626
    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_ac

    iget-object v3, p0, Landroid/ranging/DlTdoaMeasurement;->mActiveRangingRoundIndexes:Ljava/util/List;

    iget-object v4, v1, Landroid/ranging/DlTdoaMeasurement;->mActiveRangingRoundIndexes:Ljava/util/List;

    .line 627
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_ac

    iget-object v3, p0, Landroid/ranging/DlTdoaMeasurement;->mRssi:Ljava/lang/Float;

    iget-object v4, v1, Landroid/ranging/DlTdoaMeasurement;->mRssi:Ljava/lang/Float;

    .line 628
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_ac

    iget-object v3, p0, Landroid/ranging/DlTdoaMeasurement;->mAzimuth:Ljava/lang/Float;

    iget-object v4, v1, Landroid/ranging/DlTdoaMeasurement;->mAzimuth:Ljava/lang/Float;

    .line 629
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_ac

    iget-object v3, p0, Landroid/ranging/DlTdoaMeasurement;->mElevation:Ljava/lang/Float;

    iget-object v4, v1, Landroid/ranging/DlTdoaMeasurement;->mElevation:Ljava/lang/Float;

    .line 630
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_ac

    iget-object v3, p0, Landroid/ranging/DlTdoaMeasurement;->mAzimuthFom:Ljava/lang/Integer;

    iget-object v4, v1, Landroid/ranging/DlTdoaMeasurement;->mAzimuthFom:Ljava/lang/Integer;

    .line 631
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_ac

    iget-object v3, p0, Landroid/ranging/DlTdoaMeasurement;->mElevationFom:Ljava/lang/Integer;

    iget-object v4, v1, Landroid/ranging/DlTdoaMeasurement;->mElevationFom:Ljava/lang/Integer;

    .line 632
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_ac

    goto :goto_ad

    :cond_ac
    move v0, v2

    .line 614
    :goto_ad
    return v0
.end method

.method public blacklist getActiveRangingRoundIndexes()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 471
    iget-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mActiveRangingRoundIndexes:Ljava/util/List;

    if-nez v0, :cond_9

    invoke-static {}, Ljava/util/List;->of()Ljava/util/List;

    move-result-object v0

    goto :goto_b

    :cond_9
    iget-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mActiveRangingRoundIndexes:Ljava/util/List;

    :goto_b
    return-object v0
.end method

.method public blacklist getAnchorCfo()F
    .registers 2

    .line 321
    iget v0, p0, Landroid/ranging/DlTdoaMeasurement;->mAnchorCfo:F

    return v0
.end method

.method public blacklist getAnchorLocationPresenceType()I
    .registers 2

    .line 246
    iget v0, p0, Landroid/ranging/DlTdoaMeasurement;->mMessageControl:I

    shr-int/lit8 v0, v0, 0x5

    and-int/lit8 v0, v0, 0x3

    return v0
.end method

.method public blacklist getAnchorLocationRelative()Landroid/ranging/DlTdoaMeasurement$RelativeLocation;
    .registers 12

    .line 439
    invoke-virtual {p0}, Landroid/ranging/DlTdoaMeasurement;->getAnchorLocationPresenceType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_55

    iget-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mAnchorLocationData:[B

    if-eqz v0, :cond_55

    iget-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mAnchorLocationData:[B

    array-length v0, v0

    const/16 v1, 0xa

    if-eq v0, v1, :cond_13

    goto :goto_55

    .line 444
    :cond_13
    iget-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mAnchorLocationData:[B

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    .line 445
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 446
    .local v0, "bb":Ljava/nio/ByteBuffer;
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v1

    .line 447
    .local v1, "l":J
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v3

    .line 449
    .local v3, "s":S
    const-wide/32 v4, 0xfffffff

    and-long v6, v1, v4

    long-to-int v6, v6

    .line 450
    .local v6, "x":I
    shl-int/lit8 v7, v6, 0x4

    shr-int/lit8 v6, v7, 0x4

    .line 452
    const/16 v7, 0x1c

    ushr-long v7, v1, v7

    and-long/2addr v4, v7

    long-to-int v4, v4

    .line 453
    .local v4, "y":I
    shl-int/lit8 v5, v4, 0x4

    shr-int/lit8 v4, v5, 0x4

    .line 455
    const/16 v5, 0x38

    ushr-long v7, v1, v5

    const-wide/16 v9, 0xff

    and-long/2addr v7, v9

    const v5, 0xffff

    and-int/2addr v5, v3

    shl-int/lit8 v5, v5, 0x8

    int-to-long v9, v5

    or-long/2addr v7, v9

    long-to-int v5, v7

    .line 456
    .local v5, "z":I
    shl-int/lit8 v7, v5, 0x8

    shr-int/lit8 v5, v7, 0x8

    .line 458
    new-instance v7, Landroid/ranging/DlTdoaMeasurement$RelativeLocation;

    invoke-direct {v7, v6, v4, v5}, Landroid/ranging/DlTdoaMeasurement$RelativeLocation;-><init>(III)V

    return-object v7

    .line 441
    .end local v0    # "bb":Ljava/nio/ByteBuffer;
    .end local v1    # "l":J
    .end local v3    # "s":S
    .end local v4    # "y":I
    .end local v5    # "z":I
    .end local v6    # "x":I
    :cond_55
    :goto_55
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist getAnchorLocationWgs84()Landroid/ranging/DlTdoaMeasurement$Wgs84Location;
    .registers 25

    .line 389
    move-object/from16 v0, p0

    invoke-virtual {v0}, Landroid/ranging/DlTdoaMeasurement;->getAnchorLocationPresenceType()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_81

    iget-object v1, v0, Landroid/ranging/DlTdoaMeasurement;->mAnchorLocationData:[B

    if-eqz v1, :cond_81

    iget-object v1, v0, Landroid/ranging/DlTdoaMeasurement;->mAnchorLocationData:[B

    array-length v1, v1

    const/16 v2, 0xc

    if-eq v1, v2, :cond_15

    goto :goto_81

    .line 394
    :cond_15
    iget-object v1, v0, Landroid/ranging/DlTdoaMeasurement;->mAnchorLocationData:[B

    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    .line 395
    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 396
    .local v1, "bb":Ljava/nio/ByteBuffer;
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v2

    .line 397
    .local v2, "part1":J
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    .line 399
    .local v4, "part2":I
    const-wide v5, 0x1ffffffffL

    and-long/2addr v5, v2

    .line 400
    .local v5, "latRaw":J
    const-wide v7, 0x100000000L

    and-long v9, v5, v7

    const-wide/16 v11, 0x0

    cmp-long v9, v9, v11

    const-wide v13, -0x200000000L

    if-eqz v9, :cond_42

    .line 401
    or-long/2addr v5, v13

    .line 403
    :cond_42
    long-to-double v9, v5

    const-wide/high16 v15, 0x4190000000000000L    # 6.7108864E7

    div-double v18, v9, v15

    .line 405
    .local v18, "latitude":D
    const/16 v9, 0x21

    ushr-long v9, v2, v9

    move-wide/from16 v20, v7

    int-to-long v7, v4

    const-wide/16 v22, 0x3

    and-long v7, v7, v22

    const/16 v17, 0x1f

    shl-long v7, v7, v17

    or-long/2addr v7, v9

    .line 406
    .local v7, "lonRaw":J
    and-long v9, v7, v20

    cmp-long v9, v9, v11

    if-eqz v9, :cond_5e

    .line 407
    or-long/2addr v7, v13

    .line 409
    :cond_5e
    long-to-double v9, v7

    div-double v20, v9, v15

    .line 411
    .local v20, "longitude":D
    int-to-long v9, v4

    const-wide v13, 0xffffffffL

    and-long/2addr v9, v13

    const/4 v13, 0x2

    ushr-long/2addr v9, v13

    .line 412
    .local v9, "altRaw":J
    const-wide/32 v13, 0x20000000

    and-long/2addr v13, v9

    cmp-long v11, v13, v11

    if-eqz v11, :cond_76

    .line 413
    const-wide/32 v11, -0x40000000

    or-long/2addr v9, v11

    .line 415
    :cond_76
    long-to-double v11, v9

    const-wide/high16 v13, 0x40f0000000000000L    # 65536.0

    div-double v22, v11, v13

    .line 417
    .local v22, "altitude":D
    new-instance v17, Landroid/ranging/DlTdoaMeasurement$Wgs84Location;

    invoke-direct/range {v17 .. v23}, Landroid/ranging/DlTdoaMeasurement$Wgs84Location;-><init>(DDD)V

    return-object v17

    .line 391
    .end local v1    # "bb":Ljava/nio/ByteBuffer;
    .end local v2    # "part1":J
    .end local v4    # "part2":I
    .end local v5    # "latRaw":J
    .end local v7    # "lonRaw":J
    .end local v9    # "altRaw":J
    .end local v18    # "latitude":D
    .end local v20    # "longitude":D
    .end local v22    # "altitude":D
    :cond_81
    :goto_81
    const/4 v1, 0x0

    return-object v1
.end method

.method public blacklist getAzimuth()F
    .registers 2

    .line 489
    iget-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mAzimuth:Ljava/lang/Float;

    if-nez v0, :cond_7

    const/high16 v0, 0x7fc00000    # Float.NaN

    goto :goto_d

    :cond_7
    iget-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mAzimuth:Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    :goto_d
    return v0
.end method

.method public blacklist getAzimuthFom()I
    .registers 2

    .line 508
    iget-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mAzimuthFom:Ljava/lang/Integer;

    if-nez v0, :cond_6

    const/4 v0, -0x1

    goto :goto_c

    :cond_6
    iget-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mAzimuthFom:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :goto_c
    return v0
.end method

.method public blacklist getBlockIndex()I
    .registers 2

    .line 267
    iget v0, p0, Landroid/ranging/DlTdoaMeasurement;->mBlockIndex:I

    return v0
.end method

.method public blacklist getCfo()F
    .registers 2

    .line 332
    iget v0, p0, Landroid/ranging/DlTdoaMeasurement;->mCfo:F

    return v0
.end method

.method public blacklist getElevation()F
    .registers 2

    .line 498
    iget-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mElevation:Ljava/lang/Float;

    if-nez v0, :cond_7

    const/high16 v0, 0x7fc00000    # Float.NaN

    goto :goto_d

    :cond_7
    iget-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mElevation:Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    :goto_d
    return v0
.end method

.method public blacklist getElevationFom()I
    .registers 2

    .line 518
    iget-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mElevationFom:Ljava/lang/Integer;

    if-nez v0, :cond_6

    const/4 v0, -0x1

    goto :goto_c

    :cond_6
    iget-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mElevationFom:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :goto_c
    return v0
.end method

.method public blacklist getInitiatorReplyTime()J
    .registers 3

    .line 344
    iget-wide v0, p0, Landroid/ranging/DlTdoaMeasurement;->mInitiatorReplyTime:J

    return-wide v0
.end method

.method public blacklist getInitiatorResponderTof()I
    .registers 2

    .line 368
    iget v0, p0, Landroid/ranging/DlTdoaMeasurement;->mInitiatorResponderTof:I

    return v0
.end method

.method public blacklist getMessageControl()I
    .registers 2

    .line 182
    iget v0, p0, Landroid/ranging/DlTdoaMeasurement;->mMessageControl:I

    return v0
.end method

.method public blacklist getMessageType()I
    .registers 2

    .line 169
    iget v0, p0, Landroid/ranging/DlTdoaMeasurement;->mMessageType:I

    return v0
.end method

.method public blacklist getNlos()I
    .registers 2

    .line 288
    iget v0, p0, Landroid/ranging/DlTdoaMeasurement;->mNLoS:I

    return v0
.end method

.method public blacklist getNumActiveRangingRoundIndexes()I
    .registers 2

    .line 255
    iget v0, p0, Landroid/ranging/DlTdoaMeasurement;->mMessageControl:I

    shr-int/lit8 v0, v0, 0x7

    and-int/lit8 v0, v0, 0xf

    return v0
.end method

.method public blacklist getResponderReplyTime()J
    .registers 3

    .line 356
    iget-wide v0, p0, Landroid/ranging/DlTdoaMeasurement;->mResponderReplyTime:J

    return-wide v0
.end method

.method public blacklist getRoundIndex()I
    .registers 2

    .line 279
    iget v0, p0, Landroid/ranging/DlTdoaMeasurement;->mRoundIndex:I

    return v0
.end method

.method public blacklist getRssi()F
    .registers 2

    .line 480
    iget-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mRssi:Ljava/lang/Float;

    if-nez v0, :cond_7

    const/high16 v0, 0x7fc00000    # Float.NaN

    goto :goto_d

    :cond_7
    iget-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mRssi:Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    :goto_d
    return v0
.end method

.method public blacklist getRxTimestamp()J
    .registers 3

    .line 310
    iget-wide v0, p0, Landroid/ranging/DlTdoaMeasurement;->mRxTimestamp:J

    return-wide v0
.end method

.method public blacklist getRxTimestampLength()I
    .registers 2

    .line 212
    iget v0, p0, Landroid/ranging/DlTdoaMeasurement;->mMessageControl:I

    shr-int/lit8 v0, v0, 0x3

    and-int/lit8 v0, v0, 0x3

    return v0
.end method

.method public blacklist getTxTimestamp()J
    .registers 3

    .line 299
    iget-wide v0, p0, Landroid/ranging/DlTdoaMeasurement;->mTxTimestamp:J

    return-wide v0
.end method

.method public blacklist getTxTimestampLength()I
    .registers 2

    .line 202
    iget v0, p0, Landroid/ranging/DlTdoaMeasurement;->mMessageControl:I

    shr-int/lit8 v0, v0, 0x1

    and-int/lit8 v0, v0, 0x3

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 21

    .line 637
    move-object/from16 v0, p0

    iget v1, v0, Landroid/ranging/DlTdoaMeasurement;->mMessageType:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v1, v0, Landroid/ranging/DlTdoaMeasurement;->mMessageControl:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v1, v0, Landroid/ranging/DlTdoaMeasurement;->mBlockIndex:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v1, v0, Landroid/ranging/DlTdoaMeasurement;->mRoundIndex:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v1, v0, Landroid/ranging/DlTdoaMeasurement;->mNLoS:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget-wide v7, v0, Landroid/ranging/DlTdoaMeasurement;->mTxTimestamp:J

    .line 638
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    iget-wide v8, v0, Landroid/ranging/DlTdoaMeasurement;->mRxTimestamp:J

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    iget v1, v0, Landroid/ranging/DlTdoaMeasurement;->mAnchorCfo:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    iget v1, v0, Landroid/ranging/DlTdoaMeasurement;->mCfo:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    iget-wide v11, v0, Landroid/ranging/DlTdoaMeasurement;->mInitiatorReplyTime:J

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    iget-wide v12, v0, Landroid/ranging/DlTdoaMeasurement;->mResponderReplyTime:J

    .line 639
    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    iget v1, v0, Landroid/ranging/DlTdoaMeasurement;->mInitiatorResponderTof:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    iget-object v14, v0, Landroid/ranging/DlTdoaMeasurement;->mActiveRangingRoundIndexes:Ljava/util/List;

    iget-object v15, v0, Landroid/ranging/DlTdoaMeasurement;->mRssi:Ljava/lang/Float;

    iget-object v1, v0, Landroid/ranging/DlTdoaMeasurement;->mAzimuth:Ljava/lang/Float;

    move-object/from16 v16, v1

    iget-object v1, v0, Landroid/ranging/DlTdoaMeasurement;->mElevation:Ljava/lang/Float;

    move-object/from16 v17, v1

    iget-object v1, v0, Landroid/ranging/DlTdoaMeasurement;->mAzimuthFom:Ljava/lang/Integer;

    move-object/from16 v18, v1

    iget-object v1, v0, Landroid/ranging/DlTdoaMeasurement;->mElevationFom:Ljava/lang/Integer;

    move-object/from16 v19, v1

    filled-new-array/range {v2 .. v19}, [Ljava/lang/Object;

    move-result-object v1

    .line 637
    invoke-static {v1}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v1

    .line 641
    .local v1, "result":I
    mul-int/lit8 v2, v1, 0x1f

    iget-object v3, v0, Landroid/ranging/DlTdoaMeasurement;->mAnchorLocationData:[B

    invoke-static {v3}, Ljava/util/Arrays;->hashCode([B)I

    move-result v3

    add-int/2addr v2, v3

    .line 642
    .end local v1    # "result":I
    .local v2, "result":I
    return v2
.end method

.method public blacklist isTxTimestampInCommonTimeBase()Z
    .registers 3

    .line 192
    iget v0, p0, Landroid/ranging/DlTdoaMeasurement;->mMessageControl:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_7

    goto :goto_8

    :cond_7
    const/4 v1, 0x0

    :goto_8
    return v1
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 4

    .line 586
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DlTdoaMeasurement { MessageType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/ranging/DlTdoaMeasurement;->mMessageType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", MessageControl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/ranging/DlTdoaMeasurement;->mMessageControl:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", BlockIndex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/ranging/DlTdoaMeasurement;->mBlockIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", RoundIndex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/ranging/DlTdoaMeasurement;->mRoundIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", NLoS="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/ranging/DlTdoaMeasurement;->mNLoS:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", TxTimestamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/ranging/DlTdoaMeasurement;->mTxTimestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", RxTimestamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/ranging/DlTdoaMeasurement;->mRxTimestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", AnchorCfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/ranging/DlTdoaMeasurement;->mAnchorCfo:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Cfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/ranging/DlTdoaMeasurement;->mCfo:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", InitiatorReplyTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/ranging/DlTdoaMeasurement;->mInitiatorReplyTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", ResponderReplyTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/ranging/DlTdoaMeasurement;->mResponderReplyTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", InitiatorResponderTof="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/ranging/DlTdoaMeasurement;->mInitiatorResponderTof:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", AnchorLocationData="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/ranging/DlTdoaMeasurement;->mAnchorLocationData:[B

    .line 599
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", ActiveRangingRoundIndexes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/ranging/DlTdoaMeasurement;->mActiveRangingRoundIndexes:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Rssi="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/ranging/DlTdoaMeasurement;->mRssi:Ljava/lang/Float;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Azimuth="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/ranging/DlTdoaMeasurement;->mAzimuth:Ljava/lang/Float;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Elevation="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/ranging/DlTdoaMeasurement;->mElevation:Ljava/lang/Float;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", AzimuthFom="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/ranging/DlTdoaMeasurement;->mAzimuthFom:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", ElevationFom="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/ranging/DlTdoaMeasurement;->mElevationFom:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 586
    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 5
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 528
    iget v0, p0, Landroid/ranging/DlTdoaMeasurement;->mMessageType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 529
    iget v0, p0, Landroid/ranging/DlTdoaMeasurement;->mMessageControl:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 530
    iget v0, p0, Landroid/ranging/DlTdoaMeasurement;->mBlockIndex:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 531
    iget v0, p0, Landroid/ranging/DlTdoaMeasurement;->mRoundIndex:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 532
    iget v0, p0, Landroid/ranging/DlTdoaMeasurement;->mNLoS:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 533
    iget-wide v0, p0, Landroid/ranging/DlTdoaMeasurement;->mTxTimestamp:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 534
    iget-wide v0, p0, Landroid/ranging/DlTdoaMeasurement;->mRxTimestamp:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 535
    iget v0, p0, Landroid/ranging/DlTdoaMeasurement;->mAnchorCfo:F

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeFloat(F)V

    .line 536
    iget v0, p0, Landroid/ranging/DlTdoaMeasurement;->mCfo:F

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeFloat(F)V

    .line 537
    iget-wide v0, p0, Landroid/ranging/DlTdoaMeasurement;->mInitiatorReplyTime:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 538
    iget-wide v0, p0, Landroid/ranging/DlTdoaMeasurement;->mResponderReplyTime:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 539
    iget v0, p0, Landroid/ranging/DlTdoaMeasurement;->mInitiatorResponderTof:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 540
    iget-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mAnchorLocationData:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 541
    iget-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mActiveRangingRoundIndexes:Ljava/util/List;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeList(Ljava/util/List;)V

    .line 542
    iget-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mRssi:Ljava/lang/Float;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 543
    iget-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mAzimuth:Ljava/lang/Float;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 544
    iget-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mElevation:Ljava/lang/Float;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 545
    iget-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mAzimuthFom:Ljava/lang/Integer;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 546
    iget-object v0, p0, Landroid/ranging/DlTdoaMeasurement;->mElevationFom:Ljava/lang/Integer;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 547
    return-void
.end method
