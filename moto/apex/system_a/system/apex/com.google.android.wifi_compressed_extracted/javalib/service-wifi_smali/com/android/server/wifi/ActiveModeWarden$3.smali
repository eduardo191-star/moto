.class Lcom/android/server/wifi/ActiveModeWarden$3;
.super Landroid/content/BroadcastReceiver;
.source "ActiveModeWarden.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/ActiveModeWarden;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ActiveModeWarden;)V
    .registers 2

    .line 762
    iput-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$3;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 765
    const-string p1, "android.telephony.extra.PHONE_IN_ECM_STATE"

    const/4 v0, 0x0

    .line 766
    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    .line 767
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$3;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->emergencyCallbackModeChanged(Z)V

    return-void
.end method
