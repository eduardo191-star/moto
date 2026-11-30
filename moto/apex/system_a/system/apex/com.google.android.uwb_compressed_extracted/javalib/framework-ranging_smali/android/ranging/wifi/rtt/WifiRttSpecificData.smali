.class public final Landroid/ranging/wifi/rtt/WifiRttSpecificData;
.super Ljava/lang/Object;
.source "WifiRttSpecificData.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;
    }
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/ranging/wifi/rtt/WifiRttSpecificData;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mDistanceStdDevMeters:D

.field private final blacklist mLci:[B

.field private final blacklist mMeasurementBandwidth:I

.field private final blacklist mMeasurementChannelFrequencyMHz:I

.field private final blacklist mNumAttemptedMeasurements:I

.field private final blacklist mNumSuccessfulMeasurements:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 64
    new-instance v0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$1;

    invoke-direct {v0}, Landroid/ranging/wifi/rtt/WifiRttSpecificData$1;-><init>()V

    sput-object v0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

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

    .line 61
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/ranging/wifi/rtt/WifiRttSpecificData-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/ranging/wifi/rtt/WifiRttSpecificData;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor blacklist <init>(Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;)V
    .registers 4
    .param p1, "builder"    # Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;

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

    .line 52
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;Landroid/ranging/wifi/rtt/WifiRttSpecificData-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/ranging/wifi/rtt/WifiRttSpecificData;-><init>(Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 134
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 9
    .param p1, "o"    # Ljava/lang/Object;

    .line 149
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
    move-object v1, p1

    check-cast v1, Landroid/ranging/wifi/rtt/WifiRttSpecificData;

    .line 152
    .local v1, "that":Landroid/ranging/wifi/rtt/WifiRttSpecificData;
    iget v3, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mNumAttemptedMeasurements:I

    iget v4, v1, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mNumAttemptedMeasurements:I

    if-ne v3, v4, :cond_3a

    iget v3, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mNumSuccessfulMeasurements:I

    iget v4, v1, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mNumSuccessfulMeasurements:I

    if-ne v3, v4, :cond_3a

    iget v3, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mMeasurementBandwidth:I

    iget v4, v1, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mMeasurementBandwidth:I

    if-ne v3, v4, :cond_3a

    iget v3, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mMeasurementChannelFrequencyMHz:I

    iget v4, v1, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mMeasurementChannelFrequencyMHz:I

    if-ne v3, v4, :cond_3a

    iget-object v3, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mLci:[B

    iget-object v4, v1, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mLci:[B

    .line 156
    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_3a

    iget-wide v3, v1, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mDistanceStdDevMeters:D

    iget-wide v5, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mDistanceStdDevMeters:D

    .line 157
    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v3

    if-nez v3, :cond_3a

    goto :goto_3b

    :cond_3a
    move v0, v2

    .line 152
    :goto_3b
    return v0
.end method

.method public blacklist getDistanceStandardDeviationMeters()D
    .registers 3

    .line 129
    iget-wide v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mDistanceStdDevMeters:D

    return-wide v0
.end method

.method public blacklist getLci()[B
    .registers 2

    .line 120
    iget-object v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mLci:[B

    return-object v0
.end method

.method public blacklist getMeasurementBandwidth()I
    .registers 2

    .line 101
    iget v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mMeasurementBandwidth:I

    return v0
.end method

.method public blacklist getMeasurementChannelFrequencyMHz()I
    .registers 2

    .line 110
    iget v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mMeasurementChannelFrequencyMHz:I

    return v0
.end method

.method public blacklist getNumAttemptedMeasurements()I
    .registers 2

    .line 83
    iget v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mNumAttemptedMeasurements:I

    return v0
.end method

.method public blacklist getNumSuccessfulMeasurements()I
    .registers 2

    .line 92
    iget v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mNumSuccessfulMeasurements:I

    return v0
.end method

.method public whitelist test-api hashCode()I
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

    .line 164
    .local v0, "result":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mLci:[B

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([B)I

    move-result v2

    add-int/2addr v1, v2

    .line 165
    .end local v0    # "result":I
    .local v1, "result":I
    return v1
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 4

    .line 267
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "WifiRttSpecificData{mNumAttemptedMeasurements="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mNumAttemptedMeasurements:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mNumSuccessfulMeasurements="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mNumSuccessfulMeasurements:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mMeasurementBandwidth="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mMeasurementBandwidth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mMeasurementChannelFrequencyMHz="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mMeasurementChannelFrequencyMHz:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mLci="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mLci:[B

    .line 272
    invoke-static {v1}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mDistanceStdDevMeters="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mDistanceStdDevMeters:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 267
    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 5
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 139
    iget v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mNumAttemptedMeasurements:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 140
    iget v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mNumSuccessfulMeasurements:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 141
    iget v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mMeasurementBandwidth:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 142
    iget v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mMeasurementChannelFrequencyMHz:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 143
    iget-object v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mLci:[B

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 144
    iget-wide v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;->mDistanceStdDevMeters:D

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeDouble(D)V

    .line 145
    return-void
.end method
