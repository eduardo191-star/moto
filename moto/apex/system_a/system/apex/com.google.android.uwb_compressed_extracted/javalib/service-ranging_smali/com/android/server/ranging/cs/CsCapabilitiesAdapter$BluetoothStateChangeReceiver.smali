.class Lcom/android/server/ranging/cs/CsCapabilitiesAdapter$BluetoothStateChangeReceiver;
.super Landroid/content/BroadcastReceiver;
.source "CsCapabilitiesAdapter.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/ranging/cs/CsCapabilitiesAdapter;


# direct methods
.method private constructor <init>(Lcom/android/server/ranging/cs/CsCapabilitiesAdapter;)V
    .registers 2

    .line 110
    iput-object p1, p0, Lcom/android/server/ranging/cs/CsCapabilitiesAdapter$BluetoothStateChangeReceiver;->this$0:Lcom/android/server/ranging/cs/CsCapabilitiesAdapter;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/ranging/cs/CsCapabilitiesAdapter;Lcom/android/server/ranging/cs/CsCapabilitiesAdapter-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/cs/CsCapabilitiesAdapter$BluetoothStateChangeReceiver;-><init>(Lcom/android/server/ranging/cs/CsCapabilitiesAdapter;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 113
    iget-object p1, p0, Lcom/android/server/ranging/cs/CsCapabilitiesAdapter$BluetoothStateChangeReceiver;->this$0:Lcom/android/server/ranging/cs/CsCapabilitiesAdapter;

    invoke-virtual {p1}, Lcom/android/server/ranging/CapabilitiesProvider$CapabilitiesAdapter;->getAvailabilityListener()Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;

    move-result-object p1

    if-eqz p1, :cond_12

    .line 115
    iget-object p0, p0, Lcom/android/server/ranging/cs/CsCapabilitiesAdapter$BluetoothStateChangeReceiver;->this$0:Lcom/android/server/ranging/cs/CsCapabilitiesAdapter;

    .line 116
    invoke-virtual {p0}, Lcom/android/server/ranging/cs/CsCapabilitiesAdapter;->getAvailability()I

    move-result p0

    const/4 p2, 0x1

    .line 115
    invoke-virtual {p1, p0, p2}, Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;->onAvailabilityChange(II)V

    :cond_12
    return-void
.end method
