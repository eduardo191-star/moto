.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$2$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$2;

.field public final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$2;Ljava/util/List;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$2$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$2;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$2$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$2$$ExternalSyntheticLambda0;->f$0:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$2;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$2$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$2;->$r8$lambda$G2Gm5ILYIm0drhb5oknQ3PJn1qs(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$2;Ljava/util/List;)V

    return-void
.end method
