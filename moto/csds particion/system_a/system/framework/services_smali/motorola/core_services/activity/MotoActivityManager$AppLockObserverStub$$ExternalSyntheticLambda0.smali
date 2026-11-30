.class public final synthetic Lmotorola/core_services/activity/MotoActivityManager$AppLockObserverStub$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lmotorola/core_services/activity/MotoActivityManager$OnAppLockStateChangeListener;

.field public final synthetic f$1:Landroid/os/Bundle;


# direct methods
.method public synthetic constructor <init>(Lmotorola/core_services/activity/MotoActivityManager$OnAppLockStateChangeListener;Landroid/os/Bundle;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmotorola/core_services/activity/MotoActivityManager$AppLockObserverStub$$ExternalSyntheticLambda0;->f$0:Lmotorola/core_services/activity/MotoActivityManager$OnAppLockStateChangeListener;

    iput-object p2, p0, Lmotorola/core_services/activity/MotoActivityManager$AppLockObserverStub$$ExternalSyntheticLambda0;->f$1:Landroid/os/Bundle;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lmotorola/core_services/activity/MotoActivityManager$AppLockObserverStub$$ExternalSyntheticLambda0;->f$0:Lmotorola/core_services/activity/MotoActivityManager$OnAppLockStateChangeListener;

    iget-object v1, p0, Lmotorola/core_services/activity/MotoActivityManager$AppLockObserverStub$$ExternalSyntheticLambda0;->f$1:Landroid/os/Bundle;

    invoke-static {v0, v1}, Lmotorola/core_services/activity/MotoActivityManager$AppLockObserverStub;->$r8$lambda$-T4VGiw0Drnkv-uRlgIGxdv-W8E(Lmotorola/core_services/activity/MotoActivityManager$OnAppLockStateChangeListener;Landroid/os/Bundle;)V

    return-void
.end method
