.class Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListenerProxy;
.super Lcom/android/server/wifi/HalDeviceManager$ListenerProxy;
.source "HalDeviceManager.java"


# instance fields
.field private final mIfaceName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/HalDeviceManager;Ljava/lang/String;Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;Landroid/os/Handler;)V
    .registers 6

    .line 2816
    const-string v0, "InterfaceDestroyedListenerProxy"

    invoke-direct {p0, p1, p3, p4, v0}, Lcom/android/server/wifi/HalDeviceManager$ListenerProxy;-><init>(Lcom/android/server/wifi/HalDeviceManager;Ljava/lang/Object;Landroid/os/Handler;Ljava/lang/String;)V

    .line 2817
    iput-object p2, p0, Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListenerProxy;->mIfaceName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected action()V
    .registers 2

    .line 2822
    iget-object v0, p0, Lcom/android/server/wifi/HalDeviceManager$ListenerProxy;->mListener:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;

    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListenerProxy;->mIfaceName:Ljava/lang/String;

    invoke-interface {v0, p0}, Lcom/android/server/wifi/HalDeviceManager$InterfaceDestroyedListener;->onDestroyed(Ljava/lang/String;)V

    return-void
.end method
