.class Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientHandler;
.super Landroid/os/Handler;
.source "WifiP2pServiceImpl.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;Ljava/lang/String;Landroid/os/Looper;)V
    .registers 4

    .line 647
    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientHandler;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    .line 648
    invoke-direct {p0, p3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 3

    .line 653
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 654
    iget v0, p1, Landroid/os/Message;->what:I

    sparse-switch v0, :sswitch_data_2a

    .line 698
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "ClientHandler.handleMessage ignoring msg="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiP2pService"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 695
    :sswitch_1c
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$ClientHandler;->this$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;->-$$Nest$fgetmP2pStateMachine(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl;)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;

    move-result-object p0

    invoke-static {p1}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(Landroid/os/Message;)V

    return-void

    :sswitch_data_2a
    .sparse-switch
        0x22001 -> :sswitch_1c
        0x22004 -> :sswitch_1c
        0x22007 -> :sswitch_1c
        0x2200a -> :sswitch_1c
        0x2200d -> :sswitch_1c
        0x22010 -> :sswitch_1c
        0x22013 -> :sswitch_1c
        0x22015 -> :sswitch_1c
        0x22017 -> :sswitch_1c
        0x2201c -> :sswitch_1c
        0x2201f -> :sswitch_1c
        0x22022 -> :sswitch_1c
        0x22025 -> :sswitch_1c
        0x22028 -> :sswitch_1c
        0x2202b -> :sswitch_1c
        0x2202e -> :sswitch_1c
        0x22033 -> :sswitch_1c
        0x22036 -> :sswitch_1c
        0x22039 -> :sswitch_1c
        0x2203b -> :sswitch_1c
        0x2203e -> :sswitch_1c
        0x22041 -> :sswitch_1c
        0x22044 -> :sswitch_1c
        0x22047 -> :sswitch_1c
        0x22052 -> :sswitch_1c
        0x22055 -> :sswitch_1c
        0x22057 -> :sswitch_1c
        0x2205a -> :sswitch_1c
        0x2205c -> :sswitch_1c
        0x2205e -> :sswitch_1c
        0x22060 -> :sswitch_1c
        0x22061 -> :sswitch_1c
        0x22063 -> :sswitch_1c
        0x22066 -> :sswitch_1c
        0x2206b -> :sswitch_1c
        0x2206e -> :sswitch_1c
        0x22071 -> :sswitch_1c
        0x22074 -> :sswitch_1c
        0x22077 -> :sswitch_1c
        0x2207a -> :sswitch_1c
    .end sparse-switch
.end method
