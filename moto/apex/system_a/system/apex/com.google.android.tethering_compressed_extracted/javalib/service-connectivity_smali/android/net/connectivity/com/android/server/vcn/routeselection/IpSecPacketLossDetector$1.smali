.class Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$1;
.super Landroid/content/BroadcastReceiver;
.source "IpSecPacketLossDetector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/net/Network;Landroid/net/connectivity/com/android/server/vcn/VcnCarrierConfig;Landroid/net/connectivity/com/android/server/vcn/routeselection/NetworkMetricMonitor$NetworkMetricMonitorCallback;Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$Dependencies;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;)V
    .registers 2

    .line 243
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$1;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 246
    const-string p1, "android.os.action.DEVICE_IDLE_MODE_CHANGED"

    .line 247
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    .line 246
    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d

    goto :goto_2b

    .line 251
    :cond_d
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$1;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->-$$Nest$fgetmPowerManager(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;)Landroid/os/PowerManager;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/PowerManager;->isDeviceIdleMode()Z

    move-result p1

    .line 254
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$1;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;

    if-eqz p1, :cond_20

    const/4 p0, 0x0

    .line 252
    invoke-static {p2, p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->-$$Nest$fputmLastIpSecTransformState(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;Landroid/net/IpSecTransformState;)V

    return-void

    .line 254
    :cond_20
    invoke-static {p2}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->-$$Nest$mcanStart(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;)Z

    move-result p1

    if-eqz p1, :cond_2b

    .line 255
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$1;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->start()V

    :cond_2b
    :goto_2b
    return-void
.end method
