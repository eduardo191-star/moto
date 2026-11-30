.class Lcom/android/server/wifi/ClientModeImpl$WifiVcnNetworkPolicyChangeListener;
.super Ljava/lang/Object;
.source "ClientModeImpl.java"

# interfaces
.implements Landroid/net/vcn/VcnManager$VcnNetworkPolicyChangeListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/ClientModeImpl;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/ClientModeImpl;)V
    .registers 2

    .line 9113
    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$WifiVcnNetworkPolicyChangeListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/ClientModeImpl;Lcom/android/server/wifi/ClientModeImpl-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl$WifiVcnNetworkPolicyChangeListener;-><init>(Lcom/android/server/wifi/ClientModeImpl;)V

    return-void
.end method


# virtual methods
.method public onPolicyChanged()V
    .registers 3

    .line 9117
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$WifiVcnNetworkPolicyChangeListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    if-nez v1, :cond_7

    return-void

    .line 9122
    :cond_7
    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetTag(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "VCN policy changed, updating NetworkCapabilities."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 9123
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$WifiVcnNetworkPolicyChangeListener;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->updateCapabilities()V

    return-void
.end method
