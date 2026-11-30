.class public Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;
.super Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;
.source "NetworkStatsSubscriptionsMonitor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$Delegate;,
        Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;
    }
.end annotation


# instance fields
.field private final mDelegate:Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$Delegate;

.field private final mExecutor:Ljava/util/concurrent/Executor;

.field private final mRatListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

.field private final mSubscriptionManager:Landroid/telephony/SubscriptionManager;

.field private final mTeleManager:Landroid/telephony/TelephonyManager;


# direct methods
.method public static synthetic $r8$lambda$7H4xfKl3IpETaQ9XDzKMnsxQmUs(Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;Landroid/util/Pair;)Z
    .registers 3

    .line 133
    iget-object v0, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, v0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;->equalsKey(ILjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Bhpwpo813jtbbH7RpQMLGuPPBXY(Landroid/util/Pair;Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;)Z
    .registers 3

    .line 117
    iget-object v0, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    invoke-virtual {p1, v0, p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;->equalsKey(ILjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$c3vMIiLmCoTQYItXy4cAUbuA6Uw(Ljava/lang/String;Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;)Z
    .registers 2

    .line 155
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;->-$$Nest$fgetmSubscriberId(Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmDelegate(Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;)Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$Delegate;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;->mDelegate:Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$Delegate;

    return-object p0
.end method

.method constructor <init>(Landroid/content/Context;Ljava/util/concurrent/Executor;Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$Delegate;)V
    .registers 5

    .line 86
    invoke-direct {p0}, Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;-><init>()V

    .line 72
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;->mRatListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 87
    const-string v0, "telephony_subscription_service"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/SubscriptionManager;

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    .line 89
    const-string v0, "phone"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telephony/TelephonyManager;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;->mTeleManager:Landroid/telephony/TelephonyManager;

    .line 90
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;->mExecutor:Ljava/util/concurrent/Executor;

    .line 91
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;->mDelegate:Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$Delegate;

    return-void
.end method

.method private getActiveSubIdList(Landroid/telephony/SubscriptionManager;)Ljava/util/List;
    .registers 5

    .line 141
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 142
    invoke-virtual {p1}, Landroid/telephony/SubscriptionManager;->getCompleteActiveSubscriptionIdList()[I

    move-result-object p1

    .line 143
    array-length v0, p1

    const/4 v1, 0x0

    :goto_b
    if-ge v1, v0, :cond_19

    aget v2, p1, v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    :cond_19
    return-object p0
.end method

.method private handleRemoveRatTypeListener(Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;)V
    .registers 4

    .line 179
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;->mTeleManager:Landroid/telephony/TelephonyManager;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;->-$$Nest$fgetmSubId(Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v0

    .line 180
    invoke-virtual {v0, p1}, Landroid/telephony/TelephonyManager;->unregisterTelephonyCallback(Landroid/telephony/TelephonyCallback;)V

    .line 181
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RAT type listener unregistered for sub "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;->-$$Nest$fgetmSubId(Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NetworkStats"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 182
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;->mRatListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 186
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;->mDelegate:Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$Delegate;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;->-$$Nest$fgetmSubscriberId(Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-interface {p0, p1, v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$Delegate;->onCollapsedRatTypeChanged(Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public getRatTypeForSubscriberId(Ljava/lang/String;)I
    .registers 4

    .line 154
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;->mRatListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->indexOf(Ljava/util/List;Ljava/util/function/Predicate;)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_1b

    .line 156
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;->mRatListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;->-$$Nest$fgetmLastCollapsedRatType(Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;)I

    move-result p0

    return p0

    :cond_1b
    const/4 p0, 0x0

    return p0
.end method

.method public onSubscriptionsChanged()V
    .registers 9

    .line 98
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;->getActiveSubIdList(Landroid/telephony/SubscriptionManager;)Ljava/util/List;

    move-result-object v0

    .line 104
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 105
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_f
    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_38

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 106
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;->mTeleManager:Landroid/telephony/TelephonyManager;

    .line 107
    invoke-virtual {v4, v3}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v3

    invoke-virtual {v3}, Landroid/telephony/TelephonyManager;->getSubscriberId()Ljava/lang/String;

    move-result-object v3

    .line 108
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_f

    .line 109
    new-instance v4, Landroid/util/Pair;

    invoke-direct {v4, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_f

    .line 113
    :cond_38
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x0

    move v3, v2

    :goto_3e
    if-ge v3, v0, :cond_95

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Landroid/util/Pair;

    .line 117
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;->mRatListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v6, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$$ExternalSyntheticLambda1;

    invoke-direct {v6, v4}, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$$ExternalSyntheticLambda1;-><init>(Landroid/util/Pair;)V

    invoke-static {v5, v6}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->any(Ljava/util/List;Ljava/util/function/Predicate;)Z

    move-result v5

    if-eqz v5, :cond_56

    goto :goto_3e

    .line 121
    :cond_56
    new-instance v5, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;

    iget-object v6, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    iget-object v7, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    invoke-direct {v5, p0, v6, v7}, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;-><init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;ILjava/lang/String;)V

    .line 122
    iget-object v6, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;->mRatListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v6, v5}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 125
    iget-object v6, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;->mTeleManager:Landroid/telephony/TelephonyManager;

    iget-object v7, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v6

    iget-object v7, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;->mExecutor:Ljava/util/concurrent/Executor;

    .line 126
    invoke-virtual {v6, v7, v5}, Landroid/telephony/TelephonyManager;->registerTelephonyCallback(Ljava/util/concurrent/Executor;Landroid/telephony/TelephonyCallback;)V

    .line 127
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "RAT type listener registered for sub "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "NetworkStats"

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3e

    .line 130
    :cond_95
    new-instance v0, Ljava/util/ArrayList;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;->mRatListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    :cond_a0
    :goto_a0
    if-ge v2, v3, :cond_b9

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v2, v2, 0x1

    check-cast v4, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;

    .line 132
    new-instance v5, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$$ExternalSyntheticLambda2;

    invoke-direct {v5, v4}, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$$ExternalSyntheticLambda2;-><init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;)V

    invoke-static {v1, v5}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->any(Ljava/util/List;Ljava/util/function/Predicate;)Z

    move-result v5

    if-nez v5, :cond_a0

    .line 134
    invoke-direct {p0, v4}, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;->handleRemoveRatTypeListener(Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;)V

    goto :goto_a0

    :cond_b9
    return-void
.end method

.method public start()V
    .registers 3

    .line 164
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;->mExecutor:Ljava/util/concurrent/Executor;

    invoke-virtual {v0, v1, p0}, Landroid/telephony/SubscriptionManager;->addOnSubscriptionsChangedListener(Ljava/util/concurrent/Executor;Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V

    return-void
.end method

.method public stop()V
    .registers 5

    .line 171
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    invoke-virtual {v0, p0}, Landroid/telephony/SubscriptionManager;->removeOnSubscriptionsChangedListener(Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V

    .line 173
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;->mRatListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_11
    if-ge v2, v1, :cond_1f

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;

    .line 174
    invoke-direct {p0, v3}, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;->handleRemoveRatTypeListener(Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor$RatTypeListener;)V

    goto :goto_11

    :cond_1f
    return-void
.end method
