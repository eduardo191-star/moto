.class Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$1;
.super Landroid/content/BroadcastReceiver;
.source "KeepaliveStatsTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;)V
    .registers 2

    .line 307
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 310
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;

    const-string p1, "android.telephony.extra.SUBSCRIPTION_INDEX"

    const/4 v0, -0x1

    .line 311
    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->-$$Nest$fputmCachedDefaultSubscriptionId(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;I)V

    return-void
.end method
