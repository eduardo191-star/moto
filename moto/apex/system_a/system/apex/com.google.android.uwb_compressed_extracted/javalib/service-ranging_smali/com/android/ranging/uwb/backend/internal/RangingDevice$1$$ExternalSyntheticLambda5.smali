.class public final synthetic Lcom/android/ranging/uwb/backend/internal/RangingDevice$1$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;

.field public final synthetic f$1:Landroid/uwb/RangingReport;

.field public final synthetic f$2:Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;


# direct methods
.method public synthetic constructor <init>(Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;Landroid/uwb/RangingReport;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1$$ExternalSyntheticLambda5;->f$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;

    iput-object p2, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1$$ExternalSyntheticLambda5;->f$1:Landroid/uwb/RangingReport;

    iput-object p3, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1$$ExternalSyntheticLambda5;->f$2:Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1$$ExternalSyntheticLambda5;->f$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;

    iget-object v1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1$$ExternalSyntheticLambda5;->f$1:Landroid/uwb/RangingReport;

    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1$$ExternalSyntheticLambda5;->f$2:Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;

    invoke-static {v0, v1, p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->$r8$lambda$NO4znaJDjO535rASOfVwXB32mgQ(Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;Landroid/uwb/RangingReport;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)V

    return-void
.end method
