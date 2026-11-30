.class Lcom/android/server/perf/TnRamBoostManager$BackgroundHandler;
.super Landroid/os/Handler;
.source "TnRamBoostManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/perf/TnRamBoostManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "BackgroundHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/perf/TnRamBoostManager;


# direct methods
.method public constructor <init>(Lcom/android/server/perf/TnRamBoostManager;Landroid/os/Looper;)V
    .registers 3
    .param p2, "looper"    # Landroid/os/Looper;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 418
    iput-object p1, p0, Lcom/android/server/perf/TnRamBoostManager$BackgroundHandler;->this$0:Lcom/android/server/perf/TnRamBoostManager;

    .line 419
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 420
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 8
    .param p1, "msg"    # Landroid/os/Message;

    .line 424
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x4

    packed-switch v0, :pswitch_data_6c

    goto :goto_6b

    .line 453
    :pswitch_7
    iget-object v0, p0, Lcom/android/server/perf/TnRamBoostManager$BackgroundHandler;->this$0:Lcom/android/server/perf/TnRamBoostManager;

    invoke-static {v0}, Lcom/android/server/perf/TnRamBoostManager;->-$$Nest$mcalculateAIValue(Lcom/android/server/perf/TnRamBoostManager;)V

    goto :goto_6b

    .line 447
    :pswitch_d
    iget-object v0, p0, Lcom/android/server/perf/TnRamBoostManager$BackgroundHandler;->this$0:Lcom/android/server/perf/TnRamBoostManager;

    invoke-static {v0}, Lcom/android/server/perf/TnRamBoostManager;->-$$Nest$mgetThirdAppCount(Lcom/android/server/perf/TnRamBoostManager;)V

    .line 448
    iget-object v0, p0, Lcom/android/server/perf/TnRamBoostManager$BackgroundHandler;->this$0:Lcom/android/server/perf/TnRamBoostManager;

    invoke-static {v0}, Lcom/android/server/perf/TnRamBoostManager;->-$$Nest$fgetmBgHandler(Lcom/android/server/perf/TnRamBoostManager;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-nez v0, :cond_6b

    .line 449
    iget-object v0, p0, Lcom/android/server/perf/TnRamBoostManager$BackgroundHandler;->this$0:Lcom/android/server/perf/TnRamBoostManager;

    invoke-static {v0}, Lcom/android/server/perf/TnRamBoostManager;->-$$Nest$fgetmBgHandler(Lcom/android/server/perf/TnRamBoostManager;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_6b

    .line 441
    :pswitch_28
    iget-object v0, p0, Lcom/android/server/perf/TnRamBoostManager$BackgroundHandler;->this$0:Lcom/android/server/perf/TnRamBoostManager;

    invoke-static {v0}, Lcom/android/server/perf/TnRamBoostManager;->-$$Nest$mgetRebootAvailMem(Lcom/android/server/perf/TnRamBoostManager;)V

    .line 442
    iget-object v0, p0, Lcom/android/server/perf/TnRamBoostManager$BackgroundHandler;->this$0:Lcom/android/server/perf/TnRamBoostManager;

    invoke-static {v0}, Lcom/android/server/perf/TnRamBoostManager;->-$$Nest$fgetmBgHandler(Lcom/android/server/perf/TnRamBoostManager;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-nez v0, :cond_6b

    .line 443
    iget-object v0, p0, Lcom/android/server/perf/TnRamBoostManager$BackgroundHandler;->this$0:Lcom/android/server/perf/TnRamBoostManager;

    invoke-static {v0}, Lcom/android/server/perf/TnRamBoostManager;->-$$Nest$fgetmBgHandler(Lcom/android/server/perf/TnRamBoostManager;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_6b

    .line 431
    :pswitch_43
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 432
    .local v0, "now":J
    iget-object v2, p0, Lcom/android/server/perf/TnRamBoostManager$BackgroundHandler;->this$0:Lcom/android/server/perf/TnRamBoostManager;

    invoke-static {v2}, Lcom/android/server/perf/TnRamBoostManager;->-$$Nest$fgetmLastTouchTime(Lcom/android/server/perf/TnRamBoostManager;)J

    move-result-wide v2

    const-wide/16 v4, 0x2ee0

    add-long/2addr v2, v4

    .line 433
    .local v2, "resetTime":J
    cmp-long v4, v2, v0

    if-gez v4, :cond_60

    .line 434
    iget-object v4, p0, Lcom/android/server/perf/TnRamBoostManager$BackgroundHandler;->this$0:Lcom/android/server/perf/TnRamBoostManager;

    const/4 v5, 0x0

    invoke-static {v4, v5}, Lcom/android/server/perf/TnRamBoostManager;->-$$Nest$fputmIsTouching(Lcom/android/server/perf/TnRamBoostManager;Z)V

    .line 435
    iget-object v4, p0, Lcom/android/server/perf/TnRamBoostManager$BackgroundHandler;->this$0:Lcom/android/server/perf/TnRamBoostManager;

    invoke-static {v4}, Lcom/android/server/perf/TnRamBoostManager;->-$$Nest$mupdateMotoSwapState(Lcom/android/server/perf/TnRamBoostManager;)V

    goto :goto_6b

    .line 437
    :cond_60
    iget-object v4, p0, Lcom/android/server/perf/TnRamBoostManager$BackgroundHandler;->this$0:Lcom/android/server/perf/TnRamBoostManager;

    invoke-static {v4}, Lcom/android/server/perf/TnRamBoostManager;->-$$Nest$fgetmBgHandler(Lcom/android/server/perf/TnRamBoostManager;)Landroid/os/Handler;

    move-result-object v4

    const/4 v5, 0x1

    invoke-virtual {v4, v5, v2, v3}, Landroid/os/Handler;->sendEmptyMessageAtTime(IJ)Z

    .line 439
    nop

    .line 456
    .end local v0    # "now":J
    .end local v2    # "resetTime":J
    :cond_6b
    :goto_6b
    return-void

    :pswitch_data_6c
    .packed-switch 0x1
        :pswitch_43
        :pswitch_28
        :pswitch_d
        :pswitch_7
    .end packed-switch
.end method
