.class Lcom/android/server/ranging/session/BaseRangingSession$AdapterListener;
.super Ljava/lang/Object;
.source "BaseRangingSession.java"

# interfaces
.implements Lcom/android/server/ranging/RangingAdapter$Callback;


# instance fields
.field private final mConfig:Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;

.field final synthetic this$0:Lcom/android/server/ranging/session/BaseRangingSession;


# direct methods
.method constructor <init>(Lcom/android/server/ranging/session/BaseRangingSession;Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;)V
    .registers 3

    .line 349
    iput-object p1, p0, Lcom/android/server/ranging/session/BaseRangingSession$AdapterListener;->this$0:Lcom/android/server/ranging/session/BaseRangingSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 350
    iput-object p2, p0, Lcom/android/server/ranging/session/BaseRangingSession$AdapterListener;->mConfig:Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;

    return-void
.end method

.method private maybeOverridden(I)I
    .registers 3

    const/4 v0, 0x1

    if-ne p1, v0, :cond_24

    .line 415
    iget-object v0, p0, Lcom/android/server/ranging/session/BaseRangingSession$AdapterListener;->this$0:Lcom/android/server/ranging/session/BaseRangingSession;

    invoke-static {v0}, Lcom/android/server/ranging/session/BaseRangingSession;->-$$Nest$fgetmStopReasonOverride(Lcom/android/server/ranging/session/BaseRangingSession;)Ljava/util/concurrent/ConcurrentMap;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/ranging/session/BaseRangingSession$AdapterListener;->mConfig:Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;

    invoke-interface {v0, p0}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-static {p0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_24
    return p1
.end method


# virtual methods
.method public onClosed(I)V
    .registers 5

    .line 401
    iget-object v0, p0, Lcom/android/server/ranging/session/BaseRangingSession$AdapterListener;->this$0:Lcom/android/server/ranging/session/BaseRangingSession;

    monitor-enter v0

    .line 402
    :try_start_3
    iget-object v1, p0, Lcom/android/server/ranging/session/BaseRangingSession$AdapterListener;->this$0:Lcom/android/server/ranging/session/BaseRangingSession;

    invoke-static {v1}, Lcom/android/server/ranging/session/BaseRangingSession;->-$$Nest$fgetmAdapters(Lcom/android/server/ranging/session/BaseRangingSession;)Ljava/util/concurrent/ConcurrentMap;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/ranging/session/BaseRangingSession$AdapterListener;->mConfig:Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;

    invoke-interface {v1, v2}, Ljava/util/concurrent/ConcurrentMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 403
    iget-object v1, p0, Lcom/android/server/ranging/session/BaseRangingSession$AdapterListener;->this$0:Lcom/android/server/ranging/session/BaseRangingSession;

    invoke-static {v1}, Lcom/android/server/ranging/session/BaseRangingSession;->-$$Nest$fgetmAdapters(Lcom/android/server/ranging/session/BaseRangingSession;)Ljava/util/concurrent/ConcurrentMap;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/concurrent/ConcurrentMap;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_31

    .line 404
    iget-object v1, p0, Lcom/android/server/ranging/session/BaseRangingSession$AdapterListener;->this$0:Lcom/android/server/ranging/session/BaseRangingSession;

    invoke-static {v1}, Lcom/android/server/ranging/session/BaseRangingSession;->-$$Nest$fgetmStateMachine(Lcom/android/server/ranging/session/BaseRangingSession;)Lcom/android/server/ranging/common/StateMachine;

    move-result-object v1

    sget-object v2, Lcom/android/server/ranging/session/BaseRangingSession$State;->STOPPED:Lcom/android/server/ranging/session/BaseRangingSession$State;

    invoke-virtual {v1, v2}, Lcom/android/server/ranging/common/StateMachine;->setState(Ljava/lang/Enum;)V

    .line 405
    iget-object v1, p0, Lcom/android/server/ranging/session/BaseRangingSession$AdapterListener;->this$0:Lcom/android/server/ranging/session/BaseRangingSession;

    invoke-direct {p0, p1}, Lcom/android/server/ranging/session/BaseRangingSession$AdapterListener;->maybeOverridden(I)I

    move-result p1

    invoke-virtual {v1, p1}, Lcom/android/server/ranging/session/BaseRangingSession;->onSessionClosed(I)V

    goto :goto_31

    :catchall_2f
    move-exception p0

    goto :goto_3e

    .line 407
    :cond_31
    :goto_31
    iget-object p1, p0, Lcom/android/server/ranging/session/BaseRangingSession$AdapterListener;->this$0:Lcom/android/server/ranging/session/BaseRangingSession;

    invoke-static {p1}, Lcom/android/server/ranging/session/BaseRangingSession;->-$$Nest$fgetmStopReasonOverride(Lcom/android/server/ranging/session/BaseRangingSession;)Ljava/util/concurrent/ConcurrentMap;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/ranging/session/BaseRangingSession$AdapterListener;->mConfig:Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;

    invoke-interface {p1, p0}, Ljava/util/concurrent/ConcurrentMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 408
    monitor-exit v0

    return-void

    :goto_3e
    monitor-exit v0
    :try_end_3f
    .catchall {:try_start_3 .. :try_end_3f} :catchall_2f

    throw p0
.end method

.method public onRangingData(Landroid/ranging/RangingDevice;Landroid/ranging/RangingData;)V
    .registers 6

    .line 390
    iget-object v0, p0, Lcom/android/server/ranging/session/BaseRangingSession$AdapterListener;->this$0:Lcom/android/server/ranging/session/BaseRangingSession;

    monitor-enter v0

    .line 391
    :try_start_3
    iget-object v1, p0, Lcom/android/server/ranging/session/BaseRangingSession$AdapterListener;->this$0:Lcom/android/server/ranging/session/BaseRangingSession;

    invoke-static {v1}, Lcom/android/server/ranging/session/BaseRangingSession;->-$$Nest$fgetmStateMachine(Lcom/android/server/ranging/session/BaseRangingSession;)Lcom/android/server/ranging/common/StateMachine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v1

    sget-object v2, Lcom/android/server/ranging/session/BaseRangingSession$State;->STOPPING:Lcom/android/server/ranging/session/BaseRangingSession$State;

    if-eq v1, v2, :cond_31

    iget-object v1, p0, Lcom/android/server/ranging/session/BaseRangingSession$AdapterListener;->this$0:Lcom/android/server/ranging/session/BaseRangingSession;

    invoke-static {v1}, Lcom/android/server/ranging/session/BaseRangingSession;->-$$Nest$fgetmStateMachine(Lcom/android/server/ranging/session/BaseRangingSession;)Lcom/android/server/ranging/common/StateMachine;

    move-result-object v1

    .line 392
    invoke-virtual {v1}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v1

    sget-object v2, Lcom/android/server/ranging/session/BaseRangingSession$State;->STOPPED:Lcom/android/server/ranging/session/BaseRangingSession$State;

    if-eq v1, v2, :cond_31

    .line 394
    iget-object p0, p0, Lcom/android/server/ranging/session/BaseRangingSession$AdapterListener;->this$0:Lcom/android/server/ranging/session/BaseRangingSession;

    invoke-static {p0}, Lcom/android/server/ranging/session/BaseRangingSession;->-$$Nest$fgetmPeers(Lcom/android/server/ranging/session/BaseRangingSession;)Ljava/util/concurrent/ConcurrentMap;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/ranging/session/Peer;

    invoke-virtual {p0, p2}, Lcom/android/server/ranging/session/Peer;->feedToFusionEngine(Landroid/ranging/RangingData;)V

    goto :goto_31

    :catchall_2f
    move-exception p0

    goto :goto_33

    .line 396
    :cond_31
    :goto_31
    monitor-exit v0

    return-void

    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_3 .. :try_end_34} :catchall_2f

    throw p0
