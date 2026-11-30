.class Lcom/android/server/wifi/WifiConnectivityManager$4;
.super Ljava/lang/Object;
.source "WifiConnectivityManager.java"

# interfaces
.implements Lcom/android/server/wifi/WifiDeviceStateChangeManager$StateChangeCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiConnectivityManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiConnectivityManager;)V
    .registers 2

    .line 1636
    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$4;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScreenStateChanged(Z)V
    .registers 2

    .line 1639
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$4;->this$0:Lcom/android/server/wifi/WifiConnectivityManager;

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->-$$Nest$mhandleScreenStateChanged(Lcom/android/server/wifi/WifiConnectivityManager;Z)V

    return-void
.end method
