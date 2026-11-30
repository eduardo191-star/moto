.class public Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;
.super Ljava/lang/Object;
.source "IpSecMigrateInfoParcel.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final direction:I

.field public final interfaceId:I

.field public final newDestinationAddress:Ljava/lang/String;

.field public final newSourceAddress:Ljava/lang/String;

.field public final oldDestinationAddress:Ljava/lang/String;

.field public final oldSourceAddress:Ljava/lang/String;

.field public final requestId:I

.field public final selAddrFamily:I


# direct methods
.method static bridge synthetic -$$Nest$sminternalCreateFromParcel(Landroid/os/Parcel;)Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;
    .registers 1

    .line 0
    invoke-static {p0}, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;->internalCreateFromParcel(Landroid/os/Parcel;)Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 66
    new-instance v0, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$1;

    invoke-direct {v0}, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$1;-><init>()V

    sput-object v0, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(IIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 9

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 95
    iput p1, p0, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;->requestId:I

    .line 96
    iput p2, p0, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;->selAddrFamily:I

    .line 97
    iput p3, p0, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;->direction:I

    .line 98
    iput-object p4, p0, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;->oldSourceAddress:Ljava/lang/String;

    .line 99
    iput-object p5, p0, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;->oldDestinationAddress:Ljava/lang/String;

    .line 100
    iput-object p6, p0, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;->newSourceAddress:Ljava/lang/String;

    .line 101
    iput-object p7, p0, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;->newDestinationAddress:Ljava/lang/String;

    .line 102
    iput p8, p0, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;->interfaceId:I

    return-void
.end method

.method private static internalCreateFromParcel(Landroid/os/Parcel;)Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;
    .registers 7

    .line 106
    new-instance v0, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;

    invoke-direct {v0}, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;-><init>()V

    .line 107
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v1

    .line 108
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v2

    const/4 v3, 0x4

    const v4, 0x7fffffff

    if-lt v2, v3, :cond_137

    .line 110
    :try_start_13
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;->build()Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;

    .line 111
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_31

    invoke-virtual {v0}, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;->build()Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;
    :try_end_20
    .catchall {:try_start_13 .. :try_end_20} :catchall_13f

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_2c

    add-int/2addr v1, v2

    .line 147
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 148
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;->build()Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;

    move-result-object p0

    return-object p0

    .line 145
    :cond_2c
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 113
    :cond_31
    :try_start_31
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 114
    invoke-virtual {v0, v3}, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;->setRequestId(I)Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;

    .line 115
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_53

    invoke-virtual {v0}, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;->build()Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;
    :try_end_42
    .catchall {:try_start_31 .. :try_end_42} :catchall_13f

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_4e

    add-int/2addr v1, v2

    .line 147
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 148
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;->build()Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;

    move-result-object p0

    return-object p0

    .line 145
    :cond_4e
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 117
    :cond_53
    :try_start_53
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 118
    invoke-virtual {v0, v3}, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;->setSelAddrFamily(I)Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;

    .line 119
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_75

    invoke-virtual {v0}, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;->build()Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;
    :try_end_64
    .catchall {:try_start_53 .. :try_end_64} :catchall_13f

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_70

    add-int/2addr v1, v2

    .line 147
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 148
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;->build()Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;

    move-result-object p0

    return-object p0

    .line 145
    :cond_70
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 121
    :cond_75
    :try_start_75
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 122
    invoke-virtual {v0, v3}, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;->setDirection(I)Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;

    .line 123
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_97

    invoke-virtual {v0}, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;->build()Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;
    :try_end_86
    .catchall {:try_start_75 .. :try_end_86} :catchall_13f

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_92

    add-int/2addr v1, v2

    .line 147
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 148
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;->build()Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;

    move-result-object p0

    return-object p0

    .line 145
    :cond_92
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 125
    :cond_97
    :try_start_97
    invoke-virtual {p0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 126
    invoke-virtual {v0, v3}, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;->setOldSourceAddress(Ljava/lang/String;)Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;

    .line 127
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_b9

    invoke-virtual {v0}, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;->build()Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;
    :try_end_a8
    .catchall {:try_start_97 .. :try_end_a8} :catchall_13f

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_b4

    add-int/2addr v1, v2

    .line 147
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 148
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;->build()Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;

    move-result-object p0

    return-object p0

    .line 145
    :cond_b4
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 129
    :cond_b9
    :try_start_b9
    invoke-virtual {p0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 130
    invoke-virtual {v0, v3}, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;->setOldDestinationAddress(Ljava/lang/String;)Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;

    .line 131
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_db

    invoke-virtual {v0}, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;->build()Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;
    :try_end_ca
    .catchall {:try_start_b9 .. :try_end_ca} :catchall_13f

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_d6

    add-int/2addr v1, v2

    .line 147
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 148
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;->build()Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;

    move-result-object p0

    return-object p0

    .line 145
    :cond_d6
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 133
    :cond_db
    :try_start_db
    invoke-virtual {p0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 134
    invoke-virtual {v0, v3}, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;->setNewSourceAddress(Ljava/lang/String;)Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;

    .line 135
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_fd

    invoke-virtual {v0}, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;->build()Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;
    :try_end_ec
    .catchall {:try_start_db .. :try_end_ec} :catchall_13f

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_f8

    add-int/2addr v1, v2

    .line 147
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 148
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;->build()Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;

    move-result-object p0

    return-object p0

    .line 145
    :cond_f8
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 137
    :cond_fd
    :try_start_fd
    invoke-virtual {p0}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 138
    invoke-virtual {v0, v3}, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;->setNewDestinationAddress(Ljava/lang/String;)Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;

    .line 139
    invoke-virtual {p0}, Landroid/os/Parcel;->dataPosition()I

    move-result v3

    sub-int/2addr v3, v1

    if-lt v3, v2, :cond_11f

    invoke-virtual {v0}, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;->build()Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;
    :try_end_10e
    .catchall {:try_start_fd .. :try_end_10e} :catchall_13f

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_11a

    add-int/2addr v1, v2

    .line 147
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 148
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;->build()Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;

    move-result-object p0

    return-object p0

    .line 145
    :cond_11a
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 141
    :cond_11f
    :try_start_11f
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 142
    invoke-virtual {v0, v3}, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;->setInterfaceId(I)Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;
    :try_end_126
    .catchall {:try_start_11f .. :try_end_126} :catchall_13f

    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_132

    add-int/2addr v1, v2

    .line 147
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 148
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;->build()Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;

    move-result-object p0

    return-object p0

    .line 145
    :cond_132
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0

    .line 110
    :cond_137
    :try_start_137
    new-instance v3, Landroid/os/BadParcelableException;

    const-string v5, "Parcelable too small"

    invoke-direct {v3, v5}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_13f
    .catchall {:try_start_137 .. :try_end_13f} :catchall_13f

    :catchall_13f
    sub-int/2addr v4, v2

    if-gt v1, v4, :cond_14b

    add-int/2addr v1, v2

    .line 147
    invoke-virtual {p0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 148
    invoke-virtual {v0}, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel$Builder;->build()Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;

    move-result-object p0

    return-object p0

    .line 145
    :cond_14b
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 4

    .line 78
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p2

    const/4 v0, 0x0

    .line 79
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 80
    iget v0, p0, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;->requestId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 81
    iget v0, p0, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;->selAddrFamily:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 82
    iget v0, p0, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;->direction:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 83
    iget-object v0, p0, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;->oldSourceAddress:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 84
    iget-object v0, p0, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;->oldDestinationAddress:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 85
    iget-object v0, p0, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;->newSourceAddress:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 86
    iget-object v0, p0, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;->newDestinationAddress:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 87
    iget p0, p0, Landroid/net/connectivity/android/net/IpSecMigrateInfoParcel;->interfaceId:I

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    .line 88
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 89
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, p2

    .line 90
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 91
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
