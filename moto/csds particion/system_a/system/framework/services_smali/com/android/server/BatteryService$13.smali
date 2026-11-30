.class Lcom/android/server/BatteryService$13;
.super Landroid/os/Handler;
.source "BatteryService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/BatteryService;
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

    .line 2177
    iput-object p1, p0, Lcom/android/server/BatteryService$13;->this$0:Lcom/android/server/BatteryService;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 2179
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 2180
    sget-boolean v0, Lcom/android/server/BatteryService;->MOTO_FACTORY_SUPPORT:Z

    const-string v1, "BatteryTempWarn"

    if-eqz v0, :cond_f

    .line 2181
    const-string v0, "IS FACTORY VERSION"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2182
    return-void

    .line 2184
    :cond_f
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_dc

    :pswitch_14
    goto/16 :goto_da

    .line 2224
    :pswitch_16
    const-string v0, "System should tip emmc"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2225
    iget-object v0, p0, Lcom/android/server/BatteryService$13;->this$0:Lcom/android/server/BatteryService;

    iget v1, p1, Landroid/os/Message;->what:I

    iget v2, p1, Landroid/os/Message;->arg1:I

    iget v3, p1, Landroid/os/Message;->arg2:I

    invoke-static {v0, v1, v2, v3}, Lcom/android/server/BatteryService;->-$$Nest$mshowUSBCurrentLimiteWarn(Lcom/android/server/BatteryService;III)V

    .line 2226
    goto/16 :goto_da

    .line 2209
    :pswitch_28
    iget-object v0, p0, Lcom/android/server/BatteryService$13;->this$0:Lcom/android/server/BatteryService;

    iget v1, p1, Landroid/os/Message;->what:I

    iget v2, p1, Landroid/os/Message;->arg1:I

    iget v3, p1, Landroid/os/Message;->arg2:I

    invoke-static {v0, v1, v2, v3}, Lcom/android/server/BatteryService;->-$$Nest$mshowUSBStopChargeWarn(Lcom/android/server/BatteryService;III)V

    .line 2210
    goto/16 :goto_da

    .line 2206
    :pswitch_35
    iget-object v0, p0, Lcom/android/server/BatteryService$13;->this$0:Lcom/android/server/BatteryService;

    iget v1, p1, Landroid/os/Message;->what:I

    iget v2, p1, Landroid/os/Message;->arg1:I

    iget v3, p1, Landroid/os/Message;->arg2:I

    invoke-static {v0, v1, v2, v3}, Lcom/android/server/BatteryService;->-$$Nest$mshowUSBCurrentLimiteWarn(Lcom/android/server/BatteryService;III)V

    .line 2207
    goto/16 :goto_da

    .line 2220
    :pswitch_42
    invoke-static {}, Lcom/android/server/BatteryService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "charge for a long time, prompt a dialog"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2221
    iget-object v0, p0, Lcom/android/server/BatteryService$13;->this$0:Lcom/android/server/BatteryService;

    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-static {v0, v1}, Lcom/android/server/BatteryService;->-$$Nest$mshowLongChargeDialog(Lcom/android/server/BatteryService;I)V

    .line 2222
    goto/16 :goto_da

    .line 2216
    :pswitch_54
    const-string v0, "System should shutdown camera app and flash"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2217
    iget-object v0, p0, Lcom/android/server/BatteryService$13;->this$0:Lcom/android/server/BatteryService;

    invoke-static {v0}, Lcom/android/server/BatteryService;->-$$Nest$mturnOffTorch(Lcom/android/server/BatteryService;)V

    .line 2218
    goto/16 :goto_da

    .line 2212
    :pswitch_60
    const-string v0, "System should shutdown camera app and flash after 5 seconds"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2213
    iget-object v0, p0, Lcom/android/server/BatteryService$13;->this$0:Lcom/android/server/BatteryService;

    iget v1, p1, Landroid/os/Message;->what:I

    iget v2, p1, Landroid/os/Message;->arg1:I

    iget v3, p1, Landroid/os/Message;->arg2:I

    invoke-static {v0, v1, v2, v3}, Lcom/android/server/BatteryService;->-$$Nest$mshowBatteryCoolDownWarn(Lcom/android/server/BatteryService;III)V

    .line 2214
    goto :goto_da

    .line 2203
    :pswitch_71
    iget-object v0, p0, Lcom/android/server/BatteryService$13;->this$0:Lcom/android/server/BatteryService;

    iget v1, p1, Landroid/os/Message;->what:I

    iget v2, p1, Landroid/os/Message;->arg1:I

    iget v3, p1, Landroid/os/Message;->arg2:I

    invoke-static {v0, v1, v2, v3}, Lcom/android/server/BatteryService;->-$$Nest$mshowCurrentLimiteWarn(Lcom/android/server/BatteryService;III)V

    .line 2204
    goto :goto_da

    .line 2197
    :pswitch_7d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "System shut down:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/BatteryService$13;->this$0:Lcom/android/server/BatteryService;

    invoke-static {v2}, Lcom/android/server/BatteryService;->-$$Nest$fgetmCurrentBatteryTempZone(Lcom/android/server/BatteryService;)Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/BatteryService$13;->this$0:Lcom/android/server/BatteryService;

    invoke-static {v2}, Lcom/android/server/BatteryService;->-$$Nest$fgetmCurrentBatteryTempZone(Lcom/android/server/BatteryService;)Lcom/android/server/BatteryService$BATTERY_TEMP_ZONE;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2198
    iget-object v0, p0, Lcom/android/server/BatteryService$13;->this$0:Lcom/android/server/BatteryService;

    invoke-static {v0}, Lcom/android/server/BatteryService;->-$$Nest$mshutdownIfOverOrLowerTempLocked(Lcom/android/server/BatteryService;)V

    .line 2199
    goto :goto_da

    .line 2192
    :pswitch_ab
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Update count down view"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2194
    iget-object v0, p0, Lcom/android/server/BatteryService$13;->this$0:Lcom/android/server/BatteryService;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/android/server/BatteryService;->-$$Nest$mupdateCountDownView(Lcom/android/server/BatteryService;Ljava/lang/String;)V

    .line 2195
    goto :goto_da

    .line 2189
    :pswitch_cd
    iget-object v0, p0, Lcom/android/server/BatteryService$13;->this$0:Lcom/android/server/BatteryService;

    iget v1, p1, Landroid/os/Message;->what:I

    iget v2, p1, Landroid/os/Message;->arg1:I

    iget v3, p1, Landroid/os/Message;->arg2:I

    invoke-static {v0, v1, v2, v3}, Lcom/android/server/BatteryService;->-$$Nest$mshowBatteryTempWarn(Lcom/android/server/BatteryService;III)V

    .line 2190
    goto :goto_da

    .line 2201
    :pswitch_d9
    nop

    .line 2230
    :goto_da
    return-void

    nop

    :pswitch_data_dc
    .packed-switch -0x1
        :pswitch_d9
        :pswitch_14
        :pswitch_cd
        :pswitch_cd
        :pswitch_ab
        :pswitch_7d
        :pswitch_71
        :pswitch_60
        :pswitch_54
        :pswitch_42
        :pswitch_cd
        :pswitch_35
        :pswitch_28
        :pswitch_16
    .end packed-switch
.end method
