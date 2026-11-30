.class public Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;
.super Ljava/lang/Object;
.source "NativeFastSwitchInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public mAction:I

.field public mDstIp:Ljava/lang/String;

.field public mDstPort:I

.field public mFullLinkQuality:I

.field public mIntValues:[I

.field public mLocalLinkQuality:I

.field public mMonitorSensitivity:I

.field public mMonitorState:I

.field public mNetworkType:I

.field public mProto:I

.field public mSignalStrength:I

.field public mSrcIp:Ljava/lang/String;

.field public mSrcPort:I

.field public mStringValues:[Ljava/lang/String;

.field public mUid:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 26
    new-instance v0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo$1;

    invoke-direct {v0}, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo$1;-><init>()V

    sput-object v0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    const/4 v0, -0x1

    iput v0, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mNetworkType:I

    .line 10
    iput v0, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mAction:I

    .line 11
    iput v0, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mSignalStrength:I

    .line 12
    iput v0, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mMonitorSensitivity:I

    .line 13
    iput v0, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mLocalLinkQuality:I

    .line 14
    iput v0, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mFullLinkQuality:I

    .line 15
    iput v0, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mMonitorState:I

    .line 16
    const/4 v1, 0x0

    new-array v2, v1, [I

    iput-object v2, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mIntValues:[I

    .line 17
    new-array v1, v1, [Ljava/lang/String;

    iput-object v1, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mStringValues:[Ljava/lang/String;

    .line 18
    iput v0, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mUid:I

    .line 19
    const-string v1, ""

    iput-object v1, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mSrcIp:Ljava/lang/String;

    .line 20
    iput-object v1, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mDstIp:Ljava/lang/String;

    .line 21
    iput v0, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mSrcPort:I

    .line 22
    iput v0, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mDstPort:I

    .line 23
    iput v0, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mProto:I

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    .line 107
    const/4 v0, 0x0

    .line 108
    .local v0, "_mask":I
    return v0
.end method

.method public final getStability()I
    .registers 2

    .line 25
    const/4 v0, 0x1

    return v0
.end method

.method public final readFromParcel(Landroid/os/Parcel;)V
    .registers 8
    .param p1, "_aidl_parcel"    # Landroid/os/Parcel;

    .line 64
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 65
    .local v0, "_aidl_start_pos":I
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 67
    .local v1, "_aidl_parcelable_size":I
    const/4 v2, 0x4

    const-string v3, "Overflow in the size of parcelable"

    const v4, 0x7fffffff

    if-lt v1, v2, :cond_1c6

    .line 68
    :try_start_10
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_14
    .catchall {:try_start_10 .. :try_end_14} :catchall_1c4

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_26

    .line 99
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_20

    .line 102
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 68
    return-void

    .line 100
    :cond_20
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 69
    :cond_26
    :try_start_26
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mNetworkType:I

    .line 70
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_30
    .catchall {:try_start_26 .. :try_end_30} :catchall_1c4

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_42

    .line 99
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_3c

    .line 102
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 70
    return-void

    .line 100
    :cond_3c
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 71
    :cond_42
    :try_start_42
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mAction:I

    .line 72
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_4c
    .catchall {:try_start_42 .. :try_end_4c} :catchall_1c4

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_5e

    .line 99
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_58

    .line 102
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 72
    return-void

    .line 100
    :cond_58
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 73
    :cond_5e
    :try_start_5e
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mSignalStrength:I

    .line 74
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_68
    .catchall {:try_start_5e .. :try_end_68} :catchall_1c4

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_7a

    .line 99
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_74

    .line 102
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 74
    return-void

    .line 100
    :cond_74
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 75
    :cond_7a
    :try_start_7a
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mMonitorSensitivity:I

    .line 76
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_84
    .catchall {:try_start_7a .. :try_end_84} :catchall_1c4

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_96

    .line 99
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_90

    .line 102
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 76
    return-void

    .line 100
    :cond_90
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 77
    :cond_96
    :try_start_96
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mLocalLinkQuality:I

    .line 78
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_a0
    .catchall {:try_start_96 .. :try_end_a0} :catchall_1c4

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_b2

    .line 99
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_ac

    .line 102
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 78
    return-void

    .line 100
    :cond_ac
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 79
    :cond_b2
    :try_start_b2
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mFullLinkQuality:I

    .line 80
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_bc
    .catchall {:try_start_b2 .. :try_end_bc} :catchall_1c4

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_ce

    .line 99
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_c8

    .line 102
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 80
    return-void

    .line 100
    :cond_c8
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 81
    :cond_ce
    :try_start_ce
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mMonitorState:I

    .line 82
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_d8
    .catchall {:try_start_ce .. :try_end_d8} :catchall_1c4

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_ea

    .line 99
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_e4

    .line 102
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 82
    return-void

    .line 100
    :cond_e4
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 83
    :cond_ea
    :try_start_ea
    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v2

    iput-object v2, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mIntValues:[I

    .line 84
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_f4
    .catchall {:try_start_ea .. :try_end_f4} :catchall_1c4

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_106

    .line 99
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_100

    .line 102
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 84
    return-void

    .line 100
    :cond_100
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 85
    :cond_106
    :try_start_106
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mStringValues:[Ljava/lang/String;

    .line 86
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_110
    .catchall {:try_start_106 .. :try_end_110} :catchall_1c4

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_122

    .line 99
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_11c

    .line 102
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 86
    return-void

    .line 100
    :cond_11c
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 87
    :cond_122
    :try_start_122
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mUid:I

    .line 88
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12c
    .catchall {:try_start_122 .. :try_end_12c} :catchall_1c4

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_13e

    .line 99
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_138

    .line 102
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 88
    return-void

    .line 100
    :cond_138
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 89
    :cond_13e
    :try_start_13e
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mSrcIp:Ljava/lang/String;

    .line 90
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_148
    .catchall {:try_start_13e .. :try_end_148} :catchall_1c4

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_15a

    .line 99
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_154

    .line 102
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 90
    return-void

    .line 100
    :cond_154
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 91
    :cond_15a
    :try_start_15a
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mDstIp:Ljava/lang/String;

    .line 92
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_164
    .catchall {:try_start_15a .. :try_end_164} :catchall_1c4

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_176

    .line 99
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_170

    .line 102
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 92
    return-void

    .line 100
    :cond_170
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 93
    :cond_176
    :try_start_176
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mSrcPort:I

    .line 94
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_180
    .catchall {:try_start_176 .. :try_end_180} :catchall_1c4

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_192

    .line 99
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_18c

    .line 102
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 94
    return-void

    .line 100
    :cond_18c
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 95
    :cond_192
    :try_start_192
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mDstPort:I

    .line 96
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_19c
    .catchall {:try_start_192 .. :try_end_19c} :catchall_1c4

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_1ae

    .line 99
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_1a8

    .line 102
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 96
    return-void

    .line 100
    :cond_1a8
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 97
    :cond_1ae
    :try_start_1ae
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mProto:I
    :try_end_1b4
    .catchall {:try_start_1ae .. :try_end_1b4} :catchall_1c4

    .line 99
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_1be

    .line 102
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 103
    nop

    .line 104
    return-void

    .line 100
    :cond_1be
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 99
    :catchall_1c4
    move-exception v2

    goto :goto_1ce

    .line 67
    :cond_1c6
    :try_start_1c6
    new-instance v2, Landroid/os/BadParcelableException;

    const-string v5, "Parcelable too small"

    invoke-direct {v2, v5}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_aidl_start_pos":I
    .end local v1    # "_aidl_parcelable_size":I
    .end local p0    # "this":Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;
    .end local p1    # "_aidl_parcel":Landroid/os/Parcel;
    throw v2
    :try_end_1ce
    .catchall {:try_start_1c6 .. :try_end_1ce} :catchall_1c4

    .line 99
    .restart local v0    # "_aidl_start_pos":I
    .restart local v1    # "_aidl_parcelable_size":I
    .restart local p0    # "this":Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;
    .restart local p1    # "_aidl_parcel":Landroid/os/Parcel;
    :goto_1ce
    sub-int/2addr v4, v1

    if-le v0, v4, :cond_1d7

    .line 100
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 102
    :cond_1d7
    add-int v3, v0, v1

    invoke-virtual {p1, v3}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 103
    throw v2
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 6
    .param p1, "_aidl_parcel"    # Landroid/os/Parcel;
    .param p2, "_aidl_flag"    # I

    .line 40
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 41
    .local v0, "_aidl_start_pos":I
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 42
    iget v1, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mNetworkType:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 43
    iget v1, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mAction:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 44
    iget v1, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mSignalStrength:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 45
    iget v1, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mMonitorSensitivity:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 46
    iget v1, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mLocalLinkQuality:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 47
    iget v1, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mFullLinkQuality:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 48
    iget v1, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mMonitorState:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 49
    iget-object v1, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mIntValues:[I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 50
    iget-object v1, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mStringValues:[Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 51
    iget v1, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mUid:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 52
    iget-object v1, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mSrcIp:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 53
    iget-object v1, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mDstIp:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 54
    iget v1, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mSrcPort:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 55
    iget v1, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mDstPort:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 56
    iget v1, p0, Lvendor/mediatek/hardware/nps/nos/fastswitch/NativeFastSwitchInfo;->mProto:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 57
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v1

    .line 58
    .local v1, "_aidl_end_pos":I
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 59
    sub-int v2, v1, v0

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 60
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 61
    return-void
.end method
