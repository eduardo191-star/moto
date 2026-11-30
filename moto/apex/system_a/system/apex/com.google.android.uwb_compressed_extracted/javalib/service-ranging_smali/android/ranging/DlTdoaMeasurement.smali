.class public final Landroid/ranging/DlTdoaMeasurement;
.super Ljava/lang/Object;
.source "DlTdoaMeasurement.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field private final mActiveRangingRoundIndexes:Ljava/util/List;

.field private final mAnchorCfo:F

.field private final mAnchorLocationData:[B

.field private final mAzimuth:Ljava/lang/Float;

.field private final mAzimuthFom:Ljava/lang/Integer;

.field private final mBlockIndex:I

.field private final mCfo:F

.field private final mElevation:Ljava/lang/Float;

.field private final mElevationFom:Ljava/lang/Integer;

.field private final mInitiatorReplyTime:J

.field private final mInitiatorResponderTof:I

.field private final mMessageControl:I

.field private final mMessageType:I

.field private final mNLoS:I

.field private final mResponderReplyTime:J

.field private final mRoundIndex:I

.field private final mRssi:Ljava/lang/Float;

.field private final mRxTimestamp:J

.field private final mTxTimestamp:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 571
    new-instance v0, Landroid/ranging/DlTdoaMeasurement$1;

    invoke-direct {v0}, Landroid/ranging/DlTdoaMeasurement$1;-><init>()V

    sput-object v0, Landroid/ranging/DlTdoaMeasurement;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 5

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

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->readArrayList(Ljava/lang/ClassLoader;)Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, p0, Landroid/ranging/DlTdoaMeasurement;->mActiveRangingRoundIndexes:Ljava/util/List;

    .line 564
    const-class v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    iput-object v2, p0, Landroid/ranging/DlTdoaMeasurement;->mRssi:Ljava/lang/Float;

    .line 565
    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    iput-object v2, p0, Landroid/ranging/DlTdoaMeasurement;->mAzimuth:Ljava/lang/Float;

    .line 566
    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    iput-object v1, p0, Landroid/ranging/DlTdoaMeasurement;->mElevation:Ljava/lang/Float;

    .line 567
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    iput-object v1, p0, Landroid/ranging/DlTdoaMeasurement;->mAzimuthFom:Ljava/lang/Integer;

    .line 568
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    iput-object p1, p0, Landroid/ranging/DlTdoaMeasurement;->mElevationFom:Ljava/lang/Integer;

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Landroid/ranging/DlTdoaMeasurement-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/DlTdoaMeasurement;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor <init>(Landroid/ranging/DlTdoaMeasurement$Builder;)V
    .registers 4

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

    move-result-object p1

    iput-object p1, p0, Landroid/ranging/DlTdoaMeasurement;->mElevationFom:Ljava/lang/Integer;

    return-void
.end method

.method synthetic constructor <init>(Landroid/ranging/DlTdoaMeasurement$Builder;Landroid/ranging/DlTdoaMeasurement-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/DlTdoaMeasurement;-><init>(Landroid/ranging/DlTdoaMeasurement$Builder;)V

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 9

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
    check-cast p1, Landroid/ranging/DlTdoaMeasurement;

    .line 614
    iget v1, p0, Landroid/ranging/DlTdoaMeasurement;->mMessageType:I

    iget v3, p1, Landroid/ranging/DlTdoaMeasurement;->mMessageType:I

    if-ne v1, v3, :cond_ab

    iget v1, p0, Landroid/ranging/DlTdoaMeasurement;->mMessageControl:I

    iget v3, p1, Landroid/ranging/DlTdoaMeasurement;->mMessageControl:I

    if-ne v1, v3, :cond_ab

    iget v1, p0, Landroid/ranging/DlTdoaMeasurement;->mBlockIndex:I

    iget v3, p1, Landroid/ranging/DlTdoaMeasurement;->mBlockIndex:I

    if-ne v1, v3, :cond_ab

    iget v1, p0, Landroid/ranging/DlTdoaMeasurement;->mRoundIndex:I

    iget v3, p1, Landroid/ranging/DlTdoaMeasurement;->mRoundIndex:I

    if-ne v1, v3, :cond_ab

    iget v1, p0, Landroid/ranging/DlTdoaMeasurement;->mNLoS:I

    iget v3, p1, Landroid/ranging/DlTdoaMeasurement;->mNLoS:I

    if-ne v1, v3, :cond_ab

    iget-wide v3, p0, Landroid/ranging/DlTdoaMeasurement;->mTxTimestamp:J

    iget-wide v5, p1, Landroid/ranging/DlTdoaMeasurement;->mTxTimestamp:J

    cmp-long v1, v3, v5

    if-nez v1, :cond_ab

    iget-wide v3, p0, Landroid/ranging/DlTdoaMeasurement;->mRxTimestamp:J

    iget-wide v5, p1, Landroid/ranging/DlTdoaMeasurement;->mRxTimestamp:J

    cmp-long v1, v3, v5

    if-nez v1, :cond_ab

    iget v1, p1, Landroid/ranging/DlTdoaMeasurement;->mAnchorCfo:F

    iget v3, p0, Landroid/ranging/DlTdoaMeasurement;->mAnchorCfo:F

    .line 621
    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-nez v1, :cond_ab

    iget v1, p1, Landroid/ranging/DlTdoaMeasurement;->mCfo:F

    iget v3, p0, Landroid/ranging/DlTdoaMeasurement;->mCfo:F

    .line 622
    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-nez v1, :cond_ab

    iget-wide v3, p0, Landroid/ranging/DlTdoaMeasurement;->mInitiatorReplyTime:J

    iget-wide v5, p1, Landroid/ranging/DlTdoaMeasurement;->mInitiatorReplyTime:J

    cmp-long v1, v3, v5

    if-nez v1, :cond_ab

    iget-wide v3, p0, Landroid/ranging/DlTdoaMeasurement;->mResponderReplyTime:J

    iget-wide v5, p1, Landroid/ranging/DlTdoaMeasurement;->mResponderReplyTime:J

    cmp-long v1, v3, v5

    if-nez v1, :cond_ab

    iget v1, p0, Landroid/ranging/DlTdoaMeasurement;->mInitiatorResponderTof:I

    iget v3, p1, Landroid/ranging/DlTdoaMeasurement;->mInitiatorResponderTof:I

    if-ne v1, v3, :cond_ab

    iget-object v1, p0, Landroid/ranging/DlTdoaMeasurement;->mAnchorLocationData:[B

    iget-object v3, p1, Landroid/ranging/DlTdoaMeasurement;->mAnchorLocationData:[B

    .line 626
    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_ab

    iget-object v1, p0, Landroid/ranging/DlTdoaMeasurement;->mActiveRangingRoundIndexes:Ljava/util/List;

    iget-object v3, p1, Landroid/ranging/DlTdoaMeasurement;->mActiveRangingRoundIndexes:Ljava/util/List;

    .line 627
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_ab

    iget-object v1, p0, Landroid/ranging/DlTdoaMeasurement;->mRssi:Ljava/lang/Float;

    iget-object v3, p1, Landroid/ranging/DlTdoaMeasurement;->mRssi:Ljava/lang/Float;

    .line 628
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_ab

    iget-object v1, p0, Landroid/ranging/DlTdoaMeasurement;->mAzimuth:Ljava/lang/Float;

    iget-object v3, p1, Landroid/ranging/DlTdoaMeasurement;->mAzimuth:Ljava/lang/Float;

    .line 629
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_ab

    iget-object v1, p0, Landroid/ranging/DlTdoaMeasurement;->mElevation:Ljava/lang/Float;

    iget-object v3, p1, Landroid/ranging/DlTdoaMeasurement;->mElevation:Ljava/lang/Float;

    .line 630
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_ab

    iget-object v1, p0, Landroid/ranging/DlTdoaMeasurement;->mAzimuthFom:Ljava/lang/Integer;

    iget-object v3, p1, Landroid/ranging/DlTdoaMeasurement;->mAzimuthFom:Ljava/lang/Integer;

    .line 631
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_ab

    iget-object p0, p0, Landroid/ranging/DlTdoaMeasurement;->mElevationFom:Ljava/lang/Integer;

    iget-object p1, p1, Landroid/ranging/DlTdoaMeasurement;->mElevationFom:Ljava/lang/Integer;

    .line 632
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_ab

    return v0

    :cond_ab
    return v2
.end method

.method public hashCode()I
    .registers 21

    move-object/from16 v0, p0

    .line 637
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

    mul-int/lit8 v1, v1, 0x1f

    .line 641
    iget-object v0, v0, Landroid/ranging/DlTdoaMeasurement;->mAnchorLocationData:[B

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    add-int/2addr v1, v0

    return v1
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 586
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DlTdoaMeasurement { MessageType="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/ranging/DlTdoaMeasurement;->mMessageType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", MessageControl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/ranging/DlTdoaMeasurement;->mMessageControl:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", BlockIndex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/ranging/DlTdoaMeasurement;->mBlockIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", RoundIndex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/ranging/DlTdoaMeasurement;->mRoundIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", NLoS="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/ranging/DlTdoaMeasurement;->mNLoS:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", TxTimestamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Landroid/ranging/DlTdoaMeasurement;->mTxTimestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", RxTimestamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Landroid/ranging/DlTdoaMeasurement;->mRxTimestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", AnchorCfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/ranging/DlTdoaMeasurement;->mAnchorCfo:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", Cfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/ranging/DlTdoaMeasurement;->mCfo:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", InitiatorReplyTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Landroid/ranging/DlTdoaMeasurement;->mInitiatorReplyTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", ResponderReplyTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Landroid/ranging/DlTdoaMeasurement;->mResponderReplyTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", InitiatorResponderTof="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/ranging/DlTdoaMeasurement;->mInitiatorResponderTof:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", AnchorLocationData="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/DlTdoaMeasurement;->mAnchorLocationData:[B

    .line 599
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", ActiveRangingRoundIndexes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/DlTdoaMeasurement;->mActiveRangingRoundIndexes:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", Rssi="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/DlTdoaMeasurement;->mRssi:Ljava/lang/Float;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", Azimuth="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/DlTdoaMeasurement;->mAzimuth:Ljava/lang/Float;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", Elevation="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/DlTdoaMeasurement;->mElevation:Ljava/lang/Float;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", AzimuthFom="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/DlTdoaMeasurement;->mAzimuthFom:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", ElevationFom="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/ranging/DlTdoaMeasurement;->mElevationFom:Ljava/lang/Integer;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 528
    iget p2, p0, Landroid/ranging/DlTdoaMeasurement;->mMessageType:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 529
    iget p2, p0, Landroid/ranging/DlTdoaMeasurement;->mMessageControl:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 530
    iget p2, p0, Landroid/ranging/DlTdoaMeasurement;->mBlockIndex:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 531
    iget p2, p0, Landroid/ranging/DlTdoaMeasurement;->mRoundIndex:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 532
    iget p2, p0, Landroid/ranging/DlTdoaMeasurement;->mNLoS:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 533
    iget-wide v0, p0, Landroid/ranging/DlTdoaMeasurement;->mTxTimestamp:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 534
    iget-wide v0, p0, Landroid/ranging/DlTdoaMeasurement;->mRxTimestamp:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 535
    iget p2, p0, Landroid/ranging/DlTdoaMeasurement;->mAnchorCfo:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 536
    iget p2, p0, Landroid/ranging/DlTdoaMeasurement;->mCfo:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 537
    iget-wide v0, p0, Landroid/ranging/DlTdoaMeasurement;->mInitiatorReplyTime:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 538
    iget-wide v0, p0, Landroid/ranging/DlTdoaMeasurement;->mResponderReplyTime:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 539
    iget p2, p0, Landroid/ranging/DlTdoaMeasurement;->mInitiatorResponderTof:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 540
    iget-object p2, p0, Landroid/ranging/DlTdoaMeasurement;->mAnchorLocationData:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 541
    iget-object p2, p0, Landroid/ranging/DlTdoaMeasurement;->mActiveRangingRoundIndexes:Ljava/util/List;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeList(Ljava/util/List;)V

    .line 542
    iget-object p2, p0, Landroid/ranging/DlTdoaMeasurement;->mRssi:Ljava/lang/Float;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 543
    iget-object p2, p0, Landroid/ranging/DlTdoaMeasurement;->mAzimuth:Ljava/lang/Float;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 544
    iget-object p2, p0, Landroid/ranging/DlTdoaMeasurement;->mElevation:Ljava/lang/Float;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 545
    iget-object p2, p0, Landroid/ranging/DlTdoaMeasurement;->mAzimuthFom:Ljava/lang/Integer;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 546
    iget-object p0, p0, Landroid/ranging/DlTdoaMeasurement;->mElevationFom:Ljava/lang/Integer;

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    return-void
.end method
