.class Lcom/android/server/perf/TnRamBoostManager$3;
.super Landroid/content/BroadcastReceiver;
.source "TnRamBoostManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/perf/TnRamBoostManager;->bootCompleted()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/perf/TnRamBoostManager;


# direct methods
.method constructor <init>(Lcom/android/server/perf/TnRamBoostManager;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/perf/TnRamBoostManager;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 213
    iput-object p1, p0, Lcom/android/server/perf/TnRamBoostManager$3;->this$0:Lcom/android/server/perf/TnRamBoostManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 216
    const-string v0, "TnRamBoostManager"

    const-string v1, "PACKAGE change"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 217
    iget-object v0, p0, Lcom/android/server/perf/TnRamBoostManager$3;->this$0:Lcom/android/server/perf/TnRamBoostManager;

    invoke-static {v0}, Lcom/android/server/perf/TnRamBoostManager;->-$$Nest$fgetmBgHandler(Lcom/android/server/perf/TnRamBoostManager;)Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 218
    iget-object v0, p0, Lcom/android/server/perf/TnRamBoostManager$3;->this$0:Lcom/android/server/perf/TnRamBoostManager;

    invoke-static {v0}, Lcom/android/server/perf/TnRamBoostManager;->-$$Nest$fgetmBgHandler(Lcom/android/server/perf/TnRamBoostManager;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 220
    :cond_1d
    iget-object v0, p0, Lcom/android/server/perf/TnRamBoostManager$3;->this$0:Lcom/android/server/perf/TnRamBoostManager;

    invoke-static {v0}, Lcom/android/server/perf/TnRamBoostManager;->-$$Nest$fgetmBgHandler(Lcom/android/server/perf/TnRamBoostManager;)Landroid/os/Handler;

    move-result-object v0

    const-wide/32 v2, 0xea60

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 221
    return-void
.end method
