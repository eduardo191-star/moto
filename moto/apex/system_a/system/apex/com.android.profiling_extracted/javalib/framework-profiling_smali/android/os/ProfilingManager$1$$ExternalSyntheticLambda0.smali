.class public final synthetic Landroid/os/ProfilingManager$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic blacklist f$0:Landroid/os/ProfilingManager$ProfilingRequestCallbackWrapper;

.field public final synthetic blacklist f$1:Z

.field public final synthetic blacklist f$2:I

.field public final synthetic blacklist f$3:Ljava/lang/String;

.field public final synthetic blacklist f$4:Ljava/lang/String;

.field public final synthetic blacklist f$5:Ljava/lang/String;


# direct methods
.method public synthetic constructor blacklist <init>(Landroid/os/ProfilingManager$ProfilingRequestCallbackWrapper;ZILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/os/ProfilingManager$1$$ExternalSyntheticLambda0;->f$0:Landroid/os/ProfilingManager$ProfilingRequestCallbackWrapper;

    iput-boolean p2, p0, Landroid/os/ProfilingManager$1$$ExternalSyntheticLambda0;->f$1:Z

    iput p3, p0, Landroid/os/ProfilingManager$1$$ExternalSyntheticLambda0;->f$2:I

    iput-object p4, p0, Landroid/os/ProfilingManager$1$$ExternalSyntheticLambda0;->f$3:Ljava/lang/String;

    iput-object p5, p0, Landroid/os/ProfilingManager$1$$ExternalSyntheticLambda0;->f$4:Ljava/lang/String;

    iput-object p6, p0, Landroid/os/ProfilingManager$1$$ExternalSyntheticLambda0;->f$5:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final whitelist test-api run()V
    .registers 7

    .line 0
    iget-object v0, p0, Landroid/os/ProfilingManager$1$$ExternalSyntheticLambda0;->f$0:Landroid/os/ProfilingManager$ProfilingRequestCallbackWrapper;

    iget-boolean v1, p0, Landroid/os/ProfilingManager$1$$ExternalSyntheticLambda0;->f$1:Z

    iget v2, p0, Landroid/os/ProfilingManager$1$$ExternalSyntheticLambda0;->f$2:I

    iget-object v3, p0, Landroid/os/ProfilingManager$1$$ExternalSyntheticLambda0;->f$3:Ljava/lang/String;

    iget-object v4, p0, Landroid/os/ProfilingManager$1$$ExternalSyntheticLambda0;->f$4:Ljava/lang/String;

    iget-object v5, p0, Landroid/os/ProfilingManager$1$$ExternalSyntheticLambda0;->f$5:Ljava/lang/String;

    invoke-static/range {v0 .. v5}, Landroid/os/ProfilingManager$1;->lambda$sendResult$0(Landroid/os/ProfilingManager$ProfilingRequestCallbackWrapper;ZILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
