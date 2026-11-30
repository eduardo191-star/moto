.class Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$2;
.super Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;
.source "KeepaliveStatsTracker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;-><init>(Landroid/content/Context;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$Dependencies;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;


# direct methods
.method public static synthetic $r8$lambda$G2Gm5ILYIm0drhb5oknQ3PJn1qs(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$2;Ljava/util/List;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$2;->lambda$onSubscriptionsChanged$0(Ljava/util/List;)V

    return-void
.end method

.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;)V
    .registers 2

    .line 351
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$2;->this$0:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;

    invoke-direct {p0}, Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;-><init>()V

    return-void
.end method

.method private synthetic lambda$onSubscriptionsChanged$0(Ljava/util/List;)V
    .registers 5

    .line 361
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$2;->this$0:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->-$$Nest$fgetmCachedCarrierIdPerSubId(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;)Landroid/util/SparseIntArray;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->clear()V

    .line 363
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/SubscriptionInfo;

    .line 364
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$2;->this$0:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->-$$Nest$fgetmCachedCarrierIdPerSubId(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;)Landroid/util/SparseIntArray;

    move-result-object v1

    invoke-virtual {v0}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v2

    .line 365
    invoke-virtual {v0}, Landroid/telephony/SubscriptionInfo;->getCarrierId()I

    move-result v0

    .line 364
    invoke-virtual {v1, v2, v0}, Landroid/util/SparseIntArray;->put(II)V

    goto :goto_d

    :cond_2b
    return-void
.end method


# virtual methods
.method public onSubscriptionsChanged()V
    .registers 4

    .line 354
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$2;->this$0:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->-$$Nest$fgetmSubscriptionManager(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;)Landroid/telephony/SubscriptionManager;

    move-result-object v0

    .line 355
    invoke-virtual {v0}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfoList()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_d

    return-void

    .line 360
    :cond_d
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$2;->this$0:Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;->-$$Nest$fgetmConnectivityServiceHandler(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$2$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$2$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/connectivity/KeepaliveStatsTracker$2;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
