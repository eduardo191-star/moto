.class Lcom/mediatek/search/SearchEngineManagerService$BootCompletedReceiver$1;
.super Ljava/lang/Thread;
.source "SearchEngineManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/search/SearchEngineManagerService$BootCompletedReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mediatek/search/SearchEngineManagerService$BootCompletedReceiver;


# direct methods
.method constructor <init>(Lcom/mediatek/search/SearchEngineManagerService$BootCompletedReceiver;)V
    .registers 2
    .param p1, "this$1"    # Lcom/mediatek/search/SearchEngineManagerService$BootCompletedReceiver;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 124
    iput-object p1, p0, Lcom/mediatek/search/SearchEngineManagerService$BootCompletedReceiver$1;->this$1:Lcom/mediatek/search/SearchEngineManagerService$BootCompletedReceiver;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 127
    const/16 v0, 0xa

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 128
    iget-object v0, p0, Lcom/mediatek/search/SearchEngineManagerService$BootCompletedReceiver$1;->this$1:Lcom/mediatek/search/SearchEngineManagerService$BootCompletedReceiver;

    iget-object v0, v0, Lcom/mediatek/search/SearchEngineManagerService$BootCompletedReceiver;->this$0:Lcom/mediatek/search/SearchEngineManagerService;

    invoke-static {v0}, Lcom/mediatek/search/SearchEngineManagerService;->-$$Nest$fgetmLock(Lcom/mediatek/search/SearchEngineManagerService;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 129
    :try_start_e
    iget-object v1, p0, Lcom/mediatek/search/SearchEngineManagerService$BootCompletedReceiver$1;->this$1:Lcom/mediatek/search/SearchEngineManagerService$BootCompletedReceiver;

    iget-object v1, v1, Lcom/mediatek/search/SearchEngineManagerService$BootCompletedReceiver;->this$0:Lcom/mediatek/search/SearchEngineManagerService;

    invoke-static {v1}, Lcom/mediatek/search/SearchEngineManagerService;->-$$Nest$fgetisRegister(Lcom/mediatek/search/SearchEngineManagerService;)Z

    move-result v1

    if-eqz v1, :cond_50

    .line 130
    iget-object v1, p0, Lcom/mediatek/search/SearchEngineManagerService$BootCompletedReceiver$1;->this$1:Lcom/mediatek/search/SearchEngineManagerService$BootCompletedReceiver;

    iget-object v1, v1, Lcom/mediatek/search/SearchEngineManagerService$BootCompletedReceiver;->this$0:Lcom/mediatek/search/SearchEngineManagerService;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/mediatek/search/SearchEngineManagerService;->-$$Nest$fputisRegister(Lcom/mediatek/search/SearchEngineManagerService;Z)V

    .line 131
    iget-object v1, p0, Lcom/mediatek/search/SearchEngineManagerService$BootCompletedReceiver$1;->this$1:Lcom/mediatek/search/SearchEngineManagerService$BootCompletedReceiver;

    iget-object v1, v1, Lcom/mediatek/search/SearchEngineManagerService$BootCompletedReceiver;->this$0:Lcom/mediatek/search/SearchEngineManagerService;

    invoke-static {v1}, Lcom/mediatek/search/SearchEngineManagerService;->-$$Nest$fgetmContext(Lcom/mediatek/search/SearchEngineManagerService;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/search/SearchEngineManagerService$BootCompletedReceiver$1;->this$1:Lcom/mediatek/search/SearchEngineManagerService$BootCompletedReceiver;

    invoke-virtual {v1, v2}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 132
    iget-object v1, p0, Lcom/mediatek/search/SearchEngineManagerService$BootCompletedReceiver$1;->this$1:Lcom/mediatek/search/SearchEngineManagerService$BootCompletedReceiver;

    iget-object v1, v1, Lcom/mediatek/search/SearchEngineManagerService$BootCompletedReceiver;->this$0:Lcom/mediatek/search/SearchEngineManagerService;

    invoke-static {v1}, Lcom/mediatek/search/SearchEngineManagerService;->-$$Nest$minitSearchEngines(Lcom/mediatek/search/SearchEngineManagerService;)V

    .line 133
    iget-object v1, p0, Lcom/mediatek/search/SearchEngineManagerService$BootCompletedReceiver$1;->this$1:Lcom/mediatek/search/SearchEngineManagerService$BootCompletedReceiver;

    iget-object v1, v1, Lcom/mediatek/search/SearchEngineManagerService$BootCompletedReceiver;->this$0:Lcom/mediatek/search/SearchEngineManagerService;

    invoke-static {v1}, Lcom/mediatek/search/SearchEngineManagerService;->-$$Nest$fgetmContext(Lcom/mediatek/search/SearchEngineManagerService;)Landroid/content/Context;

    move-result-object v1

    new-instance v2, Lcom/mediatek/search/SearchEngineManagerService$LocaleChangeReceiver;

    iget-object v3, p0, Lcom/mediatek/search/SearchEngineManagerService$BootCompletedReceiver$1;->this$1:Lcom/mediatek/search/SearchEngineManagerService$BootCompletedReceiver;

    iget-object v3, v3, Lcom/mediatek/search/SearchEngineManagerService$BootCompletedReceiver;->this$0:Lcom/mediatek/search/SearchEngineManagerService;

    const/4 v4, 0x0

    invoke-direct {v2, v3, v4}, Lcom/mediatek/search/SearchEngineManagerService$LocaleChangeReceiver;-><init>(Lcom/mediatek/search/SearchEngineManagerService;Lcom/mediatek/search/SearchEngineManagerService$LocaleChangeReceiver-IA;)V

    new-instance v3, Landroid/content/IntentFilter;

    const-string v4, "android.intent.action.LOCALE_CHANGED"

    invoke-direct {v3, v4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 136
    :cond_50
    monitor-exit v0

    .line 137
    return-void

    .line 136
    :catchall_52
    move-exception v1

    monitor-exit v0
    :try_end_54
    .catchall {:try_start_e .. :try_end_54} :catchall_52

    throw v1
.end method
