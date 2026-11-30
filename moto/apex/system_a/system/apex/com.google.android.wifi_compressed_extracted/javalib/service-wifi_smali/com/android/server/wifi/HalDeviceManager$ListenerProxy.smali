.class abstract Lcom/android/server/wifi/HalDeviceManager$ListenerProxy;
.super Ljava/lang/Object;
.source "HalDeviceManager.java"


# instance fields
.field private mHandler:Landroid/os/Handler;

.field protected mListener:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/HalDeviceManager;Ljava/lang/Object;Landroid/os/Handler;Ljava/lang/String;)V
    .registers 5

    .line 2791
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2792
    iput-object p2, p0, Lcom/android/server/wifi/HalDeviceManager$ListenerProxy;->mListener:Ljava/lang/Object;

    .line 2793
    iput-object p3, p0, Lcom/android/server/wifi/HalDeviceManager$ListenerProxy;->mHandler:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 2

    .line 2781
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager$ListenerProxy;->mListener:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/wifi/HalDeviceManager$ListenerProxy;

    iget-object p1, p1, Lcom/android/server/wifi/HalDeviceManager$ListenerProxy;->mListener:Ljava/lang/Object;

    if-ne p0, p1, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public hashCode()I
    .registers 1

    .line 2786
    iget-object p0, p0, Lcom/android/server/wifi/HalDeviceManager$ListenerProxy;->mListener:Ljava/lang/Object;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0
.end method
