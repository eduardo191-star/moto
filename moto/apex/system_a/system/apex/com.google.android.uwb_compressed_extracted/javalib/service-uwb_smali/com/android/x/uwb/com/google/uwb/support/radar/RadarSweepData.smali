.class public Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData;
.super Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams;
.source "RadarSweepData.java"


# instance fields
.field private final mSampleData:[B

.field private final mSequenceNumber:J

.field private final mTimestamp:J

.field private final mVendorSpecificData:[B


# direct methods
.method private constructor <init>(JJ[B[B)V
    .registers 7

    .line 45
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarParams;-><init>()V

    .line 46
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData;->mSequenceNumber:J

    .line 47
    iput-wide p3, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData;->mTimestamp:J

    .line 48
    iput-object p5, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData;->mVendorSpecificData:[B

    .line 49
    iput-object p6, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData;->mSampleData:[B

    return-void
.end method

.method synthetic constructor <init>(JJ[B[BLcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData$1;)V
    .registers 8

    .line 30
    invoke-direct/range {p0 .. p6}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData;-><init>(JJ[B[B)V

    return-void
.end method

.method private static byteArrayToIntArray([B)[I
    .registers 5

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 62
    :cond_4
    array-length v0, p0

    new-array v1, v0, [I

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v0, :cond_11

    .line 64
    aget-byte v3, p0, v2

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_11
    return-object v1
.end method


# virtual methods
.method protected getBundleVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 5

    .line 83
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 84
    const-string v1, "sequence_number"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData;->mSequenceNumber:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 85
    const-string v1, "timestamp"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData;->mTimestamp:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 86
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData;->mVendorSpecificData:[B

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData;->byteArrayToIntArray([B)[I

    move-result-object v1

    const-string v2, "vendor_specific_data"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 87
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData;->mSampleData:[B

    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData;->byteArrayToIntArray([B)[I

    move-result-object p0

    const-string v1, "sample_data"

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    return-object v0
.end method
