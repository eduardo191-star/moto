.class Lcom/android/server/wifi/HostapdHalHidlImp$HostapdCallback;
.super Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapdCallback$Stub;
.source "HostapdHalHidlImp.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/HostapdHalHidlImp;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/HostapdHalHidlImp;)V
    .registers 2

    .line 1196
    iput-object p1, p0, Lcom/android/server/wifi/HostapdHalHidlImp$HostapdCallback;->this$0:Lcom/android/server/wifi/HostapdHalHidlImp;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/V1_1/IHostapdCallback$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/HostapdHalHidlImp;Lcom/android/server/wifi/HostapdHalHidlImp-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/HostapdHalHidlImp$HostapdCallback;-><init>(Lcom/android/server/wifi/HostapdHalHidlImp;)V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/String;)V
    .registers 4

    .line 1200
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failure on iface "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HostapdHalHidlImp"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1201
    iget-object p0, p0, Lcom/android/server/wifi/HostapdHalHidlImp$HostapdCallback;->this$0:Lcom/android/server/wifi/HostapdHalHidlImp;

    invoke-static {p0}, Lcom/android/server/wifi/HostapdHalHidlImp;->-$$Nest$fgetmSoftApFailureListeners(Lcom/android/server/wifi/HostapdHalHidlImp;)Ljava/util/HashMap;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Runnable;

    if-eqz p0, :cond_24

    .line 1203
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_24
    return-void
.end method
