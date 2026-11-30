.class public Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;
.super Ljava/lang/Object;
.source "DedicateDataCall.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public blacklist active:I

.field public blacklist bearerId:I

.field public blacklist cid:I

.field public blacklist ddcId:I

.field public blacklist failCause:I

.field public blacklist hasPcscf:I

.field public blacklist hasQos:I

.field public blacklist hasTft:I

.field public blacklist interfaceId:I

.field public blacklist pcscf:Ljava/lang/String;

.field public blacklist primaryCid:I

.field public blacklist qos:Lvendor/mediatek/hardware/mtkradioex/data/Qos;

.field public blacklist signalingFlag:I

.field public blacklist tft:Lvendor/mediatek/hardware/mtkradioex/data/Tft;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 24
    new-instance v0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall$1;

    invoke-direct {v0}, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall$1;-><init>()V

    sput-object v0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 2

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    const/4 v0, 0x0

    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->ddcId:I

    .line 9
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->interfaceId:I

    .line 10
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->primaryCid:I

    .line 11
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->cid:I

    .line 12
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->active:I

    .line 13
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->signalingFlag:I

    .line 14
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->bearerId:I

    .line 15
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->failCause:I

    .line 16
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->hasQos:I

    .line 18
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->hasTft:I

    .line 20
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->hasPcscf:I

    return-void
.end method

