.class Lcom/android/server/BatteryService$25;
.super Ljava/util/TimerTask;
.source "BatteryService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/BatteryService;->scheduleShutDownDialogTask(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/BatteryService;


# direct methods
.method constructor <init>(Lcom/android/server/BatteryService;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/BatteryService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2802
    iput-object p1, p0, Lcom/android/server/BatteryService$25;->this$0:Lcom/android/server/BatteryService;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 2804
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    .line 2805
    .local v0, "msg":Landroid/os/Message;
    iget-object v1, p0, Lcom/android/server/BatteryService$25;->this$0:Lcom/android/server/BatteryService;

    iget v1, v1, Lcom/android/server/BatteryService;->CountDown:I

    if-lez v1, :cond_2e

    .line 2806
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "dialog dialog down :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/BatteryService$25;->this$0:Lcom/android/server/BatteryService;

    iget v2, v2, Lcom/android/server/BatteryService;->CountDown:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "BatteryTempWarn"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2807
    iget-object v1, p0, Lcom/android/server/BatteryService$25;->this$0:Lcom/android/server/BatteryService;

    iget v2, v1, Lcom/android/server/BatteryService;->CountDown:I

    add-int/lit8 v2, v2, -0x1

    iput v2, v1, Lcom/android/server/BatteryService;->CountDown:I

    goto :goto_34

    .line 2809
    :cond_2e
    iget-object v1, p0, Lcom/android/server/BatteryService$25;->this$0:Lcom/android/server/BatteryService;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/android/server/BatteryService;->-$$Nest$mcancelBatteryTempWarn(Lcom/android/server/BatteryService;Z)V

    .line 2811
    :goto_34
    return-void
.end method
