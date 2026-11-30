.class public final Landroid/uwb/timesync/BleTimestamp;
.super Ljava/lang/Object;
.source "BleTimestamp.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/uwb/timesync/BleTimestamp;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private blacklist mBluetoothTimeMicroseconds:J

.field private blacklist mDeviceTimeUncertainty:I

.field private blacklist mIsClockSkewMeasurementAvailable:Z

.field private blacklist mMaxClockSkewPpm:I

.field private blacklist mSystemTimeMicroseconds:J


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 82
    new-instance v0, Landroid/uwb/timesync/BleTimestamp$1;

    invoke-direct {v0}, Landroid/uwb/timesync/BleTimestamp$1;-><init>()V

    sput-object v0, Landroid/uwb/timesync/BleTimestamp;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>(JJIIZ)V
    .registers 8
    .param p1, "systemTimeMicroseconds"    # J
    .param p3, "bluetoothTimeMicroseconds"    # J
    .param p5, "deviceTimeUncertainty"    # I
    .param p6, "maxClockSkewPpm"    # I
    .param p7, "isClockSkewMeasurementAvailable"    # Z

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-wide p1, p0, Landroid/uwb/timesync/BleTimestamp;->mSystemTimeMicroseconds:J

    .line 47
    iput-wide p3, p0, Landroid/uwb/timesync/BleTimestamp;->mBluetoothTimeMicroseconds:J

    .line 48
    iput p5, p0, Landroid/uwb/timesync/BleTimestamp;->mDeviceTimeUncertainty:I

    .line 49
    iput p6, p0, Landroid/uwb/timesync/BleTimestamp;->mMaxClockSkewPpm:I

    .line 50
    iput-boolean p7, p0, Landroid/uwb/timesync/BleTimestamp;->mIsClockSkewMeasurementAvailable:Z

    .line 51
    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/uwb/timesync/BleTimestamp;->mSystemTimeMicroseconds:J

    .line 55
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/uwb/timesync/BleTimestamp;->mBluetoothTimeMicroseconds:J

    .line 56
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/uwb/timesync/BleTimestamp;->mDeviceTimeUncertainty:I

    .line 57
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/uwb/timesync/BleTimestamp;->mMaxClockSkewPpm:I

    .line 58
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/uwb/timesync/BleTimestamp;->mIsClockSkewMeasurementAvailable:Z

    .line 59
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/uwb/timesync/BleTimestamp-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/uwb/timesync/BleTimestamp;-><init>(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 104
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getBluetoothTimeMicroseconds()J
    .registers 3

    .line 66
    iget-wide v0, p0, Landroid/uwb/timesync/BleTimestamp;->mBluetoothTimeMicroseconds:J

    return-wide v0
.end method

.method public blacklist getDeviceTimeUncertainty()I
    .registers 2

    .line 70
    iget v0, p0, Landroid/uwb/timesync/BleTimestamp;->mDeviceTimeUncertainty:I

    return v0
.end method

.method public blacklist getMaxClockSkewPpm()I
    .registers 2

    .line 74
    iget v0, p0, Landroid/uwb/timesync/BleTimestamp;->mMaxClockSkewPpm:I

    return v0
.end method

.method public blacklist getSystemTimeMicroseconds()J
    .registers 3

    .line 62
    iget-wide v0, p0, Landroid/uwb/timesync/BleTimestamp;->mSystemTimeMicroseconds:J

    return-wide v0
.end method

.method public blacklist isClockSkewMeasurementAvailable()Z
    .registers 2

    .line 78
    iget-boolean v0, p0, Landroid/uwb/timesync/BleTimestamp;->mIsClockSkewMeasurementAvailable:Z

    return v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 5
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 96
    iget-wide v0, p0, Landroid/uwb/timesync/BleTimestamp;->mSystemTimeMicroseconds:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 97
    iget-wide v0, p0, Landroid/uwb/timesync/BleTimestamp;->mBluetoothTimeMicroseconds:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 98
    iget v0, p0, Landroid/uwb/timesync/BleTimestamp;->mDeviceTimeUncertainty:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 99
    iget v0, p0, Landroid/uwb/timesync/BleTimestamp;->mMaxClockSkewPpm:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 100
    iget-boolean v0, p0, Landroid/uwb/timesync/BleTimestamp;->mIsClockSkewMeasurementAvailable:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 101
    return-void
.end method
