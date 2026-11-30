.class Lcom/android/server/wifi/HalDeviceManager$SubsystemRestartListenerProxy;
.super Lcom/android/server/wifi/HalDeviceManager$ListenerProxy;
.source "HalDeviceManager.java"


# direct methods
.method constructor <init>(Lcom/android/server/wifi/HalDeviceManager;Lcom/android/server/wifi/HalDeviceManager$SubsystemRestartListener;Landroid/os/Handler;)V
    .registers 5

    .line 2801
    const-string v0, "SubsystemRestartListenerProxy"

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/android/server/wifi/HalDeviceManager$ListenerProxy;-><init>(Lcom/android/server/wifi/HalDeviceManager;Ljava/lang/Object;Landroid/os/Handler;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected action()V
    .registers 1

    .line 2806
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager$ListenerProxy;->mListener:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/wifi/HalDeviceManager$SubsystemRestartListener;

    invoke-interface {p0}, Lcom/android/server/wifi/HalDeviceManager$SubsystemRestartListener;->onSubsystemRestart()V

    return-void
.end method
