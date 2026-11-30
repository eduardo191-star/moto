.class final Lcom/android/server/wifi/AvailableNetworkNotifier$ConnectActionListener;
.super Landroid/net/wifi/IActionListener$Stub;
.source "AvailableNetworkNotifier.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/AvailableNetworkNotifier;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/AvailableNetworkNotifier;)V
    .registers 2

    .line 277
    iput-object p1, p0, Lcom/android/server/wifi/AvailableNetworkNotifier$ConnectActionListener;->this$0:Lcom/android/server/wifi/AvailableNetworkNotifier;

    invoke-direct {p0}, Landroid/net/wifi/IActionListener$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/AvailableNetworkNotifier;Lcom/android/server/wifi/AvailableNetworkNotifier-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/AvailableNetworkNotifier$ConnectActionListener;-><init>(Lcom/android/server/wifi/AvailableNetworkNotifier;)V

    return-void
.end method


# virtual methods
.method public onFailure(I)V
    .registers 2

    .line 287
    iget-object p0, p0, Lcom/android/server/wifi/AvailableNetworkNotifier$ConnectActionListener;->this$0:Lcom/android/server/wifi/AvailableNetworkNotifier;

    invoke-static {p0}, Lcom/android/server/wifi/AvailableNetworkNotifier;->-$$Nest$mhandleConnectionAttemptFailedToSend(Lcom/android/server/wifi/AvailableNetworkNotifier;)V

    return-void
.end method

.method public onSuccess()V
    .registers 1

    .line 0
    return-void
.end method
