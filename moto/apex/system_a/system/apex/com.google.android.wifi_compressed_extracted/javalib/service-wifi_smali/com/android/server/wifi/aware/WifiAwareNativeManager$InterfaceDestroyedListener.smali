.class Lcom/android/server/wifi/aware/WifiAwareNativeManager$InterfaceDestroyedListener;
.super Ljava/lang/Object;
.source "WifiAwareNativeManager.java"

# interfaces
.implements Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;


# instance fields
.field public active:Z

.field final synthetic this$0:Lcom/android/server/wifi/aware/WifiAwareNativeManager;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/aware/WifiAwareNativeManager;)V
    .registers 2

    .line 278
    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager$InterfaceDestroyedListener;->this$0:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x1

    .line 280
    iput-boolean p1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager$InterfaceDestroyedListener;->active:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/aware/WifiAwareNativeManager;Lcom/android/server/wifi/aware/WifiAwareNativeManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareNativeManager$InterfaceDestroyedListener;-><init>(Lcom/android/server/wifi/aware/WifiAwareNativeManager;)V

    return-void
.end method


# virtual methods
.method public onDestroyed(Ljava/lang/String;)V
    .registers 3

    .line 284
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager$InterfaceDestroyedListener;->this$0:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-static {p1}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/aware/WifiAwareNativeManager;)Z

    move-result p1

    if-eqz p1, :cond_2b

    .line 285
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Interface was destroyed: mWifiNanIface="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager$InterfaceDestroyedListener;->this$0:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->-$$Nest$fgetmVendorHalNanIface(Lcom/android/server/wifi/aware/WifiAwareNativeManager;)Lcom/android/server/wifi/hal/WifiNanIface;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", active="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager$InterfaceDestroyedListener;->active:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "WifiAwareNativeManager"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 288
    :cond_2b
    iget-boolean p1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager$InterfaceDestroyedListener;->active:Z

    if-eqz p1, :cond_3d

    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager$InterfaceDestroyedListener;->this$0:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    invoke-static {p1}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->-$$Nest$fgetmVendorHalNanIface(Lcom/android/server/wifi/aware/WifiAwareNativeManager;)Lcom/android/server/wifi/hal/WifiNanIface;

    move-result-object p1

    if-eqz p1, :cond_3d

    .line 289
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareNativeManager$InterfaceDestroyedListener;->this$0:Lcom/android/server/wifi/aware/WifiAwareNativeManager;

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareNativeManager;->-$$Nest$mawareIsDown(Lcom/android/server/wifi/aware/WifiAwareNativeManager;Z)V

    :cond_3d
    return-void
.end method
