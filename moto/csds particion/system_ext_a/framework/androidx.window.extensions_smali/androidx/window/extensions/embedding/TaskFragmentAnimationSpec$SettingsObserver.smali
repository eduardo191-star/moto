.class Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec$SettingsObserver;
.super Landroid/database/ContentObserver;
.source "TaskFragmentAnimationSpec.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SettingsObserver"
.end annotation


# instance fields
.field final synthetic this$0:Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;


# direct methods
.method constructor <init>(Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;Landroid/os/Handler;)V
    .registers 3
    .param p2, "handler"    # Landroid/os/Handler;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 258
    iput-object p1, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec$SettingsObserver;->this$0:Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;

    .line 259
    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    .line 260
    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 4
    .param p1, "selfChange"    # Z

    .line 264
    iget-object v0, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec$SettingsObserver;->this$0:Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;

    iget-object v1, p0, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec$SettingsObserver;->this$0:Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;

    invoke-static {v1}, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;->-$$Nest$mgetTransitionAnimationScaleSetting(Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;)F

    move-result v1

    invoke-static {v0, v1}, Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;->-$$Nest$fputmTransitionAnimationScaleSetting(Landroidx/window/extensions/embedding/TaskFragmentAnimationSpec;F)V

    .line 265
    return-void
.end method
