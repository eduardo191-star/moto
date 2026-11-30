.class Lcom/android/server/wifi/ActiveModeWarden$2;
.super Landroid/content/BroadcastReceiver;
.source "ActiveModeWarden.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/ActiveModeWarden;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ActiveModeWarden;)V
    .registers 2

    .line 747
    iput-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$2;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    .line 750
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$2;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmSettingsStore(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiSettingsStore;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiSettingsStore;->updateAirplaneModeTracker()Z

    move-result p1

    .line 752
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result p2

    if-eqz p2, :cond_25

    iget-object p2, p0, Lcom/android/server/wifi/ActiveModeWarden$2;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p2}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmUserManager(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/os/UserManager;

    move-result-object p2

    const/16 v0, 0x3e8

    .line 754
    invoke-static {v0}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v0

    .line 752
    const-string v1, "no_change_wifi_state"

    invoke-virtual {p2, v1, v0}, Landroid/os/UserManager;->hasUserRestrictionForUser(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result p2

    if-eqz p2, :cond_25

    return-void

    :cond_25
    if-eqz p1, :cond_35

    .line 756
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$2;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmSettingsStore(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiSettingsStore;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiSettingsStore;->handleAirplaneModeToggled()V

    .line 757
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$2;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden;->airplaneModeToggled()V

    :cond_35
    return-void
.end method
