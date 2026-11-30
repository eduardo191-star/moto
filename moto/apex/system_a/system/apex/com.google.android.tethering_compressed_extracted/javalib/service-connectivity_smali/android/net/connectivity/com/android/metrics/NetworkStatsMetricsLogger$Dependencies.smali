.class public Landroid/net/connectivity/com/android/metrics/NetworkStatsMetricsLogger$Dependencies;
.super Ljava/lang/Object;
.source "NetworkStatsMetricsLogger.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/metrics/NetworkStatsMetricsLogger;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public writeRecorderFileReadingStats(IIIIIIIIZ)V
    .registers 21

    if-eqz p9, :cond_5

    const/4 p0, 0x1

    :goto_3
    move v10, p0

    goto :goto_7

    :cond_5
    const/4 p0, 0x2

    goto :goto_3

    :goto_7
    const/16 v0, 0x30f

    const/4 v1, 0x1

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    .line 67
    invoke-static/range {v0 .. v10}, Landroid/net/connectivity/com/android/server/ConnectivityStatsLog;->write(IIIIIIIIIII)V

    return-void
.end method
