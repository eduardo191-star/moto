.class Lcom/android/server/wifi/aware/WifiAwareStateManager$CountryCodeChangeCallback;
.super Ljava/lang/Object;
.source "WifiAwareStateManager.java"

# interfaces
.implements Landroid/net/wifi/WifiManager$ActiveCountryCodeChangedCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V
    .registers 2

    .line 832
    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$CountryCodeChangeCallback;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;Lcom/android/server/wifi/aware/WifiAwareStateManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager$CountryCodeChangeCallback;-><init>(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V

    return-void
.end method


# virtual methods
.method public onActiveCountryCodeChanged(Ljava/lang/String;)V
    .registers 4

    .line 837
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$CountryCodeChangeCallback;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fputmAwareBand5InstantCommunicationChannelFreq(Lcom/android/server/wifi/aware/WifiAwareStateManager;I)V

    .line 838
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$CountryCodeChangeCallback;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->reconfigure()V

    .line 839
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$CountryCodeChangeCallback;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmAwareMetrics(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Lcom/android/server/wifi/aware/WifiAwareMetrics;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareMetrics;->handleActiveCountryCodeChanged(Ljava/lang/String;)V

    return-void
.end method

.method public onCountryCodeInactive()V
    .registers 1

    .line 0
    return-void
.end method
