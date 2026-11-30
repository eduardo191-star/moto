.class public Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingError;
.super Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroParams;
.source "AliroRangingError.java"


# instance fields
.field private final mError:I


# direct methods
.method private constructor <init>(I)V
    .registers 2

    .line 50
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroParams;-><init>()V

    .line 51
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingError;->mError:I

    return-void
.end method

.method synthetic constructor <init>(ILcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingError$1;)V
    .registers 3

    .line 42
    invoke-direct {p0, p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingError;-><init>(I)V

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
    .registers 3

    .line 79
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 80
    const-string v1, "error_code"

    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingError;->mError:I

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method
