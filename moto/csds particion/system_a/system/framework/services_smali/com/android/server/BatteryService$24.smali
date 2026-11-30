.class Lcom/android/server/BatteryService$24;
.super Ljava/util/TimerTask;
.source "BatteryService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/BatteryService;->scheduleShutDownCountDownTask(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field messageContent:Ljava/lang/String;

.field final synthetic this$0:Lcom/android/server/BatteryService;

.field final synthetic val$messageId:I


# direct methods
.method constructor <init>(Lcom/android/server/BatteryService;I)V
    .registers 4
    .param p1, "this$0"    # Lcom/android/server/BatteryService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 2766
    iput-object p1, p0, Lcom/android/server/BatteryService$24;->this$0:Lcom/android/server/BatteryService;

    iput p2, p0, Lcom/android/server/BatteryService$24;->val$messageId:I

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    .line 2767
    iget-object p2, p0, Lcom/android/server/BatteryService$24;->this$0:Lcom/android/server/BatteryService;

    invoke-static {p2}, Lcom/android/server/BatteryService;->-$$Nest$fgetmContext(Lcom/android/server/BatteryService;)Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    iget v0, p0, Lcom/android/server/BatteryService$24;->val$messageId:I

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/BatteryService$24;->messageContent:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 2769
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    .line 2770
    .local v0, "msg":Landroid/os/Message;
    iget-object v1, p0, Lcom/android/server/BatteryService$24;->this$0:Lcom/android/server/BatteryService;

    iget v1, v1, Lcom/android/server/BatteryService;->CountDown:I

    if-lez v1, :cond_43

    .line 2771
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "count down :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/BatteryService$24;->this$0:Lcom/android/server/BatteryService;

    iget v2, v2, Lcom/android/server/BatteryService;->CountDown:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BatteryTempWarn"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2772
    iget-object v1, p0, Lcom/android/server/BatteryService$24;->this$0:Lcom/android/server/BatteryService;

    iget v2, v1, Lcom/android/server/BatteryService;->CountDown:I

    add-int/lit8 v2, v2, -0x1

    iput v2, v1, Lcom/android/server/BatteryService;->CountDown:I

    .line 2773
    const/4 v1, 0x3

    iput v1, v0, Landroid/os/Message;->what:I

    .line 2774
    iget-object v1, p0, Lcom/android/server/BatteryService$24;->messageContent:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/server/BatteryService$24;->this$0:Lcom/android/server/BatteryService;

    iget v2, v2, Lcom/android/server/BatteryService;->CountDown:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\\d+"

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    goto :goto_4f

    .line 2776
    :cond_43
    const/4 v1, 0x4

    iput v1, v0, Landroid/os/Message;->what:I

    .line 2777
    iget-object v1, p0, Lcom/android/server/BatteryService$24;->this$0:Lcom/android/server/BatteryService;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v1, v2, v3}, Lcom/android/server/BatteryService;->-$$Nest$fputmLsetBatteryTempWarnTime(Lcom/android/server/BatteryService;J)V

    .line 2779
    :goto_4f
    iget-object v1, p0, Lcom/android/server/BatteryService$24;->this$0:Lcom/android/server/BatteryService;

    invoke-static {v1}, Lcom/android/server/BatteryService;->-$$Nest$fgetmBatteryHandler(Lcom/android/server/BatteryService;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 2780
    return-void
.end method
