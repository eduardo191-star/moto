.class Lcom/android/server/wifi/InsecureEapNetworkHandler$OnNetworkUpdateListener;
.super Ljava/lang/Object;
.source "InsecureEapNetworkHandler.java"

# interfaces
.implements Lcom/android/server/wifi/WifiConfigManager$OnNetworkUpdateListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/InsecureEapNetworkHandler;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/InsecureEapNetworkHandler;)V
    .registers 2

    .line 1072
    iput-object p1, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/InsecureEapNetworkHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/InsecureEapNetworkHandler;Lcom/android/server/wifi/InsecureEapNetworkHandler-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/InsecureEapNetworkHandler$OnNetworkUpdateListener;-><init>(Lcom/android/server/wifi/InsecureEapNetworkHandler;)V

    return-void
.end method


# virtual methods
.method public onNetworkRemoved(Landroid/net/wifi/WifiConfiguration;)V
    .registers 3

    if-eqz p1, :cond_24

    .line 1077
    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/InsecureEapNetworkHandler;

    invoke-static {v0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->-$$Nest$fgetmCurrentTofuConfig(Lcom/android/server/wifi/InsecureEapNetworkHandler;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/InsecureEapNetworkHandler;

    invoke-static {v0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->-$$Nest$fgetmTofuAlertDialog(Lcom/android/server/wifi/InsecureEapNetworkHandler;)Lcom/android/server/wifi/WifiDialogManager$DialogHandle;

    move-result-object v0

    if-eqz v0, :cond_24

    iget p1, p1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    iget-object v0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/InsecureEapNetworkHandler;

    invoke-static {v0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->-$$Nest$fgetmCurrentTofuConfig(Lcom/android/server/wifi/InsecureEapNetworkHandler;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    iget v0, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    if-eq p1, v0, :cond_1f

    goto :goto_24

    .line 1081
    :cond_1f
    iget-object p0, p0, Lcom/android/server/wifi/InsecureEapNetworkHandler$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/InsecureEapNetworkHandler;

    invoke-static {p0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->-$$Nest$mdismissDialogAndNotification(Lcom/android/server/wifi/InsecureEapNetworkHandler;)V

    :cond_24
    :goto_24
    return-void
.end method
