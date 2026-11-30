.class public Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;
.super Ljava/lang/Object;
.source "SignalStrengthWithWcdmaEcio.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public blacklist cdma_dbm:I

.field public blacklist cdma_ecio:I

.field public blacklist evdo_dbm:I

.field public blacklist evdo_ecio:I

.field public blacklist evdo_signalNoiseRatio:I

.field public blacklist gsm_bitErrorRate:I

.field public blacklist gsm_signalStrength:I

.field public blacklist lte_cqi:I

.field public blacklist lte_rsrp:I

.field public blacklist lte_rsrq:I

.field public blacklist lte_rssnr:I

.field public blacklist lte_signalStrength:I

.field public blacklist tdscdma_rscp:I

.field public blacklist wcdma_ecio:I

.field public blacklist wcdma_rscp:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 25
    new-instance v0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio$1;

    invoke-direct {v0}, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio$1;-><init>()V

    sput-object v0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 2

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    const/4 v0, 0x0

    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->gsm_signalStrength:I

    .line 9
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->gsm_bitErrorRate:I

    .line 10
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->wcdma_rscp:I

    .line 11
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->wcdma_ecio:I

    .line 12
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->cdma_dbm:I

    .line 13
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->cdma_ecio:I

    .line 14
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->evdo_dbm:I

    .line 15
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->evdo_ecio:I

    .line 16
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->evdo_signalNoiseRatio:I

    .line 17
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->lte_signalStrength:I

    .line 18
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->lte_rsrp:I

    .line 19
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->lte_rsrq:I

    .line 20
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->lte_rssnr:I

    .line 21
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->lte_cqi:I

    .line 22
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->tdscdma_rscp:I

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 106
    const/4 v0, 0x0

    .line 107
    .local v0, "_mask":I
    return v0
.end method

.method public final whitelist getStability()I
    .registers 2

    .line 24
    const/4 v0, 0x1

    return v0
.end method

