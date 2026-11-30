.class public Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;
.super Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestParams;
.source "RfTestStartSessionParams.java"


# instance fields
.field private final mPsduData:[B

.field private final mRfTestOperationType:I


# direct methods
.method private constructor <init>(I[B)V
    .registers 3

    .line 42
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestParams;-><init>()V

    .line 43
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;->mRfTestOperationType:I

    .line 44
    iput-object p2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;->mPsduData:[B

    return-void
.end method

.method synthetic constructor <init>(I[BLcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams$1;)V
    .registers 4

    .line 30
    invoke-direct {p0, p1, p2}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;-><init>(I[B)V

    return-void
.end method

.method public static fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;
    .registers 3

    .line 62
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestParams;->isCorrectProtocol(Landroid/os/PersistableBundle;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 66
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->getBundleVersion(Landroid/os/PersistableBundle;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_12

    .line 68
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;->parseBundleVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;

    move-result-object p0

    return-object p0

    .line 71
    :cond_12
    const-string p0, "unknown bundle version"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_17
    const/4 p0, 0x0

    return-object p0

    .line 63
    :cond_19
    const-string p0, "Invalid protocol"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_17
.end method

.method private static parseBundleVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;
    .registers 3

    .line 77
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams$Builder;-><init>()V

    const-string v1, "rf_operation_type"

    .line 78
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams$Builder;->setRfTestOperationType(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams$Builder;

    move-result-object v0

    const-string v1, "psdu_data"

    .line 79
    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestParams;->intArrayToByteArray([I)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams$Builder;->setPsduData([B)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams$Builder;

    move-result-object p0

    .line 80
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method protected getBundleVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public getPsduData()[B
    .registers 1

    .line 89
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;->mPsduData:[B

    return-object p0
.end method

.method public getRfTestOperationType()I
    .registers 1

    .line 85
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;->mRfTestOperationType:I

    return p0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 4

    .line 54
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 55
    const-string v1, "rf_operation_type"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;->mRfTestOperationType:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 56
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;->mPsduData:[B

    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestParams;->byteArrayToIntArray([B)[I

    move-result-object p0

    const-string v1, "psdu_data"

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    return-object v0
.end method
