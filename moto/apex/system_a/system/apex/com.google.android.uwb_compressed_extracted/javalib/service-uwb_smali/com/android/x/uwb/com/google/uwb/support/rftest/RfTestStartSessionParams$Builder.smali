.class public final Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams$Builder;
.super Ljava/lang/Object;
.source "RfTestStartSessionParams.java"


# instance fields
.field private mPsduData:[B

.field private mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 94
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams$Builder;->mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    const/4 v0, 0x0

    .line 98
    new-array v0, v0, [B

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams$Builder;->mPsduData:[B

    return-void
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;
    .registers 4

    .line 124
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;

    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams$Builder;->mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 125
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams$Builder;->mPsduData:[B

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams;-><init>(I[BLcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams$1;)V

    return-object v0
.end method

.method public setPsduData([B)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams$Builder;
    .registers 2

    .line 118
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams$Builder;->mPsduData:[B

    return-object p0
.end method

.method public setRfTestOperationType(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams$Builder;
    .registers 3

    .line 113
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestStartSessionParams$Builder;->mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method
