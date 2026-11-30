.class Lcom/android/server/wifi/SarManager$1;
.super Ljava/lang/Object;
.source "SarManager.java"

# interfaces
.implements Lcom/android/server/wifi/WifiDeviceStateChangeManager$StateChangeCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/SarManager;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/SarManager;)V
    .registers 2

    .line 114
    iput-object p1, p0, Lcom/android/server/wifi/SarManager$1;->this$0:Lcom/android/server/wifi/SarManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScreenStateChanged(Z)V
    .registers 2

    .line 117
    iget-object p0, p0, Lcom/android/server/wifi/SarManager$1;->this$0:Lcom/android/server/wifi/SarManager;

    invoke-static {p0, p1}, Lcom/android/server/wifi/SarManager;->-$$Nest$mhandleScreenStateChanged(Lcom/android/server/wifi/SarManager;Z)V

    return-void
.end method
