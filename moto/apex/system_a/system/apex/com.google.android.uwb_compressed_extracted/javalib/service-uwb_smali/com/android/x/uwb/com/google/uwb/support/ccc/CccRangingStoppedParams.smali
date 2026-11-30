.class public Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStoppedParams;
.super Lcom/android/x/uwb/com/google/uwb/support/ccc/CccParams;
.source "CccRangingStoppedParams.java"


# instance fields
.field private final mLastStsIndexUsed:I


# direct methods
.method private constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStoppedParams$Builder;)V
    .registers 2

    .line 42
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccParams;-><init>()V

    .line 43
    # getter for: Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStoppedParams$Builder;->mLastStsIndexUsed:I
    invoke-static {p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStoppedParams$Builder;->access$000(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStoppedParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStoppedParams;->mLastStsIndexUsed:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStoppedParams$Builder;Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStoppedParams$1;)V
    .registers 3

    .line 33
    invoke-direct {p0, p1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStoppedParams;-><init>(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStoppedParams$Builder;)V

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

    .line 53
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 54
    const-string v1, "last_sts_index"

    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStoppedParams;->mLastStsIndexUsed:I

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method
