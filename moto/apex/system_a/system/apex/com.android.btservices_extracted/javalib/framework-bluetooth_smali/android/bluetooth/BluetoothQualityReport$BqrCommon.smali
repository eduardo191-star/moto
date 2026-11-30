.class public final Landroid/bluetooth/BluetoothQualityReport$BqrCommon;
.super Ljava/lang/Object;
.source "BluetoothQualityReport.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/bluetooth/BluetoothQualityReport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "BqrCommon"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/bluetooth/BluetoothQualityReport$BqrCommon$ConnectionRole;
    }
.end annotation


# static fields
.field static final blacklist BQR_COMMON_LEN:I = 0x37

.field public static final whitelist CONNECTION_ROLE_CENTRAL:I = 0x0
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist CONNECTION_ROLE_PERIPHERAL:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/bluetooth/BluetoothQualityReport$BqrCommon;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist TAG:Ljava/lang/String;


# instance fields
.field private blacklist mAddr:Ljava/lang/String;

.field private blacklist mAfhSelectUnidealChannelCount:I

.field private blacklist mCalFailedItemCount:I

.field private blacklist mConnectionHandle:I

.field private blacklist mConnectionRole:I

.field private blacklist mFlowOffCount:J

.field private blacklist mFullRawData:Z

.field private blacklist mLastFlowOnTimestamp:J

.field private blacklist mLastTxAckTimestamp:J

.field private blacklist mLsto:I

.field private blacklist mNakCount:J

.field private blacklist mNoRxCount:J

.field private blacklist mOverflowCount:J

.field private blacklist mPacketType:I

.field private blacklist mPiconetClock:J

.field private blacklist mQualityReportId:I

.field private blacklist mRetransmissionCount:J

.field private blacklist mRssi:I

.field private blacklist mSnr:I

.field private blacklist mTxPowerLevel:I

.field private blacklist mUnderflowCount:J

