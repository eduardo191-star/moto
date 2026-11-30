.class public final Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$Builder;
.super Ljava/lang/Object;
.source "RfTestSsTwrResult.java"


# instance fields
.field private mMeasurement:J

.field private mRawNtfData:[B

.field private mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mStatus:I


# direct methods
.method public constructor <init>(IIJ[B)V
    .registers 9

    .line 134
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 129
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$Builder;->mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    const-wide/16 v1, 0x0

    .line 131
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$Builder;->mMeasurement:J

    const/4 v1, 0x0

    .line 132
    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$Builder;->mRawNtfData:[B

    .line 135
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 136
    iput p2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$Builder;->mStatus:I

    .line 137
    iput-wide p3, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$Builder;->mMeasurement:J

    .line 138
    iput-object p5, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$Builder;->mRawNtfData:[B

    return-void
.end method

.method static synthetic access$000(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$Builder;)I
    .registers 1

    .line 128
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$Builder;->mStatus:I

    return p0
.end method

.method static synthetic access$100(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$Builder;)J
    .registers 3

    .line 128
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$Builder;->mMeasurement:J

    return-wide v0
.end method

.method static synthetic access$200(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$Builder;)[B
    .registers 1

    .line 128
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$Builder;->mRawNtfData:[B

    return-object p0
.end method

.method static synthetic access$300(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$Builder;)Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;
    .registers 1

    .line 128
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$Builder;->mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    return-object p0
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult;
    .registers 3

    .line 145
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult;-><init>(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$Builder;Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSsTwrResult$1;)V

    return-object v0
.end method
