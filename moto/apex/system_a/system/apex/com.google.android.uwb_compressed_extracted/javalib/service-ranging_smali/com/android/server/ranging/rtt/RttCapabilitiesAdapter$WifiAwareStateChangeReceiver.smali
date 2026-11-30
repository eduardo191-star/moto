.class Lcom/android/server/ranging/rtt/RttCapabilitiesAdapter$WifiAwareStateChangeReceiver;
.super Landroid/content/BroadcastReceiver;
.source "RttCapabilitiesAdapter.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/ranging/rtt/RttCapabilitiesAdapter;


# direct methods
.method private constructor <init>(Lcom/android/server/ranging/rtt/RttCapabilitiesAdapter;)V
    .registers 2

    .line 95
    iput-object p1, p0, Lcom/android/server/ranging/rtt/RttCapabilitiesAdapter$WifiAwareStateChangeReceiver;->this$0:Lcom/android/server/ranging/rtt/RttCapabilitiesAdapter;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/ranging/rtt/RttCapabilitiesAdapter;Lcom/android/server/ranging/rtt/RttCapabilitiesAdapter-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/rtt/RttCapabilitiesAdapter$WifiAwareStateChangeReceiver;-><init>(Lcom/android/server/ranging/rtt/RttCapabilitiesAdapter;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 99
    iget-object p1, p0, Lcom/android/server/ranging/rtt/RttCapabilitiesAdapter$WifiAwareStateChangeReceiver;->this$0:Lcom/android/server/ranging/rtt/RttCapabilitiesAdapter;

    invoke-virtual {p1}, Lcom/android/server/ranging/CapabilitiesProvider$CapabilitiesAdapter;->getAvailabilityListener()Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;

    move-result-object p1

    if-eqz p1, :cond_12

    .line 101
    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttCapabilitiesAdapter$WifiAwareStateChangeReceiver;->this$0:Lcom/android/server/ranging/rtt/RttCapabilitiesAdapter;

    .line 102
    invoke-virtual {p0}, Lcom/android/server/ranging/rtt/RttCapabilitiesAdapter;->getAvailability()I

    move-result p0

    const/4 p2, 0x1

    .line 101
    invoke-virtual {p1, p0, p2}, Lcom/android/server/ranging/CapabilitiesProvider$TechnologyAvailabilityListener;->onAvailabilityChange(II)V

    :cond_12
    return-void
.end method
