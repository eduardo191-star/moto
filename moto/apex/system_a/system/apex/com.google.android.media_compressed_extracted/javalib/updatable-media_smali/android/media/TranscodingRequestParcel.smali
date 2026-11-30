.class public Landroid/media/TranscodingRequestParcel;
.super Ljava/lang/Object;
.source "TranscodingRequestParcel.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/media/TranscodingRequestParcel;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public blacklist clientPackageName:Ljava/lang/String;

.field public blacklist clientPid:I

.field public blacklist clientUid:I

.field public blacklist destinationFd:Landroid/os/ParcelFileDescriptor;

.field public blacklist destinationFilePath:Ljava/lang/String;

.field public blacklist enableStats:Z

.field public blacklist isForTesting:Z

.field public blacklist priority:I

.field public blacklist requestProgressUpdate:Z

.field public blacklist requestSessionEventUpdate:Z

.field public blacklist requestedVideoTrackFormat:Landroid/media/TranscodingVideoTrackFormat;

.field public blacklist sourceFd:Landroid/os/ParcelFileDescriptor;

.field public blacklist sourceFilePath:Ljava/lang/String;

.field public blacklist testConfig:Landroid/media/TranscodingTestConfig;

.field public blacklist transcodingType:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 80
    new-instance v0, Landroid/media/TranscodingRequestParcel$1;

    invoke-direct {v0}, Landroid/media/TranscodingRequestParcel$1;-><init>()V

    sput-object v0, Landroid/media/TranscodingRequestParcel;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 2

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 40
    iput v0, p0, Landroid/media/TranscodingRequestParcel;->clientUid:I

    .line 46
    iput v0, p0, Landroid/media/TranscodingRequestParcel;->clientPid:I

    const/4 v0, 0x0

    .line 64
    iput-boolean v0, p0, Landroid/media/TranscodingRequestParcel;->requestProgressUpdate:Z

    .line 69
    iput-boolean v0, p0, Landroid/media/TranscodingRequestParcel;->requestSessionEventUpdate:Z

    .line 71
    iput-boolean v0, p0, Landroid/media/TranscodingRequestParcel;->isForTesting:Z

    .line 79
    iput-boolean v0, p0, Landroid/media/TranscodingRequestParcel;->enableStats:Z

    return-void
.end method

.method private blacklist describeContents(Ljava/lang/Object;)I
    .registers 3

    const/4 p0, 0x0

    if-nez p1, :cond_4

    return p0

    .line 170
    :cond_4
    instance-of v0, p1, Landroid/os/Parcelable;

    if-eqz v0, :cond_e

    .line 171
    check-cast p1, Landroid/os/Parcelable;

    invoke-interface {p1}, Landroid/os/Parcelable;->describeContents()I

    move-result p0

    :cond_e
    return p0
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 3

    .line 162
    iget-object v0, p0, Landroid/media/TranscodingRequestParcel;->sourceFd:Landroid/os/ParcelFileDescriptor;

    invoke-direct {p0, v0}, Landroid/media/TranscodingRequestParcel;->describeContents(Ljava/lang/Object;)I

    move-result v0

    .line 163
    iget-object v1, p0, Landroid/media/TranscodingRequestParcel;->destinationFd:Landroid/os/ParcelFileDescriptor;

    invoke-direct {p0, v1}, Landroid/media/TranscodingRequestParcel;->describeContents(Ljava/lang/Object;)I

    move-result v1

    or-int/2addr v0, v1

    .line 164
    iget-object v1, p0, Landroid/media/TranscodingRequestParcel;->requestedVideoTrackFormat:Landroid/media/TranscodingVideoTrackFormat;

    invoke-direct {p0, v1}, Landroid/media/TranscodingRequestParcel;->describeContents(Ljava/lang/Object;)I

    move-result v1

    or-int/2addr v0, v1

    .line 165
    iget-object v1, p0, Landroid/media/TranscodingRequestParcel;->testConfig:Landroid/media/TranscodingTestConfig;

    invoke-direct {p0, v1}, Landroid/media/TranscodingRequestParcel;->describeContents(Ljava/lang/Object;)I

    move-result p0

    or-int/2addr p0, v0

    return p0
.end method