.method public final blacklist readFromParcel(Landroid/os/Parcel;)V
    .registers 8
    .param p1, "_aidl_parcel"    # Landroid/os/Parcel;

    .line 63
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 64
    .local v0, "_aidl_start_pos":I
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 66
    .local v1, "_aidl_parcelable_size":I
    const/4 v2, 0x4

    const-string v3, "Overflow in the size of parcelable"

    const v4, 0x7fffffff

    if-lt v1, v2, :cond_1c6

    .line 67
    :try_start_10
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_14
    .catchall {:try_start_10 .. :try_end_14} :catchall_1c4

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_26

    .line 98
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_20

    .line 101
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 67
    return-void

    .line 99
    :cond_20
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 68
    :cond_26
    :try_start_26
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->gsm_signalStrength:I

    .line 69
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_30
    .catchall {:try_start_26 .. :try_end_30} :catchall_1c4

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_42

    .line 98
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_3c

    .line 101
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 69
    return-void

    .line 99
    :cond_3c
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 70
    :cond_42
    :try_start_42
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->gsm_bitErrorRate:I

    .line 71
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_4c
    .catchall {:try_start_42 .. :try_end_4c} :catchall_1c4

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_5e

    .line 98
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_58

    .line 101
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 71
    return-void

    .line 99
    :cond_58
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 72
    :cond_5e
    :try_start_5e
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->wcdma_rscp:I

    .line 73
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_68
    .catchall {:try_start_5e .. :try_end_68} :catchall_1c4

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_7a

    .line 98
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_74

    .line 101
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 73
    return-void

    .line 99
    :cond_74
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 74
    :cond_7a
    :try_start_7a
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->wcdma_ecio:I

    .line 75
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_84
    .catchall {:try_start_7a .. :try_end_84} :catchall_1c4

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_96

    .line 98
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_90

    .line 101
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 75
    return-void

    .line 99
    :cond_90
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 76
    :cond_96
    :try_start_96
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->cdma_dbm:I

    .line 77
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_a0
    .catchall {:try_start_96 .. :try_end_a0} :catchall_1c4

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_b2

    .line 98
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_ac

    .line 101
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 77
    return-void

    .line 99
    :cond_ac
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 78
    :cond_b2
    :try_start_b2
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->cdma_ecio:I

    .line 79
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_bc
    .catchall {:try_start_b2 .. :try_end_bc} :catchall_1c4

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_ce

    .line 98
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_c8

    .line 101
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 79
    return-void

    .line 99
    :cond_c8
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 80
    :cond_ce
    :try_start_ce
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->evdo_dbm:I

    .line 81
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_d8
    .catchall {:try_start_ce .. :try_end_d8} :catchall_1c4

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_ea

    .line 98
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_e4

    .line 101
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 81
    return-void

    .line 99
    :cond_e4
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 82
    :cond_ea
    :try_start_ea
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->evdo_ecio:I

    .line 83
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_f4
    .catchall {:try_start_ea .. :try_end_f4} :catchall_1c4

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_106

    .line 98
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_100

    .line 101
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 83
    return-void

    .line 99
    :cond_100
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 84
    :cond_106
    :try_start_106
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->evdo_signalNoiseRatio:I

    .line 85
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_110
    .catchall {:try_start_106 .. :try_end_110} :catchall_1c4

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_122

    .line 98
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_11c

    .line 101
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 85
    return-void

    .line 99
    :cond_11c
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 86
    :cond_122
    :try_start_122
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->lte_signalStrength:I

    .line 87
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12c
    .catchall {:try_start_122 .. :try_end_12c} :catchall_1c4

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_13e

    .line 98
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_138

    .line 101
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 87
    return-void

    .line 99
    :cond_138
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 88
    :cond_13e
    :try_start_13e
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->lte_rsrp:I

    .line 89
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_148
    .catchall {:try_start_13e .. :try_end_148} :catchall_1c4

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_15a

    .line 98
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_154

    .line 101
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 89
    return-void

    .line 99
    :cond_154
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 90
    :cond_15a
    :try_start_15a
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->lte_rsrq:I

    .line 91
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_164
    .catchall {:try_start_15a .. :try_end_164} :catchall_1c4

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_176

    .line 98
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_170

    .line 101
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 91
    return-void

    .line 99
    :cond_170
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 92
    :cond_176
    :try_start_176
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->lte_rssnr:I

    .line 93
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_180
    .catchall {:try_start_176 .. :try_end_180} :catchall_1c4

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_192

    .line 98
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_18c

    .line 101
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 93
    return-void

    .line 99
    :cond_18c
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 94
    :cond_192
    :try_start_192
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->lte_cqi:I

    .line 95
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_19c
    .catchall {:try_start_192 .. :try_end_19c} :catchall_1c4

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_1ae

    .line 98
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_1a8

    .line 101
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 95
    return-void

    .line 99
    :cond_1a8
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 96
    :cond_1ae
    :try_start_1ae
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->tdscdma_rscp:I
    :try_end_1b4
    .catchall {:try_start_1ae .. :try_end_1b4} :catchall_1c4

    .line 98
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_1be

    .line 101
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 102
    nop

    .line 103
    return-void

    .line 99
    :cond_1be
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 98
    :catchall_1c4
    move-exception v2

    goto :goto_1ce

    .line 66
    :cond_1c6
    :try_start_1c6
    new-instance v2, Landroid/os/BadParcelableException;

    const-string v5, "Parcelable too small"

    invoke-direct {v2, v5}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_aidl_start_pos":I
    .end local v1    # "_aidl_parcelable_size":I
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;
    .end local p1    # "_aidl_parcel":Landroid/os/Parcel;
    throw v2
    :try_end_1ce
    .catchall {:try_start_1c6 .. :try_end_1ce} :catchall_1c4

    .line 98
    .restart local v0    # "_aidl_start_pos":I
    .restart local v1    # "_aidl_parcelable_size":I
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;
    .restart local p1    # "_aidl_parcel":Landroid/os/Parcel;
    :goto_1ce
    sub-int/2addr v4, v1

    if-le v0, v4, :cond_1d7

    .line 99
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 101
    :cond_1d7
    add-int v3, v0, v1

    invoke-virtual {p1, v3}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 102
    throw v2
.end method

.method public final whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 6
    .param p1, "_aidl_parcel"    # Landroid/os/Parcel;
    .param p2, "_aidl_flag"    # I

    .line 39
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 40
    .local v0, "_aidl_start_pos":I
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 41
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->gsm_signalStrength:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 42
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->gsm_bitErrorRate:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 43
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->wcdma_rscp:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 44
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->wcdma_ecio:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 45
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->cdma_dbm:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 46
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->cdma_ecio:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 47
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->evdo_dbm:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 48
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->evdo_ecio:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 49
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->evdo_signalNoiseRatio:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 50
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->lte_signalStrength:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 51
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->lte_rsrp:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 52
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->lte_rsrq:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 53
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->lte_rssnr:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 54
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->lte_cqi:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 55
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;->tdscdma_rscp:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 56
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v1

    .line 57
    .local v1, "_aidl_end_pos":I
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 58
    sub-int v2, v1, v0

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 59
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 60
    return-void
.end method
