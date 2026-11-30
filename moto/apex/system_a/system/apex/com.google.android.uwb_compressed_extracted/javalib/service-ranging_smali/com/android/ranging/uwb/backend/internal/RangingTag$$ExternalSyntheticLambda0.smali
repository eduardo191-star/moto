.class public final synthetic Lcom/android/ranging/uwb/backend/internal/RangingTag$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/ranging/uwb/backend/internal/RangingTag;

.field public final synthetic f$1:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;

.field public final synthetic f$2:Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;


# direct methods
.method public synthetic constructor <init>(Lcom/android/ranging/uwb/backend/internal/RangingTag;Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingTag$$ExternalSyntheticLambda0;->f$0:Lcom/android/ranging/uwb/backend/internal/RangingTag;

    iput-object p2, p0, Lcom/android/ranging/uwb/backend/internal/RangingTag$$ExternalSyntheticLambda0;->f$1:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;

    iput-object p3, p0, Lcom/android/ranging/uwb/backend/internal/RangingTag$$ExternalSyntheticLambda0;->f$2:Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingTag$$ExternalSyntheticLambda0;->f$0:Lcom/android/ranging/uwb/backend/internal/RangingTag;

    iget-object v1, p0, Lcom/android/ranging/uwb/backend/internal/RangingTag$$ExternalSyntheticLambda0;->f$1:Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;

    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingTag$$ExternalSyntheticLambda0;->f$2:Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;

    invoke-static {v0, v1, p0}, Lcom/android/ranging/uwb/backend/internal/RangingTag;->$r8$lambda$UHOBN9U1AqoebufbBvAR63CLL-8(Lcom/android/ranging/uwb/backend/internal/RangingTag;Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)V

    return-void
.end method
