.class public final Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;
.super Ljava/lang/Object;
.source "WifiRttSpecificData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/ranging/wifi/rtt/WifiRttSpecificData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mDistanceStdDevMeters:D

.field private blacklist mLci:[B

.field private blacklist mMeasurementBandwidth:I

.field private blacklist mMeasurementChannelFrequencyMHz:I

.field private blacklist mNumAttemptedMeasurements:I

.field private blacklist mNumSuccessfulMeasurements:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmDistanceStdDevMeters(Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;)D
    .registers 3

    iget-wide v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mDistanceStdDevMeters:D

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmLci(Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;)[B
    .registers 1

    iget-object p0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mLci:[B

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmMeasurementBandwidth(Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;)I
    .registers 1

    iget p0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mMeasurementBandwidth:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmMeasurementChannelFrequencyMHz(Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;)I
    .registers 1

    iget p0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mMeasurementChannelFrequencyMHz:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNumAttemptedMeasurements(Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;)I
    .registers 1

    iget p0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mNumAttemptedMeasurements:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNumSuccessfulMeasurements(Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;)I
    .registers 1

    iget p0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mNumSuccessfulMeasurements:I

    return p0
.end method

.method public constructor blacklist <init>()V
    .registers 3

    .line 173
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 174
    const/high16 v0, -0x80000000

    iput v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mNumAttemptedMeasurements:I

    .line 175
    iput v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mNumSuccessfulMeasurements:I

    .line 176
    iput v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mMeasurementBandwidth:I

    .line 177
    iput v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mMeasurementChannelFrequencyMHz:I

    .line 178
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mLci:[B

    .line 179
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    iput-wide v0, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mDistanceStdDevMeters:D

    return-void
.end method


# virtual methods
.method public blacklist build()Landroid/ranging/wifi/rtt/WifiRttSpecificData;
    .registers 3

    .line 261
    new-instance v0, Landroid/ranging/wifi/rtt/WifiRttSpecificData;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/ranging/wifi/rtt/WifiRttSpecificData;-><init>(Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;Landroid/ranging/wifi/rtt/WifiRttSpecificData-IA;)V

    return-object v0
.end method

.method public blacklist setDistanceStandardDeviationMeters(D)Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;
    .registers 3
    .param p1, "distanceStdDevMeters"    # D

    .line 250
    iput-wide p1, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mDistanceStdDevMeters:D

    .line 251
    return-object p0
.end method

.method public blacklist setLci([B)Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;
    .registers 2
    .param p1, "lci"    # [B

    .line 238
    iput-object p1, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mLci:[B

    .line 239
    return-object p0
.end method

.method public blacklist setMeasurementBandwidth(I)Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;
    .registers 2
    .param p1, "measurementBandwidth"    # I

    .line 214
    iput p1, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mMeasurementBandwidth:I

    .line 215
    return-object p0
.end method

.method public blacklist setMeasurementChannelFrequencyMHz(I)Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;
    .registers 2
    .param p1, "measurementChannelFrequencyMHz"    # I

    .line 226
    iput p1, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mMeasurementChannelFrequencyMHz:I

    .line 227
    return-object p0
.end method

.method public blacklist setNumAttemptedMeasurements(I)Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;
    .registers 2
    .param p1, "numAttemptedMeasurements"    # I

    .line 189
    iput p1, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mNumAttemptedMeasurements:I

    .line 190
    return-object p0
.end method

.method public blacklist setNumSuccessfulMeasurements(I)Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;
    .registers 2
    .param p1, "numSuccessfulMeasurements"    # I

    .line 201
    iput p1, p0, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->mNumSuccessfulMeasurements:I

    .line 202
    return-object p0
.end method
