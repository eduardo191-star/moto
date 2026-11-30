.class public final Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;
.super Ljava/lang/Object;
.source "WifiRttSpecificData.java"


# instance fields
.field private mDistanceStdDevMeters:D

.field private mLci:[B

.field private mMeasurementBandwidth:I

.field private mMeasurementChannelFrequencyMHz:I

.field private mNumAttemptedMeasurements:I

.field private mNumSuccessfulMeasurements:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmDistanceStdDevMeters(Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;)D
    .registers 3

    .line 0
    iget-wide v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mDistanceStdDevMeters:D

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmLci(Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;)[B
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mLci:[B

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMeasurementBandwidth(Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mMeasurementBandwidth:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmMeasurementChannelFrequencyMHz(Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mMeasurementChannelFrequencyMHz:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmNumAttemptedMeasurements(Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mNumAttemptedMeasurements:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmNumSuccessfulMeasurements(Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mNumSuccessfulMeasurements:I

    return p0
.end method

.method public constructor <init>()V
    .registers 3

    .line 173
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, -0x80000000

    .line 174
    iput v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mNumAttemptedMeasurements:I

    .line 175
    iput v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mNumSuccessfulMeasurements:I

    .line 176
    iput v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mMeasurementBandwidth:I

    .line 177
    iput v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mMeasurementChannelFrequencyMHz:I

    const/4 v0, 0x0

    .line 178
    iput-object v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mLci:[B

    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    .line 179
    iput-wide v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mDistanceStdDevMeters:D

    return-void
.end method


# virtual methods
.method public build()Landroid/ranging/wifi/rtt/WifiRttSpecificData;
    .registers 3

    .line 261
    new-instance v0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/ranging/wifi/rtt/WifiRttSpecificData;-><init>(Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;Landroid/ranging/wifi/rtt/WifiRttSpecificData-IA;)V

    return-object v0
.end method

.method public setDistanceStandardDeviationMeters(D)Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;
    .registers 3

    .line 250
    iput-wide p1, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mDistanceStdDevMeters:D

    return-object p0
.end method

.method public setLci([B)Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;
    .registers 2

    .line 238
    iput-object p1, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mLci:[B

    return-object p0
.end method

.method public setMeasurementBandwidth(I)Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;
    .registers 2

    .line 214
    iput p1, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mMeasurementBandwidth:I

    return-object p0
.end method

.method public setMeasurementChannelFrequencyMHz(I)Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;
    .registers 2

    .line 226
    iput p1, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mMeasurementChannelFrequencyMHz:I

    return-object p0
.end method

.method public setNumAttemptedMeasurements(I)Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;
    .registers 2

    .line 189
    iput p1, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mNumAttemptedMeasurements:I

    return-object p0
.end method

.method public setNumSuccessfulMeasurements(I)Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;
    .registers 2

    .line 201
    iput p1, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mNumSuccessfulMeasurements:I

    return-object p0
.end method
