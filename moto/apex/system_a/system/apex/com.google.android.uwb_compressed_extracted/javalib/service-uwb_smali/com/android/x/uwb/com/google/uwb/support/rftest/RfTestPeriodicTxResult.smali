.class public final Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPeriodicTxResult;
.super Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestParams;
.source "RfTestPeriodicTxResult.java"


# instance fields
.field private final mRawNtfData:[B

.field private final mRfTestOperationType:I

.field private final mStatus:I


# direct methods
.method private constructor <init>(I[BI)V
    .registers 4

    .line 33
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestParams;-><init>()V

    .line 34
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPeriodicTxResult;->mStatus:I

    .line 35
    iput-object p2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPeriodicTxResult;->mRawNtfData:[B

    .line 36
    iput p3, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPeriodicTxResult;->mRfTestOperationType:I

    return-void
.end method

.method synthetic constructor <init>(I[BILcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPeriodicTxResult$1;)V
    .registers 5

    .line 23
    invoke-direct {p0, p1, p2, p3}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPeriodicTxResult;-><init>(I[BI)V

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
    .registers 4

    .line 46
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 47
    const-string v1, "status_code"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPeriodicTxResult;->mStatus:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 48
    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPeriodicTxResult;->mRawNtfData:[B

    invoke-static {v1}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestParams;->byteArrayToIntArray([B)[I

    move-result-object v1

    const-string v2, "raw_ntf_data"

    invoke-virtual {v0, v2, v1}, Landroid/os/PersistableBundle;->putIntArray(Ljava/lang/String;[I)V

    .line 49
    const-string v1, "rf_operation_type"

    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPeriodicTxResult;->mRfTestOperationType:I

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method
