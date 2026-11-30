.class public Lvendor/mediatek/hardware/mtkradioex/network/LteData;
.super Ljava/lang/Object;
.source "LteData.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lvendor/mediatek/hardware/mtkradioex/network/LteData;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public blacklist band:I

.field public blacklist bandwidth:I

.field public blacklist cellId:I

.field public blacklist dlChannel:I

.field public blacklist mcc:I

.field public blacklist mnc:I

.field public blacklist rsrp:I

.field public blacklist rsrq:I

.field public blacklist rssi:I

.field public blacklist state:I

.field public blacklist txPower:I

.field public blacklist ulChannel:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 22
    new-instance v0, Lvendor/mediatek/hardware/mtkradioex/network/LteData$1;

    invoke-direct {v0}, Lvendor/mediatek/hardware/mtkradioex/network/LteData$1;-><init>()V

    sput-object v0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 2

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    const/4 v0, 0x0

    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->state:I

    .line 9
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->mcc:I

    .line 10
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->mnc:I

    .line 11
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->cellId:I

    .line 12
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->band:I

    .line 13
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->bandwidth:I

    .line 14
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->ulChannel:I

    .line 15
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->dlChannel:I

    .line 16
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->rssi:I

    .line 17
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->rsrq:I

    .line 18
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->rsrp:I

    .line 19
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->txPower:I

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 94
    const/4 v0, 0x0

    .line 95
    .local v0, "_mask":I
    return v0
.end method

.method public final whitelist getStability()I
    .registers 2

    .line 21
    const/4 v0, 0x1

    return v0
.end method

.method public final blacklist readFromParcel(Landroid/os/Parcel;)V
    .registers 8
    .param p1, "_aidl_parcel"    # Landroid/os/Parcel;

    .line 57
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 58
    .local v0, "_aidl_start_pos":I
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 60
    .local v1, "_aidl_parcelable_size":I
    const/4 v2, 0x4

    const-string v3, "Overflow in the size of parcelable"

    const v4, 0x7fffffff

    if-lt v1, v2, :cond_172

    .line 61
    :try_start_10
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_14
    .catchall {:try_start_10 .. :try_end_14} :catchall_170

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_26

    .line 86
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_20

    .line 89
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 61
    return-void

    .line 87
    :cond_20
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 62
    :cond_26
    :try_start_26
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->state:I

    .line 63
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_30
    .catchall {:try_start_26 .. :try_end_30} :catchall_170

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_42

    .line 86
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_3c

    .line 89
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 63
    return-void

    .line 87
    :cond_3c
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 64
    :cond_42
    :try_start_42
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->mcc:I

    .line 65
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_4c
    .catchall {:try_start_42 .. :try_end_4c} :catchall_170

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_5e

    .line 86
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_58

    .line 89
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 65
    return-void

    .line 87
    :cond_58
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 66
    :cond_5e
    :try_start_5e
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->mnc:I

    .line 67
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_68
    .catchall {:try_start_5e .. :try_end_68} :catchall_170

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_7a

    .line 86
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_74

    .line 89
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 67
    return-void

    .line 87
    :cond_74
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 68
    :cond_7a
    :try_start_7a
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->cellId:I

    .line 69
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_84
    .catchall {:try_start_7a .. :try_end_84} :catchall_170

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_96

    .line 86
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_90

    .line 89
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 69
    return-void

    .line 87
    :cond_90
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 70
    :cond_96
    :try_start_96
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->band:I

    .line 71
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_a0
    .catchall {:try_start_96 .. :try_end_a0} :catchall_170

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_b2

    .line 86
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_ac

    .line 89
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 71
    return-void

    .line 87
    :cond_ac
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 72
    :cond_b2
    :try_start_b2
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->bandwidth:I

    .line 73
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_bc
    .catchall {:try_start_b2 .. :try_end_bc} :catchall_170

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_ce

    .line 86
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_c8

    .line 89
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 73
    return-void

    .line 87
    :cond_c8
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 74
    :cond_ce
    :try_start_ce
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->ulChannel:I

    .line 75
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_d8
    .catchall {:try_start_ce .. :try_end_d8} :catchall_170

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_ea

    .line 86
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_e4

    .line 89
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 75
    return-void

    .line 87
    :cond_e4
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 76
    :cond_ea
    :try_start_ea
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->dlChannel:I

    .line 77
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_f4
    .catchall {:try_start_ea .. :try_end_f4} :catchall_170

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_106

    .line 86
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_100

    .line 89
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 77
    return-void

    .line 87
    :cond_100
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 78
    :cond_106
    :try_start_106
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->rssi:I

    .line 79
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_110
    .catchall {:try_start_106 .. :try_end_110} :catchall_170

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_122

    .line 86
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_11c

    .line 89
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 79
    return-void

    .line 87
    :cond_11c
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 80
    :cond_122
    :try_start_122
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->rsrq:I

    .line 81
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12c
    .catchall {:try_start_122 .. :try_end_12c} :catchall_170

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_13e

    .line 86
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_138

    .line 89
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 81
    return-void

    .line 87
    :cond_138
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 82
    :cond_13e
    :try_start_13e
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->rsrp:I

    .line 83
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_148
    .catchall {:try_start_13e .. :try_end_148} :catchall_170

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_15a

    .line 86
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_154

    .line 89
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 83
    return-void

    .line 87
    :cond_154
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 84
    :cond_15a
    :try_start_15a
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->txPower:I
    :try_end_160
    .catchall {:try_start_15a .. :try_end_160} :catchall_170

    .line 86
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_16a

    .line 89
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 90
    nop

    .line 91
    return-void

    .line 87
    :cond_16a
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 86
    :catchall_170
    move-exception v2

    goto :goto_17a

    .line 60
    :cond_172
    :try_start_172
    new-instance v2, Landroid/os/BadParcelableException;

    const-string v5, "Parcelable too small"

    invoke-direct {v2, v5}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_aidl_start_pos":I
    .end local v1    # "_aidl_parcelable_size":I
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/LteData;
    .end local p1    # "_aidl_parcel":Landroid/os/Parcel;
    throw v2
    :try_end_17a
    .catchall {:try_start_172 .. :try_end_17a} :catchall_170

    .line 86
    .restart local v0    # "_aidl_start_pos":I
    .restart local v1    # "_aidl_parcelable_size":I
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/LteData;
    .restart local p1    # "_aidl_parcel":Landroid/os/Parcel;
    :goto_17a
    sub-int/2addr v4, v1

    if-le v0, v4, :cond_183

    .line 87
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 89
    :cond_183
    add-int v3, v0, v1

    invoke-virtual {p1, v3}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 90
    throw v2
.end method

.method public final whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 6
    .param p1, "_aidl_parcel"    # Landroid/os/Parcel;
    .param p2, "_aidl_flag"    # I

    .line 36
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 37
    .local v0, "_aidl_start_pos":I
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 38
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->state:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 39
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->mcc:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 40
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->mnc:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 41
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->cellId:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 42
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->band:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 43
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->bandwidth:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 44
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->ulChannel:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 45
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->dlChannel:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 46
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->rssi:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 47
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->rsrq:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 48
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->rsrp:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 49
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/LteData;->txPower:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 50
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v1

    .line 51
    .local v1, "_aidl_end_pos":I
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 52
    sub-int v2, v1, v0

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 53
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 54
    return-void
.end method
