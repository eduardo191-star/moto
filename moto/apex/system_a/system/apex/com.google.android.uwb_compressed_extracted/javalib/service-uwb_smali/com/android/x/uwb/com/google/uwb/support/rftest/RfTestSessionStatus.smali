.class public Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus;
.super Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestParams;
.source "RfTestSessionStatus.java"


# instance fields
.field private final mRfTestOperationType:I

.field private final mStatusCode:I


# direct methods
.method private constructor <init>(II)V
    .registers 3

    .line 38
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestParams;-><init>()V

    .line 39
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus;->mRfTestOperationType:I

    .line 40
    iput p2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus;->mStatusCode:I

    return-void
.end method

.method synthetic constructor <init>(IILcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus$1;)V
    .registers 4

    .line 25
    invoke-direct {p0, p1, p2}, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus;-><init>(II)V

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

    .line 60
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 61
    const-string v1, "rf_operation_type"

    iget v2, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus;->mRfTestOperationType:I

    invoke-virtual {v0, v1, v2}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 62
    const-string v1, "status_code"

    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/rftest/RfTestSessionStatus;->mStatusCode:I

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method
