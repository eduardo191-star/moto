.class public final synthetic Lcom/android/server/scheduling/RebootReadinessManagerService$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field public final synthetic f$0:Lcom/android/server/scheduling/RebootReadinessManagerService;

.field public final synthetic f$1:Landroid/scheduling/IRequestRebootReadinessStatusListener;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/scheduling/RebootReadinessManagerService;Landroid/scheduling/IRequestRebootReadinessStatusListener;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/scheduling/RebootReadinessManagerService$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/scheduling/RebootReadinessManagerService;

    iput-object p2, p0, Lcom/android/server/scheduling/RebootReadinessManagerService$$ExternalSyntheticLambda5;->f$1:Landroid/scheduling/IRequestRebootReadinessStatusListener;

    return-void
.end method


# virtual methods
.method public final binderDied()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService$$ExternalSyntheticLambda5;->f$0:Lcom/android/server/scheduling/RebootReadinessManagerService;

    iget-object p0, p0, Lcom/android/server/scheduling/RebootReadinessManagerService$$ExternalSyntheticLambda5;->f$1:Landroid/scheduling/IRequestRebootReadinessStatusListener;

    invoke-static {v0, p0}, Lcom/android/server/scheduling/RebootReadinessManagerService;->$r8$lambda$OSkOLLy5YZMOT5O2q70NYqZlQW8(Lcom/android/server/scheduling/RebootReadinessManagerService;Landroid/scheduling/IRequestRebootReadinessStatusListener;)V

    return-void
.end method
