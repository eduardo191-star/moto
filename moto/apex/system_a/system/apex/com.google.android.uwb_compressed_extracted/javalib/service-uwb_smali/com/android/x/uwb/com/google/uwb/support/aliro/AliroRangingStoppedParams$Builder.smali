.class public Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStoppedParams$Builder;
.super Ljava/lang/Object;
.source "AliroRangingStoppedParams.java"


# instance fields
.field private mLastStsIndexUsed:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 83
    iput v0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStoppedParams$Builder;->mLastStsIndexUsed:I

    return-void
.end method

.method static synthetic access$000(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStoppedParams$Builder;)I
    .registers 1

    .line 82
    iget p0, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStoppedParams$Builder;->mLastStsIndexUsed:I

    return p0
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStoppedParams;
    .registers 3

    .line 91
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStoppedParams;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStoppedParams;-><init>(Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStoppedParams$Builder;Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStoppedParams$1;)V

    return-object v0
.end method

.method public setLastStsIndexUsed(I)Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStoppedParams$Builder;
    .registers 2

    .line 86
    iput p1, p0, Lcom/android/x/uwb/com/google/uwb/support/aliro/AliroRangingStoppedParams$Builder;->mLastStsIndexUsed:I

    return-object p0
.end method
