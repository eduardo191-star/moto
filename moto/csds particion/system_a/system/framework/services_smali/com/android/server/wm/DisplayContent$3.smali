.class Lcom/android/server/wm/DisplayContent$3;
.super Ljava/lang/Object;
.source "DisplayContent.java"

# interfaces
.implements Ljava/util/function/Predicate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/wm/DisplayContent;->findScrollCaptureTargetWindow(Lcom/android/server/wm/WindowState;I)Lcom/android/server/wm/WindowState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Predicate<",
        "Lcom/android/server/wm/WindowState;",
        ">;"
    }
.end annotation


# instance fields
.field behindTopWindow:Z

.field final synthetic this$0:Lcom/android/server/wm/DisplayContent;

.field final synthetic val$searchBehind:Lcom/android/server/wm/WindowState;

.field final synthetic val$taskId:I


# direct methods
.method constructor <init>(Lcom/android/server/wm/DisplayContent;Lcom/android/server/wm/WindowState;I)V
    .registers 4
    .param p1, "this$0"    # Lcom/android/server/wm/DisplayContent;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 6735
    iput-object p1, p0, Lcom/android/server/wm/DisplayContent$3;->this$0:Lcom/android/server/wm/DisplayContent;

    iput-object p2, p0, Lcom/android/server/wm/DisplayContent$3;->val$searchBehind:Lcom/android/server/wm/WindowState;

    iput p3, p0, Lcom/android/server/wm/DisplayContent$3;->val$taskId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6736
    iget-object p2, p0, Lcom/android/server/wm/DisplayContent$3;->val$searchBehind:Lcom/android/server/wm/WindowState;

    if-nez p2, :cond_f

    const/4 p2, 0x1

    goto :goto_10

    :cond_f
    const/4 p2, 0x0

    :goto_10
    iput-boolean p2, p0, Lcom/android/server/wm/DisplayContent$3;->behindTopWindow:Z

    return-void
.end method


# virtual methods
.method public test(Lcom/android/server/wm/WindowState;)Z
    .registers 6
    .param p1, "nextWindow"    # Lcom/android/server/wm/WindowState;

    .line 6740
    iget-boolean v0, p0, Lcom/android/server/wm/DisplayContent$3;->behindTopWindow:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_d

    .line 6741
    iget-object v0, p0, Lcom/android/server/wm/DisplayContent$3;->val$searchBehind:Lcom/android/server/wm/WindowState;

    if-ne p1, v0, :cond_c

    .line 6742
    iput-boolean v1, p0, Lcom/android/server/wm/DisplayContent$3;->behindTopWindow:Z

    .line 6744
    :cond_c
    return v2

    .line 6746
    :cond_d
    iget v0, p0, Lcom/android/server/wm/DisplayContent$3;->val$taskId:I

    const/4 v3, -0x1

    if-ne v0, v3, :cond_19

    .line 6747
    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->canReceiveKeys()Z

    move-result v0

    if-nez v0, :cond_28

    .line 6748
    return v2

    .line 6751
    :cond_19
    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->getTask()Lcom/android/server/wm/Task;

    move-result-object v0

    .line 6752
    .local v0, "task":Lcom/android/server/wm/Task;
    if-eqz v0, :cond_27

    iget v3, p0, Lcom/android/server/wm/DisplayContent$3;->val$taskId:I

    invoke-virtual {v0, v3}, Lcom/android/server/wm/Task;->isTaskId(I)Z

    move-result v3

    if-nez v3, :cond_28

    :cond_27
    goto :goto_30

    .line 6756
    .end local v0    # "task":Lcom/android/server/wm/Task;
    :cond_28
    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->isSecureLocked()Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 6757
    return v2

    .line 6759
    :cond_2f
    return v1

    .line 6753
    .restart local v0    # "task":Lcom/android/server/wm/Task;
    :goto_30
    return v2
.end method

.method public bridge synthetic test(Ljava/lang/Object;)Z
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 6735
    check-cast p1, Lcom/android/server/wm/WindowState;

    invoke-virtual {p0, p1}, Lcom/android/server/wm/DisplayContent$3;->test(Lcom/android/server/wm/WindowState;)Z

    move-result p1

    return p1
.end method
