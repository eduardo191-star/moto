.class Lcom/android/server/sar/TempSarControl$1;
.super Ljava/lang/Object;
.source "TempSarControl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sar/TempSarControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/sar/TempSarControl;


# direct methods
.method constructor <init>(Lcom/android/server/sar/TempSarControl;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/sar/TempSarControl;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 76
    iput-object p1, p0, Lcom/android/server/sar/TempSarControl$1;->this$0:Lcom/android/server/sar/TempSarControl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 79
    invoke-static {}, Lcom/android/server/sar/TempSarControl;->-$$Nest$sfgetmGetTempCount()I

    move-result v0

    iget-object v1, p0, Lcom/android/server/sar/TempSarControl$1;->this$0:Lcom/android/server/sar/TempSarControl;

    invoke-static {v1}, Lcom/android/server/sar/TempSarControl;->-$$Nest$mgetTempMaxCount(Lcom/android/server/sar/TempSarControl;)I

    move-result v1

    if-lt v0, v1, :cond_23

    .line 80
    iget-object v0, p0, Lcom/android/server/sar/TempSarControl$1;->this$0:Lcom/android/server/sar/TempSarControl;

    invoke-static {v0}, Lcom/android/server/sar/TempSarControl;->-$$Nest$fgetmHandler(Lcom/android/server/sar/TempSarControl;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/sar/TempSarControl$1;->this$0:Lcom/android/server/sar/TempSarControl;

    iget-object v1, v1, Lcom/android/server/sar/TempSarControl;->mGetTempRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 81
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/android/server/sar/TempSarControl;->-$$Nest$sfputmGetTempCount(I)V

    .line 82
    iget-object v0, p0, Lcom/android/server/sar/TempSarControl$1;->this$0:Lcom/android/server/sar/TempSarControl;

    invoke-static {v0}, Lcom/android/server/sar/TempSarControl;->-$$Nest$mgetAvgTempAndReduceRf(Lcom/android/server/sar/TempSarControl;)V

    goto :goto_3e

    .line 84
    :cond_23
    iget-object v0, p0, Lcom/android/server/sar/TempSarControl$1;->this$0:Lcom/android/server/sar/TempSarControl;

    const-string v1, "/sys/class/thermal/thermal_zone11/temp"

    invoke-static {v0, v1}, Lcom/android/server/sar/TempSarControl;->-$$Nest$mreadTemp(Lcom/android/server/sar/TempSarControl;Ljava/lang/String;)I

    .line 85
    invoke-static {}, Lcom/android/server/sar/TempSarControl;->-$$Nest$sfgetmGetTempCount()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lcom/android/server/sar/TempSarControl;->-$$Nest$sfputmGetTempCount(I)V

    .line 86
    iget-object v0, p0, Lcom/android/server/sar/TempSarControl$1;->this$0:Lcom/android/server/sar/TempSarControl;

    invoke-static {v0}, Lcom/android/server/sar/TempSarControl;->-$$Nest$fgetmHandler(Lcom/android/server/sar/TempSarControl;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x7d0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 88
    :goto_3e
    return-void
.end method