.method public final blacklist readFromParcel(Landroid/os/Parcel;)V
    .registers 7

    .line 118
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 119
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_16f

    .line 122
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_16d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 156
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 154
    :cond_1d
    invoke-static {}, Landroid/media/TranscodingTestConfig$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 123
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Landroid/media/TranscodingRequestParcel;->sourceFilePath:Ljava/lang/String;

    .line 124
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_16d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_36

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_32

    goto :goto_18

    .line 154
    :cond_32
    invoke-static {}, Landroid/media/TranscodingTestConfig$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 125
    :cond_36
    :try_start_36
    sget-object v2, Landroid/os/ParcelFileDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/ParcelFileDescriptor;

    iput-object v4, p0, Landroid/media/TranscodingRequestParcel;->sourceFd:Landroid/os/ParcelFileDescriptor;

    .line 126
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v4
    :try_end_44
    .catchall {:try_start_36 .. :try_end_44} :catchall_16d

    sub-int/2addr v4, v0

    if-lt v4, v1, :cond_4f

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_4b

    goto :goto_18

    .line 154
    :cond_4b
    invoke-static {}, Landroid/media/TranscodingTestConfig$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 127
    :cond_4f
    :try_start_4f
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Landroid/media/TranscodingRequestParcel;->destinationFilePath:Ljava/lang/String;

    .line 128
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v4
    :try_end_59
    .catchall {:try_start_4f .. :try_end_59} :catchall_16d

    sub-int/2addr v4, v0

    if-lt v4, v1, :cond_64

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_60

    goto :goto_18

    .line 154
    :cond_60
    invoke-static {}, Landroid/media/TranscodingTestConfig$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 129
    :cond_64
    :try_start_64
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/ParcelFileDescriptor;

    iput-object v2, p0, Landroid/media/TranscodingRequestParcel;->destinationFd:Landroid/os/ParcelFileDescriptor;

    .line 130
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_70
    .catchall {:try_start_64 .. :try_end_70} :catchall_16d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_7b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_77

    goto :goto_18

    .line 154
    :cond_77
    invoke-static {}, Landroid/media/TranscodingTestConfig$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 131
    :cond_7b
    :try_start_7b
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Landroid/media/TranscodingRequestParcel;->clientUid:I

    .line 132
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_85
    .catchall {:try_start_7b .. :try_end_85} :catchall_16d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_90

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_8c

    goto :goto_18

    .line 154
    :cond_8c
    invoke-static {}, Landroid/media/TranscodingTestConfig$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 133
    :cond_90
    :try_start_90
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Landroid/media/TranscodingRequestParcel;->clientPid:I

    .line 134
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_9a
    .catchall {:try_start_90 .. :try_end_9a} :catchall_16d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_a6

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_a2

    goto/16 :goto_18

    .line 154
    :cond_a2
    invoke-static {}, Landroid/media/TranscodingTestConfig$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 135
    :cond_a6
    :try_start_a6
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Landroid/media/TranscodingRequestParcel;->clientPackageName:Ljava/lang/String;

    .line 136
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_b0
    .catchall {:try_start_a6 .. :try_end_b0} :catchall_16d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_bc

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_b8

    goto/16 :goto_18

    .line 154
    :cond_b8
    invoke-static {}, Landroid/media/TranscodingTestConfig$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 137
    :cond_bc
    :try_start_bc
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Landroid/media/TranscodingRequestParcel;->transcodingType:I

    .line 138
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_c6
    .catchall {:try_start_bc .. :try_end_c6} :catchall_16d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_d2

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_ce

    goto/16 :goto_18

    .line 154
    :cond_ce
    invoke-static {}, Landroid/media/TranscodingTestConfig$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 139
    :cond_d2
    :try_start_d2
    sget-object v2, Landroid/media/TranscodingVideoTrackFormat;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/TranscodingVideoTrackFormat;

    iput-object v2, p0, Landroid/media/TranscodingRequestParcel;->requestedVideoTrackFormat:Landroid/media/TranscodingVideoTrackFormat;

    .line 140
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_e0
    .catchall {:try_start_d2 .. :try_end_e0} :catchall_16d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_ec

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_e8

    goto/16 :goto_18

    .line 154
    :cond_e8
    invoke-static {}, Landroid/media/TranscodingTestConfig$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 141
    :cond_ec
    :try_start_ec
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Landroid/media/TranscodingRequestParcel;->priority:I

    .line 142
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_f6
    .catchall {:try_start_ec .. :try_end_f6} :catchall_16d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_102

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_fe

    goto/16 :goto_18

    .line 154
    :cond_fe
    invoke-static {}, Landroid/media/TranscodingTestConfig$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 143
    :cond_102
    :try_start_102
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Landroid/media/TranscodingRequestParcel;->requestProgressUpdate:Z

    .line 144
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_10c
    .catchall {:try_start_102 .. :try_end_10c} :catchall_16d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_118

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_114

    goto/16 :goto_18

    .line 154
    :cond_114
    invoke-static {}, Landroid/media/TranscodingTestConfig$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 145
    :cond_118
    :try_start_118
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Landroid/media/TranscodingRequestParcel;->requestSessionEventUpdate:Z

    .line 146
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_122
    .catchall {:try_start_118 .. :try_end_122} :catchall_16d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_12e

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_12a

    goto/16 :goto_18

    .line 154
    :cond_12a
    invoke-static {}, Landroid/media/TranscodingTestConfig$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 147
    :cond_12e
    :try_start_12e
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Landroid/media/TranscodingRequestParcel;->isForTesting:Z

    .line 148
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_138
    .catchall {:try_start_12e .. :try_end_138} :catchall_16d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_144

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_140

    goto/16 :goto_18

    .line 154
    :cond_140
    invoke-static {}, Landroid/media/TranscodingTestConfig$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 149
    :cond_144
    :try_start_144
    sget-object v2, Landroid/media/TranscodingTestConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/TranscodingTestConfig;

    iput-object v2, p0, Landroid/media/TranscodingRequestParcel;->testConfig:Landroid/media/TranscodingTestConfig;

    .line 150
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_152
    .catchall {:try_start_144 .. :try_end_152} :catchall_16d

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_15e

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_15a

    goto/16 :goto_18

    .line 154
    :cond_15a
    invoke-static {}, Landroid/media/TranscodingTestConfig$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 151
    :cond_15e
    :try_start_15e
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Landroid/media/TranscodingRequestParcel;->enableStats:Z
    :try_end_164
    .catchall {:try_start_15e .. :try_end_164} :catchall_16d

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_169

    goto/16 :goto_18

    .line 154
    :cond_169
    invoke-static {}, Landroid/media/TranscodingTestConfig$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_16d
    move-exception p0

    goto :goto_177

    .line 121
    :cond_16f
    :try_start_16f
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_177
    .catchall {:try_start_16f .. :try_end_177} :catchall_16d

    :goto_177
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_17e

    .line 154
    invoke-static {}, Landroid/media/TranscodingTestConfig$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_17e
    add-int/2addr v0, v1

    .line 156
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 157
    throw p0
