.class public Lcom/android/server/wifi/WifiP2pConnection;
.super Ljava/lang/Object;
.source "WifiP2pConnection.java"


# instance fields
.field private final mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

.field private final mContext:Landroid/content/Context;

.field private mDisabledState:Z

.field private final mHandler:Landroid/os/Handler;

.field private final mReplyChannel:Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

.field private mTemporarilyDisconnectWifi:Z

.field private mWifiP2pChannel:Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;


# direct methods
.method static bridge synthetic -$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/WifiP2pConnection;)Lcom/android/server/wifi/ActiveModeWarden;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiP2pConnection;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiP2pChannel(Lcom/android/server/wifi/WifiP2pConnection;)Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiP2pConnection;->mWifiP2pChannel:Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmTemporarilyDisconnectWifi(Lcom/android/server/wifi/WifiP2pConnection;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiP2pConnection;->mTemporarilyDisconnectWifi:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$msendMessageToAllClientModeImpls(Lcom/android/server/wifi/WifiP2pConnection;Landroid/os/Message;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiP2pConnection;->sendMessageToAllClientModeImpls(Landroid/os/Message;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/server/wifi/ActiveModeWarden;)V
    .registers 5

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    new-instance v0, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    invoke-direct {v0}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiP2pConnection;->mReplyChannel:Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    const/4 v0, 0x0

    .line 46
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiP2pConnection;->mTemporarilyDisconnectWifi:Z

    .line 49
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiP2pConnection;->mDisabledState:Z

    .line 52
    iput-object p1, p0, Lcom/android/server/wifi/WifiP2pConnection;->mContext:Landroid/content/Context;

    .line 53
    new-instance p1, Lcom/android/server/wifi/WifiP2pConnection$P2pHandler;

    invoke-direct {p1, p0, p2}, Lcom/android/server/wifi/WifiP2pConnection$P2pHandler;-><init>(Lcom/android/server/wifi/WifiP2pConnection;Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/android/server/wifi/WifiP2pConnection;->mHandler:Landroid/os/Handler;

    .line 54
    iput-object p3, p0, Lcom/android/server/wifi/WifiP2pConnection;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    return-void
.end method

.method private isP2pSupported()Z
    .registers 2

    .line 129
    iget-object p0, p0, Lcom/android/server/wifi/WifiP2pConnection;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v0, "android.hardware.wifi.direct"

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private obtainMessageWithWhatAndArg2(Landroid/os/Message;I)Landroid/os/Message;
    .registers 3

    .line 183
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object p0

    .line 184
    iput p2, p0, Landroid/os/Message;->what:I

    .line 185
    iget p1, p1, Landroid/os/Message;->arg2:I

    iput p1, p0, Landroid/os/Message;->arg2:I

    return-object p0
.end method

.method private sendMessageToAllClientModeImpls(Landroid/os/Message;)V
    .registers 4

    .line 58
    iget-object p0, p0, Lcom/android/server/wifi/WifiP2pConnection;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getClientModeManagers()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/ClientModeManager;

    .line 61
    invoke-static {p1}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/android/server/wifi/ClientMode;->sendMessageToClientModeImpl(Landroid/os/Message;)V

    goto :goto_a

    :cond_1e
    return-void
.end method


# virtual methods
.method public handleBootCompleted()V
    .registers 4

    .line 119
    invoke-direct {p0}, Lcom/android/server/wifi/WifiP2pConnection;->isP2pSupported()Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_13

    .line 121
    :cond_7
    iget-object v0, p0, Lcom/android/server/wifi/WifiP2pConnection;->mContext:Landroid/content/Context;

    const-class v1, Landroid/net/wifi/p2p/WifiP2pManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/p2p/WifiP2pManager;

    if-nez v0, :cond_14

    :goto_13
    return-void

    .line 124
    :cond_14
    new-instance v1, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    invoke-direct {v1}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;-><init>()V

    iput-object v1, p0, Lcom/android/server/wifi/WifiP2pConnection;->mWifiP2pChannel:Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    .line 125
    iget-object v2, p0, Lcom/android/server/wifi/WifiP2pConnection;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/android/server/wifi/WifiP2pConnection;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/net/wifi/p2p/WifiP2pManager;->getP2pStateMachineMessenger()Landroid/os/Messenger;

    move-result-object v0

    invoke-virtual {v1, v2, p0, v0}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->connect(Landroid/content/Context;Landroid/os/Handler;Landroid/os/Messenger;)V

    return-void
.end method

.method public isConnected()Z
    .registers 1

    .line 134
    iget-object p0, p0, Lcom/android/server/wifi/WifiP2pConnection;->mWifiP2pChannel:Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public isP2pInDisabledState()Z
    .registers 1

    .line 200
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiP2pConnection;->mDisabledState:Z

    return p0
.end method

.method public replyToMessage(Landroid/os/Message;I)V
    .registers 4

    .line 172
    iget-object v0, p1, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    if-nez v0, :cond_5

    return-void

    .line 173
    :cond_5
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/WifiP2pConnection;->obtainMessageWithWhatAndArg2(Landroid/os/Message;I)Landroid/os/Message;

    move-result-object p2

    .line 174
    iget-object p0, p0, Lcom/android/server/wifi/WifiP2pConnection;->mReplyChannel:Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->replyToMessage(Landroid/os/Message;Landroid/os/Message;)V

    return-void
.end method

.method public sendMessage(I)Z
    .registers 3

    .line 139
    iget-object p0, p0, Lcom/android/server/wifi/WifiP2pConnection;->mWifiP2pChannel:Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    if-nez p0, :cond_12

    .line 140
    new-instance p0, Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Throwable;-><init>()V

    const-string p1, "WifiP2pConnection"

    const-string v0, "Tried to sendMessage to uninitialized mWifiP2pChannel!"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return p0

    .line 143
    :cond_12
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(I)V

    const/4 p0, 0x1

    return p0
.end method

.method public sendMessage(II)Z
    .registers 3

    .line 149
    iget-object p0, p0, Lcom/android/server/wifi/WifiP2pConnection;->mWifiP2pChannel:Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    if-nez p0, :cond_12

    .line 150
    new-instance p0, Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Throwable;-><init>()V

    const-string p1, "WifiP2pConnection"

    const-string p2, "Tried to sendMessage to uninitialized mWifiP2pChannel!"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return p0

    .line 153
    :cond_12
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(II)V

    const/4 p0, 0x1

    return p0
.end method

.method public sendMessage(III)Z
    .registers 4

    .line 159
    iget-object p0, p0, Lcom/android/server/wifi/WifiP2pConnection;->mWifiP2pChannel:Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;

    if-nez p0, :cond_12

    .line 160
    new-instance p0, Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Throwable;-><init>()V

    const-string p1, "WifiP2pConnection"

    const-string p2, "Tried to sendMessage to uninitialized mWifiP2pChannel!"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return p0

    .line 163
    :cond_12
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/wifi/x/com/android/internal/util/AsyncChannel;->sendMessage(III)V

    const/4 p0, 0x1

    return p0
.end method

.method public setP2pInDisabledState(Z)V
    .registers 2

    .line 195
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiP2pConnection;->mDisabledState:Z

    return-void
.end method

.method public shouldTemporarilyDisconnectWifi()Z
    .registers 1

    .line 191
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiP2pConnection;->mTemporarilyDisconnectWifi:Z

    return p0
.end method
