.class Lcom/android/server/power/batterysaver/BatterySaverStateMachine$2;
.super Landroid/content/BroadcastReceiver;
.source "BatterySaverStateMachine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/power/batterysaver/BatterySaverStateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/power/batterysaver/BatterySaverStateMachine;


# direct methods
.method constructor <init>(Lcom/android/server/power/batterysaver/BatterySaverStateMachine;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/power/batterysaver/BatterySaverStateMachine;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1270
    iput-object p1, p0, Lcom/android/server/power/batterysaver/BatterySaverStateMachine$2;->this$0:Lcom/android/server/power/batterysaver/BatterySaverStateMachine;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 13
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;
    .annotation build Landroid/annotation/TargetApi;
        value = 0x9
    .end annotation

    .line 1274
    if-nez p2, :cond_3

    return-void

    .line 1275
    :cond_3
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 1276
    .local v0, "action":Ljava/lang/String;
    if-eqz v0, :cond_f

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_11

    :cond_f
    goto/16 :goto_8e

    .line 1277
    :cond_11
    const-string v1, "android.intent.action.TIME_SET"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_21

    const-string v1, "android.intent.action.TIME_TICK"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8d

    .line 1278
    :cond_21
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 1279
    .local v1, "mCalendar":Ljava/util/Calendar;
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 1280
    const/16 v2, 0xb

    invoke-virtual {v1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    mul-int/lit8 v2, v2, 0x3c

    mul-int/lit8 v2, v2, 0x3c

    int-to-long v2, v2

    const-wide/16 v4, 0x3e8

    mul-long/2addr v2, v4

    const/16 v6, 0xc

    invoke-virtual {v1, v6}, Ljava/util/Calendar;->get(I)I

    move-result v6

    mul-int/lit8 v6, v6, 0x3c

    int-to-long v6, v6

    mul-long/2addr v6, v4

    add-long/2addr v2, v6

    .line 1281
    .local v2, "nowTime":J
    iget-object v6, p0, Lcom/android/server/power/batterysaver/BatterySaverStateMachine$2;->this$0:Lcom/android/server/power/batterysaver/BatterySaverStateMachine;

    invoke-static {v6}, Lcom/android/server/power/batterysaver/BatterySaverStateMachine;->-$$Nest$fgetmStartTime(Lcom/android/server/power/batterysaver/BatterySaverStateMachine;)J

    move-result-wide v6

    mul-long/2addr v6, v4

    cmp-long v6, v6, v2

    const/4 v7, 0x0

    if-gtz v6, :cond_5e

    iget-object v6, p0, Lcom/android/server/power/batterysaver/BatterySaverStateMachine$2;->this$0:Lcom/android/server/power/batterysaver/BatterySaverStateMachine;

    invoke-static {v6}, Lcom/android/server/power/batterysaver/BatterySaverStateMachine;->-$$Nest$fgetmEndTime(Lcom/android/server/power/batterysaver/BatterySaverStateMachine;)J

    move-result-wide v8

    mul-long/2addr v8, v4

    cmp-long v4, v2, v8

    if-gtz v4, :cond_5e

    const/4 v4, 0x1

    goto :goto_5f

    :cond_5e
    move v4, v7

    .line 1283
    .local v4, "autoTime":Z
    :goto_5f
    iget-object v5, p0, Lcom/android/server/power/batterysaver/BatterySaverStateMachine$2;->this$0:Lcom/android/server/power/batterysaver/BatterySaverStateMachine;

    invoke-static {v5}, Lcom/android/server/power/batterysaver/BatterySaverStateMachine;->-$$Nest$fgetmSettingBatterySaverEnabled(Lcom/android/server/power/batterysaver/BatterySaverStateMachine;)Z

    move-result v5

    if-eqz v5, :cond_69

    if-eqz v4, :cond_7c

    :cond_69
    iget-object v5, p0, Lcom/android/server/power/batterysaver/BatterySaverStateMachine$2;->this$0:Lcom/android/server/power/batterysaver/BatterySaverStateMachine;

    invoke-static {v5}, Lcom/android/server/power/batterysaver/BatterySaverStateMachine;->-$$Nest$fgetmSettingBatterySaverEnabled(Lcom/android/server/power/batterysaver/BatterySaverStateMachine;)Z

    move-result v5

    if-nez v5, :cond_73

    if-nez v4, :cond_7c

    :cond_73
    iget-object v5, p0, Lcom/android/server/power/batterysaver/BatterySaverStateMachine$2;->this$0:Lcom/android/server/power/batterysaver/BatterySaverStateMachine;

    invoke-static {v5}, Lcom/android/server/power/batterysaver/BatterySaverStateMachine;->-$$Nest$fgetmState(Lcom/android/server/power/batterysaver/BatterySaverStateMachine;)I

    move-result v5

    const/4 v6, 0x4

    if-ne v5, v6, :cond_8d

    .line 1285
    :cond_7c
    iget-object v5, p0, Lcom/android/server/power/batterysaver/BatterySaverStateMachine$2;->this$0:Lcom/android/server/power/batterysaver/BatterySaverStateMachine;

    invoke-static {v5}, Lcom/android/server/power/batterysaver/BatterySaverStateMachine;->-$$Nest$fgetmLock(Lcom/android/server/power/batterysaver/BatterySaverStateMachine;)Ljava/lang/Object;

    move-result-object v5

    monitor-enter v5

    .line 1286
    :try_start_83
    iget-object v6, p0, Lcom/android/server/power/batterysaver/BatterySaverStateMachine$2;->this$0:Lcom/android/server/power/batterysaver/BatterySaverStateMachine;

    invoke-static {v6, v7, v7}, Lcom/android/server/power/batterysaver/BatterySaverStateMachine;->-$$Nest$mupdateStateLocked(Lcom/android/server/power/batterysaver/BatterySaverStateMachine;ZZ)V

    .line 1287
    monitor-exit v5

    goto :goto_8d

    :catchall_8a
    move-exception v6

    monitor-exit v5
    :try_end_8c
    .catchall {:try_start_83 .. :try_end_8c} :catchall_8a

    throw v6

    .line 1290
    .end local v1    # "mCalendar":Ljava/util/Calendar;
    .end local v2    # "nowTime":J
    .end local v4    # "autoTime":Z
    :cond_8d
    :goto_8d
    return-void

    .line 1276
    :goto_8e
    return-void
.end method
