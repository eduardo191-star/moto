.class public final Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;
.super Ljava/lang/Object;
.source "RfTestSrRxResult.java"


# instance fields
.field private mAcqDetect:J

.field private mAcqReject:J

.field private mAttempts:J

.field private mEof:J

.field private mRawNtfData:[B

.field private mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mRxFail:J

.field private mSfdFail:J

.field private mSfdFound:J

.field private mStatus:I

.field private mStsDetectBitmap:[B

.field private mStsFound:J

.field private mSyncCirReady:J


# direct methods
.method public constructor <init>(IIJJJJJJJJJ[B[B)V
    .registers 26

    .line 262
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 246
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    const/4 v1, 0x0

    .line 247
    iput v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mStatus:I

    const-wide/16 v1, 0x0

    .line 248
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mAttempts:J

    .line 249
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mAcqDetect:J

    .line 250
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mAcqReject:J

    .line 251
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mRxFail:J

    .line 252
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mSyncCirReady:J

    .line 253
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mSfdFail:J

    .line 254
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mSfdFound:J

    .line 255
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mStsFound:J

    .line 256
    iput-wide v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mEof:J

    const/4 v1, 0x0

    .line 257
    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mStsDetectBitmap:[B

    .line 258
    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mRawNtfData:[B

    .line 263
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 264
    iput p2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mStatus:I

    .line 265
    iput-wide p3, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mAttempts:J

    .line 266
    iput-wide p5, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mAcqDetect:J

    .line 267
    iput-wide p7, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mAcqReject:J

    .line 268
    iput-wide p9, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mRxFail:J

    .line 269
    iput-wide p11, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mSyncCirReady:J

    move-wide/from16 p1, p13

    .line 270
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mSfdFail:J

    move-wide/from16 p1, p15

    .line 271
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mSfdFound:J

    move-wide/from16 p1, p17

    .line 272
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mStsFound:J

    move-wide/from16 p1, p19

    .line 273
    iput-wide p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mEof:J

    move-object/from16 p1, p21

    .line 274
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mStsDetectBitmap:[B

    move-object/from16 p1, p22

    .line 275
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mRawNtfData:[B

    return-void
.end method

.method static synthetic access$000(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;)I
    .registers 1

    .line 245
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mStatus:I

    return p0
.end method

.method static synthetic access$100(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;)J
    .registers 3

    .line 245
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mAttempts:J

    return-wide v0
.end method

.method static synthetic access$1000(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;)[B
    .registers 1

    .line 245
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mStsDetectBitmap:[B

    return-object p0
.end method

.method static synthetic access$1100(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;)[B
    .registers 1

    .line 245
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mRawNtfData:[B

    return-object p0
.end method

.method static synthetic access$1200(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;)Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;
    .registers 1

    .line 245
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    return-object p0
.end method

.method static synthetic access$200(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;)J
    .registers 3

    .line 245
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mAcqDetect:J

    return-wide v0
.end method

.method static synthetic access$300(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;)J
    .registers 3

    .line 245
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mAcqReject:J

    return-wide v0
.end method

.method static synthetic access$400(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;)J
    .registers 3

    .line 245
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mRxFail:J

    return-wide v0
.end method

.method static synthetic access$500(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;)J
    .registers 3

    .line 245
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mSyncCirReady:J

    return-wide v0
.end method

.method static synthetic access$600(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;)J
    .registers 3

    .line 245
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mSfdFail:J

    return-wide v0
.end method

.method static synthetic access$700(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;)J
    .registers 3

    .line 245
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mSfdFound:J

    return-wide v0
.end method

.method static synthetic access$800(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;)J
    .registers 3

    .line 245
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mStsFound:J

    return-wide v0
.end method

.method static synthetic access$900(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;)J
    .registers 3

    .line 245
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;->mEof:J

    return-wide v0
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult;
    .registers 3

    .line 282
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult;-><init>(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$Builder;Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSrRxResult$1;)V

    return-object v0
.end method
