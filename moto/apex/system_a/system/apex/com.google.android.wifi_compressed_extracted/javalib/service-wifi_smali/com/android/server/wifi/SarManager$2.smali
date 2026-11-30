.class Lcom/android/server/wifi/SarManager$2;
.super Landroid/content/BroadcastReceiver;
.source "SarManager.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/SarManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/SarManager;)V
    .registers 2

    .line 254
    iput-object p1, p0, Lcom/android/server/wifi/SarManager$2;->this$0:Lcom/android/server/wifi/SarManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6

    .line 257
    iget-object p1, p0, Lcom/android/server/wifi/SarManager$2;->this$0:Lcom/android/server/wifi/SarManager;

    invoke-static {p1}, Lcom/android/server/wifi/SarManager;->-$$Nest$misVoiceCallStreamActive(Lcom/android/server/wifi/SarManager;)Z

    move-result p1

    if-nez p1, :cond_a

    goto/16 :goto_87

    .line 263
    :cond_a
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 264
    const-string p1, "android.media.EXTRA_VOLUME_STREAM_TYPE"

    const/4 v0, -0x1

    .line 265
    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 266
    const-string v1, "android.media.EXTRA_VOLUME_STREAM_DEVICES"

    invoke-virtual {p2, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 267
    const-string v2, "android.media.EXTRA_PREV_VOLUME_STREAM_DEVICES"

    invoke-virtual {p2, v2, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    if-nez p1, :cond_87

    .line 270
    iget-object p1, p0, Lcom/android/server/wifi/SarManager$2;->this$0:Lcom/android/server/wifi/SarManager;

    invoke-static {p1}, Lcom/android/server/wifi/SarManager;->-$$Nest$fgetmSarInfo(Lcom/android/server/wifi/SarManager;)Lcom/android/server/wifi/SarInfo;

    move-result-object p1

    iget-boolean p1, p1, Lcom/android/server/wifi/SarInfo;->isEarPieceActive:Z

    const/4 v0, 0x1

    .line 271
    const-string v2, "WifiSarManager"

    if-ne v1, v0, :cond_4f

    .line 272
    iget-object p1, p0, Lcom/android/server/wifi/SarManager$2;->this$0:Lcom/android/server/wifi/SarManager;

    invoke-static {p1}, Lcom/android/server/wifi/SarManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/SarManager;)Z

    move-result p1

    if-eqz p1, :cond_4d

    .line 273
    const-string p1, "Switching to earpiece : HEAD ON"

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 274
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Old device = "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4d
    move p1, v0

    goto :goto_70

    :cond_4f
    if-ne p2, v0, :cond_70

    .line 278
    iget-object p1, p0, Lcom/android/server/wifi/SarManager$2;->this$0:Lcom/android/server/wifi/SarManager;

    invoke-static {p1}, Lcom/android/server/wifi/SarManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/SarManager;)Z

    move-result p1

    if-eqz p1, :cond_6f

    .line 279
    const-string p1, "Switching from earpiece : HEAD OFF"

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 280
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "New device = "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6f
    const/4 p1, 0x0

    .line 285
    :cond_70
    :goto_70
    iget-object p2, p0, Lcom/android/server/wifi/SarManager$2;->this$0:Lcom/android/server/wifi/SarManager;

    invoke-static {p2}, Lcom/android/server/wifi/SarManager;->-$$Nest$fgetmSarInfo(Lcom/android/server/wifi/SarManager;)Lcom/android/server/wifi/SarInfo;

    move-result-object p2

    iget-boolean p2, p2, Lcom/android/server/wifi/SarInfo;->isEarPieceActive:Z

    if-eq p1, p2, :cond_87

    .line 286
    iget-object p2, p0, Lcom/android/server/wifi/SarManager$2;->this$0:Lcom/android/server/wifi/SarManager;

    invoke-static {p2}, Lcom/android/server/wifi/SarManager;->-$$Nest$fgetmSarInfo(Lcom/android/server/wifi/SarManager;)Lcom/android/server/wifi/SarInfo;

    move-result-object p2

    iput-boolean p1, p2, Lcom/android/server/wifi/SarInfo;->isEarPieceActive:Z

    .line 287
    iget-object p0, p0, Lcom/android/server/wifi/SarManager$2;->this$0:Lcom/android/server/wifi/SarManager;

    invoke-static {p0}, Lcom/android/server/wifi/SarManager;->-$$Nest$mupdateSarScenario(Lcom/android/server/wifi/SarManager;)V

    :cond_87
    :goto_87
    return-void
.end method
