.class Lcom/android/server/wifi/WifiLockManager$1;
.super Ljava/lang/Object;
.source "WifiLockManager.java"

# interfaces
.implements Lcom/android/server/wifi/WifiDeviceStateChangeManager$StateChangeCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiLockManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiLockManager;)V
    .registers 2

    .line 131
    iput-object p1, p0, Lcom/android/server/wifi/WifiLockManager$1;->this$0:Lcom/android/server/wifi/WifiLockManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScreenStateChanged(Z)V
    .registers 2

    .line 134
    iget-object p0, p0, Lcom/android/server/wifi/WifiLockManager$1;->this$0:Lcom/android/server/wifi/WifiLockManager;

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiLockManager;->-$$Nest$mhandleScreenStateChanged(Lcom/android/server/wifi/WifiLockManager;Z)V

    return-void
.end method
