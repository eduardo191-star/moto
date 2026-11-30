.class Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;
.super Ljava/lang/Object;
.source "OobInitiatorRangingSession.java"

# interfaces
.implements Ljava/lang/AutoCloseable;
.implements Lcom/android/server/ranging/engine/RangingEngine$EngineListener;


# instance fields
.field final mConnection:Lcom/android/server/ranging/oob/OobController$OobConnection;

.field final mDevice:Landroid/ranging/RangingDevice;

.field mEngine:Lcom/android/server/ranging/engine/RangingEngine;

.field final mOobCompleted:Lcom/android/x/ranging/com/google/common/util/concurrent/SettableFuture;

.field final synthetic this$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;


# direct methods
.method public static synthetic $r8$lambda$KDFxL_AHm_CuVShYL4ubdAKQPnc(Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;Ljava/lang/Void;)Ljava/lang/Object;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->lambda$startTechnologies$2(Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;Ljava/lang/Void;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$QD66HijnMYW42sb8K7aZnFedhTk(Ljava/util/Map;Lcom/android/server/ranging/RangingTechnology;)Z
    .registers 3

    .line 128
    sget-object v0, Lcom/android/server/ranging/RangingTechnology;->UWB:Lcom/android/server/ranging/RangingTechnology;

    if-eq p1, v0, :cond_14

    .line 130
    invoke-virtual {p1}, Lcom/android/server/ranging/RangingTechnology;->toByte()B

    move-result p1

    invoke-static {p1}, Lcom/android/server/ranging/oob/packets/Technology;->fromByte(B)Lcom/android/server/ranging/oob/packets/Technology;

    move-result-object p1

    .line 129
    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$m0aKxdndcCSW6Z71Qf3E6MicDl4(Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;Ljava/util/Set;Ljava/lang/Void;)Ljava/lang/Object;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->lambda$stopTechnologies$3(Ljava/util/Set;Ljava/lang/Void;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$nwYIBWuDET46O2mODn8Y7IM5JFQ(Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;Lcom/android/server/ranging/RangingTechnology;)Ljava/util/Set;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->lambda$startTechnologies$1(Lcom/android/server/ranging/RangingTechnology;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Lcom/android/server/ranging/oob/OobController$OobConnection;)V
    .registers 3

    .line 111
    iput-object p1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->this$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 112
    invoke-virtual {p2}, Lcom/android/server/ranging/oob/OobController$OobConnection;->getHandle()Landroid/ranging/oob/OobHandle;

    move-result-object p1

    invoke-virtual {p1}, Landroid/ranging/oob/OobHandle;->getRangingDevice()Landroid/ranging/RangingDevice;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->mDevice:Landroid/ranging/RangingDevice;

    .line 113
    iput-object p2, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->mConnection:Lcom/android/server/ranging/oob/OobController$OobConnection;

    .line 114
    invoke-static {}, Lcom/android/x/ranging/com/google/common/util/concurrent/SettableFuture;->create()Lcom/android/x/ranging/com/google/common/util/concurrent/SettableFuture;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->mOobCompleted:Lcom/android/x/ranging/com/google/common/util/concurrent/SettableFuture;

    return-void
.end method

.method private synthetic lambda$startTechnologies$1(Lcom/android/server/ranging/RangingTechnology;)Ljava/util/Set;
    .registers 2

    .line 163
    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->mDevice:Landroid/ranging/RangingDevice;

    invoke-static {p0}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$startTechnologies$2(Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;Ljava/lang/Void;)Ljava/lang/Object;
    .registers 3

    .line 174
    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->this$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    # invokes: Lcom/android/server/ranging/session/BaseRangingSession;->start(Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;)V
    invoke-static {p0, p1}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->access$101(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private synthetic lambda$stopTechnologies$3(Ljava/util/Set;Ljava/lang/Void;)Ljava/lang/Object;
    .registers 3

    .line 183
    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->this$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    const/16 p2, 0x9

    # invokes: Lcom/android/server/ranging/session/BaseRangingSession;->stopTechnologies(Ljava/util/Set;I)V
    invoke-static {p0, p1, p2}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->access$001(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Ljava/util/Set;I)V

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public close()V
    .registers 3

    .line 191
    iget-object v0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->mConnection:Lcom/android/server/ranging/oob/OobController$OobConnection;

    invoke-virtual {v0}, Lcom/android/server/ranging/oob/OobController$OobConnection;->close()V

    .line 192
    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->mOobCompleted:Lcom/android/x/ranging/com/google/common/util/concurrent/SettableFuture;

    new-instance v0, Lcom/android/server/ranging/oob/OobController$ConnectionClosedException;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/server/ranging/oob/OobController$ConnectionClosedException;-><init>(I)V

    invoke-virtual {p0, v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/SettableFuture;->setException(Ljava/lang/Throwable;)Z

    return-void
.end method

.method public createRangingEngine(Lcom/android/server/ranging/oob/packets/TechnologyTransitioning;Ljava/util/Map;)V
    .registers 6

    .line 122
    const-string v0, "rangingTechnologyTransitioning"

    invoke-static {v0}, Lcom/android/server/ranging/RangingInjector;->isFlagEnabled(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_cd

    iget-object v0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->this$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    invoke-static {v0}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->-$$Nest$fgetmConfig(Lcom/android/server/ranging/session/OobInitiatorRangingSession;)Landroid/ranging/oob/OobInitiatorRangingConfig;

    move-result-object v0

    .line 123
    invoke-virtual {v0}, Landroid/ranging/oob/OobInitiatorRangingConfig;->getRangingMode()I

    move-result v0

    if-nez v0, :cond_cd

    if-eqz p1, :cond_cd

    .line 125
    invoke-interface {p2}, Ljava/util/Map;->size()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_cd

    sget-object v0, Lcom/android/server/ranging/oob/packets/Technology;->Uwb:Lcom/android/server/ranging/oob/packets/Technology$Uwb;

    invoke-interface {p2, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_cd

    .line 127
    iget-object v0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->this$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    iget-object v0, v0, Lcom/android/server/ranging/session/BaseRangingSession;->mInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-virtual {v0}, Lcom/android/server/ranging/RangingInjector;->getTechnologyRanking()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v2, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer$$ExternalSyntheticLambda0;

    invoke-direct {v2, p2}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer$$ExternalSyntheticLambda0;-><init>(Ljava/util/Map;)V

    .line 128
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p2

    .line 131
    invoke-interface {p2}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object p2

    .line 132
    invoke-virtual {p2}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/server/ranging/RangingTechnology;

    const/4 v0, 0x0

    .line 134
    invoke-static {p1, v0}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer$$ExternalSyntheticTypeSwitchClass4;->switchDispatch(Ljava/lang/Object;I)I

    move-result v0

    if-eqz v0, :cond_9c

    const/4 v2, 0x1

    if-eq v0, v2, :cond_6d

    if-eq v0, v1, :cond_57

    new-instance p0, Ljava/lang/RuntimeException;

    const/4 p1, 0x0

    invoke-direct {p0, p1, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p0

    .line 147
    :cond_57
    check-cast p1, Lcom/android/server/ranging/oob/packets/TechnologyTransitioning$Reserved;

    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Unexpected technology transitioning "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 141
    :cond_6d
    check-cast p1, Lcom/android/server/ranging/oob/packets/TechnologyTransitioning$NotSupported;

    .line 142
    invoke-static {}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Using break-before-make transitioning UWB <-> "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    new-instance p1, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;

    .line 144
    invoke-virtual {p2}, Lcom/android/server/ranging/RangingTechnology;->toByte()B

    move-result p2

    invoke-static {p2}, Lcom/android/server/ranging/RangingTechnology;->fromByte(B)Lcom/android/server/ranging/RangingTechnology;

    move-result-object p2

    iget-object v0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->this$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    invoke-static {v0}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->-$$Nest$fgetmOobExecutor(Lcom/android/server/ranging/session/OobInitiatorRangingSession;)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->this$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    iget-object v1, v1, Lcom/android/server/ranging/session/BaseRangingSession;->mInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-direct {p1, p2, p0, v0, v1}, Lcom/android/server/ranging/engine/UwbBreakBeforeMakeEngine;-><init>(Lcom/android/server/ranging/RangingTechnology;Lcom/android/server/ranging/engine/RangingEngine$EngineListener;Ljava/util/concurrent/Executor;Lcom/android/server/ranging/RangingInjector;)V

    goto :goto_ca

    .line 135
    :cond_9c
    check-cast p1, Lcom/android/server/ranging/oob/packets/TechnologyTransitioning$MakeBeforeBreak;

    .line 136
    invoke-static {}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Using make-before-break transitioning UWB <-> "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    new-instance p1, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;

    .line 138
    invoke-virtual {p2}, Lcom/android/server/ranging/RangingTechnology;->toByte()B

    move-result p2

    invoke-static {p2}, Lcom/android/server/ranging/RangingTechnology;->fromByte(B)Lcom/android/server/ranging/RangingTechnology;

    move-result-object p2

    iget-object v0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->this$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    invoke-static {v0}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->-$$Nest$fgetmOobExecutor(Lcom/android/server/ranging/session/OobInitiatorRangingSession;)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->this$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    iget-object v1, v1, Lcom/android/server/ranging/session/BaseRangingSession;->mInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-direct {p1, p2, p0, v0, v1}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;-><init>(Lcom/android/server/ranging/RangingTechnology;Lcom/android/server/ranging/engine/RangingEngine$EngineListener;Ljava/util/concurrent/Executor;Lcom/android/server/ranging/RangingInjector;)V

    .line 147
    :goto_ca
    iput-object p1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->mEngine:Lcom/android/server/ranging/engine/RangingEngine;

    return-void

    .line 151
    :cond_cd
    new-instance p1, Lcom/android/server/ranging/engine/StaticRangingEngine;

    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p2

    iget-object v0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->this$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    invoke-static {v0}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->-$$Nest$fgetmConfig(Lcom/android/server/ranging/session/OobInitiatorRangingSession;)Landroid/ranging/oob/OobInitiatorRangingConfig;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->this$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    iget-object v1, v1, Lcom/android/server/ranging/session/BaseRangingSession;->mInjector:Lcom/android/server/ranging/RangingInjector;

    invoke-direct {p1, p2, v0, v1}, Lcom/android/server/ranging/engine/StaticRangingEngine;-><init>(Ljava/util/Set;Landroid/ranging/oob/OobInitiatorRangingConfig;Lcom/android/server/ranging/RangingInjector;)V

    iput-object p1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->mEngine:Lcom/android/server/ranging/engine/RangingEngine;

    return-void
.end method

.method public declared-synchronized startTechnologies(Ljava/util/Set;)V
    .registers 8

    const-string v0, "RangingEngine wanted "

    const-string v1, "Sending "

    monitor-enter p0

    .line 160
    :try_start_5
    iget-object v2, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->this$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    invoke-static {v2}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->-$$Nest$fgetmConfigManager(Lcom/android/server/ranging/session/OobInitiatorRangingSession;)Lcom/android/server/ranging/session/ConfigurationManager;

    move-result-object v2

    invoke-interface {p1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v3

    .line 162
    invoke-static {}, Ljava/util/function/Function;->identity()Ljava/util/function/Function;

    move-result-object v4

    new-instance v5, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer$$ExternalSyntheticLambda1;

    invoke-direct {v5, p0}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;)V

    .line 161
    invoke-static {v4, v5}, Ljava/util/stream/Collectors;->toMap(Ljava/util/function/Function;Ljava/util/function/Function;)Ljava/util/stream/Collector;

    move-result-object v4

    .line 160
    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    invoke-virtual {v2, v3}, Lcom/android/server/ranging/session/ConfigurationManager;->getLocalConfigs(Ljava/util/Map;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object v2

    .line 164
    iget-object v3, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->this$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    invoke-static {v3}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->-$$Nest$fgetmConfigManager(Lcom/android/server/ranging/session/OobInitiatorRangingSession;)Lcom/android/server/ranging/session/ConfigurationManager;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->mDevice:Landroid/ranging/RangingDevice;

    invoke-virtual {v3, v4, p1}, Lcom/android/server/ranging/session/ConfigurationManager;->getRemoteConfigs(Landroid/ranging/RangingDevice;Ljava/util/Set;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p1
    :try_end_32
    .catch Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException; {:try_start_5 .. :try_end_32} :catch_6d
    .catchall {:try_start_5 .. :try_end_32} :catchall_6b

    .line 170
    :try_start_32
    iget-object v0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->this$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    invoke-static {v0}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->-$$Nest$fgetmProtocol(Lcom/android/server/ranging/session/OobInitiatorRangingSession;)Lcom/android/server/ranging/oob/OobInitiatorProtocol;

    move-result-object v0

    iget-object v3, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->mDevice:Landroid/ranging/RangingDevice;

    invoke-virtual {v0, v3, p1}, Lcom/android/server/ranging/oob/OobInitiatorProtocol;->getConfigurationRequest(Landroid/ranging/RangingDevice;Ljava/util/Set;)Lcom/android/server/ranging/oob/packets/ConfigurationRequest;

    move-result-object p1

    .line 171
    invoke-static {}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 172
    iget-object v0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->mConnection:Lcom/android/server/ranging/oob/OobController$OobConnection;

    invoke-virtual {p1}, Lcom/android/server/ranging/oob/packets/ConfigurationRequest;->toBytes()[B

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/server/ranging/oob/OobController$OobConnection;->sendData([B)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    move-result-object p1

    new-instance v0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, v2}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;)V

    iget-object v1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->this$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    invoke-static {v1}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->-$$Nest$fgetmOobExecutor(Lcom/android/server/ranging/session/OobInitiatorRangingSession;)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v1

    .line 173
    invoke-virtual {p1, v0, v1}, Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;->transform(Lcom/android/x/ranging/com/google/common/base/Function;Ljava/util/concurrent/Executor;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;
    :try_end_69
    .catchall {:try_start_32 .. :try_end_69} :catchall_6b

    .line 177
    monitor-exit p0

    return-void

    :catchall_6b
    move-exception p1

    goto :goto_91

    .line 166
    :catch_6d
    :try_start_6d
    invoke-static {}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " on "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->mDevice:Landroid/ranging/RangingDevice;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " but we failed to agree on a configuration"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8f
    .catchall {:try_start_6d .. :try_end_8f} :catchall_6b

    .line 168
    monitor-exit p0

    return-void

    :goto_91
    :try_start_91
    monitor-exit p0
    :try_end_92
    .catchall {:try_start_91 .. :try_end_92} :catchall_6b

    throw p1
.end method

.method public declared-synchronized stopTechnologies(Ljava/util/Set;)V
    .registers 4

    monitor-enter p0

    .line 181
    :try_start_1
    iget-object v0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->this$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->-$$Nest$msendStopRangingMessage(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;Ljava/util/Set;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    move-result-object v0

    new-instance v1, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;Ljava/util/Set;)V

    iget-object p1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->this$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    invoke-static {p1}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->-$$Nest$fgetmOobExecutor(Lcom/android/server/ranging/session/OobInitiatorRangingSession;)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object p1

    .line 182
    invoke-virtual {v0, v1, p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;->transform(Lcom/android/x/ranging/com/google/common/base/Function;Ljava/util/concurrent/Executor;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;
    :try_end_15
    .catchall {:try_start_1 .. :try_end_15} :catchall_17

    .line 187
    monitor-exit p0

    return-void

    :catchall_17
    move-exception p1

    :try_start_18
    monitor-exit p0
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_17

    throw p1
.end method
