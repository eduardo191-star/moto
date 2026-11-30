.class Lcom/android/server/sar/SarControl$SarHandler;
.super Landroid/os/Handler;
.source "SarControl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sar/SarControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SarHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/sar/SarControl;


# direct methods
.method public constructor <init>(Lcom/android/server/sar/SarControl;Landroid/os/Looper;)V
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

    .line 1567
    iput-object p1, p0, Lcom/android/server/sar/SarControl$SarHandler;->this$0:Lcom/android/server/sar/SarControl;

    .line 1568
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 1569
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 6
    .param p1, "msg"    # Landroid/os/Message;

    .line 1573
    const-string v0, "MSG_CELLINFO_UPDATE"

    iget v1, p1, Landroid/os/Message;->what:I

    const-string v2, "LagosSarControl"

    packed-switch v1, :pswitch_data_7c

    :pswitch_9
    goto/16 :goto_7b

    .line 1605
    :pswitch_b
    :try_start_b
    iget-object v1, p0, Lcom/android/server/sar/SarControl$SarHandler;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v1}, Lcom/android/server/sar/SarControl;->-$$Nest$mupdateModem(Lcom/android/server/sar/SarControl;)V

    .line 1606
    iget-object v1, p0, Lcom/android/server/sar/SarControl$SarHandler;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v1}, Lcom/android/server/sar/SarControl;->-$$Nest$mupdateWifi(Lcom/android/server/sar/SarControl;)V

    .line 1607
    invoke-static {v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_18
    .catch Ljava/lang/RuntimeException; {:try_start_b .. :try_end_18} :catch_19

    .line 1610
    goto :goto_7b

    .line 1608
    :catch_19
    move-exception v1

    .line 1609
    .local v1, "e":Ljava/lang/RuntimeException;
    invoke-static {v2, v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_7b

    .line 1598
    .end local v1    # "e":Ljava/lang/RuntimeException;
    :pswitch_1e
    :try_start_1e
    iget-object v0, p0, Lcom/android/server/sar/SarControl$SarHandler;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v0}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmWindowManager(Lcom/android/server/sar/SarControl;)Landroid/view/WindowManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/sar/SarControl$SarHandler;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v1}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmDebugInfo(Lcom/android/server/sar/SarControl;)Landroid/widget/TextView;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_2d
    .catch Ljava/lang/RuntimeException; {:try_start_1e .. :try_end_2d} :catch_2e

    .line 1601
    goto :goto_7b

    .line 1599
    :catch_2e
    move-exception v0

    .line 1600
    .local v0, "e":Ljava/lang/RuntimeException;
    const-string/jumbo v1, "removeView"

    invoke-static {v2, v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1602
    .end local v0    # "e":Ljava/lang/RuntimeException;
    goto :goto_7b

    .line 1591
    :pswitch_36
    iget-object v0, p0, Lcom/android/server/sar/SarControl$SarHandler;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v0}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmDebugInfo(Lcom/android/server/sar/SarControl;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_7b

    .line 1592
    iget-object v0, p0, Lcom/android/server/sar/SarControl$SarHandler;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v0}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmDebugInfo(Lcom/android/server/sar/SarControl;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/sar/SarControl$SarHandler;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v1}, Lcom/android/server/sar/SarControl;->-$$Nest$mdumpDebugInfo(Lcom/android/server/sar/SarControl;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_7b

    .line 1584
    :pswitch_4e
    :try_start_4e
    iget-object v0, p0, Lcom/android/server/sar/SarControl$SarHandler;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v0}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmWindowManager(Lcom/android/server/sar/SarControl;)Landroid/view/WindowManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/sar/SarControl$SarHandler;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v1}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmDebugInfo(Lcom/android/server/sar/SarControl;)Landroid/widget/TextView;

    move-result-object v1

    iget-object v3, p0, Lcom/android/server/sar/SarControl$SarHandler;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v3}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmDebugParams(Lcom/android/server/sar/SarControl;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    invoke-interface {v0, v1, v3}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_63
    .catch Ljava/lang/RuntimeException; {:try_start_4e .. :try_end_63} :catch_64

    .line 1587
    goto :goto_7b

    .line 1585
    :catch_64
    move-exception v0

    .line 1586
    .restart local v0    # "e":Ljava/lang/RuntimeException;
    const-string v1, "addView"

    invoke-static {v2, v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1588
    .end local v0    # "e":Ljava/lang/RuntimeException;
    goto :goto_7b

    .line 1579
    :pswitch_6b
    iget-object v0, p0, Lcom/android/server/sar/SarControl$SarHandler;->this$0:Lcom/android/server/sar/SarControl;

    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-static {v0, v1}, Lcom/android/server/sar/SarControl;->-$$Nest$msetWifiTable(Lcom/android/server/sar/SarControl;I)V

    .line 1580
    goto :goto_7b

    .line 1575
    :pswitch_73
    iget-object v0, p0, Lcom/android/server/sar/SarControl$SarHandler;->this$0:Lcom/android/server/sar/SarControl;

    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-static {v0, v1}, Lcom/android/server/sar/SarControl;->-$$Nest$msetModemTable(Lcom/android/server/sar/SarControl;I)V

    .line 1576
    nop

    .line 1613
    :cond_7b
    :goto_7b
    return-void

    :pswitch_data_7c
    .packed-switch 0x0
        :pswitch_73
        :pswitch_6b
        :pswitch_4e
        :pswitch_36
        :pswitch_1e
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_b
    .end packed-switch
.end method
