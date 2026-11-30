.class public Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics$Dependencies;
.super Ljava/lang/Object;
.source "SatisfiedByLocalNetworkMetrics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method buildStatsEvent(ILandroid/net/NetworkRequest$Type;I)Landroid/util/StatsEvent;
    .registers 4

    const/16 p0, 0x2807

    .line 90
    invoke-static {p2}, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics;->-$$Nest$smrequestTypeToEnum(Landroid/net/NetworkRequest$Type;)I

    move-result p2

    .line 87
    invoke-static {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/net/module/util/FrameworkConnectivityStatsLog;->buildStatsEvent(IIII)Landroid/util/StatsEvent;

    move-result-object p0

    return-object p0
.end method
