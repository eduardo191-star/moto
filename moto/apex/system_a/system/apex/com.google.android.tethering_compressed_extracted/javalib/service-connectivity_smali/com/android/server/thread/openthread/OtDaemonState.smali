.class public Lcom/android/server/thread/openthread/OtDaemonState;
.super Ljava/lang/Object;
.source "OtDaemonState.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/android/server/thread/openthread/OtDaemonState;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public activeDatasetTlvs:[B

.field public deviceRole:I

.field public ephemeralKeyLifetimeMillis:J

.field public ephemeralKeyPasscode:Ljava/lang/String;

.field public ephemeralKeyState:I

.field public isInterfaceUp:Z

.field public partitionId:J

.field public pendingDatasetTlvs:[B

.field public threadEnabled:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 36
    new-instance v0, Lcom/android/server/thread/openthread/OtDaemonState$1;

    invoke-direct {v0}, Lcom/android/server/thread/openthread/OtDaemonState$1;-><init>()V

    sput-object v0, Lcom/android/server/thread/openthread/OtDaemonState;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 13
    iput-boolean v0, p0, Lcom/android/server/thread/openthread/OtDaemonState;->isInterfaceUp:Z

    .line 17
    iput v0, p0, Lcom/android/server/thread/openthread/OtDaemonState;->deviceRole:I

    const-wide/16 v1, 0x0

    .line 18
    iput-wide v1, p0, Lcom/android/server/thread/openthread/OtDaemonState;->partitionId:J

    .line 26
    iput v0, p0, Lcom/android/server/thread/openthread/OtDaemonState;->threadEnabled:I

    .line 29
    iput v0, p0, Lcom/android/server/thread/openthread/OtDaemonState;->ephemeralKeyState:I

    .line 35
    iput-wide v1, p0, Lcom/android/server/thread/openthread/OtDaemonState;->ephemeralKeyLifetimeMillis:J

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public final readFromParcel(Landroid/os/Parcel;)V
    .registers 8

    .line 68
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v0

    .line 69
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    const/4 v2, 0x4

    const v3, 0x7fffffff

    if-lt v1, v2, :cond_dd

    .line 72
    :try_start_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_12
    .catchall {:try_start_e .. :try_end_12} :catchall_db

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_21

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_1d

    :goto_18
    add-int/2addr v0, v1

    .line 94
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void

    .line 92
    :cond_1d
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 73
    :cond_21
    :try_start_21
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/server/thread/openthread/OtDaemonState;->isInterfaceUp:Z

    .line 74
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_2b
    .catchall {:try_start_21 .. :try_end_2b} :catchall_db

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_36

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_32

    goto :goto_18

    .line 92
    :cond_32
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 75
    :cond_36
    :try_start_36
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/server/thread/openthread/OtDaemonState;->deviceRole:I

    .line 76
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_40
    .catchall {:try_start_36 .. :try_end_40} :catchall_db

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_4b

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_47

    goto :goto_18

    .line 92
    :cond_47
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 77
    :cond_4b
    :try_start_4b
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/android/server/thread/openthread/OtDaemonState;->partitionId:J

    .line 78
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_55
    .catchall {:try_start_4b .. :try_end_55} :catchall_db

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_60

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_5c

    goto :goto_18

    .line 92
    :cond_5c
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 79
    :cond_60
    :try_start_60
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/thread/openthread/OtDaemonState;->activeDatasetTlvs:[B

    .line 80
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_6a
    .catchall {:try_start_60 .. :try_end_6a} :catchall_db

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_75

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_71

    goto :goto_18

    .line 92
    :cond_71
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 81
    :cond_75
    :try_start_75
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/thread/openthread/OtDaemonState;->pendingDatasetTlvs:[B

    .line 82
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_7f
    .catchall {:try_start_75 .. :try_end_7f} :catchall_db

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_8a

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_86

    goto :goto_18

    .line 92
    :cond_86
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 83
    :cond_8a
    :try_start_8a
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/server/thread/openthread/OtDaemonState;->threadEnabled:I

    .line 84
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_94
    .catchall {:try_start_8a .. :try_end_94} :catchall_db

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_a0

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_9c

    goto/16 :goto_18

    .line 92
    :cond_9c
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 85
    :cond_a0
    :try_start_a0
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Lcom/android/server/thread/openthread/OtDaemonState;->ephemeralKeyState:I

    .line 86
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_aa
    .catchall {:try_start_a0 .. :try_end_aa} :catchall_db

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_b6

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_b2

    goto/16 :goto_18

    .line 92
    :cond_b2
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 87
    :cond_b6
    :try_start_b6
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/thread/openthread/OtDaemonState;->ephemeralKeyPasscode:Ljava/lang/String;

    .line 88
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result v2
    :try_end_c0
    .catchall {:try_start_b6 .. :try_end_c0} :catchall_db

    sub-int/2addr v2, v0

    if-lt v2, v1, :cond_cc

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_c8

    goto/16 :goto_18

    .line 92
    :cond_c8
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    return-void

    .line 89
    :cond_cc
    :try_start_cc
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/android/server/thread/openthread/OtDaemonState;->ephemeralKeyLifetimeMillis:J
    :try_end_d2
    .catchall {:try_start_cc .. :try_end_d2} :catchall_db

    sub-int/2addr v3, v1

    if-gt v0, v3, :cond_d7

    goto/16 :goto_18

    .line 92
    :cond_d7
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :catchall_db
    move-exception p0

    goto :goto_e5

    .line 71
    :cond_dd
    :try_start_dd
    new-instance p0, Landroid/os/BadParcelableException;

    const-string v2, "Parcelable too small"

    invoke-direct {p0, v2}, Landroid/os/BadParcelableException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_e5
    .catchall {:try_start_dd .. :try_end_e5} :catchall_db

    :goto_e5
    sub-int/2addr v3, v1

    if-le v0, v3, :cond_ec

    .line 92
    invoke-static {}, Lcom/android/server/thread/openthread/OtDaemonState$$ExternalSyntheticBUOutline0;->m()V

    return-void

    :cond_ec
    add-int/2addr v0, v1

    .line 94
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 95
    throw p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 50
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p2

    const/4 v0, 0x0

    .line 51
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 52
    iget-boolean v0, p0, Lcom/android/server/thread/openthread/OtDaemonState;->isInterfaceUp:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 53
    iget v0, p0, Lcom/android/server/thread/openthread/OtDaemonState;->deviceRole:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 54
    iget-wide v0, p0, Lcom/android/server/thread/openthread/OtDaemonState;->partitionId:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 55
    iget-object v0, p0, Lcom/android/server/thread/openthread/OtDaemonState;->activeDatasetTlvs:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 56
    iget-object v0, p0, Lcom/android/server/thread/openthread/OtDaemonState;->pendingDatasetTlvs:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 57
    iget v0, p0, Lcom/android/server/thread/openthread/OtDaemonState;->threadEnabled:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 58
    iget v0, p0, Lcom/android/server/thread/openthread/OtDaemonState;->ephemeralKeyState:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 59
    iget-object v0, p0, Lcom/android/server/thread/openthread/OtDaemonState;->ephemeralKeyPasscode:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 60
    iget-wide v0, p0, Lcom/android/server/thread/openthread/OtDaemonState;->ephemeralKeyLifetimeMillis:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 61
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    move-result p0

    .line 62
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->setDataPosition(I)V

    sub-int p2, p0, p2

    .line 63
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 64
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    return-void
.end method
