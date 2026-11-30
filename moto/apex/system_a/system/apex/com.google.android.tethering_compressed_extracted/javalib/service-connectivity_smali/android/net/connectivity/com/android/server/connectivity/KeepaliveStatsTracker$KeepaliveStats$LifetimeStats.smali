.class public Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats$LifetimeStats;
.super Ljava/lang/Object;
.source "KeepaliveStatsTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LifetimeStats"
.end annotation


# instance fields
.field public final activeLifetimeMs:I

.field public final lifetimeMs:I


# direct methods
.method constructor <init>(II)V
    .registers 3

    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 122
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats$LifetimeStats;->lifetimeMs:I

    .line 123
    iput p2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$KeepaliveStats$LifetimeStats;->activeLifetimeMs:I

    return-void
.end method
