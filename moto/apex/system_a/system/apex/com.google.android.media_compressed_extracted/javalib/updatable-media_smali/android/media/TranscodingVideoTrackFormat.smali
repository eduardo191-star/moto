.class public Landroid/media/TranscodingVideoTrackFormat;
.super Ljava/lang/Object;
.source "TranscodingVideoTrackFormat.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/media/TranscodingVideoTrackFormat;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public blacklist bitrateBps:I

.field public blacklist codecType:I

.field public blacklist decoderOperatingRate:I

.field public blacklist encoderOperatingRate:I

.field public blacklist height:I

.field public blacklist level:I

.field public blacklist profile:I

.field public blacklist width:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 60
    new-instance v0, Landroid/media/TranscodingVideoTrackFormat$1;

    invoke-direct {v0}, Landroid/media/TranscodingVideoTrackFormat$1;-><init>()V

    sput-object v0, Landroid/media/TranscodingVideoTrackFormat;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 2

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 33
    iput v0, p0, Landroid/media/TranscodingVideoTrackFormat;->width:I

    .line 35
    iput v0, p0, Landroid/media/TranscodingVideoTrackFormat;->height:I

    .line 37
    iput v0, p0, Landroid/media/TranscodingVideoTrackFormat;->bitrateBps:I

    .line 42
    iput v0, p0, Landroid/media/TranscodingVideoTrackFormat;->profile:I

    .line 47
    iput v0, p0, Landroid/media/TranscodingVideoTrackFormat;->level:I

    .line 53
    iput v0, p0, Landroid/media/TranscodingVideoTrackFormat;->decoderOperatingRate:I

    .line 59
    iput v0, p0, Landroid/media/TranscodingVideoTrackFormat;->encoderOperatingRate:I

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public final blacklist readFromParcel(Landroid/os/Parcel;)V
    .registers 6

    .line 91
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 92
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_c7

    .line 95
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_c5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 115
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 113
    :cond_1d
    invoke-static {}, Landroid/media/TranscodingTestConfig$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 96
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Landroid/media/TranscodingVideoTrackFormat;->codecType:I

    .line 97
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_c5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_36

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_32

    goto :goto_18

    .line 113
    :cond_32
    invoke-static {}, Landroid/media/TranscodingTestConfig$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 98
    :cond_36
    :try_start_36
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Landroid/media/TranscodingVideoTrackFormat;->width:I

    .line 99
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_40
    .catchall {:try_start_36 .. :try_end_40} :catchall_c5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_4b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_47

    goto :goto_18

    .line 113
    :cond_47
    invoke-static {}, Landroid/media/TranscodingTestConfig$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 100
    :cond_4b
    :try_start_4b
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Landroid/media/TranscodingVideoTrackFormat;->height:I

    .line 101
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_55
    .catchall {:try_start_4b .. :try_end_55} :catchall_c5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_60

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_5c

    goto :goto_18

    .line 113
    :cond_5c
    invoke-static {}, Landroid/media/TranscodingTestConfig$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 102
    :cond_60
    :try_start_60
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Landroid/media/TranscodingVideoTrackFormat;->bitrateBps:I

    .line 103
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_6a
    .catchall {:try_start_60 .. :try_end_6a} :catchall_c5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_75

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_71

    goto :goto_18

    .line 113
    :cond_71
    invoke-static {}, Landroid/media/TranscodingTestConfig$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 104
    :cond_75
    :try_start_75
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Landroid/media/TranscodingVideoTrackFormat;->profile:I

    .line 105
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_7f
    .catchall {:try_start_75 .. :try_end_7f} :catchall_c5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_8a

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_86

    goto :goto_18

    .line 113
    :cond_86
    invoke-static {}, Landroid/media/TranscodingTestConfig$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 106
    :cond_8a
    :try_start_8a
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Landroid/media/TranscodingVideoTrackFormat;->level:I

    .line 107
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_94
    .catchall {:try_start_8a .. :try_end_94} :catchall_c5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_a0

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_9c

    goto/16 :goto_18

    .line 113
    :cond_9c
    invoke-static {}, Landroid/media/TranscodingTestConfig$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 108
    :cond_a0
    :try_start_a0
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Landroid/media/TranscodingVideoTrackFormat;->decoderOperatingRate:I

    .line 109
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_aa
    .catchall {:try_start_a0 .. :try_end_aa} :catchall_c5

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_b6

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_b2

    goto/16 :goto_18

    .line 113
    :cond_b2
    invoke-static {}, Landroid/media/TranscodingTestConfig$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 110
    :cond_b6
    :try_start_b6
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Landroid/media/TranscodingVideoTrackFormat;->encoderOperatingRate:I
    :try_end_bc
    .catchall {:try_start_b6 .. :try_end_bc} :catchall_c5

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_c1

    goto/16 :goto_18

    .line 113
    :cond_c1
    invoke-static {}, Landroid/media/TranscodingTestConfig$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_c5
    move-exception p0

    goto :goto_cf

    .line 94
    :cond_c7
    :try_start_c7
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_cf
    .catchall {:try_start_c7 .. :try_end_cf} :catchall_c5

    :goto_cf
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_d6

    .line 113
    invoke-static {}, Landroid/media/TranscodingTestConfig$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_d6
    add-int/2addr v0, v1

    .line 115
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 116
    throw p0
.end method

.method public final whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4

    .line 74
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p2

    const/4 v0, 0x0

    .line 75
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 76
    iget v0, p0, Landroid/media/TranscodingVideoTrackFormat;->codecType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 77
    iget v0, p0, Landroid/media/TranscodingVideoTrackFormat;->width:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 78
    iget v0, p0, Landroid/media/TranscodingVideoTrackFormat;->height:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 79
    iget v0, p0, Landroid/media/TranscodingVideoTrackFormat;->bitrateBps:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 80
    iget v0, p0, Landroid/media/TranscodingVideoTrackFormat;->profile:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 81
    iget v0, p0, Landroid/media/TranscodingVideoTrackFormat;->level:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 82
    iget v0, p0, Landroid/media/TranscodingVideoTrackFormat;->decoderOperatingRate:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 83
    iget p0, p0, Landroid/media/TranscodingVideoTrackFormat;->encoderOperatingRate:I

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    .line 84
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 85
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, p2

    .line 86
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 87
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
