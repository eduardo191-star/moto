.class final Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkActivityParams;
.super Ljava/lang/Object;
.source "ConnectivityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ConnectivityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "NetworkActivityParams"
.end annotation


# instance fields
.field public final isActive:Z

.field public final label:I

.field public final timestampNs:J

.field public final uid:I


# direct methods
.method constructor <init>(ZIJI)V
    .registers 6

    .line 14670
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14671
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkActivityParams;->isActive:Z

    .line 14672
    iput p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkActivityParams;->label:I

    .line 14673
    iput-wide p3, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkActivityParams;->timestampNs:J

    .line 14674
    iput p5, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$NetworkActivityParams;->uid:I

    return-void
.end method
