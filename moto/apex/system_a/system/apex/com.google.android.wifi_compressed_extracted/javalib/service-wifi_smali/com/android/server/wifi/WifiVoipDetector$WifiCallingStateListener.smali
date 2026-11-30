.class public Lcom/android/server/wifi/WifiVoipDetector$WifiCallingStateListener;
.super Landroid/telephony/TelephonyCallback;
.source "WifiVoipDetector.java"

# interfaces
.implements Landroid/telephony/TelephonyCallback$CallAttributesListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiVoipDetector;


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/WifiVoipDetector;)V
    .registers 2

    .line 93
    iput-object p1, p0, Lcom/android/server/wifi/WifiVoipDetector$WifiCallingStateListener;->this$0:Lcom/android/server/wifi/WifiVoipDetector;

    invoke-direct {p0}, Landroid/telephony/TelephonyCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCallAttributesChanged(Landroid/telephony/CallAttributes;)V
    .registers 3

    .line 98
    invoke-virtual {p1}, Landroid/telephony/CallAttributes;->getNetworkType()I

    move-result p1

    const/16 v0, 0x12

    if-ne p1, v0, :cond_a

    const/4 p1, 0x1

    goto :goto_b

    :cond_a
    const/4 p1, 0x0

    .line 100
    :goto_b
    iget-object v0, p0, Lcom/android/server/wifi/WifiVoipDetector$WifiCallingStateListener;->this$0:Lcom/android/server/wifi/WifiVoipDetector;

    invoke-static {v0}, Lcom/android/server/wifi/WifiVoipDetector;->-$$Nest$fgetmIsVoWifiOn(Lcom/android/server/wifi/WifiVoipDetector;)Z

    move-result v0

    if-ne p1, v0, :cond_14

    return-void

    .line 103
    :cond_14
    iget-object v0, p0, Lcom/android/server/wifi/WifiVoipDetector$WifiCallingStateListener;->this$0:Lcom/android/server/wifi/WifiVoipDetector;

    invoke-static {v0, p1}, Lcom/android/server/wifi/WifiVoipDetector;->-$$Nest$fputmIsVoWifiOn(Lcom/android/server/wifi/WifiVoipDetector;Z)V

    .line 104
    iget-object p1, p0, Lcom/android/server/wifi/WifiVoipDetector$WifiCallingStateListener;->this$0:Lcom/android/server/wifi/WifiVoipDetector;

    invoke-static {p1}, Lcom/android/server/wifi/WifiVoipDetector;->-$$Nest$fgetmIsVoWifiOn(Lcom/android/server/wifi/WifiVoipDetector;)Z

    move-result p1

    if-eqz p1, :cond_24

    const-string p1, "Enter"

    goto :goto_26

    :cond_24
    const-string p1, "Leave"

    :goto_26
    const-string v0, " IWLAN Call"

    invoke-virtual {p1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 105
    iget-object v0, p0, Lcom/android/server/wifi/WifiVoipDetector$WifiCallingStateListener;->this$0:Lcom/android/server/wifi/WifiVoipDetector;

    invoke-static {v0}, Lcom/android/server/wifi/WifiVoipDetector;->-$$Nest$fgetmLocalLog(Lcom/android/server/wifi/WifiVoipDetector;)Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/wifi/x/android/util/LocalLog;->log(Ljava/lang/String;)V

    .line 106
    iget-object v0, p0, Lcom/android/server/wifi/WifiVoipDetector$WifiCallingStateListener;->this$0:Lcom/android/server/wifi/WifiVoipDetector;

    invoke-static {v0}, Lcom/android/server/wifi/WifiVoipDetector;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/WifiVoipDetector;)Z

    move-result v0

    if-eqz v0, :cond_42

    .line 107
    const-string v0, "WifiVoipDetector"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    :cond_42
    iget-object p0, p0, Lcom/android/server/wifi/WifiVoipDetector$WifiCallingStateListener;->this$0:Lcom/android/server/wifi/WifiVoipDetector;

    invoke-static {p0}, Lcom/android/server/wifi/WifiVoipDetector;->-$$Nest$mexecuteWifiVoIPOptimization(Lcom/android/server/wifi/WifiVoipDetector;)V

    return-void
.end method
