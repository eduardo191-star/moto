.class Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubIdCallbackProxy;
.super Landroid/net/wifi/IRestrictAutoJoinToSubIdCallback$Stub;
.source "WifiManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/wifi/WifiManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RestrictAutoJoinToSubIdCallbackProxy"
.end annotation


# instance fields
.field private blacklist mCallback:Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubscriptionIdCallback;

.field private blacklist mExecutor:Ljava/util/concurrent/Executor;


# direct methods
.method public static synthetic blacklist $r8$lambda$5BuQDWvONeu3D87zTf7iO2KDndQ(Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubIdCallbackProxy;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubIdCallbackProxy;->lambda$onRestrictionsStopped$1()V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$cZCCRj6YA0qi-K-zuQ_cDr4rW8U(Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubIdCallbackProxy;I)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubIdCallbackProxy;->lambda$onRestrictionStarted$0(I)V

    return-void
.end method

.method constructor blacklist <init>(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubscriptionIdCallback;)V
    .registers 3
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubscriptionIdCallback;

    .line 8122
    invoke-direct {p0}, Landroid/net/wifi/IRestrictAutoJoinToSubIdCallback$Stub;-><init>()V

    .line 8123
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8124
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8125
    iput-object p1, p0, Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubIdCallbackProxy;->mExecutor:Ljava/util/concurrent/Executor;

    .line 8126
    iput-object p2, p0, Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubIdCallbackProxy;->mCallback:Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubscriptionIdCallback;

    .line 8127
    return-void
.end method

.method private synthetic blacklist lambda$onRestrictionStarted$0(I)V
    .registers 3
    .param p1, "subscriptionId"    # I

    .line 8134
    iget-object v0, p0, Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubIdCallbackProxy;->mCallback:Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubscriptionIdCallback;

    invoke-interface {v0, p1}, Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubscriptionIdCallback;->onRestrictionStarted(I)V

    return-void
.end method

.method private synthetic blacklist lambda$onRestrictionsStopped$1()V
    .registers 2

    .line 8142
    iget-object v0, p0, Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubIdCallbackProxy;->mCallback:Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubscriptionIdCallback;

    invoke-interface {v0}, Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubscriptionIdCallback;->onRestrictionsStopped()V

    return-void
.end method


# virtual methods
.method public blacklist onRestrictionStarted(I)V
    .registers 4
    .param p1, "subscriptionId"    # I

    .line 8131
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RestrictAutoJoinToSubIdCallbackProxy: onRestrictionStarted: subId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiManager"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 8133
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 8134
    iget-object v0, p0, Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubIdCallbackProxy;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v1, Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubIdCallbackProxy$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubIdCallbackProxy$$ExternalSyntheticLambda1;-><init>(Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubIdCallbackProxy;I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 8135
    return-void
.end method

.method public blacklist onRestrictionsStopped()V
    .registers 3

    .line 8139
    const-string v0, "WifiManager"

    const-string v1, "RestrictAutoJoinToSubIdCallbackProxy: onRestrictionsStopped"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 8141
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 8142
    iget-object v0, p0, Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubIdCallbackProxy;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v1, Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubIdCallbackProxy$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubIdCallbackProxy$$ExternalSyntheticLambda0;-><init>(Landroid/net/wifi/WifiManager$RestrictAutoJoinToSubIdCallbackProxy;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 8143
    return-void
.end method
