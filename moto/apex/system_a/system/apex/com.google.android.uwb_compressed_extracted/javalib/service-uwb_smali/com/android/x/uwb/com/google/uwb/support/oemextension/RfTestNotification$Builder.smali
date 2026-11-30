.class public Lcom/android/x/uwb/com/google/uwb/support/oemextension/RfTestNotification$Builder;
.super Ljava/lang/Object;
.source "RfTestNotification.java"


# instance fields
.field private mRfTestNtfData:[B

.field private mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 121
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RfTestNotification$Builder;->mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    const/4 v0, 0x0

    .line 122
    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RfTestNotification$Builder;->mRfTestNtfData:[B

    return-void
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/oemextension/RfTestNotification;
    .registers 4

    .line 135
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RfTestNotification;

    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RfTestNotification$Builder;->mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RfTestNotification$Builder;->mRfTestNtfData:[B

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2}, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RfTestNotification;-><init>(I[BLcom/android/x/uwb/com/google/uwb/support/oemextension/RfTestNotification$1;)V

    return-object v0
.end method

.method public setRfTestNtfData([B)Lcom/android/x/uwb/com/google/uwb/support/oemextension/RfTestNotification$Builder;
    .registers 2

    .line 125
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RfTestNotification$Builder;->mRfTestNtfData:[B

    return-object p0
.end method

.method public setRfTestOperationType(I)Lcom/android/x/uwb/com/google/uwb/support/oemextension/RfTestNotification$Builder;
    .registers 3

    .line 130
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/oemextension/RfTestNotification$Builder;->mRfTestOperationType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method
