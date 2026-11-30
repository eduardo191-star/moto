.class Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized$1;
.super Landroid/net/wifi/aware/IWifiAwareMacAddressProvider$Stub;
.source "RttServiceImpl.java"


# instance fields
.field final synthetic this$1:Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;

.field final synthetic val$request:Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;


# direct methods
.method public static synthetic $r8$lambda$K223QWuzgLT71KQ5thj_5FRcrYM(Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized$1;Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;[Landroid/net/wifi/aware/MacAddrMapping;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized$1;->lambda$macAddress$0(Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;[Landroid/net/wifi/aware/MacAddrMapping;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;)V
    .registers 3

    .line 1671
    iput-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized$1;->this$1:Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;

    iput-object p2, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized$1;->val$request:Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;

    invoke-direct {p0}, Landroid/net/wifi/aware/IWifiAwareMacAddressProvider$Stub;-><init>()V

    return-void
.end method

.method private synthetic lambda$macAddress$0(Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;[Landroid/net/wifi/aware/MacAddrMapping;)V
    .registers 3

    .line 1677
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized$1;->this$1:Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;

    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->-$$Nest$mprocessReceivedAwarePeerMacAddresses(Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;[Landroid/net/wifi/aware/MacAddrMapping;)V

    return-void
.end method


# virtual methods
.method public macAddress([Landroid/net/wifi/aware/MacAddrMapping;)V
    .registers 5

    .line 1675
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized$1;->this$1:Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;

    iget-object v0, v0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized$1;->val$request:Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;

    new-instance v2, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized$1$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v1, p1}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized$1$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized$1;Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;[Landroid/net/wifi/aware/MacAddrMapping;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
