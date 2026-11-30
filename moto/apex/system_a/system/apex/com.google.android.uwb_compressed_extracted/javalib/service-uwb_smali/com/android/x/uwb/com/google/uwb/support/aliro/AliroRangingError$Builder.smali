.class public final Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingError$Builder;
.super Ljava/lang/Object;
.source "AliroRangingError.java"


# instance fields
.field private mError:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 91
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingError$Builder;->mError:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    return-void
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingError;
    .registers 3

    .line 99
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingError;

    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingError$Builder;->mError:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingError;-><init>(ILcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingError$1;)V

    return-object v0
.end method

.method public setError(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingError$Builder;
    .registers 3

    .line 94
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingError$Builder;->mError:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method
