.class Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TetheredInterfaceRequestList;
.super Landroid/os/RemoteCallbackList;
.source "EthernetTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TetheredInterfaceRequestList"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;


# direct methods
.method public static synthetic $r8$lambda$J9xCtU-1uw6Qx_mAG1apZGQtlGI(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;)V
    .registers 1

    .line 0
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->-$$Nest$mmaybeUntetherInterface(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;)V

    return-void
.end method

.method private constructor <init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;)V
    .registers 2

    .line 185
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TetheredInterfaceRequestList;->this$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    invoke-direct {p0}, Landroid/os/RemoteCallbackList;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TetheredInterfaceRequestList;-><init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;)V

    return-void
.end method


# virtual methods
.method public onCallbackDied(Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;Ljava/lang/Object;)V
    .registers 3

    .line 189
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TetheredInterfaceRequestList;->this$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;)Landroid/os/Handler;

    move-result-object p1

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TetheredInterfaceRequestList;->this$0:Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;

    new-instance p2, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TetheredInterfaceRequestList$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TetheredInterfaceRequestList$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public bridge synthetic onCallbackDied(Landroid/os/IInterface;Ljava/lang/Object;)V
    .registers 3

    .line 185
    check-cast p1, Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;

    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/android/server/ethernet/EthernetTracker$TetheredInterfaceRequestList;->onCallbackDied(Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;Ljava/lang/Object;)V

    return-void
.end method