.field private blacklist mUnusedAfhChannelCount:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 679
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/bluetooth/BluetoothQualityReport;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".BqrCommon"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->TAG:Ljava/lang/String;

    .line 1112
    new-instance v0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon$1;

    invoke-direct {v0}, Landroid/bluetooth/BluetoothQualityReport$BqrCommon$1;-><init>()V

    sput-object v0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 756
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 681
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mFullRawData:Z

    .line 757
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mQualityReportId:I

    .line 758
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mPacketType:I

    .line 759
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mConnectionHandle:I

    .line 760
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mConnectionRole:I

    .line 761
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mTxPowerLevel:I

    .line 762
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mRssi:I

    .line 763
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mSnr:I

    .line 764
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mUnusedAfhChannelCount:I

    .line 765
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mAfhSelectUnidealChannelCount:I

    .line 766
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mLsto:I

    .line 767
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mPiconetClock:J

    .line 768
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mRetransmissionCount:J

    .line 769
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mNoRxCount:J

    .line 770
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mNakCount:J

    .line 771
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mLastTxAckTimestamp:J

    .line 772
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mFlowOffCount:J

    .line 773
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mLastFlowOnTimestamp:J

    .line 774
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mOverflowCount:J

    .line 775
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mUnderflowCount:J

    .line 776
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mAddr:Ljava/lang/String;

    .line 777
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mCalFailedItemCount:I

    .line 778
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/bluetooth/BluetoothQualityReport$BqrCommon-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor blacklist <init>([BI)V
    .registers 12
    .param p1, "rawData"    # [B
    .param p2, "offset"    # I

    .line 705
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 681
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mFullRawData:Z

    .line 706
    invoke-static {}, Landroid/bluetooth/BluetoothQualityReport;->-$$Nest$sfgetmSupportBQRV5()Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_17

    if-eqz p1, :cond_2b

    array-length v1, p1

    add-int/lit8 v2, p2, 0x37

    if-lt v1, v2, :cond_2b

    :cond_17
    invoke-static {}, Landroid/bluetooth/BluetoothQualityReport;->-$$Nest$sfgetmSupportBQRV5()Ljava/lang/Boolean;

    move-result-object v1

    .line 707
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_46

    if-eqz p1, :cond_2b

    array-length v1, p1

    add-int/lit8 v2, p2, 0x37

    add-int/lit8 v2, v2, -0x7

    if-lt v1, v2, :cond_2b

    goto :goto_46

    .line 708
    :cond_2b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->TAG:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": BQR raw data length is abnormal."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 710
    :cond_46
    :goto_46
    array-length v1, p1

    add-int/lit8 v2, p2, 0x37

    if-lt v1, v2, :cond_4e

    .line 711
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mFullRawData:Z

    .line 714
    :cond_4e
    array-length v1, p1

    sub-int/2addr v1, p2

    .line 715
    invoke-static {p1, p2, v1}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->asReadOnlyBuffer()Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 716
    .local v1, "bqrBuf":Ljava/nio/ByteBuffer;
    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 718
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    iput v2, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mQualityReportId:I

    .line 719
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    iput v2, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mPacketType:I

    .line 720
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    const v3, 0xffff

    and-int/2addr v2, v3

    iput v2, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mConnectionHandle:I

    .line 721
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    iput v2, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mConnectionRole:I

    .line 722
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    iput v2, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mTxPowerLevel:I

    .line 723
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    iput v2, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mRssi:I

    .line 724
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    iput v2, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mSnr:I

    .line 725
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    iput v2, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mUnusedAfhChannelCount:I

    .line 726
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    iput v2, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mAfhSelectUnidealChannelCount:I

    .line 727
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    and-int/2addr v2, v3

    iput v2, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mLsto:I

    .line 728
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    int-to-long v2, v2

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    iput-wide v2, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mPiconetClock:J

    .line 729
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    int-to-long v2, v2

    and-long/2addr v2, v4

    iput-wide v2, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mRetransmissionCount:J

    .line 730
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    int-to-long v2, v2

    and-long/2addr v2, v4

    iput-wide v2, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mNoRxCount:J

    .line 731
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    int-to-long v2, v2

    and-long/2addr v2, v4

    iput-wide v2, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mNakCount:J

    .line 732
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    int-to-long v2, v2

    and-long/2addr v2, v4

    iput-wide v2, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mLastTxAckTimestamp:J

    .line 733
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    int-to-long v2, v2

    and-long/2addr v2, v4

    iput-wide v2, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mFlowOffCount:J

    .line 734
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    int-to-long v2, v2

    and-long/2addr v2, v4

    iput-wide v2, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mLastFlowOnTimestamp:J

    .line 735
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    int-to-long v2, v2

    and-long/2addr v2, v4

    iput-wide v2, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mOverflowCount:J

    .line 736
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    int-to-long v2, v2

    and-long/2addr v2, v4

    iput-wide v2, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mUnderflowCount:J

    .line 737
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    .line 738
    .local v2, "currentOffset":I
    iget-boolean v3, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mFullRawData:Z

    if-eqz v3, :cond_155

    .line 739
    add-int/lit8 v0, v2, 0x5

    .line 742
    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    add-int/lit8 v0, v2, 0x4

    .line 743
    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    add-int/lit8 v0, v2, 0x3

    .line 744
    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v5

    add-int/lit8 v0, v2, 0x2

    .line 745
    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v6

    add-int/lit8 v0, v2, 0x1

    .line 746
    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v7

    add-int/lit8 v0, v2, 0x0

    .line 747
    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v8

    filled-new-array/range {v3 .. v8}, [Ljava/lang/Object;

    move-result-object v0

    .line 740
    const-string v3, "%02X:%02X:%02X:%02X:%02X:%02X"

    invoke-static {v3, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mAddr:Ljava/lang/String;

    .line 748
    add-int/lit8 v0, v2, 0x6

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 749
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    iput v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mCalFailedItemCount:I

    goto :goto_15b

    .line 751
    :cond_155
    const-string v3, "FF:FF:FF:FF:FF:FF"

    iput-object v3, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mAddr:Ljava/lang/String;

    .line 752
    iput v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mCalFailedItemCount:I

    .line 754
    :goto_15b
    return-void
.end method

.method synthetic constructor blacklist <init>([BILandroid/bluetooth/BluetoothQualityReport$BqrCommon-IA;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;-><init>([BI)V

    return-void
.end method

.method public static whitelist connectionRoleToString(I)Ljava/lang/String;
    .registers 3
    .param p0, "connectionRole"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 881
    if-nez p0, :cond_5

    .line 882
    const-string v0, "Central"

    return-object v0

    .line 883
    :cond_5
    const/4 v0, 0x1

    if-ne p0, v0, :cond_b

    .line 884
    const-string v0, "Peripheral"

    return-object v0

    .line 886
    :cond_b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "INVALID:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist packetTypeToString(I)Ljava/lang/String;
    .registers 3
    .param p0, "packetType"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 821
    invoke-static {p0}, Landroid/bluetooth/BluetoothQualityReport$PacketType;->fromOrdinal(I)Landroid/bluetooth/BluetoothQualityReport$PacketType;

    move-result-object v0

    .line 822
    .local v0, "type":Landroid/bluetooth/BluetoothQualityReport$PacketType;
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method static blacklist qualityReportIdToString(I)Ljava/lang/String;
    .registers 2
    .param p0, "id"    # I

    .line 785
    packed-switch p0, :pswitch_data_16

    .line 797
    :pswitch_3
    const-string v0, "INVALID"

    return-object v0

    .line 795
    :pswitch_6
    const-string v0, "Connect fail"

    return-object v0

    .line 793
    :pswitch_9
    const-string v0, "SCO choppy"

    return-object v0

    .line 791
    :pswitch_c
    const-string v0, "A2DP choppy"

    return-object v0

    .line 789
    :pswitch_f
    const-string v0, "Approaching LSTO"

    return-object v0

    .line 787
    :pswitch_12
    const-string v0, "Quality monitor"

    return-object v0

    nop

    :pswitch_data_16
    .packed-switch 0x1
        :pswitch_12
        :pswitch_f
        :pswitch_c
        :pswitch_9
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_6
    .end packed-switch
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 1076
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist getAfhSelectUnidealChannelCount()I
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 943
    iget v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mAfhSelectUnidealChannelCount:I

    return v0
.end method

.method public whitelist getCalFailedItemCount()I
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1066
    iget v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mCalFailedItemCount:I

    return v0
.end method

.method public whitelist getConnectionHandle()I
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 833
    iget v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mConnectionHandle:I

    return v0
.end method

.method public whitelist getConnectionRole()I
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 869
    iget v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mConnectionRole:I

    return v0
.end method

.method public whitelist getFlowOffCount()J
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1021
    iget-wide v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mFlowOffCount:J

    return-wide v0
.end method

.method public whitelist getLastFlowOnTimestamp()J
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1032
    iget-wide v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mLastFlowOnTimestamp:J

    return-wide v0
.end method

.method public whitelist getLastTxAckTimestamp()J
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1010
    iget-wide v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mLastTxAckTimestamp:J

    return-wide v0
.end method

.method public whitelist getLsto()I
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 954
    iget v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mLsto:I

    return v0
.end method

.method public whitelist getNakCount()J
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 999
    iget-wide v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mNakCount:J

    return-wide v0
.end method

.method public whitelist getNoRxCount()J
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 988
    iget-wide v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mNoRxCount:J

    return-wide v0
.end method

.method public whitelist getOverflowCount()J
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1044
    iget-wide v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mOverflowCount:J

    return-wide v0
.end method

.method public whitelist getPacketType()I
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 809
    iget v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mPacketType:I

    return v0
.end method

.method public whitelist getPiconetClock()J
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 966
    iget-wide v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mPiconetClock:J

    return-wide v0
.end method

.method blacklist getQualityReportId()I
    .registers 2

    .line 781
    iget v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mQualityReportId:I

    return v0
.end method

.method public whitelist getRetransmissionCount()J
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 977
    iget-wide v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mRetransmissionCount:J

    return-wide v0
.end method

.method public whitelist getRssi()I
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 909
    iget v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mRssi:I

    return v0
.end method

.method public whitelist getSnr()I
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 920
    iget v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mSnr:I

    return v0
.end method

.method public whitelist getTxPowerLevel()I
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 898
    iget v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mTxPowerLevel:I

    return v0
.end method

.method public whitelist getUnderflowCount()J
    .registers 3
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1055
    iget-wide v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mUnderflowCount:J

    return-wide v0
.end method

.method public whitelist getUnusedAfhChannelCount()I
    .registers 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 931
    iget v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mUnusedAfhChannelCount:I

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 6

    .line 1128
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  BqrCommon: {\n    mQualityReportId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1131
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->getQualityReportId()I

    move-result v1

    invoke-static {v1}, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->qualityReportIdToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mQualityReportId:I

    .line 1133
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "0x%02X"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "), mPacketType: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mPacketType:I

    .line 1136
    invoke-static {v2}, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->packetTypeToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mPacketType:I

    .line 1138
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "), mConnectionHandle: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mConnectionHandle:I

    .line 1141
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "0x%04X"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", mConnectionRole: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1143
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->getConnectionRole()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mConnectionRole:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "), mTxPowerLevel: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mTxPowerLevel:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mRssi: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mRssi:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mSnr: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mSnr:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mUnusedAfhChannelCount: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mUnusedAfhChannelCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\n    mAfhSelectUnidealChannelCount: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mAfhSelectUnidealChannelCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mLsto: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mLsto:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mPiconetClock: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mPiconetClock:J

    .line 1161
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "0x%08X"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mRetransmissionCount: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v3, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mRetransmissionCount:J

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mNoRxCount: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v3, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mNoRxCount:J

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mNakCount: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v3, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mNakCount:J

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mLastTxAckTimestamp: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v3, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mLastTxAckTimestamp:J

    .line 1169
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mFlowOffCount: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v3, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mFlowOffCount:J

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",\n    mLastFlowOnTimestamp: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v3, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mLastFlowOnTimestamp:J

    .line 1174
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mOverflowCount: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mOverflowCount:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mUnderflowCount: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mUnderflowCount:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mAddr: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mAddr:Ljava/lang/String;

    .line 1180
    invoke-static {v1}, Landroid/bluetooth/BluetoothQualityReport;->-$$Nest$smgetLoggableAddressFromString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mCalFailedItemCount: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mCalFailedItemCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n  }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1185
    .local v0, "str":Ljava/lang/String;
    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 5
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 1087
    iget v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mQualityReportId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1088
    iget v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mPacketType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1089
    iget v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mConnectionHandle:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1090
    iget v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mConnectionRole:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1091
    iget v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mTxPowerLevel:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1092
    iget v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mRssi:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1093
    iget v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mSnr:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1094
    iget v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mUnusedAfhChannelCount:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1095
    iget v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mAfhSelectUnidealChannelCount:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1096
    iget v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mLsto:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1097
    iget-wide v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mPiconetClock:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 1098
    iget-wide v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mRetransmissionCount:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 1099
    iget-wide v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mNoRxCount:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 1100
    iget-wide v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mNakCount:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 1101
    iget-wide v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mLastTxAckTimestamp:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 1102
    iget-wide v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mFlowOffCount:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 1103
    iget-wide v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mLastFlowOnTimestamp:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 1104
    iget-wide v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mOverflowCount:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 1105
    iget-wide v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mUnderflowCount:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 1106
    iget-object v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mAddr:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1107
    iget v0, p0, Landroid/bluetooth/BluetoothQualityReport$BqrCommon;->mCalFailedItemCount:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1108
    return-void
.end method
