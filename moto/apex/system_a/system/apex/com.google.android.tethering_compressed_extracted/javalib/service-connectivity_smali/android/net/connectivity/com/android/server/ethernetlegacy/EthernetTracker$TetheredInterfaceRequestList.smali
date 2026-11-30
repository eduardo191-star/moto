.class Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$TetheredInterfaceRequestList;
.super Landroid/os/RemoteCallbackList;
.source "EthernetTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TetheredInterfaceRequestList"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;


# direct methods
.method public static synthetic $r8$lambda$7j5e9uqFtOGGxedToBrESQotdBs(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;)V
    .registers 1

    .line 0
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->-$$Nest$mmaybeUntetherInterface(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;)V

    return-void
.end method

.method private constructor <init>(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;)V
    .registers 2

    .line 169
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$TetheredInterfaceRequestList;->this$0:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    invoke-direct {p0}, Landroid/os/RemoteCallbackList;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$TetheredInterfaceRequestList;-><init>(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;)V

    return-void
.end method


# virtual methods
.method public onCallbackDied(Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;Ljava/lang/Object;)V
    .registers 3

    .line 173
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$TetheredInterfaceRequestList;->this$0:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;)Landroid/os/Handler;

    move-result-object p1

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$TetheredInterfaceRequestList;->this$0:Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;

    new-instance p2, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$TetheredInterfaceRequestList$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$TetheredInterfaceRequestList$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public bridge synthetic onCallbackDied(Landroid/os/IInterface;Ljava/lang/Object;)V
    .registers 3

    .line 169
    check-cast p1, Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;

    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/android/server/ethernetlegacy/EthernetTracker$TetheredInterfaceRequestList;->onCallbackDied(Landroid/net/connectivity/android/net/ITetheredInterfaceCallback;Ljava/lang/Object;)V

    return-void
.end method
