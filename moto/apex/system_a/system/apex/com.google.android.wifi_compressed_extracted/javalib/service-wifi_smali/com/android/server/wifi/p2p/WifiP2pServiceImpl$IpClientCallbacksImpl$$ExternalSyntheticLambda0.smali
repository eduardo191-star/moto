.class public final synthetic Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl;

.field public final synthetic f$1:Lcom/android/wifi/x/android/net/ip/IIpClient;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl;Lcom/android/wifi/x/android/net/ip/IIpClient;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl;

    iput-object p2, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl$$ExternalSyntheticLambda0;->f$1:Lcom/android/wifi/x/android/net/ip/IIpClient;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl$$ExternalSyntheticLambda0;->f$1:Lcom/android/wifi/x/android/net/ip/IIpClient;

    invoke-static {v0, p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl;->$r8$lambda$HRNw_2OF5uF8xr6zLUb0gF6xIRw(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$IpClientCallbacksImpl;Lcom/android/wifi/x/android/net/ip/IIpClient;)V

    return-void
.end method
