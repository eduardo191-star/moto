.class public Lcom/android/server/wifi/WifiVoipDetector$AudioModeListener;
.super Ljava/lang/Object;
.source "WifiVoipDetector.java"

# interfaces
.implements Landroid/media/AudioManager$OnModeChangedListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiVoipDetector;


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/WifiVoipDetector;)V
    .registers 2

    .line 114
    iput-object p1, p0, Lcom/android/server/wifi/WifiVoipDetector$AudioModeListener;->this$0:Lcom/android/server/wifi/WifiVoipDetector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onModeChanged(I)V
    .registers 4

    const/4 v0, 0x3

    if-eq p1, v0, :cond_9

    const/4 v0, 0x6

    if-ne p1, v0, :cond_7

    goto :goto_9

    :cond_7
    const/4 v0, 0x0

    goto :goto_a

    :cond_9
    :goto_9
    const/4 v0, 0x1

    .line 119
    :goto_a
    iget-object v1, p0, Lcom/android/server/wifi/WifiVoipDetector$AudioModeListener;->this$0:Lcom/android/server/wifi/WifiVoipDetector;

    invoke-static {v1}, Lcom/android/server/wifi/WifiVoipDetector;->-$$Nest$fgetmIsOTTCallOn(Lcom/android/server/wifi/WifiVoipDetector;)Z

    move-result v1

    if-ne v0, v1, :cond_13

    return-void

    .line 122
    :cond_13
    iget-object v1, p0, Lcom/android/server/wifi/WifiVoipDetector$AudioModeListener;->this$0:Lcom/android/server/wifi/WifiVoipDetector;

    invoke-static {v1, v0}, Lcom/android/server/wifi/WifiVoipDetector;->-$$Nest$fputmIsOTTCallOn(Lcom/android/server/wifi/WifiVoipDetector;Z)V

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Audio mode ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/WifiVoipDetector$AudioModeListener;->this$0:Lcom/android/server/wifi/WifiVoipDetector;

    invoke-static {v1}, Lcom/android/server/wifi/WifiVoipDetector;->-$$Nest$fgetmIsOTTCallOn(Lcom/android/server/wifi/WifiVoipDetector;)Z

    move-result v1

    if-eqz v1, :cond_2a

    const-string v1, "Enter"

    goto :goto_2c

    :cond_2a
    const-string v1, "Leave"

    :goto_2c
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " OTT) onModeChanged to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 125
    iget-object v0, p0, Lcom/android/server/wifi/WifiVoipDetector$AudioModeListener;->this$0:Lcom/android/server/wifi/WifiVoipDetector;

    invoke-static {v0}, Lcom/android/server/wifi/WifiVoipDetector;->-$$Nest$fgetmLocalLog(Lcom/android/server/wifi/WifiVoipDetector;)Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    .line 126
    iget-object v0, p0, Lcom/android/server/wifi/WifiVoipDetector$AudioModeListener;->this$0:Lcom/android/server/wifi/WifiVoipDetector;

    invoke-static {v0}, Lcom/android/server/wifi/WifiVoipDetector;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiVoipDetector;)Z

    move-result v0

    if-eqz v0, :cond_51

    .line 127
    const-string v0, "WifiVoipDetector"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    :cond_51
    iget-object p0, p0, Lcom/android/server/wifi/WifiVoipDetector$AudioModeListener;->this$0:Lcom/android/server/wifi/WifiVoipDetector;

    invoke-static {p0}, Lcom/android/server/wifi/WifiVoipDetector;->-$$Nest$mexecuteWifiVoIPOptimization(Lcom/android/server/wifi/WifiVoipDetector;)V

    return-void
.end method
