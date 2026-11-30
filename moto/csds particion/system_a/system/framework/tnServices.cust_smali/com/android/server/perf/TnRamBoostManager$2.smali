.class Lcom/android/server/perf/TnRamBoostManager$2;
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

    .line 197
    iput-object p1, p0, Lcom/android/server/perf/TnRamBoostManager$2;->this$0:Lcom/android/server/perf/TnRamBoostManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 200
    iget-object v0, p0, Lcom/android/server/perf/TnRamBoostManager$2;->this$0:Lcom/android/server/perf/TnRamBoostManager;

    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    invoke-static {v0, v1}, Lcom/android/server/perf/TnRamBoostManager;->-$$Nest$fputmIsScreenOff(Lcom/android/server/perf/TnRamBoostManager;Z)V

    .line 201
    iget-object v0, p0, Lcom/android/server/perf/TnRamBoostManager$2;->this$0:Lcom/android/server/perf/TnRamBoostManager;

    invoke-static {v0}, Lcom/android/server/perf/TnRamBoostManager;->-$$Nest$mupdateMotoSwapState(Lcom/android/server/perf/TnRamBoostManager;)V

    .line 202
    return-void
.end method