.end method

.method public final whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 94
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    const/4 v1, 0x0

    .line 95
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 96
    iget-object v1, p0, Landroid/media/TranscodingRequestParcel;->sourceFilePath:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 97
    iget-object v1, p0, Landroid/media/TranscodingRequestParcel;->sourceFd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 98
    iget-object v1, p0, Landroid/media/TranscodingRequestParcel;->destinationFilePath:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 99
    iget-object v1, p0, Landroid/media/TranscodingRequestParcel;->destinationFd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 100
    iget v1, p0, Landroid/media/TranscodingRequestParcel;->clientUid:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 101
    iget v1, p0, Landroid/media/TranscodingRequestParcel;->clientPid:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 102
    iget-object v1, p0, Landroid/media/TranscodingRequestParcel;->clientPackageName:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 103
    iget v1, p0, Landroid/media/TranscodingRequestParcel;->transcodingType:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 104
    iget-object v1, p0, Landroid/media/TranscodingRequestParcel;->requestedVideoTrackFormat:Landroid/media/TranscodingVideoTrackFormat;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 105
    iget v1, p0, Landroid/media/TranscodingRequestParcel;->priority:I

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 106
    iget-boolean v1, p0, Landroid/media/TranscodingRequestParcel;->requestProgressUpdate:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 107
    iget-boolean v1, p0, Landroid/media/TranscodingRequestParcel;->requestSessionEventUpdate:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 108
    iget-boolean v1, p0, Landroid/media/TranscodingRequestParcel;->isForTesting:Z

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 109
    iget-object v1, p0, Landroid/media/TranscodingRequestParcel;->testConfig:Landroid/media/TranscodingTestConfig;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 110
    iget-boolean p0, p0, Landroid/media/TranscodingRequestParcel;->enableStats:Z

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 111
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 112
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, v0

    .line 113
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 114
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
