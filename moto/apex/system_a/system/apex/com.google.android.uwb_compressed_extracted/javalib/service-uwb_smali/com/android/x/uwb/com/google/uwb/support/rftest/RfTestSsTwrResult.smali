.class public final Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult;
.super Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestParams;
.source "RfTestSsTwrResult.java"


# instance fields
.field private final mMeasurement:J

.field private final mRawNtfData:[B

.field private final mRfTestOperationType:I

.field private final mStatus:I


# direct methods
.method private constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$Builder;)V
    .registers 4

    .line 44
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestParams;-><init>()V

    .line 45
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$Builder;->mStatus:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$Builder;->access$000(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$Builder;)I

    move-result v0

    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult;->mStatus:I

    .line 46
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$Builder;->mMeasurement:J
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$Builder;->access$100(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult;->mMeasurement:J

    .line 47
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$Builder;->mRawNtfData:[B
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$Builder;->access$200(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$Builder;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult;->mRawNtfData:[B

    .line 48
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$Builder;->mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$Builder;->access$300(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$Builder;)Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult;->mRfTestOperationType:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$Builder;Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$1;)V
    .registers 3

    .line 30
    invoke-direct {p0, p1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult;-><init>(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$Builder;)V

    return-void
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

    .line 58
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 59
    const-string v1, "rf_operation_type"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult;->mRfTestOperationType:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 60
    const-string v1, "status_code"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult;->mStatus:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 61
    const-string v1, "measurement"

    iget-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult;->mMeasurement:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/PersistableBundle;->putLong(Ljava/lang/String;J)V

    .line 62
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult;->mRawNtfData:[B

    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestParams;->byteArrayToIntArray([B)[I

    move-result-object p0

    const-string v1, "raw_ntf_data"

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    return-object v0
.end method
