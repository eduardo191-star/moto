.class public final synthetic Lcom/android/ranging/uwb/backend/internal/RangingTag$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/ranging/uwb/backend/internal/RangingTag;

.field public final synthetic f$1:Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;


# direct methods
.method public synthetic constructor <init>(Lcom/android/ranging/uwb/backend/internal/RangingTag;Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingTag$$ExternalSyntheticLambda1;->f$0:Lcom/android/ranging/uwb/backend/internal/RangingTag;

    iput-object p2, p0, Lcom/android/ranging/uwb/backend/internal/RangingTag$$ExternalSyntheticLambda1;->f$1:Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingTag$$ExternalSyntheticLambda1;->f$0:Lcom/android/ranging/uwb/backend/internal/RangingTag;

    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingTag$$ExternalSyntheticLambda1;->f$1:Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;

    invoke-static {v0, p0}, Lcom/android/ranging/uwb/backend/internal/RangingTag;->$r8$lambda$kpWZlZ873Fg-5du5jeU6oLwlzRE(Lcom/android/ranging/uwb/backend/internal/RangingTag;Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;)V

    return-void
.end method
