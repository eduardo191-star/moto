.class Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallbackProxy;
.super Ljava/lang/Object;
.source "HalDeviceManager.java"

# interfaces
.implements Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallback;


# instance fields
.field private mCallback:Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallback;

.field private mHandler:Landroid/os/Handler;


# direct methods
.method public static synthetic $r8$lambda$OM7o6gF2-u8wrZteSXLm1w9zosk(Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallbackProxy;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallbackProxy;->lambda$onRttControllerDestroyed$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$xn2qWmaMK19w1XxvaxQwNgAcatE(Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallbackProxy;Lcom/android/server/wifi/hal/WifiRttController;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallbackProxy;->lambda$onNewRttController$0(Lcom/android/server/wifi/hal/WifiRttController;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/HalDeviceManager;Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallback;Landroid/os/Handler;)V
    .registers 4

    .line 2832
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2833
    iput-object p2, p0, Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallbackProxy;->mCallback:Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallback;

    .line 2834
    iput-object p3, p0, Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallbackProxy;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method private synthetic lambda$onNewRttController$0(Lcom/android/server/wifi/hal/WifiRttController;)V
    .registers 2

    .line 2851
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallbackProxy;->mCallback:Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallback;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallback;->onNewRttController(Lcom/android/server/wifi/hal/WifiRttController;)V

    return-void
.end method

.method private synthetic lambda$onRttControllerDestroyed$1()V
    .registers 1

    .line 2856
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallbackProxy;->mCallback:Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallback;

    invoke-interface {p0}, Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallback;->onRttControllerDestroyed()V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 2

    .line 2841
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallbackProxy;->mCallback:Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallback;

    check-cast p1, Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallbackProxy;

    iget-object p1, p1, Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallbackProxy;->mCallback:Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallback;

    if-ne p0, p1, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public hashCode()I
    .registers 1

    .line 2846
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallbackProxy;->mCallback:Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallback;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method

.method public onNewRttController(Lcom/android/server/wifi/hal/WifiRttController;)V
    .registers 4

    .line 2851
    iget-object v0, p0, Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallbackProxy;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallbackProxy$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallbackProxy$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallbackProxy;Lcom/android/server/wifi/hal/WifiRttController;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onRttControllerDestroyed()V
    .registers 3

    .line 2856
    iget-object v0, p0, Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallbackProxy;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallbackProxy$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallbackProxy$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallbackProxy;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
