.class public Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchMetrics$Dependencies;
.super Ljava/lang/Object;
.source "DefaultNetworkRematchMetrics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchMetrics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public writeStats(JILandroid/net/connectivity/com/android/metrics/DefaultNetworkRematchInfoList;)V
    .registers 5

    const/16 p0, 0x20d

    .line 74
    invoke-virtual {p4}, Landroid/net/connectivity/com/google/protobuf/AbstractMessageLite;->toByteArray()[B

    move-result-object p4

    .line 73
    invoke-static {p0, p1, p2, p3, p4}, Landroid/net/connectivity/com/android/server/ConnectivityStatsLog;->write(IJI[B)V

    return-void
.end method
