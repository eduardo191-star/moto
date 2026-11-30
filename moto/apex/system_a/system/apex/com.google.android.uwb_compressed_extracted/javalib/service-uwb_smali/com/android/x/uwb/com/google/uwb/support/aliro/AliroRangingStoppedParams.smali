.class public Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStoppedParams;
.super Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroParams;
.source "AliroRangingStoppedParams.java"


# instance fields
.field private final mLastStsIndexUsed:I


# direct methods
.method private constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStoppedParams$Builder;)V
    .registers 2

    .line 41
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroParams;-><init>()V

    .line 42
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStoppedParams$Builder;->mLastStsIndexUsed:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStoppedParams$Builder;->access$000(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStoppedParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStoppedParams;->mLastStsIndexUsed:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStoppedParams$Builder;Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStoppedParams$1;)V
    .registers 3

    .line 32
    invoke-direct {p0, p1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStoppedParams;-><init>(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStoppedParams$Builder;)V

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

    .line 52
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 53
    const-string v1, "last_sts_index"

    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStoppedParams;->mLastStsIndexUsed:I

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method
