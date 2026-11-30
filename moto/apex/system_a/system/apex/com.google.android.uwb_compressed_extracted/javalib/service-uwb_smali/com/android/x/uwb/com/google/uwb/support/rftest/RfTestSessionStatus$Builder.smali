.class public Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus$Builder;
.super Ljava/lang/Object;
.source "RfTestSessionStatus.java"


# instance fields
.field private mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private final mStatusCode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus$Builder;->mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 91
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus$Builder;->mStatusCode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    return-void
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus;
    .registers 4

    .line 105
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus;

    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus$Builder;->mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus$Builder;->mStatusCode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus;-><init>(IILcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus$1;)V

    return-object v0
.end method

.method public setRfTestOperationType(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus$Builder;
    .registers 3

    .line 95
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus$Builder;->mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setStatusCode(I)Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus$Builder;
    .registers 3

    .line 100
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus$Builder;->mStatusCode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method
