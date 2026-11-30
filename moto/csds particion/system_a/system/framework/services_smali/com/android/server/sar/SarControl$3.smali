.class Lcom/android/server/sar/SarControl$3;
.super Ljava/lang/Object;
.source "SarControl.java"

# interfaces
.implements Landroid/media/AudioManager$OnAudioFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/sar/SarControl;->requestAudioFocus()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/sar/SarControl;

.field final synthetic val$audioManager:Landroid/media/AudioManager;


# direct methods
.method constructor <init>(Lcom/android/server/sar/SarControl;Landroid/media/AudioManager;)V
    .registers 3
    .param p1, "this$0"    # Lcom/android/server/sar/SarControl;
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

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 554
    iput-object p1, p0, Lcom/android/server/sar/SarControl$3;->this$0:Lcom/android/server/sar/SarControl;

    iput-object p2, p0, Lcom/android/server/sar/SarControl$3;->val$audioManager:Landroid/media/AudioManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAudioFocusChange(I)V
    .registers 9
    .param p1, "focusChange"    # I

    .line 557
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "onAudioFocusChange"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LagosSarControl"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 559
    iget-object v0, p0, Lcom/android/server/sar/SarControl$3;->val$audioManager:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->getMode()I

    move-result v0

    .line 561
    .local v0, "mode":I
    const/4 v2, 0x4

    const/4 v3, 0x0

    invoke-static {v2, v3}, Landroid/media/AudioSystem;->isStreamActive(II)Z

    move-result v2

    .line 563
    .local v2, "isc":Z
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "onAudioFocusChange onSensorChanged device.isc"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 565
    iget-object v4, p0, Lcom/android/server/sar/SarControl$3;->val$audioManager:Landroid/media/AudioManager;

    invoke-virtual {v4}, Landroid/media/AudioManager;->getRingerModeInternal()I

    move-result v4

    .line 567
    .local v4, "RingerMode":I
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "onAudioFocusChange RingerMode() ="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 569
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "onAudioFocusChange activeStream() ="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 570
    const/4 v5, -0x3

    if-eq p1, v5, :cond_71

    const/4 v5, -0x2

    if-eq p1, v5, :cond_71

    const/4 v5, -0x1

    if-ne p1, v5, :cond_72

    :cond_71
    goto :goto_89

    .line 582
    :cond_72
    iget-object v5, p0, Lcom/android/server/sar/SarControl$3;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v5, v3}, Lcom/android/server/sar/SarControl;->-$$Nest$fputisAlarmFocus(Lcom/android/server/sar/SarControl;Z)V

    .line 585
    iget-object v3, p0, Lcom/android/server/sar/SarControl$3;->this$0:Lcom/android/server/sar/SarControl;

    iget-object v5, p0, Lcom/android/server/sar/SarControl$3;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v5}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmContext(Lcom/android/server/sar/SarControl;)Landroid/content/Context;

    move-result-object v5

    invoke-static {v3, v5}, Lcom/android/server/sar/SarControl;->-$$Nest$msetAlarmReaset(Lcom/android/server/sar/SarControl;Landroid/content/Context;)V

    .line 587
    const-string/jumbo v3, "onAudioFocusChange AUDIOFOCUS_LOSS_TRANSIENT_CAN_DUCK set false"

    invoke-static {v1, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_9d

    .line 575
    :goto_89
    if-eqz v2, :cond_92

    .line 576
    iget-object v3, p0, Lcom/android/server/sar/SarControl$3;->this$0:Lcom/android/server/sar/SarControl;

    const/4 v5, 0x1

    invoke-static {v3, v5}, Lcom/android/server/sar/SarControl;->-$$Nest$fputisAlarmFocus(Lcom/android/server/sar/SarControl;Z)V

    goto :goto_97

    .line 578
    :cond_92
    iget-object v5, p0, Lcom/android/server/sar/SarControl$3;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v5, v3}, Lcom/android/server/sar/SarControl;->-$$Nest$fputisAlarmFocus(Lcom/android/server/sar/SarControl;Z)V

    .line 580
    :goto_97
    const-string/jumbo v3, "onAudioFocusChange AUDIOFOCUS_LOSS_TRANSIENT_CAN_DUCK set true"

    invoke-static {v1, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 589
    :goto_9d
    return-void
.end method
