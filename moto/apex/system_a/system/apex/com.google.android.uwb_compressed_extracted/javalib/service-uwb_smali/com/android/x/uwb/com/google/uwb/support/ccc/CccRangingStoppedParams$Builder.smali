.class public Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStoppedParams$Builder;
.super Ljava/lang/Object;
.source "CccRangingStoppedParams.java"


# instance fields
.field private mLastStsIndexUsed:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 84
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStoppedParams$Builder;->mLastStsIndexUsed:I

    return-void
.end method

.method static synthetic access$000(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStoppedParams$Builder;)I
    .registers 1

    .line 83
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStoppedParams$Builder;->mLastStsIndexUsed:I

    return p0
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStoppedParams;
    .registers 3

    .line 92
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStoppedParams;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStoppedParams;-><init>(Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStoppedParams$Builder;Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStoppedParams$1;)V

    return-object v0
.end method

.method public setLastStsIndexUsed(I)Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStoppedParams$Builder;
    .registers 2

    .line 87
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/ccc/CccRangingStoppedParams$Builder;->mLastStsIndexUsed:I

    return-object p0
.end method
