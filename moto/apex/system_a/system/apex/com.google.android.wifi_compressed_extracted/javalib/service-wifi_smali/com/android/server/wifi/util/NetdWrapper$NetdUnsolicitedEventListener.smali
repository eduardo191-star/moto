.class Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener;
.super Lcom/android/wifi/x/android/net/INetdUnsolicitedEventListener$Stub;
.source "NetdWrapper.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/util/NetdWrapper;


# direct methods
.method public static synthetic $r8$lambda$8y4HIaXKUpx1dXS1izxJ73KPb-c(Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener;->lambda$onInterfaceAdded$0(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$r-lueIEfeMLC2VzbV-k-CskNqyE(Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener;Ljava/lang/String;Z)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener;->lambda$onInterfaceLinkStateChanged$2(Ljava/lang/String;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$rm3ic7zzZXyDmS00fONjV-fj7qM(Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener;Ljava/lang/String;Z)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener;->lambda$onInterfaceChanged$1(Ljava/lang/String;Z)V

    return-void
.end method

.method private constructor <init>(Lcom/android/server/wifi/util/NetdWrapper;)V
    .registers 2

    .line 85
    iput-object p1, p0, Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener;->this$0:Lcom/android/server/wifi/util/NetdWrapper;

    invoke-direct {p0}, Lcom/android/wifi/x/android/net/INetdUnsolicitedEventListener$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/util/NetdWrapper;Lcom/android/server/wifi/util/NetdWrapper-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener;-><init>(Lcom/android/server/wifi/util/NetdWrapper;)V

    return-void
.end method

.method private synthetic lambda$onInterfaceAdded$0(Ljava/lang/String;)V
    .registers 2

    .line 118
    iget-object p0, p0, Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener;->this$0:Lcom/android/server/wifi/util/NetdWrapper;

    invoke-static {p0, p1}, Lcom/android/server/wifi/util/NetdWrapper;->-$$Nest$mnotifyInterfaceAdded(Lcom/android/server/wifi/util/NetdWrapper;Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$onInterfaceChanged$1(Ljava/lang/String;Z)V
    .registers 3

    .line 129
    iget-object p0, p0, Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener;->this$0:Lcom/android/server/wifi/util/NetdWrapper;

    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/util/NetdWrapper;->-$$Nest$mnotifyInterfaceStatusChanged(Lcom/android/server/wifi/util/NetdWrapper;Ljava/lang/String;Z)V

    return-void
.end method

.method private synthetic lambda$onInterfaceLinkStateChanged$2(Ljava/lang/String;Z)V
    .registers 3

    .line 135
    iget-object p0, p0, Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener;->this$0:Lcom/android/server/wifi/util/NetdWrapper;

    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/util/NetdWrapper;->-$$Nest$mnotifyInterfaceLinkStateChanged(Lcom/android/server/wifi/util/NetdWrapper;Ljava/lang/String;Z)V

    return-void
.end method


# virtual methods
.method public getInterfaceHash()Ljava/lang/String;
    .registers 1

    .line 156
    const-string p0, "c1bb4eac63bf70e3b1fc43f626693deafb43c5b0"

    return-object p0
.end method

.method public getInterfaceVersion()I
    .registers 1

    .line 0
    const/16 p0, 0x12

    return p0
.end method

.method public onInterfaceAdded(Ljava/lang/String;)V
    .registers 4

    .line 118
    iget-object v0, p0, Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener;->this$0:Lcom/android/server/wifi/util/NetdWrapper;

    invoke-static {v0}, Lcom/android/server/wifi/util/NetdWrapper;->-$$Nest$fgetmHandler(Lcom/android/server/wifi/util/NetdWrapper;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onInterfaceAddressRemoved(Ljava/lang/String;Ljava/lang/String;II)V
    .registers 5

    .line 0
    return-void
.end method

.method public onInterfaceAddressUpdated(Ljava/lang/String;Ljava/lang/String;II)V
    .registers 5

    .line 0
    return-void
.end method

.method public onInterfaceChanged(Ljava/lang/String;Z)V
    .registers 5

    .line 129
    iget-object v0, p0, Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener;->this$0:Lcom/android/server/wifi/util/NetdWrapper;

    invoke-static {v0}, Lcom/android/server/wifi/util/NetdWrapper;->-$$Nest$fgetmHandler(Lcom/android/server/wifi/util/NetdWrapper;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener;Ljava/lang/String;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onInterfaceClassActivityChanged(ZIJI)V
    .registers 6

    .line 0
    return-void
.end method

.method public onInterfaceDnsServerInfo(Ljava/lang/String;J[Ljava/lang/String;)V
    .registers 5

    .line 0
    return-void
.end method

.method public onInterfaceLinkStateChanged(Ljava/lang/String;Z)V
    .registers 5

    .line 135
    iget-object v0, p0, Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener;->this$0:Lcom/android/server/wifi/util/NetdWrapper;

    invoke-static {v0}, Lcom/android/server/wifi/util/NetdWrapper;->-$$Nest$fgetmHandler(Lcom/android/server/wifi/util/NetdWrapper;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/util/NetdWrapper$NetdUnsolicitedEventListener;Ljava/lang/String;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onInterfaceRemoved(Ljava/lang/String;)V
    .registers 2

    .line 0
    return-void
.end method

.method public onQuotaLimitReached(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 0
    return-void
.end method

.method public onRouteChanged(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 0
    return-void
.end method

.method public onStrictCleartextDetected(ILjava/lang/String;)V
    .registers 3

    .line 0
    return-void
.end method
