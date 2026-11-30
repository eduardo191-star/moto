.class public final synthetic Lcom/android/ranging/uwb/backend/internal/RangingDevice$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

.field public final synthetic f$1:Landroid/os/PersistableBundle;


# direct methods
.method public synthetic constructor <init>(Lcom/android/ranging/uwb/backend/internal/RangingDevice;Landroid/os/PersistableBundle;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$$ExternalSyntheticLambda5;->f$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    iput-object p2, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$$ExternalSyntheticLambda5;->f$1:Landroid/os/PersistableBundle;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$$ExternalSyntheticLambda5;->f$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice;

    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$$ExternalSyntheticLambda5;->f$1:Landroid/os/PersistableBundle;

    invoke-static {v0, p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->$r8$lambda$235XtB2J5EH3-jERvfcj8ZIi6HY(Lcom/android/ranging/uwb/backend/internal/RangingDevice;Landroid/os/PersistableBundle;)V

    return-void
.end method