.end method

.method public onStarted(Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;)V
    .registers 8

    .line 355
    iget-object v0, p0, Lcom/android/server/ranging/session/BaseRangingSession$AdapterListener;->this$0:Lcom/android/server/ranging/session/BaseRangingSession;

    monitor-enter v0

    .line 356
    :try_start_3
    invoke-virtual {p1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->iterator()Lcom/android/x/ranging/com/google/common/collect/UnmodifiableIterator;

    move-result-object v1

    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/ranging/RangingDevice;

    .line 357
    iget-object v3, p0, Lcom/android/server/ranging/session/BaseRangingSession$AdapterListener;->this$0:Lcom/android/server/ranging/session/BaseRangingSession;

    invoke-static {v3}, Lcom/android/server/ranging/session/BaseRangingSession;->-$$Nest$fgetmPeers(Lcom/android/server/ranging/session/BaseRangingSession;)Ljava/util/concurrent/ConcurrentMap;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/concurrent/ConcurrentMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2b

    .line 358
    invoke-static {}, Lcom/android/server/ranging/session/BaseRangingSession;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    const-string v3, "onStarted peer not found"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_7

    :catchall_29
    move-exception p0

    goto :goto_57

    .line 361
    :cond_2b
    iget-object v3, p0, Lcom/android/server/ranging/session/BaseRangingSession$AdapterListener;->this$0:Lcom/android/server/ranging/session/BaseRangingSession;

    invoke-static {v3}, Lcom/android/server/ranging/session/BaseRangingSession;->-$$Nest$fgetmStateMachine(Lcom/android/server/ranging/session/BaseRangingSession;)Lcom/android/server/ranging/common/StateMachine;

    move-result-object v3

    sget-object v4, Lcom/android/server/ranging/session/BaseRangingSession$State;->STARTING:Lcom/android/server/ranging/session/BaseRangingSession$State;

    sget-object v5, Lcom/android/server/ranging/session/BaseRangingSession$State;->STARTED:Lcom/android/server/ranging/session/BaseRangingSession$State;

    invoke-virtual {v3, v4, v5}, Lcom/android/server/ranging/common/StateMachine;->transition(Ljava/lang/Enum;Ljava/lang/Enum;)Z

    .line 362
    iget-object v3, p0, Lcom/android/server/ranging/session/BaseRangingSession$AdapterListener;->this$0:Lcom/android/server/ranging/session/BaseRangingSession;

    invoke-static {v3}, Lcom/android/server/ranging/session/BaseRangingSession;->-$$Nest$fgetmPeers(Lcom/android/server/ranging/session/BaseRangingSession;)Ljava/util/concurrent/ConcurrentMap;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/ranging/session/Peer;

    iget-object v3, p0, Lcom/android/server/ranging/session/BaseRangingSession$AdapterListener;->mConfig:Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;

    invoke-virtual {v2, v3}, Lcom/android/server/ranging/session/Peer;->setUsingTechnology(Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;)V

    goto :goto_7

    .line 364
    :cond_4a
    iget-object v1, p0, Lcom/android/server/ranging/session/BaseRangingSession$AdapterListener;->this$0:Lcom/android/server/ranging/session/BaseRangingSession;

    iget-object p0, p0, Lcom/android/server/ranging/session/BaseRangingSession$AdapterListener;->mConfig:Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;

    invoke-interface {p0}, Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;->getTechnology()Lcom/android/server/ranging/RangingTechnology;

    move-result-object p0

    invoke-virtual {v1, p0, p1}, Lcom/android/server/ranging/session/BaseRangingSession;->onTechnologyStarted(Lcom/android/server/ranging/RangingTechnology;Ljava/util/Set;)V

    .line 365
    monitor-exit v0

    return-void

    :goto_57
    monitor-exit v0
    :try_end_58
    .catchall {:try_start_3 .. :try_end_58} :catchall_29

    throw p0
.end method

.method public onStopped(Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;I)V
    .registers 8

    .line 372
    iget-object v0, p0, Lcom/android/server/ranging/session/BaseRangingSession$AdapterListener;->this$0:Lcom/android/server/ranging/session/BaseRangingSession;

    monitor-enter v0

    .line 373
    :try_start_3
    invoke-virtual {p1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->iterator()Lcom/android/x/ranging/com/google/common/collect/UnmodifiableIterator;

    move-result-object v1

    :cond_7
    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_50

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/ranging/RangingDevice;

    .line 374
    iget-object v3, p0, Lcom/android/server/ranging/session/BaseRangingSession$AdapterListener;->this$0:Lcom/android/server/ranging/session/BaseRangingSession;

    invoke-static {v3}, Lcom/android/server/ranging/session/BaseRangingSession;->-$$Nest$fgetmPeers(Lcom/android/server/ranging/session/BaseRangingSession;)Ljava/util/concurrent/ConcurrentMap;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/ranging/session/Peer;

    if-nez v3, :cond_2d

    .line 376
    invoke-static {}, Lcom/android/server/ranging/session/BaseRangingSession;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v2

    const-string v3, "onStopped peer not found"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_7

    :catchall_2b
    move-exception p0

    goto :goto_61

    .line 379
    :cond_2d
    iget-object v4, p0, Lcom/android/server/ranging/session/BaseRangingSession$AdapterListener;->mConfig:Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;

    invoke-interface {v4}, Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;->getTechnology()Lcom/android/server/ranging/RangingTechnology;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/server/ranging/session/Peer;->setNotUsingTechnology(Lcom/android/server/ranging/RangingTechnology;)V

    .line 380
    invoke-virtual {v3}, Lcom/android/server/ranging/session/Peer;->getActiveTechnologies()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_7

    .line 381
    iget-object v3, p0, Lcom/android/server/ranging/session/BaseRangingSession$AdapterListener;->this$0:Lcom/android/server/ranging/session/BaseRangingSession;

    invoke-static {v3}, Lcom/android/server/ranging/session/BaseRangingSession;->-$$Nest$fgetmPeers(Lcom/android/server/ranging/session/BaseRangingSession;)Ljava/util/concurrent/ConcurrentMap;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/concurrent/ConcurrentMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/ranging/session/Peer;

    invoke-virtual {v2}, Lcom/android/server/ranging/session/Peer;->close()V

    goto :goto_7

    .line 384
    :cond_50
    iget-object v1, p0, Lcom/android/server/ranging/session/BaseRangingSession$AdapterListener;->this$0:Lcom/android/server/ranging/session/BaseRangingSession;

    iget-object v2, p0, Lcom/android/server/ranging/session/BaseRangingSession$AdapterListener;->mConfig:Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;

    invoke-interface {v2}, Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;->getTechnology()Lcom/android/server/ranging/RangingTechnology;

    move-result-object v2

    invoke-direct {p0, p2}, Lcom/android/server/ranging/session/BaseRangingSession$AdapterListener;->maybeOverridden(I)I

    move-result p0

    invoke-virtual {v1, v2, p1, p0}, Lcom/android/server/ranging/session/BaseRangingSession;->onTechnologyStopped(Lcom/android/server/ranging/RangingTechnology;Ljava/util/Set;I)V

    .line 385
    monitor-exit v0

    return-void

    :goto_61
    monitor-exit v0
    :try_end_62
    .catchall {:try_start_3 .. :try_end_62} :catchall_2b

    throw p0
.end method
