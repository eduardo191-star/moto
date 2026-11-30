.class Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker$IdleTimerParams;
.super Ljava/lang/Object;
.source "ConnectivityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "IdleTimerParams"
.end annotation


# instance fields
.field public final timeout:I

.field public final transportType:I


# direct methods
.method constructor <init>(II)V
    .registers 3

    .line 14738
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14739
    iput p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker$IdleTimerParams;->timeout:I

    .line 14740
    iput p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$LegacyNetworkActivityTracker$IdleTimerParams;->transportType:I

    return-void
.end method
