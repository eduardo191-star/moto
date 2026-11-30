.class Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$ExitRapidModeRunnable;
.super Ljava/lang/Object;
.source "IpSecPacketLossDetector.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ExitRapidModeRunnable"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;


# direct methods
.method private constructor <init>(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;)V
    .registers 2

    .line 489
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$ExitRapidModeRunnable;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$ExitRapidModeRunnable;-><init>(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 492
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector$ExitRapidModeRunnable;->this$0:Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;

    const/4 v0, 0x1

    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;->-$$Nest$fputmDetectionMode(Landroid/net/connectivity/com/android/server/vcn/routeselection/IpSecPacketLossDetector;I)V

    return-void
.end method
