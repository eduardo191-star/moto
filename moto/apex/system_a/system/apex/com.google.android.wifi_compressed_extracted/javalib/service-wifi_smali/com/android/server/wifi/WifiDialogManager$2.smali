.class Lcom/android/server/wifi/WifiDialogManager$2;
.super Ljava/lang/Object;
.source "WifiDialogManager.java"

# interfaces
.implements Lcom/android/server/wifi/WifiDeviceStateChangeManager$StateChangeCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiDialogManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiDialogManager;)V
    .registers 2

    .line 160
    iput-object p1, p0, Lcom/android/server/wifi/WifiDialogManager$2;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScreenStateChanged(Z)V
    .registers 2

    .line 163
    iget-object p0, p0, Lcom/android/server/wifi/WifiDialogManager$2;->this$0:Lcom/android/server/wifi/WifiDialogManager;

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiDialogManager;->-$$Nest$mhandleScreenStateChanged(Lcom/android/server/wifi/WifiDialogManager;Z)V

    return-void
.end method
