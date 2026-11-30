.class Lcom/android/server/gesture/TnGestureLauncherServiceEx$2;
.super Landroid/content/BroadcastReceiver;
.source "TnGestureLauncherServiceEx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/gesture/TnGestureLauncherServiceEx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;


# direct methods
.method constructor <init>(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/gesture/TnGestureLauncherServiceEx;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 516
    iput-object p1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$2;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 519
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 520
    .local v0, "action":Ljava/lang/String;
    const-string v1, "Receive click notification"

    const-string v2, "TnGestureLauncherServiceEx"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 521
    const-string v1, "CLOSE_TORCH_ACTION"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_34

    iget-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$2;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v1}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmTorchOn(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Z

    move-result v1

    if-eqz v1, :cond_34

    .line 522
    const-string v1, "click notification disable torch"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 523
    iget-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$2;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->handleTorchGesture(Z)Z

    move-result v1

    if-eqz v1, :cond_34

    .line 524
    iget-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$2;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-static {v1}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fgetmMetricsLogger(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)Lcom/android/internal/logging/MetricsLogger;

    move-result-object v1

    const/16 v2, 0x6d7

    invoke-virtual {v1, v2}, Lcom/android/internal/logging/MetricsLogger;->action(I)V

    .line 527
    :cond_34
    return-void
.end method
