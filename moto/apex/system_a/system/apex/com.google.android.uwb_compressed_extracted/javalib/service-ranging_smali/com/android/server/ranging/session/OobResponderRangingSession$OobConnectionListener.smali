.class Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener;
.super Ljava/lang/Object;
.source "OobResponderRangingSession.java"

# interfaces
.implements Lcom/android/x/ranging/com/google/common/util/concurrent/FutureCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/ranging/session/OobResponderRangingSession;


# direct methods
.method public static synthetic $r8$lambda$3Z8n-AG3yfL39-cfUGlU6TBews0(Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener;Ljava/lang/Void;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener;->lambda$onSuccess$0(Ljava/lang/Void;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    return-object p0
.end method

.method private constructor <init>(Lcom/android/server/ranging/session/OobResponderRangingSession;)V
    .registers 2

    .line 115
    iput-object p1, p0, Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener;->this$0:Lcom/android/server/ranging/session/OobResponderRangingSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/ranging/session/OobResponderRangingSession;Lcom/android/server/ranging/session/OobResponderRangingSession-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener;-><init>(Lcom/android/server/ranging/session/OobResponderRangingSession;)V

    return-void
.end method

.method private synthetic lambda$onSuccess$0(Ljava/lang/Void;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;
    .registers 2

    .line 123
    iget-object p0, p0, Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener;->this$0:Lcom/android/server/ranging/session/OobResponderRangingSession;

    invoke-static {p0}, Lcom/android/server/ranging/session/OobResponderRangingSession;->-$$Nest$fgetmOobConnection(Lcom/android/server/ranging/session/OobResponderRangingSession;)Lcom/android/server/ranging/oob/OobController$OobConnection;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/ranging/oob/OobController$OobConnection;->receiveData()Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public onFailure(Ljava/lang/Throwable;)V
    .registers 5

    .line 144
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x0

    :goto_4
    invoke-static {p1, v0}, Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener$$ExternalSyntheticTypeSwitchClass2;->switchDispatch(Ljava/lang/Object;I)I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_4b

    if-eq v0, v1, :cond_29

    .line 155
    invoke-static {}, Lcom/android/server/ranging/session/OobResponderRangingSession;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Stopping session due to OOB connection failure "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 156
    iget-object p0, p0, Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener;->this$0:Lcom/android/server/ranging/session/OobResponderRangingSession;

    const/4 p1, 0x6

    invoke-static {p0, p1}, Lcom/android/server/ranging/session/OobResponderRangingSession;->-$$Nest$mstopSessionForReason(Lcom/android/server/ranging/session/OobResponderRangingSession;I)V

    return-void

    .line 149
    :cond_29
    check-cast p1, Lcom/android/server/ranging/oob/OobController$ConnectionClosedException;

    .line 150
    invoke-static {}, Lcom/android/server/ranging/session/OobResponderRangingSession;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Stopping session due to unexpected OOB connection closure with reason "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 151
    invoke-virtual {p1}, Lcom/android/server/ranging/oob/OobController$ConnectionClosedException;->getReason()I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 150
    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    iget-object p0, p0, Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener;->this$0:Lcom/android/server/ranging/session/OobResponderRangingSession;

    const/4 p1, 0x5

    invoke-static {p0, p1}, Lcom/android/server/ranging/session/OobResponderRangingSession;->-$$Nest$mstopSessionForReason(Lcom/android/server/ranging/session/OobResponderRangingSession;I)V

    return-void

    .line 145
    :cond_4b
    move-object v0, p1

    check-cast v0, Lcom/android/server/ranging/oob/OobController$ConnectionClosedException;

    .line 146
    invoke-virtual {v0}, Lcom/android/server/ranging/oob/OobController$ConnectionClosedException;->getReason()I

    move-result v0

    if-eqz v0, :cond_56

    move v0, v1

    goto :goto_4

    .line 147
    :cond_56
    invoke-static {}, Lcom/android/server/ranging/session/OobResponderRangingSession;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string p1, "No longer listening for OOB messages- OOB connection closed by local request"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .registers 2

    .line 115
    check-cast p1, [B

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener;->onSuccess([B)V

    return-void
.end method

.method public onSuccess([B)V
    .registers 5

    .line 118
    invoke-static {p1}, Lcom/android/server/ranging/oob/packets/OobMessage;->fromBytes([B)Lcom/android/server/ranging/oob/packets/OobMessage;

    move-result-object p1

    .line 119
    invoke-static {}, Lcom/android/server/ranging/session/OobResponderRangingSession;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Received "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener$$ExternalSyntheticTypeSwitchClass1;->switchDispatch(Ljava/lang/Object;I)I

    move-result v0

    if-eqz v0, :cond_87

    const/4 v1, 0x1

    if-eq v0, v1, :cond_67

    const/4 v1, 0x2

    if-eq v0, v1, :cond_4d

    .line 136
    invoke-static {}, Lcom/android/server/ranging/session/OobResponderRangingSession;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Received unexpected OOB message with id "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/android/server/ranging/oob/packets/OobMessage;->getId()Lcom/android/server/ranging/oob/packets/MessageId;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    iget-object p1, p0, Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener;->this$0:Lcom/android/server/ranging/session/OobResponderRangingSession;

    invoke-static {p1}, Lcom/android/server/ranging/session/OobResponderRangingSession;->-$$Nest$fgetmOobConnection(Lcom/android/server/ranging/session/OobResponderRangingSession;)Lcom/android/server/ranging/oob/OobController$OobConnection;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/ranging/oob/OobController$OobConnection;->receiveData()Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    move-result-object p1

    goto :goto_9e

    .line 129
    :cond_4d
    check-cast p1, Lcom/android/server/ranging/oob/packets/StopRequest;

    .line 130
    iget-object v0, p0, Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener;->this$0:Lcom/android/server/ranging/session/OobResponderRangingSession;

    .line 131
    invoke-virtual {p1}, Lcom/android/server/ranging/oob/packets/StopRequest;->getTechnologiesToStop()Lcom/android/server/ranging/oob/packets/TechnologySet;

    move-result-object p1

    invoke-static {p1}, Lcom/android/server/ranging/common/RangingUtils;->technologyBitset(Lcom/android/server/ranging/oob/packets/TechnologySet;)Ljava/util/EnumSet;

    move-result-object p1

    .line 130
    # invokes: Lcom/android/server/ranging/session/BaseRangingSession;->stopTechnologies(Ljava/util/Set;I)V
    invoke-static {v0, p1, v1}, Lcom/android/server/ranging/session/OobResponderRangingSession;->access$101(Lcom/android/server/ranging/session/OobResponderRangingSession;Ljava/util/Set;I)V

    .line 133
    iget-object p1, p0, Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener;->this$0:Lcom/android/server/ranging/session/OobResponderRangingSession;

    invoke-static {p1}, Lcom/android/server/ranging/session/OobResponderRangingSession;->-$$Nest$fgetmOobConnection(Lcom/android/server/ranging/session/OobResponderRangingSession;)Lcom/android/server/ranging/oob/OobController$OobConnection;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/ranging/oob/OobController$OobConnection;->receiveData()Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    move-result-object p1

    goto :goto_9e

    .line 124
    :cond_67
    check-cast p1, Lcom/android/server/ranging/oob/packets/ConfigurationRequest;

    .line 125
    iget-object v0, p0, Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener;->this$0:Lcom/android/server/ranging/session/OobResponderRangingSession;

    invoke-static {v0}, Lcom/android/server/ranging/session/OobResponderRangingSession;->-$$Nest$fgetmProtocol(Lcom/android/server/ranging/session/OobResponderRangingSession;)Lcom/android/server/ranging/oob/OobResponderProtocol;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener;->this$0:Lcom/android/server/ranging/session/OobResponderRangingSession;

    invoke-static {v2}, Lcom/android/server/ranging/session/OobResponderRangingSession;->-$$Nest$fgetmPeer(Lcom/android/server/ranging/session/OobResponderRangingSession;)Landroid/ranging/oob/OobHandle;

    move-result-object v2

    .line 126
    invoke-virtual {v1, v2, p1}, Lcom/android/server/ranging/oob/OobResponderProtocol;->getConfigurations(Landroid/ranging/oob/OobHandle;Lcom/android/server/ranging/oob/packets/ConfigurationRequest;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p1

    .line 125
    # invokes: Lcom/android/server/ranging/session/BaseRangingSession;->start(Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;)V
    invoke-static {v0, p1}, Lcom/android/server/ranging/session/OobResponderRangingSession;->access$001(Lcom/android/server/ranging/session/OobResponderRangingSession;Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;)V

    .line 127
    iget-object p1, p0, Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener;->this$0:Lcom/android/server/ranging/session/OobResponderRangingSession;

    invoke-static {p1}, Lcom/android/server/ranging/session/OobResponderRangingSession;->-$$Nest$fgetmOobConnection(Lcom/android/server/ranging/session/OobResponderRangingSession;)Lcom/android/server/ranging/oob/OobController$OobConnection;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/ranging/oob/OobController$OobConnection;->receiveData()Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    move-result-object p1

    goto :goto_9e

    .line 121
    :cond_87
    check-cast p1, Lcom/android/server/ranging/oob/packets/CapabilitiesRequest;

    .line 122
    iget-object v0, p0, Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener;->this$0:Lcom/android/server/ranging/session/OobResponderRangingSession;

    invoke-static {v0, p1}, Lcom/android/server/ranging/session/OobResponderRangingSession;->-$$Nest$msendCapabilityResponse(Lcom/android/server/ranging/session/OobResponderRangingSession;Lcom/android/server/ranging/oob/packets/CapabilitiesRequest;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    move-result-object p1

    new-instance v0, Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener;)V

    iget-object v1, p0, Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener;->this$0:Lcom/android/server/ranging/session/OobResponderRangingSession;

    invoke-static {v1}, Lcom/android/server/ranging/session/OobResponderRangingSession;->-$$Nest$fgetmOobExecutor(Lcom/android/server/ranging/session/OobResponderRangingSession;)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;->transformAsync(Lcom/android/x/ranging/com/google/common/util/concurrent/AsyncFunction;Ljava/util/concurrent/Executor;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    move-result-object p1

    .line 137
    :goto_9e
    iget-object v0, p0, Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener;->this$0:Lcom/android/server/ranging/session/OobResponderRangingSession;

    invoke-static {v0}, Lcom/android/server/ranging/session/OobResponderRangingSession;->-$$Nest$fgetmOobConnectionListener(Lcom/android/server/ranging/session/OobResponderRangingSession;)Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/ranging/session/OobResponderRangingSession$OobConnectionListener;->this$0:Lcom/android/server/ranging/session/OobResponderRangingSession;

    invoke-static {p0}, Lcom/android/server/ranging/session/OobResponderRangingSession;->-$$Nest$fgetmOobExecutor(Lcom/android/server/ranging/session/OobResponderRangingSession;)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object p0

    .line 139
    invoke-virtual {p1, v0, p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;->addCallback(Lcom/android/x/ranging/com/google/common/util/concurrent/FutureCallback;Ljava/util/concurrent/Executor;)V

    return-void
.end method
