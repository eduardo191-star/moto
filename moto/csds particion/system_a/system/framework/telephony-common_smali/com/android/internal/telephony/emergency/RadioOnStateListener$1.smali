.class Lcom/android/internal/telephony/emergency/RadioOnStateListener$1;
.super Landroid/os/Handler;
.source "RadioOnStateListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/emergency/RadioOnStateListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/android/internal/telephony/emergency/RadioOnStateListener;


# direct methods
.method constructor blacklist <init>(Lcom/android/internal/telephony/emergency/RadioOnStateListener;Landroid/os/Looper;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 97
    iput-object p1, p0, Lcom/android/internal/telephony/emergency/RadioOnStateListener$1;->this$0:Lcom/android/internal/telephony/emergency/RadioOnStateListener;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 9

    .line 100
    iget v0, p1, Landroid/os/Message;->what:I

    const-string v1, "RadioOnStateListener"

    packed-switch v0, :pswitch_data_98

    .line 145
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p0

    iget p1, p1, Landroid/os/Message;->what:I

    .line 146
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 145
    const-string v0, "handleMessage: unexpected message: %d."

    invoke-static {p0, v0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/android/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_92

    .line 142
    :pswitch_20
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/RadioOnStateListener$1;->this$0:Lcom/android/internal/telephony/emergency/RadioOnStateListener;

    invoke-static {p0}, Lcom/android/internal/telephony/emergency/RadioOnStateListener;->-$$Nest$monSatelliteEnabledChanged(Lcom/android/internal/telephony/emergency/RadioOnStateListener;)V

    goto :goto_92

    .line 139
    :pswitch_26
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/RadioOnStateListener$1;->this$0:Lcom/android/internal/telephony/emergency/RadioOnStateListener;

    invoke-static {p0}, Lcom/android/internal/telephony/emergency/RadioOnStateListener;->-$$Nest$monTimeoutCallbackTimeout(Lcom/android/internal/telephony/emergency/RadioOnStateListener;)V

    goto :goto_92

    .line 136
    :pswitch_2c
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/RadioOnStateListener$1;->this$0:Lcom/android/internal/telephony/emergency/RadioOnStateListener;

    invoke-static {p0}, Lcom/android/internal/telephony/emergency/RadioOnStateListener;->-$$Nest$monImsCapabilityChanged(Lcom/android/internal/telephony/emergency/RadioOnStateListener;)V

    goto :goto_92

    .line 123
    :pswitch_32
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/RadioOnStateListener$1;->this$0:Lcom/android/internal/telephony/emergency/RadioOnStateListener;

    invoke-static {p1}, Lcom/android/internal/telephony/emergency/RadioOnStateListener;->-$$Nest$mregisterForRadioOn(Lcom/android/internal/telephony/emergency/RadioOnStateListener;)V

    .line 125
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/RadioOnStateListener$1;->this$0:Lcom/android/internal/telephony/emergency/RadioOnStateListener;

    invoke-static {p1}, Lcom/android/internal/telephony/emergency/RadioOnStateListener;->-$$Nest$fgetmWaitForRadioOffFirst(Lcom/android/internal/telephony/emergency/RadioOnStateListener;)Z

    move-result p1

    if-eqz p1, :cond_92

    .line 126
    const-string p1, "MSG_RADIO_OFF_OR_NOT_AVAILABLE"

    invoke-static {v1, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/RadioOnStateListener$1;->this$0:Lcom/android/internal/telephony/emergency/RadioOnStateListener;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/internal/telephony/emergency/RadioOnStateListener;->-$$Nest$fputmWaitForRadioOffFirst(Lcom/android/internal/telephony/emergency/RadioOnStateListener;Z)V

    .line 128
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/RadioOnStateListener$1;->this$0:Lcom/android/internal/telephony/emergency/RadioOnStateListener;

    invoke-static {p0, v0}, Lcom/android/internal/telephony/emergency/RadioOnStateListener;->-$$Nest$fputmNumRetriesSoFar(Lcom/android/internal/telephony/emergency/RadioOnStateListener;I)V

    goto :goto_92

    .line 120
    :pswitch_50
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/RadioOnStateListener$1;->this$0:Lcom/android/internal/telephony/emergency/RadioOnStateListener;

    invoke-static {p0}, Lcom/android/internal/telephony/emergency/RadioOnStateListener;->-$$Nest$monRadioOn(Lcom/android/internal/telephony/emergency/RadioOnStateListener;)V

    goto :goto_92

    .line 133
    :pswitch_56
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/RadioOnStateListener$1;->this$0:Lcom/android/internal/telephony/emergency/RadioOnStateListener;

    invoke-static {p0}, Lcom/android/internal/telephony/emergency/RadioOnStateListener;->-$$Nest$monRetryTimeout(Lcom/android/internal/telephony/emergency/RadioOnStateListener;)V

    goto :goto_92

    .line 117
    :pswitch_5c
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/RadioOnStateListener$1;->this$0:Lcom/android/internal/telephony/emergency/RadioOnStateListener;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    iget-object p1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast p1, Landroid/telephony/ServiceState;

    invoke-static {p0, p1}, Lcom/android/internal/telephony/emergency/RadioOnStateListener;->-$$Nest$monServiceStateChanged(Lcom/android/internal/telephony/emergency/RadioOnStateListener;Landroid/telephony/ServiceState;)V

    goto :goto_92

    .line 102
    :pswitch_6a
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/SomeArgs;

    .line 104
    :try_start_6e
    iget-object v0, p1, Lcom/android/internal/telephony/SomeArgs;->arg1:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lcom/android/internal/telephony/Phone;

    .line 105
    iget-object v0, p1, Lcom/android/internal/telephony/SomeArgs;->arg2:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Lcom/android/internal/telephony/emergency/RadioOnStateListener$Callback;

    .line 107
    iget-object v0, p1, Lcom/android/internal/telephony/SomeArgs;->arg3:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    .line 108
    iget-object v0, p1, Lcom/android/internal/telephony/SomeArgs;->arg4:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    .line 109
    iget v6, p1, Lcom/android/internal/telephony/SomeArgs;->argi1:I

    .line 110
    iget-object v1, p0, Lcom/android/internal/telephony/emergency/RadioOnStateListener$1;->this$0:Lcom/android/internal/telephony/emergency/RadioOnStateListener;

    invoke-static/range {v1 .. v6}, Lcom/android/internal/telephony/emergency/RadioOnStateListener;->-$$Nest$mstartSequenceInternal(Lcom/android/internal/telephony/emergency/RadioOnStateListener;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/emergency/RadioOnStateListener$Callback;ZZI)V
    :try_end_8f
    .catchall {:try_start_6e .. :try_end_8f} :catchall_93

    .line 113
    invoke-virtual {p1}, Lcom/android/internal/telephony/SomeArgs;->recycle()V

    :cond_92
    :goto_92
    return-void

    :catchall_93
    move-exception p0

    invoke-virtual {p1}, Lcom/android/internal/telephony/SomeArgs;->recycle()V

    .line 114
    throw p0

    :pswitch_data_98
    .packed-switch 0x1
        :pswitch_6a
        :pswitch_5c
        :pswitch_56
        :pswitch_50
        :pswitch_32
        :pswitch_2c
        :pswitch_26
        :pswitch_20
    .end packed-switch
.end method
