.class public final synthetic Lcom/android/ranging/uwb/backend/internal/RangingDevice$1$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;

.field public final synthetic f$1:Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;I)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1$$ExternalSyntheticLambda2;->f$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;

    iput-object p2, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1$$ExternalSyntheticLambda2;->f$1:Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;

    iput p3, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1$$ExternalSyntheticLambda2;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1$$ExternalSyntheticLambda2;->f$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;

    iget-object v1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1$$ExternalSyntheticLambda2;->f$1:Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;

    iget p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1$$ExternalSyntheticLambda2;->f$2:I

    invoke-static {v0, v1, p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->$r8$lambda$Kc5Wsst30CS7O0hK8iYKKFVGUR8(Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;I)V

    return-void
.end method
