.class public final Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;
.super Ljava/lang/Object;
.source "RfTestRxResult.java"


# instance fields
.field private mAoaAzimuth:D

.field private mAoaElevation:D

.field private mPhr:I

.field private mPsduData:[B

.field private mRawNotificationData:[B

.field private mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mRxDoneTimestampFrac:I

.field private mRxDoneTimestampInt:J

.field private mStatus:I

.field private mToaGap:I


# direct methods
.method public constructor <init>(IIJIDDII[B[B)V
    .registers 18

    .line 226
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 213
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    const/4 v1, 0x0

    .line 214
    iput v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mStatus:I

    const-wide/16 v2, 0x0

    .line 215
    iput-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mRxDoneTimestampInt:J

    .line 216
    iput v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mRxDoneTimestampFrac:I

    const-wide/16 v2, 0x0

    .line 217
    iput-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mAoaAzimuth:D

    .line 218
    iput-wide v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mAoaElevation:D

    .line 219
    iput v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mToaGap:I

    .line 220
    iput v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mPhr:I

    const/4 v1, 0x0

    .line 221
    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mPsduData:[B

    .line 222
    iput-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mRawNotificationData:[B

    .line 227
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    .line 228
    iput p2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mStatus:I

    .line 229
    iput-wide p3, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mRxDoneTimestampInt:J

    .line 230
    iput p5, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mRxDoneTimestampFrac:I

    .line 231
    iput-wide p6, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mAoaAzimuth:D

    .line 232
    iput-wide p8, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mAoaElevation:D

    .line 233
    iput p10, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mToaGap:I

    .line 234
    iput p11, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mPhr:I

    move-object/from16 p1, p12

    .line 235
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mPsduData:[B

    move-object/from16 p1, p13

    .line 236
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mRawNotificationData:[B

    return-void
.end method

.method static synthetic access$000(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;)I
    .registers 1

    .line 212
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mStatus:I

    return p0
.end method

.method static synthetic access$100(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;)J
    .registers 3

    .line 212
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mRxDoneTimestampInt:J

    return-wide v0
.end method

.method static synthetic access$200(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;)I
    .registers 1

    .line 212
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mRxDoneTimestampFrac:I

    return p0
.end method

.method static synthetic access$300(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;)D
    .registers 3

    .line 212
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mAoaAzimuth:D

    return-wide v0
.end method

.method static synthetic access$400(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;)D
    .registers 3

    .line 212
    iget-wide v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mAoaElevation:D

    return-wide v0
.end method

.method static synthetic access$500(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;)I
    .registers 1

    .line 212
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mToaGap:I

    return p0
.end method

.method static synthetic access$600(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;)I
    .registers 1

    .line 212
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mPhr:I

    return p0
.end method

.method static synthetic access$700(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;)[B
    .registers 1

    .line 212
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mPsduData:[B

    return-object p0
.end method

.method static synthetic access$800(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;)[B
    .registers 1

    .line 212
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mRawNotificationData:[B

    return-object p0
.end method

.method static synthetic access$900(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;)Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;
    .registers 1

    .line 212
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;->mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    return-object p0
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult;
    .registers 3

    .line 243
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult;-><init>(Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$Builder;Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestRxResult$1;)V

    return-object v0
.end method
