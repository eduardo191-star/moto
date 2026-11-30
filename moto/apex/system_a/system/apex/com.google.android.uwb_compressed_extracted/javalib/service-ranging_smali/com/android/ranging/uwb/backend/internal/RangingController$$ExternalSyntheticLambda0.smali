.class public final synthetic Lcom/android/ranging/uwb/backend/internal/RangingController$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;

.field public final synthetic f$1:Lcom/android/ranging/uwb/backend/internal/UwbAddress;


# direct methods
.method public synthetic constructor <init>(Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;Lcom/android/ranging/uwb/backend/internal/UwbAddress;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingController$$ExternalSyntheticLambda0;->f$0:Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;

    iput-object p2, p0, Lcom/android/ranging/uwb/backend/internal/RangingController$$ExternalSyntheticLambda0;->f$1:Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingController$$ExternalSyntheticLambda0;->f$0:Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;

    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingController$$ExternalSyntheticLambda0;->f$1:Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    invoke-static {v0, p0}, Lcom/android/ranging/uwb/backend/internal/RangingController;->$r8$lambda$M3FWnEXxx1tA236FrTvuTJWQPPw(Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;Lcom/android/ranging/uwb/backend/internal/UwbAddress;)V

    return-void
.end method
