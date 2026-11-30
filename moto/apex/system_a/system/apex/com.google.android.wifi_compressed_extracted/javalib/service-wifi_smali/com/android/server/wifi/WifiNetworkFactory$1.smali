.class Lcom/android/server/wifi/WifiNetworkFactory$1;
.super Ljava/lang/Object;
.source "WifiNetworkFactory.java"

# interfaces
.implements Lcom/android/server/wifi/WifiDeviceStateChangeManager$StateChangeCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiNetworkFactory;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiNetworkFactory;)V
    .registers 2

    .line 626
    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkFactory$1;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScreenStateChanged(Z)V
    .registers 2

    .line 629
    iget-object p0, p0, Lcom/android/server/wifi/WifiNetworkFactory$1;->this$0:Lcom/android/server/wifi/WifiNetworkFactory;

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiNetworkFactory;->-$$Nest$mhandleScreenStateChanged(Lcom/android/server/wifi/WifiNetworkFactory;Z)V

    return-void
.end method
