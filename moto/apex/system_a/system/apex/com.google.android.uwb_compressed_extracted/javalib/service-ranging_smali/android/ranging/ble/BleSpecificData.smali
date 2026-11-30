.class public final Landroid/ranging/ble/BleSpecificData;
.super Ljava/lang/Object;
.source "BleSpecificData.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field private final mDelaySpreadMeters:D

.field private final mRemoteTxPowerDbm:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 56
    new-instance v0, Landroid/ranging/ble/BleSpecificData$1;

    invoke-direct {v0}, Landroid/ranging/ble/BleSpecificData$1;-><init>()V

    sput-object v0, Landroid/ranging/ble/BleSpecificData;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 4

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v0

    iput-wide v0, p0, Landroid/ranging/ble/BleSpecificData;->mDelaySpreadMeters:D

    .line 52
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Landroid/ranging/ble/BleSpecificData;->mRemoteTxPowerDbm:I

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Landroid/ranging/ble/BleSpecificData-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/ble/BleSpecificData;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor <init>(Landroid/ranging/ble/BleSpecificData$Builder;)V
    .registers 4

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    invoke-static {p1}, Landroid/ranging/ble/BleSpecificData$Builder;->-$$Nest$fgetmDelaySpreadMeters(Landroid/ranging/ble/BleSpecificData$Builder;)D

    move-result-wide v0

    iput-wide v0, p0, Landroid/ranging/ble/BleSpecificData;->mDelaySpreadMeters:D

    .line 47
    invoke-static {p1}, Landroid/ranging/ble/BleSpecificData$Builder;->-$$Nest$fgetmRemoteTxPowerDbm(Landroid/ranging/ble/BleSpecificData$Builder;)I

    move-result p1

    iput p1, p0, Landroid/ranging/ble/BleSpecificData;->mRemoteTxPowerDbm:I

    return-void
.end method

.method synthetic constructor <init>(Landroid/ranging/ble/BleSpecificData$Builder;Landroid/ranging/ble/BleSpecificData-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/ble/BleSpecificData;-><init>(Landroid/ranging/ble/BleSpecificData$Builder;)V

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 103
    :cond_4
    instance-of v1, p1, Landroid/ranging/ble/BleSpecificData;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 104
    :cond_a
    check-cast p1, Landroid/ranging/ble/BleSpecificData;

    .line 105
    iget-wide v3, p1, Landroid/ranging/ble/BleSpecificData;->mDelaySpreadMeters:D

    iget-wide v5, p0, Landroid/ranging/ble/BleSpecificData;->mDelaySpreadMeters:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v1

    if-nez v1, :cond_1d

    iget p1, p1, Landroid/ranging/ble/BleSpecificData;->mRemoteTxPowerDbm:I

    iget p0, p0, Landroid/ranging/ble/BleSpecificData;->mRemoteTxPowerDbm:I

    if-ne p1, p0, :cond_1d

    return v0

    :cond_1d
    return v2
.end method

.method public hashCode()I
    .registers 3

    .line 111
    iget-wide v0, p0, Landroid/ranging/ble/BleSpecificData;->mDelaySpreadMeters:D

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iget p0, p0, Landroid/ranging/ble/BleSpecificData;->mRemoteTxPowerDbm:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 116
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "BleSpecificData: DelaySpreadMeters="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Landroid/ranging/ble/BleSpecificData;->mDelaySpreadMeters:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, "RemoteTxPowerDbm="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Landroid/ranging/ble/BleSpecificData;->mRemoteTxPowerDbm:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 96
    iget-wide v0, p0, Landroid/ranging/ble/BleSpecificData;->mDelaySpreadMeters:D

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    .line 97
    iget p0, p0, Landroid/ranging/ble/BleSpecificData;->mRemoteTxPowerDbm:I

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
