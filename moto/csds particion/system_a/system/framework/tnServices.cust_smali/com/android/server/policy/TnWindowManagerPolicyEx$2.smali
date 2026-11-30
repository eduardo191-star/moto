.class Lcom/android/server/policy/TnWindowManagerPolicyEx$2;
.super Ljava/lang/Object;
.source "TnWindowManagerPolicyEx.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/policy/TnWindowManagerPolicyEx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/policy/TnWindowManagerPolicyEx;


# direct methods
.method constructor <init>(Lcom/android/server/policy/TnWindowManagerPolicyEx;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/policy/TnWindowManagerPolicyEx;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 105
    iput-object p1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx$2;->this$0:Lcom/android/server/policy/TnWindowManagerPolicyEx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 108
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx$2;->this$0:Lcom/android/server/policy/TnWindowManagerPolicyEx;

    invoke-static {v0}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->-$$Nest$misMusicActive(Lcom/android/server/policy/TnWindowManagerPolicyEx;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 109
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx$2;->this$0:Lcom/android/server/policy/TnWindowManagerPolicyEx;

    invoke-static {v0}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->-$$Nest$fgetmHandler(Lcom/android/server/policy/TnWindowManagerPolicyEx;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx$2;->this$0:Lcom/android/server/policy/TnWindowManagerPolicyEx;

    invoke-static {v1}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->-$$Nest$fgetmRunnableNext(Lcom/android/server/policy/TnWindowManagerPolicyEx;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 110
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx$2;->this$0:Lcom/android/server/policy/TnWindowManagerPolicyEx;

    invoke-static {v0}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->-$$Nest$mprevious(Lcom/android/server/policy/TnWindowManagerPolicyEx;)V

    .line 111
    iget-object v0, p0, Lcom/android/server/policy/TnWindowManagerPolicyEx$2;->this$0:Lcom/android/server/policy/TnWindowManagerPolicyEx;

    invoke-static {v0}, Lcom/android/server/policy/TnWindowManagerPolicyEx;->-$$Nest$mvibrate(Lcom/android/server/policy/TnWindowManagerPolicyEx;)V

    .line 113
    :cond_21
    return-void
.end method
