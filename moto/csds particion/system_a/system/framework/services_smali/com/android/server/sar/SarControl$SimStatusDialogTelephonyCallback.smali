.class Lcom/android/server/sar/SarControl$SimStatusDialogTelephonyCallback;
.super Landroid/telephony/TelephonyCallback;
.source "SarControl.java"

# interfaces
.implements Landroid/telephony/TelephonyCallback$DataConnectionStateListener;
.implements Landroid/telephony/TelephonyCallback$SignalStrengthsListener;
.implements Landroid/telephony/TelephonyCallback$ServiceStateListener;
.implements Landroid/telephony/TelephonyCallback$DisplayInfoListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sar/SarControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "SimStatusDialogTelephonyCallback"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/sar/SarControl;


# direct methods
.method constructor <init>(Lcom/android/server/sar/SarControl;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/sar/SarControl;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 851
    iput-object p1, p0, Lcom/android/server/sar/SarControl$SimStatusDialogTelephonyCallback;->this$0:Lcom/android/server/sar/SarControl;

    invoke-direct {p0}, Landroid/telephony/TelephonyCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onDataConnectionStateChanged(II)V
    .registers 5
    .param p1, "state"    # I
    .param p2, "networkType"    # I

    .line 858
    iget-object v0, p0, Lcom/android/server/sar/SarControl$SimStatusDialogTelephonyCallback;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v0}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetDEBUG(Lcom/android/server/sar/SarControl;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 859
    const-string v0, "LagosSarControl"

    const-string/jumbo v1, "onDataConnectionStateChanged"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 861
    :cond_10
    return-void
.end method

.method public onDisplayInfoChanged(Landroid/telephony/TelephonyDisplayInfo;)V
    .registers 4
    .param p1, "displayInfo"    # Landroid/telephony/TelephonyDisplayInfo;

    .line 883
    const-string v0, "LagosSarControl"

    const-string/jumbo v1, "onDisplayInfoChanged"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 884
    return-void
.end method

.method public onServiceStateChanged(Landroid/telephony/ServiceState;)V
    .registers 6
    .param p1, "serviceState"    # Landroid/telephony/ServiceState;

    .line 872
    iget-object v0, p0, Lcom/android/server/sar/SarControl$SimStatusDialogTelephonyCallback;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v0, p1}, Lcom/android/server/sar/SarControl;->-$$Nest$mupdateServiceState(Lcom/android/server/sar/SarControl;Landroid/telephony/ServiceState;)V

    .line 874
    iget-object v0, p0, Lcom/android/server/sar/SarControl$SimStatusDialogTelephonyCallback;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v0}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmHandler(Lcom/android/server/sar/SarControl;)Landroid/os/Handler;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 875
    iget-object v0, p0, Lcom/android/server/sar/SarControl$SimStatusDialogTelephonyCallback;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v0}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmHandler(Lcom/android/server/sar/SarControl;)Landroid/os/Handler;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/sar/SarControl$SimStatusDialogTelephonyCallback;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v2}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetmHandler(Lcom/android/server/sar/SarControl;)Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    const-wide/16 v2, 0x190

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 876
    iget-object v0, p0, Lcom/android/server/sar/SarControl$SimStatusDialogTelephonyCallback;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v0}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetDEBUG(Lcom/android/server/sar/SarControl;)Z

    move-result v0

    if-eqz v0, :cond_35

    .line 877
    const-string v0, "LagosSarControl"

    const-string/jumbo v1, "onServiceStateChanged"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 879
    :cond_35
    return-void
.end method

.method public onSignalStrengthsChanged(Landroid/telephony/SignalStrength;)V
    .registers 4
    .param p1, "signalStrength"    # Landroid/telephony/SignalStrength;

    .line 865
    iget-object v0, p0, Lcom/android/server/sar/SarControl$SimStatusDialogTelephonyCallback;->this$0:Lcom/android/server/sar/SarControl;

    invoke-static {v0}, Lcom/android/server/sar/SarControl;->-$$Nest$fgetDEBUG(Lcom/android/server/sar/SarControl;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 866
    const-string v0, "LagosSarControl"

    const-string/jumbo v1, "onSignalStrengthsChanged"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 868
    :cond_10
    return-void
.end method
