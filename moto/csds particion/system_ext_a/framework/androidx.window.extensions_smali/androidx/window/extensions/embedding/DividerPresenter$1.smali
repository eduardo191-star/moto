.class Landroidx/window/extensions/embedding/DividerPresenter$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "DividerPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroidx/window/extensions/embedding/DividerPresenter;->getFlingAnimator(II)Landroid/animation/ValueAnimator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroidx/window/extensions/embedding/DividerPresenter;


# direct methods
.method constructor <init>(Landroidx/window/extensions/embedding/DividerPresenter;)V
    .registers 2
    .param p1, "this$0"    # Landroidx/window/extensions/embedding/DividerPresenter;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 616
    iput-object p1, p0, Landroidx/window/extensions/embedding/DividerPresenter$1;->this$0:Landroidx/window/extensions/embedding/DividerPresenter;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .registers 4
    .param p1, "animation"    # Landroid/animation/Animator;

    .line 626
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$1;->this$0:Landroidx/window/extensions/embedding/DividerPresenter;

    invoke-static {v0}, Landroidx/window/extensions/embedding/DividerPresenter;->-$$Nest$fgetmLock(Landroidx/window/extensions/embedding/DividerPresenter;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 627
    :try_start_7
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter$1;->this$0:Landroidx/window/extensions/embedding/DividerPresenter;

    invoke-static {v1}, Landroidx/window/extensions/embedding/DividerPresenter;->-$$Nest$monDraggingEnd(Landroidx/window/extensions/embedding/DividerPresenter;)V

    .line 628
    monitor-exit v0

    .line 629
    return-void

    .line 628
    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_7 .. :try_end_10} :catchall_e

    throw v1
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 4
    .param p1, "animation"    # Landroid/animation/Animator;

    .line 619
    iget-object v0, p0, Landroidx/window/extensions/embedding/DividerPresenter$1;->this$0:Landroidx/window/extensions/embedding/DividerPresenter;

    invoke-static {v0}, Landroidx/window/extensions/embedding/DividerPresenter;->-$$Nest$fgetmLock(Landroidx/window/extensions/embedding/DividerPresenter;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 620
    :try_start_7
    iget-object v1, p0, Landroidx/window/extensions/embedding/DividerPresenter$1;->this$0:Landroidx/window/extensions/embedding/DividerPresenter;

    invoke-static {v1}, Landroidx/window/extensions/embedding/DividerPresenter;->-$$Nest$monDraggingEnd(Landroidx/window/extensions/embedding/DividerPresenter;)V

    .line 621
    monitor-exit v0

    .line 622
    return-void

    .line 621
    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_7 .. :try_end_10} :catchall_e

    throw v1
.end method
