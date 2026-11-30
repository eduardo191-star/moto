.class public final Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPeriodicTxResult$Builder;
.super Ljava/lang/Object;
.source "RfTestPeriodicTxResult.java"


# instance fields
.field private mRawNtfData:[B

.field private mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mStatus:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 100
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPeriodicTxResult$Builder;->mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    return-void
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPeriodicTxResult;
    .registers 5

    .line 123
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPeriodicTxResult;

    iget v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPeriodicTxResult$Builder;->mStatus:I

    iget-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPeriodicTxResult$Builder;->mRawNtfData:[B

    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPeriodicTxResult$Builder;->mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, p0, v3}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPeriodicTxResult;-><init>(I[BILcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPeriodicTxResult$1;)V

    return-object v0
.end method

.method public setOperationType(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPeriodicTxResult$Builder;
    .registers 3

    .line 115
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPeriodicTxResult$Builder;->mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setRawNtfData([B)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPeriodicTxResult$Builder;
    .registers 2

    .line 110
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPeriodicTxResult$Builder;->mRawNtfData:[B

    return-object p0
.end method

.method public setStatus(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPeriodicTxResult$Builder;
    .registers 2

    .line 105
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestPeriodicTxResult$Builder;->mStatus:I

    return-object p0
.end method
