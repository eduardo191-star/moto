.class public final Landroid/ranging/ble/BleSpecificData;
.super Ljava/lang/Object;
.source "BleSpecificData.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/ranging/ble/BleSpecificData$Builder;
    }
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/ranging/ble/BleSpecificData;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist INVALID_TX_POWER_DBM:I = 0x7f


# instance fields
.field private final blacklist mDelaySpreadMeters:D

.field private final blacklist mRemoteTxPowerDbm:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 56
    new-instance v0, Landroid/ranging/ble/BleSpecificData$1;

    invoke-direct {v0}, Landroid/ranging/ble/BleSpecificData$1;-><init>()V

    sput-object v0, Landroid/ranging/ble/BleSpecificData;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v0

    iput-wide v0, p0, Landroid/ranging/ble/BleSpecificData;->mDelaySpreadMeters:D

    .line 52
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/ble/BleSpecificData;->mRemoteTxPowerDbm:I

    .line 53
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/ranging/ble/BleSpecificData-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/ranging/ble/BleSpecificData;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor blacklist <init>(Landroid/ranging/ble/BleSpecificData$Builder;)V
    .registers 4
    .param p1, "builder"    # Landroid/ranging/ble/BleSpecificData$Builder;

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    invoke-static {p1}, Landroid/ranging/ble/BleSpecificData$Builder;->-$$Nest$fgetmDelaySpreadMeters(Landroid/ranging/ble/BleSpecificData$Builder;)D

    move-result-wide v0

    iput-wide v0, p0, Landroid/ranging/ble/BleSpecificData;->mDelaySpreadMeters:D

    .line 47
    invoke-static {p1}, Landroid/ranging/ble/BleSpecificData$Builder;->-$$Nest$fgetmRemoteTxPowerDbm(Landroid/ranging/ble/BleSpecificData$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/ble/BleSpecificData;->mRemoteTxPowerDbm:I

    .line 48
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/ranging/ble/BleSpecificData$Builder;Landroid/ranging/ble/BleSpecificData-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/ranging/ble/BleSpecificData;-><init>(Landroid/ranging/ble/BleSpecificData$Builder;)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 91
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 9
    .param p1, "o"    # Ljava/lang/Object;

    .line 102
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
    move-object v1, p1

    check-cast v1, Landroid/ranging/ble/BleSpecificData;

    .line 105
    .local v1, "that":Landroid/ranging/ble/BleSpecificData;
    iget-wide v3, v1, Landroid/ranging/ble/BleSpecificData;->mDelaySpreadMeters:D

    iget-wide v5, p0, Landroid/ranging/ble/BleSpecificData;->mDelaySpreadMeters:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v3

    if-nez v3, :cond_1e

    iget v3, v1, Landroid/ranging/ble/BleSpecificData;->mRemoteTxPowerDbm:I

    iget v4, p0, Landroid/ranging/ble/BleSpecificData;->mRemoteTxPowerDbm:I

    if-ne v3, v4, :cond_1e

    goto :goto_1f

    :cond_1e
    move v0, v2

    :goto_1f
    return v0
.end method

.method public blacklist getDelaySpreadMeters()D
    .registers 3

    .line 76
    iget-wide v0, p0, Landroid/ranging/ble/BleSpecificData;->mDelaySpreadMeters:D

    return-wide v0
.end method

.method public blacklist getRemoteTxPowerDbm()I
    .registers 2

    .line 86
    iget v0, p0, Landroid/ranging/ble/BleSpecificData;->mRemoteTxPowerDbm:I

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 3

    .line 111
    iget-wide v0, p0, Landroid/ranging/ble/BleSpecificData;->mDelaySpreadMeters:D

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iget v1, p0, Landroid/ranging/ble/BleSpecificData;->mRemoteTxPowerDbm:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 4

    .line 116
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "BleSpecificData: DelaySpreadMeters="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/ranging/ble/BleSpecificData;->mDelaySpreadMeters:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "RemoteTxPowerDbm="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/ranging/ble/BleSpecificData;->mRemoteTxPowerDbm:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 5
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 96
    iget-wide v0, p0, Landroid/ranging/ble/BleSpecificData;->mDelaySpreadMeters:D

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    .line 97
    iget v0, p0, Landroid/ranging/ble/BleSpecificData;->mRemoteTxPowerDbm:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 98
    return-void
.end method
