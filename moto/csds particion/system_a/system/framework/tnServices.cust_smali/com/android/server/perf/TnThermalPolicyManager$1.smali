.class Lcom/android/server/perf/TnThermalPolicyManager$1;
.super Landroid/content/BroadcastReceiver;
.source "TnThermalPolicyManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/perf/TnThermalPolicyManager;->onSystemReady()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/perf/TnThermalPolicyManager;


# direct methods
.method constructor <init>(Lcom/android/server/perf/TnThermalPolicyManager;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/perf/TnThermalPolicyManager;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 118
    iput-object p1, p0, Lcom/android/server/perf/TnThermalPolicyManager$1;->this$0:Lcom/android/server/perf/TnThermalPolicyManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 121
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 122
    .local v0, "action":Ljava/lang/String;
    invoke-static {}, Lcom/android/server/perf/TnThermalPolicyManager;->-$$Nest$sfgetDEBUG()Z

    move-result v1

    if-eqz v1, :cond_22

    .line 123
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Check screen_state:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TnThermalPolicyManager"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 125
    :cond_22
    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_56

    .line 126
    iget-object v1, p0, Lcom/android/server/perf/TnThermalPolicyManager$1;->this$0:Lcom/android/server/perf/TnThermalPolicyManager;

    invoke-static {v1}, Lcom/android/server/perf/TnThermalPolicyManager;->-$$Nest$fgetmIsScreenOff(Lcom/android/server/perf/TnThermalPolicyManager;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 127
    iget-object v1, p0, Lcom/android/server/perf/TnThermalPolicyManager$1;->this$0:Lcom/android/server/perf/TnThermalPolicyManager;

    invoke-static {v1}, Lcom/android/server/perf/TnThermalPolicyManager;->-$$Nest$fgetmBgHandler(Lcom/android/server/perf/TnThermalPolicyManager;)Landroid/os/Handler;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/perf/TnThermalPolicyManager$1;->this$0:Lcom/android/server/perf/TnThermalPolicyManager;

    invoke-static {v2}, Lcom/android/server/perf/TnThermalPolicyManager;->-$$Nest$fgetmScreenOffRunnalbe(Lcom/android/server/perf/TnThermalPolicyManager;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result v1

    if-eqz v1, :cond_79

    .line 128
    iget-object v1, p0, Lcom/android/server/perf/TnThermalPolicyManager$1;->this$0:Lcom/android/server/perf/TnThermalPolicyManager;

    invoke-static {v1}, Lcom/android/server/perf/TnThermalPolicyManager;->-$$Nest$fgetmBgHandler(Lcom/android/server/perf/TnThermalPolicyManager;)Landroid/os/Handler;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/perf/TnThermalPolicyManager$1;->this$0:Lcom/android/server/perf/TnThermalPolicyManager;

    invoke-static {v2}, Lcom/android/server/perf/TnThermalPolicyManager;->-$$Nest$fgetmScreenOffRunnalbe(Lcom/android/server/perf/TnThermalPolicyManager;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    goto :goto_79

    .line 130
    :cond_56
    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_79

    .line 131
    iget-object v1, p0, Lcom/android/server/perf/TnThermalPolicyManager$1;->this$0:Lcom/android/server/perf/TnThermalPolicyManager;

    invoke-static {v1}, Lcom/android/server/perf/TnThermalPolicyManager;->-$$Nest$fgetmIsScreenOff(Lcom/android/server/perf/TnThermalPolicyManager;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 132
    iget-object v1, p0, Lcom/android/server/perf/TnThermalPolicyManager$1;->this$0:Lcom/android/server/perf/TnThermalPolicyManager;

    invoke-static {v1}, Lcom/android/server/perf/TnThermalPolicyManager;->-$$Nest$fgetmBgHandler(Lcom/android/server/perf/TnThermalPolicyManager;)Landroid/os/Handler;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/perf/TnThermalPolicyManager$1;->this$0:Lcom/android/server/perf/TnThermalPolicyManager;

    invoke-static {v2}, Lcom/android/server/perf/TnThermalPolicyManager;->-$$Nest$fgetmScreenOffRunnalbe(Lcom/android/server/perf/TnThermalPolicyManager;)Ljava/lang/Runnable;

    move-result-object v2

    const-wide/16 v3, 0x7d0

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 134
    :cond_79
    :goto_79
    return-void
.end method
