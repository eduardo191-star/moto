.class public Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController$Dependencies;
.super Ljava/lang/Object;
.source "UnderlyingNetworkController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 757
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public newUnderlyingNetworkEvaluator(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/net/Network;Ljava/util/List;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator$NetworkEvaluatorCallback;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;
    .registers 8

    .line 767
    new-instance p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;

    invoke-direct/range {p0 .. p7}, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/net/Network;Ljava/util/List;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/vcn/util/PersistableBundleUtils$PersistableBundleWrapper;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkEvaluator$NetworkEvaluatorCallback;)V

    return-object p0
.end method

.method public newVcnMetrics()Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;
    .registers 1

    .line 779
    new-instance p0, Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;-><init>()V

    return-object p0
.end method