.method private blacklist describeContents(Ljava/lang/Object;)I
    .registers 4
    .param p1, "_v"    # Ljava/lang/Object;

    .line 108
    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 109
    :cond_4
    instance-of v1, p1, Landroid/os/Parcelable;

    if-eqz v1, :cond_10

    .line 110
    move-object v0, p1

    check-cast v0, Landroid/os/Parcelable;

    invoke-interface {v0}, Landroid/os/Parcelable;->describeContents()I

    move-result v0

    return v0

    .line 112
    :cond_10
    return v0
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 3

    .line 102
    const/4 v0, 0x0

    .line 103
    .local v0, "_mask":I
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->qos:Lvendor/mediatek/hardware/mtkradioex/data/Qos;

    invoke-direct {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->describeContents(Ljava/lang/Object;)I

    move-result v1

    or-int/2addr v0, v1

    .line 104
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->tft:Lvendor/mediatek/hardware/mtkradioex/data/Tft;

    invoke-direct {p0, v1}, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->describeContents(Ljava/lang/Object;)I

    move-result v1

    or-int/2addr v0, v1

    .line 105
    return v0
.end method

.method public final whitelist getStability()I
    .registers 2

    .line 23
    const/4 v0, 0x1

    return v0
.end method

.method public final blacklist readFromParcel(Landroid/os/Parcel;)V
    .registers 8
    .param p1, "_aidl_parcel"    # Landroid/os/Parcel;

    .line 61
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 62
    .local v0, "_aidl_start_pos":I
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 64
    .local v1, "_aidl_parcelable_size":I
    const/4 v2, 0x4

    const-string v3, "Overflow in the size of parcelable"

    const v4, 0x7fffffff

    if-lt v1, v2, :cond_1b2

    .line 65
    :try_start_10
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_14
    .catchall {:try_start_10 .. :try_end_14} :catchall_1b0

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_26

    .line 94
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_20

    .line 97
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 65
    return-void

    .line 95
    :cond_20
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 66
    :cond_26
    :try_start_26
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->ddcId:I

    .line 67
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_30
    .catchall {:try_start_26 .. :try_end_30} :catchall_1b0

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_42

    .line 94
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_3c

    .line 97
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 67
    return-void

    .line 95
    :cond_3c
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 68
    :cond_42
    :try_start_42
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->interfaceId:I

    .line 69
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_4c
    .catchall {:try_start_42 .. :try_end_4c} :catchall_1b0

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_5e

    .line 94
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_58

    .line 97
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 69
    return-void

    .line 95
    :cond_58
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 70
    :cond_5e
    :try_start_5e
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->primaryCid:I

    .line 71
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_68
    .catchall {:try_start_5e .. :try_end_68} :catchall_1b0

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_7a

    .line 94
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_74

    .line 97
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 71
    return-void

    .line 95
    :cond_74
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 72
    :cond_7a
    :try_start_7a
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->cid:I

    .line 73
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_84
    .catchall {:try_start_7a .. :try_end_84} :catchall_1b0

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_96

    .line 94
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_90

    .line 97
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 73
    return-void

    .line 95
    :cond_90
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 74
    :cond_96
    :try_start_96
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->active:I

    .line 75
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_a0
    .catchall {:try_start_96 .. :try_end_a0} :catchall_1b0

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_b2

    .line 94
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_ac

    .line 97
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 75
    return-void

    .line 95
    :cond_ac
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 76
    :cond_b2
    :try_start_b2
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->signalingFlag:I

    .line 77
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_bc
    .catchall {:try_start_b2 .. :try_end_bc} :catchall_1b0

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_ce

    .line 94
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_c8

    .line 97
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 77
    return-void

    .line 95
    :cond_c8
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 78
    :cond_ce
    :try_start_ce
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->bearerId:I

    .line 79
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_d8
    .catchall {:try_start_ce .. :try_end_d8} :catchall_1b0

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_ea

    .line 94
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_e4

    .line 97
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 79
    return-void

    .line 95
    :cond_e4
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 80
    :cond_ea
    :try_start_ea
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->failCause:I

    .line 81
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_f4
    .catchall {:try_start_ea .. :try_end_f4} :catchall_1b0

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_106

    .line 94
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_100

    .line 97
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 81
    return-void

    .line 95
    :cond_100
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 82
    :cond_106
    :try_start_106
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->hasQos:I

    .line 83
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_110
    .catchall {:try_start_106 .. :try_end_110} :catchall_1b0

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_122

    .line 94
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_11c

    .line 97
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 83
    return-void

    .line 95
    :cond_11c
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 84
    :cond_122
    :try_start_122
    sget-object v2, Lvendor/mediatek/hardware/mtkradioex/data/Qos;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lvendor/mediatek/hardware/mtkradioex/data/Qos;

    iput-object v2, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->qos:Lvendor/mediatek/hardware/mtkradioex/data/Qos;

    .line 85
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_130
    .catchall {:try_start_122 .. :try_end_130} :catchall_1b0

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_142

    .line 94
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_13c

    .line 97
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 85
    return-void

    .line 95
    :cond_13c
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 86
    :cond_142
    :try_start_142
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->hasTft:I

    .line 87
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_14c
    .catchall {:try_start_142 .. :try_end_14c} :catchall_1b0

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_15e

    .line 94
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_158

    .line 97
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 87
    return-void

    .line 95
    :cond_158
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 88
    :cond_15e
    :try_start_15e
    sget-object v2, Lvendor/mediatek/hardware/mtkradioex/data/Tft;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lvendor/mediatek/hardware/mtkradioex/data/Tft;

    iput-object v2, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->tft:Lvendor/mediatek/hardware/mtkradioex/data/Tft;

    .line 89
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_16c
    .catchall {:try_start_15e .. :try_end_16c} :catchall_1b0

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_17e

    .line 94
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_178

    .line 97
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 89
    return-void

    .line 95
    :cond_178
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 90
    :cond_17e
    :try_start_17e
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->hasPcscf:I

    .line 91
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_188
    .catchall {:try_start_17e .. :try_end_188} :catchall_1b0

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_19a

    .line 94
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_194

    .line 97
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 91
    return-void

    .line 95
    :cond_194
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 92
    :cond_19a
    :try_start_19a
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->pcscf:Ljava/lang/String;
    :try_end_1a0
    .catchall {:try_start_19a .. :try_end_1a0} :catchall_1b0

    .line 94
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_1aa

    .line 97
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 98
    nop

    .line 99
    return-void

    .line 95
    :cond_1aa
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 94
    :catchall_1b0
    move-exception v2

    goto :goto_1ba

    .line 64
    :cond_1b2
    :try_start_1b2
    new-instance v2, Landroid/os/BadParcelableException;

    const-string v5, "Parcelable too small"

    invoke-direct {v2, v5}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_aidl_start_pos":I
    .end local v1    # "_aidl_parcelable_size":I
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;
    .end local p1    # "_aidl_parcel":Landroid/os/Parcel;
    throw v2
    :try_end_1ba
    .catchall {:try_start_1b2 .. :try_end_1ba} :catchall_1b0

    .line 94
    .restart local v0    # "_aidl_start_pos":I
    .restart local v1    # "_aidl_parcelable_size":I
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;
    .restart local p1    # "_aidl_parcel":Landroid/os/Parcel;
    :goto_1ba
    sub-int/2addr v4, v1

    if-le v0, v4, :cond_1c3

    .line 95
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 97
    :cond_1c3
    add-int v3, v0, v1

    invoke-virtual {p1, v3}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 98
    throw v2
.end method

.method public final whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 6
    .param p1, "_aidl_parcel"    # Landroid/os/Parcel;
    .param p2, "_aidl_flag"    # I

    .line 38
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 39
    .local v0, "_aidl_start_pos":I
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 40
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->ddcId:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 41
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->interfaceId:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 42
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->primaryCid:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 43
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->cid:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 44
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->active:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 45
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->signalingFlag:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 46
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->bearerId:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 47
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->failCause:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 48
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->hasQos:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 49
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->qos:Lvendor/mediatek/hardware/mtkradioex/data/Qos;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 50
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->hasTft:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 51
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->tft:Lvendor/mediatek/hardware/mtkradioex/data/Tft;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 52
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->hasPcscf:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 53
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;->pcscf:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 54
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v1

    .line 55
    .local v1, "_aidl_end_pos":I
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 56
    sub-int v2, v1, v0

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 57
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 58
    return-void
.end method
