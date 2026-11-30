.class Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter$1;
.super Landroid/content/BroadcastReceiver;
.source "WifiPdCapabilitiesAdapter.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;


# direct methods
.method constructor <init>(Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;)V
    .registers 2

    .line 164
    iput-object p1, p0, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter$1;->this$0:Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 167
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 168
    const-string p2, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {p2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1e

    .line 169
    iget-object p1, p0, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter$1;->this$0:Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;

    .line 170
    invoke-virtual {p1}, Lcom/android/server/ranging/CapabilitiesProvider$CapabilitiesAdapter;->getAvailabilityListener()Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;

    move-result-object p1

    if-eqz p1, :cond_1e

    .line 172
    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter$1;->this$0:Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;

    invoke-virtual {p0}, Lcom/android/server/ranging/wifipd/WifiPdCapabilitiesAdapter;->getAvailability()I

    move-result p0

    const/4 p2, 0x1

    invoke-virtual {p1, p0, p2}, Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;->onAvailabilityChange(II)V

    :cond_1e
    return-void
.end method
