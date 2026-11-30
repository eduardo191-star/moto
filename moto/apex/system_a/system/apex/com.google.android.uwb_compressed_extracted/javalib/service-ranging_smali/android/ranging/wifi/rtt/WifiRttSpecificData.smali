.class public final Landroid/ranging/wifi/rtt/WifiRttSpecificData;
.super Ljava/lang/Object;
.source "WifiRttSpecificData.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field private final mDistanceStdDevMeters:D

.field private final mLci:[B

.field private final mMeasurementBandwidth:I

.field private final mMeasurementChannelFrequencyMHz:I

.field private final mNumAttemptedMeasurements:I

.field private final mNumSuccessfulMeasurements:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 64
    new-instance v0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$1;

    invoke-direct {v0}, Landroid/ranging/wifi/rtt/WifiRttSpecificData$1;-><init>()V

    sput-object v0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 4

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mNumAttemptedMeasurements:I

    .line 56
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mNumSuccessfulMeasurements:I

    .line 57
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mMeasurementBandwidth:I

    .line 58
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mMeasurementChannelFrequencyMHz:I

    .line 59
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mLci:[B

    .line 60
    invoke-virtual {p1}, Landroid/os/Parcel;->readDouble()D

    move-result-wide v0

    iput-wide v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mDistanceStdDevMeters:D

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Landroid/ranging/wifi/rtt/WifiRttSpecificData-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/wifi/rtt/WifiRttSpecificData;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor <init>(Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;)V
    .registers 4

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    invoke-static {p1}, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->-$$Nest$fgetmNumAttemptedMeasurements(Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mNumAttemptedMeasurements:I

    .line 47
    invoke-static {p1}, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->-$$Nest$fgetmNumSuccessfulMeasurements(Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mNumSuccessfulMeasurements:I

    .line 48
    invoke-static {p1}, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->-$$Nest$fgetmMeasurementBandwidth(Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mMeasurementBandwidth:I

    .line 49
    invoke-static {p1}, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->-$$Nest$fgetmMeasurementChannelFrequencyMHz(Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mMeasurementChannelFrequencyMHz:I

    .line 50
    invoke-static {p1}, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->-$$Nest$fgetmLci(Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mLci:[B

    .line 51
    invoke-static {p1}, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->-$$Nest$fgetmDistanceStdDevMeters(Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;)D

    move-result-wide v0

    iput-wide v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mDistanceStdDevMeters:D

    return-void
.end method

.method synthetic constructor <init>(Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;Landroid/ranging/wifi/rtt/WifiRttSpecificData-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/wifi/rtt/WifiRttSpecificData;-><init>(Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;)V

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
    .registers 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 150
    :cond_4
    instance-of v1, p1, Landroid/ranging/wifi/rtt/WifiRttSpecificData;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 151
    :cond_a
    check-cast p1, Landroid/ranging/wifi/rtt/WifiRttSpecificData;

    .line 152
    iget v1, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mNumAttemptedMeasurements:I

    iget v3, p1, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mNumAttemptedMeasurements:I

    if-ne v1, v3, :cond_39

    iget v1, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mNumSuccessfulMeasurements:I

    iget v3, p1, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mNumSuccessfulMeasurements:I

    if-ne v1, v3, :cond_39

    iget v1, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mMeasurementBandwidth:I

    iget v3, p1, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mMeasurementBandwidth:I

    if-ne v1, v3, :cond_39

    iget v1, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mMeasurementChannelFrequencyMHz:I

    iget v3, p1, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mMeasurementChannelFrequencyMHz:I

    if-ne v1, v3, :cond_39

    iget-object v1, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mLci:[B

    iget-object v3, p1, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mLci:[B

    .line 156
    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_39

    iget-wide v3, p1, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mDistanceStdDevMeters:D

    iget-wide p0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mDistanceStdDevMeters:D

    .line 157
    invoke-static {v3, v4, p0, p1}, Ljava/lang/Double;->compare(DD)I

    move-result p0

    if-nez p0, :cond_39

    return v0

    :cond_39
    return v2
.end method

.method public hashCode()I
    .registers 7

    .line 162
    iget v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mNumAttemptedMeasurements:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mNumSuccessfulMeasurements:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mMeasurementBandwidth:I

    .line 163
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mMeasurementChannelFrequencyMHz:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-wide v4, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mDistanceStdDevMeters:D

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v0

    .line 162
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 164
    iget-object p0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mLci:[B

    invoke-static {p0}, Ljava/util/Arrays;->hashCode([B)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 267
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "WifiRttSpecificData{mNumAttemptedMeasurements="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mNumAttemptedMeasurements:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mNumSuccessfulMeasurements="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mNumSuccessfulMeasurements:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mMeasurementBandwidth="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mMeasurementBandwidth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mMeasurementChannelFrequencyMHz="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mMeasurementChannelFrequencyMHz:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mLci="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mLci:[B

    .line 272
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mDistanceStdDevMeters="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mDistanceStdDevMeters:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 139
    iget p2, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mNumAttemptedMeasurements:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 140
    iget p2, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mNumSuccessfulMeasurements:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 141
    iget p2, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mMeasurementBandwidth:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 142
    iget p2, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mMeasurementChannelFrequencyMHz:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 143
    iget-object p2, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mLci:[B

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 144
    iget-wide v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mDistanceStdDevMeters:D

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    return-void
.end method
