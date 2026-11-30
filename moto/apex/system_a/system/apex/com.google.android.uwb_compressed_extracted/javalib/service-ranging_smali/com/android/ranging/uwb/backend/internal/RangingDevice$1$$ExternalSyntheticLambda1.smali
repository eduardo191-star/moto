.class public final synthetic Lcom/android/ranging/uwb/backend/internal/RangingDevice$1$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;

.field public final synthetic f$1:Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;

.field public final synthetic f$2:Lcom/android/ranging/uwb/backend/internal/UwbDevice;


# direct methods
.method public synthetic constructor <init>(Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;Lcom/android/ranging/uwb/backend/internal/UwbDevice;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1$$ExternalSyntheticLambda1;->f$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;

    iput-object p2, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1$$ExternalSyntheticLambda1;->f$1:Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;

    iput-object p3, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1$$ExternalSyntheticLambda1;->f$2:Lcom/android/ranging/uwb/backend/internal/UwbDevice;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1$$ExternalSyntheticLambda1;->f$0:Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;

    iget-object v1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1$$ExternalSyntheticLambda1;->f$1:Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;

    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1$$ExternalSyntheticLambda1;->f$2:Lcom/android/ranging/uwb/backend/internal/UwbDevice;

    invoke-static {v0, v1, p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;->$r8$lambda$T1oGyk7l3aw3jx653uKSFNIaoI8(Lcom/android/ranging/uwb/backend/internal/RangingDevice$1;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;Lcom/android/ranging/uwb/backend/internal/UwbDevice;)V

    return-void
.end method
