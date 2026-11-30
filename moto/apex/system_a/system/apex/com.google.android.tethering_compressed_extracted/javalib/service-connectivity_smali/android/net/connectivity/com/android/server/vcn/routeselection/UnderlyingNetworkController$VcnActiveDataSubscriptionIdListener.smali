.class Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$VcnActiveDataSubscriptionIdListener;
.super Landroid/telephony/TelephonyCallback;
.source "UnderlyingNetworkController.java"

# interfaces
.implements Landroid/telephony/TelephonyCallback$ActiveDataSubscriptionIdListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "VcnActiveDataSubscriptionIdListener"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;


# direct methods
.method private constructor <init>(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)V
    .registers 2

    .line 734
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$VcnActiveDataSubscriptionIdListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    invoke-direct {p0}, Landroid/telephony/TelephonyCallback;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$VcnActiveDataSubscriptionIdListener;-><init>(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)V

    return-void
.end method


# virtual methods
.method public onActiveDataSubscriptionIdChanged(I)V
    .registers 2

    .line 738
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$VcnActiveDataSubscriptionIdListener;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;->-$$Nest$mreevaluateNetworks(Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;)V

    return-void
.end method
