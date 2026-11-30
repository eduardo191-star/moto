.class public final synthetic Lcom/android/server/scheduling/RebootReadinessManagerService$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/os/RemoteCallback$OnResultListener;


# instance fields
.field public final synthetic f$0:Lcom/android/server/scheduling/RebootReadinessManagerService;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:Landroid/scheduling/IRequestRebootReadinessStatusListener;

.field public final synthetic f$3:Ljava/util/List;

.field public final synthetic f$4:Ljava/util/concurrent/CountDownLatch;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/scheduling/RebootReadinessManagerService;Ljava/util/List;Landroid/scheduling/IRequestRebootReadinessStatusListener;Ljava/util/List;Ljava/util/concurrent/CountDownLatch;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/scheduling/RebootReadinessManagerService;

    iput-object p2, p0, Lcom/android/server/scheduling/RebootReadinessManagerService$$ExternalSyntheticLambda4;->f$1:Ljava/util/List;

    iput-object p3, p0, Lcom/android/server/scheduling/RebootReadinessManagerService$$ExternalSyntheticLambda4;->f$2:Landroid/scheduling/IRequestRebootReadinessStatusListener;

    iput-object p4, p0, Lcom/android/server/scheduling/RebootReadinessManagerService$$ExternalSyntheticLambda4;->f$3:Ljava/util/List;

    iput-object p5, p0, Lcom/android/server/scheduling/RebootReadinessManagerService$$ExternalSyntheticLambda4;->f$4:Ljava/util/concurrent/CountDownLatch;

    return-void
.end method


# virtual methods
.method public final onResult(Landroid/os/Bundle;)V
    .registers 8

    .line 0
    iget-object v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/scheduling/RebootReadinessManagerService;

    iget-object v1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService$$ExternalSyntheticLambda4;->f$1:Ljava/util/List;

    iget-object v2, p0, Lcom/android/server/scheduling/RebootReadinessManagerService$$ExternalSyntheticLambda4;->f$2:Landroid/scheduling/IRequestRebootReadinessStatusListener;

    iget-object v3, p0, Lcom/android/server/scheduling/RebootReadinessManagerService$$ExternalSyntheticLambda4;->f$3:Ljava/util/List;

    iget-object v4, p0, Lcom/android/server/scheduling/RebootReadinessManagerService$$ExternalSyntheticLambda4;->f$4:Ljava/util/concurrent/CountDownLatch;

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/android/server/scheduling/RebootReadinessManagerService;->$r8$lambda$4ckce_1AopXAd_a_iTC4K66Oq6E(Lcom/android/server/scheduling/RebootReadinessManagerService;Ljava/util/List;Landroid/scheduling/IRequestRebootReadinessStatusListener;Ljava/util/List;Ljava/util/concurrent/CountDownLatch;Landroid/os/Bundle;)V

    return-void
.end method
