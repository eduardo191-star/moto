.class public Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;
.super Ljava/lang/Object;
.source "RsuResponseInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public blacklist data:Ljava/lang/String;

.field public blacklist errCode:I

.field public blacklist opId:I

.field public blacklist requestId:I

.field public blacklist reserveInt1:I

.field public blacklist reserveInt2:I

.field public blacklist reserveString1:Ljava/lang/String;

.field public blacklist status:I

.field public blacklist time:J

.field public blacklist version:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 20
    new-instance v0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo$1;

    invoke-direct {v0}, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo$1;-><init>()V

    sput-object v0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 4

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    const/4 v0, 0x0

    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->opId:I

    .line 9
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->requestId:I

    .line 10
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->errCode:I

    .line 12
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->time:J

    .line 13
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->version:I

    .line 14
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->status:I

    .line 15
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->reserveInt1:I

    .line 16
    iput v0, p0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->reserveInt2:I

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 86
    const/4 v0, 0x0

    .line 87
    .local v0, "_mask":I
    return v0
.end method

.method public final whitelist getStability()I
    .registers 2

    .line 19
    const/4 v0, 0x1

    return v0
.end method

.method public final blacklist readFromParcel(Landroid/os/Parcel;)V
    .registers 9
    .param p1, "_aidl_parcel"    # Landroid/os/Parcel;

    .line 53
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 54
    .local v0, "_aidl_start_pos":I
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 56
    .local v1, "_aidl_parcelable_size":I
    const/4 v2, 0x4

    const-string v3, "Overflow in the size of parcelable"

    const v4, 0x7fffffff

    if-lt v1, v2, :cond_13a

    .line 57
    :try_start_10
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_14
    .catchall {:try_start_10 .. :try_end_14} :catchall_138

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_26

    .line 78
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_20

    .line 81
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 57
    return-void

    .line 79
    :cond_20
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 58
    :cond_26
    :try_start_26
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->opId:I

    .line 59
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_30
    .catchall {:try_start_26 .. :try_end_30} :catchall_138

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_42

    .line 78
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_3c

    .line 81
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 59
    return-void

    .line 79
    :cond_3c
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 60
    :cond_42
    :try_start_42
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->requestId:I

    .line 61
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_4c
    .catchall {:try_start_42 .. :try_end_4c} :catchall_138

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_5e

    .line 78
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_58

    .line 81
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 61
    return-void

    .line 79
    :cond_58
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 62
    :cond_5e
    :try_start_5e
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->errCode:I

    .line 63
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_68
    .catchall {:try_start_5e .. :try_end_68} :catchall_138

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_7a

    .line 78
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_74

    .line 81
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 63
    return-void

    .line 79
    :cond_74
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 64
    :cond_7a
    :try_start_7a
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->data:Ljava/lang/String;

    .line 65
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_84
    .catchall {:try_start_7a .. :try_end_84} :catchall_138

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_96

    .line 78
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_90

    .line 81
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 65
    return-void

    .line 79
    :cond_90
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 66
    :cond_96
    :try_start_96
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v5

    iput-wide v5, p0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->time:J

    .line 67
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_a0
    .catchall {:try_start_96 .. :try_end_a0} :catchall_138

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_b2

    .line 78
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_ac

    .line 81
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 67
    return-void

    .line 79
    :cond_ac
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 68
    :cond_b2
    :try_start_b2
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->version:I

    .line 69
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_bc
    .catchall {:try_start_b2 .. :try_end_bc} :catchall_138

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_ce

    .line 78
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_c8

    .line 81
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 69
    return-void

    .line 79
    :cond_c8
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 70
    :cond_ce
    :try_start_ce
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->status:I

    .line 71
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_d8
    .catchall {:try_start_ce .. :try_end_d8} :catchall_138

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_ea

    .line 78
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_e4

    .line 81
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 71
    return-void

    .line 79
    :cond_e4
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 72
    :cond_ea
    :try_start_ea
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->reserveInt1:I

    .line 73
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_f4
    .catchall {:try_start_ea .. :try_end_f4} :catchall_138

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_106

    .line 78
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_100

    .line 81
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 73
    return-void

    .line 79
    :cond_100
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 74
    :cond_106
    :try_start_106
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->reserveInt2:I

    .line 75
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_110
    .catchall {:try_start_106 .. :try_end_110} :catchall_138

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_122

    .line 78
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_11c

    .line 81
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 75
    return-void

    .line 79
    :cond_11c
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 76
    :cond_122
    :try_start_122
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->reserveString1:Ljava/lang/String;
    :try_end_128
    .catchall {:try_start_122 .. :try_end_128} :catchall_138

    .line 78
    sub-int/2addr v4, v1

    if-gt v0, v4, :cond_132

    .line 81
    add-int v2, v0, v1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 82
    nop

    .line 83
    return-void

    .line 79
    :cond_132
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 78
    :catchall_138
    move-exception v2

    goto :goto_142

    .line 56
    :cond_13a
    :try_start_13a
    new-instance v2, Landroid/os/BadParcelableException;

    const-string v5, "Parcelable too small"

    invoke-direct {v2, v5}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    .end local v0    # "_aidl_start_pos":I
    .end local v1    # "_aidl_parcelable_size":I
    .end local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;
    .end local p1    # "_aidl_parcel":Landroid/os/Parcel;
    throw v2
    :try_end_142
    .catchall {:try_start_13a .. :try_end_142} :catchall_138

    .line 78
    .restart local v0    # "_aidl_start_pos":I
    .restart local v1    # "_aidl_parcelable_size":I
    .restart local p0    # "this":Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;
    .restart local p1    # "_aidl_parcel":Landroid/os/Parcel;
    :goto_142
    sub-int/2addr v4, v1

    if-le v0, v4, :cond_14b

    .line 79
    new-instance v2, Landroid/os/BadParcelableException;

    invoke-direct {v2, v3}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 81
    :cond_14b
    add-int v3, v0, v1

    invoke-virtual {p1, v3}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 82
    throw v2
.end method

.method public final whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 6
    .param p1, "_aidl_parcel"    # Landroid/os/Parcel;
    .param p2, "_aidl_flag"    # I

    .line 34
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 35
    .local v0, "_aidl_start_pos":I
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 36
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->opId:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 37
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->requestId:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 38
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->errCode:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 39
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->data:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 40
    iget-wide v1, p0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->time:J

    invoke-virtual {p1, v1, v2}, Landroid/os/Parcel;->writeLong(J)V

    .line 41
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->version:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 42
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->status:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 43
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->reserveInt1:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 44
    iget v1, p0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->reserveInt2:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 45
    iget-object v1, p0, Lvendor/mediatek/hardware/mtkradioex/rsu/RsuResponseInfo;->reserveString1:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 46
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v1

    .line 47
    .local v1, "_aidl_end_pos":I
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 48
    sub-int v2, v1, v0

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 49
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 50
    return-void
.end method
