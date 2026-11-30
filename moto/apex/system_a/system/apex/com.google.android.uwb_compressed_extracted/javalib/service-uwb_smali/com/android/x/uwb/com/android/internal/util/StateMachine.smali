.class public abstract Lcom/android/x/uwb/com/android/internal/util/StateMachine;
.super Ljava/lang/Object;
.source "StateMachine.java"


# instance fields
.field private mName:Ljava/lang/String;

.field private mSmHandler:Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler;

.field private mSmThread:Landroid/os/HandlerThread;


# direct methods
.method static bridge synthetic -$$Nest$fgetmName(Lcom/android/x/uwb/com/android/internal/util/StateMachine;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->mName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSmThread(Lcom/android/x/uwb/com/android/internal/util/StateMachine;)Landroid/os/HandlerThread;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->mSmThread:Landroid/os/HandlerThread;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmSmHandler(Lcom/android/x/uwb/com/android/internal/util/StateMachine;Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmSmThread(Lcom/android/x/uwb/com/android/internal/util/StateMachine;Landroid/os/HandlerThread;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->mSmThread:Landroid/os/HandlerThread;

    return-void
.end method

.method protected constructor <init>(Ljava/lang/String;Landroid/os/Handler;)V
    .registers 3

    .line 1340
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1341
    invoke-virtual {p2}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->initStateMachine(Ljava/lang/String;Landroid/os/Looper;)V

    return-void
.end method

.method private initStateMachine(Ljava/lang/String;Landroid/os/Looper;)V
    .registers 4

    .line 1306
    iput-object p1, p0, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->mName:Ljava/lang/String;

    .line 1307
    new-instance p1, Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler;

    const/4 v0, 0x0

    invoke-direct {p1, p2, p0, v0}, Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler;-><init>(Landroid/os/Looper;Lcom/android/x/uwb/com/android/internal/util/StateMachine;Lcom/android/x/uwb/com/android/internal/util/StateMachine-IA;)V

    iput-object p1, p0, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler;

    return-void
.end method


# virtual methods
.method public final addState(Lcom/android/x/uwb/com/android/internal/util/State;)V
    .registers 3

    .line 1374
    iget-object p0, p0, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler;

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler;->-$$Nest$maddState(Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler;Lcom/android/x/uwb/com/android/internal/util/State;Lcom/android/x/uwb/com/android/internal/util/State;)Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    return-void
.end method

.method public final addState(Lcom/android/x/uwb/com/android/internal/util/State;Lcom/android/x/uwb/com/android/internal/util/State;)V
    .registers 3

    .line 1365
    iget-object p0, p0, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler;

    invoke-static {p0, p1, p2}, Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler;->-$$Nest$maddState(Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler;Lcom/android/x/uwb/com/android/internal/util/State;Lcom/android/x/uwb/com/android/internal/util/State;)Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    return-void
.end method

.method public final getLogRecMaxSize()I
    .registers 1

    .line 1533
    iget-object p0, p0, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 1535
    :cond_6
    invoke-static {p0}, Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler;->-$$Nest$fgetmLogRecords(Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler;)Lcom/android/x/uwb/com/android/internal/util/StateMachine$LogRecords;

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/uwb/com/android/internal/util/StateMachine$LogRecords;->-$$Nest$fgetmMaxSize(Lcom/android/x/uwb/com/android/internal/util/StateMachine$LogRecords;)I

    move-result p0

    return p0
.end method

.method protected getLogRecString(Landroid/os/Message;)Ljava/lang/String;
    .registers 2

    .line 1600
    const-string p0, ""

    return-object p0
.end method

.method protected getWhatToString(I)Ljava/lang/String;
    .registers 2

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method protected haltedProcessMessage(Landroid/os/Message;)V
    .registers 2

    .line 0
    return-void
.end method

.method protected log(Ljava/lang/String;)V
    .registers 2

    .line 2214
    iget-object p0, p0, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->mName:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected loge(Ljava/lang/String;)V
    .registers 2

    .line 2259
    iget-object p0, p0, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->mName:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final obtainMessage(I)Landroid/os/Message;
    .registers 2

    .line 1643
    iget-object p0, p0, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler;

    invoke-static {p0, p1}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object p0

    return-object p0
.end method

.method public final obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;
    .registers 5

    .line 1717
    iget-object p0, p0, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler;

    invoke-static {p0, p1, p2, p3, p4}, Landroid/os/Message;->obtain(Landroid/os/Handler;IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    return-object p0
.end method

.method protected onHalting()V
    .registers 1

    .line 0
    return-void
.end method

.method protected onPostHandleMessage(Landroid/os/Message;)V
    .registers 2

    .line 0
    return-void
.end method

.method protected onPreHandleMessage(Landroid/os/Message;)V
    .registers 2

    .line 0
    return-void
.end method

.method protected onQuitting()V
    .registers 1

    .line 0
    return-void
.end method

.method protected recordLogRec(Landroid/os/Message;)Z
    .registers 2

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public sendMessage(I)V
    .registers 3

    .line 1771
    iget-object v0, p0, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler;

    if-nez v0, :cond_5

    return-void

    .line 1774
    :cond_5
    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public sendMessage(IIILjava/lang/Object;)V
    .registers 6

    .line 1826
    iget-object v0, p0, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler;

    if-nez v0, :cond_5

    return-void

    .line 1829
    :cond_5
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public final setInitialState(Lcom/android/x/uwb/com/android/internal/util/State;)V
    .registers 2

    .line 1393
    iget-object p0, p0, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler;

    invoke-static {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler;->-$$Nest$msetInitialState(Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler;Lcom/android/x/uwb/com/android/internal/util/State;)V

    return-void
.end method

.method public start()V
    .registers 2

    const/4 v0, 0x1

    .line 2145
    invoke-virtual {p0, v0}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->start(Z)V

    return-void
.end method

.method protected start(Z)V
    .registers 4

    .line 2157
    iget-object p0, p0, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler;

    if-nez p0, :cond_5

    return-void

    :cond_5
    if-nez p1, :cond_1a

    .line 2160
    invoke-virtual {p0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_12

    goto :goto_1a

    .line 2161
    :cond_12
    new-instance p0, Ljava/lang/IllegalThreadStateException;

    const-string p1, "Must be called on StateMachine looper"

    invoke-direct {p0, p1}, Ljava/lang/IllegalThreadStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 2165
    :cond_1a
    :goto_1a
    invoke-static {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler;->-$$Nest$mcompleteConstruction(Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler;Z)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 2191
    :try_start_0
    iget-object v0, p0, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler;

    invoke-static {v0}, Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler;->-$$Nest$mgetCurrentState(Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler;)Lcom/android/x/uwb/com/android/internal/util/IState;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/x/uwb/com/android/internal/util/IState;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_e
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_e} :catch_f
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_e} :catch_f

    goto :goto_11

    .line 2192
    :catch_f
    const-string v0, "null"

    .line 2195
    :goto_11
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "name="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->mName:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " state="

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final transitionTo(Lcom/android/x/uwb/com/android/internal/util/IState;)V
    .registers 2

    .line 1432
    iget-object p0, p0, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler;

    invoke-static {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler;->-$$Nest$mtransitionTo(Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler;Lcom/android/x/uwb/com/android/internal/util/IState;)V

    return-void
.end method

.method protected unhandledMessage(Landroid/os/Message;)V
    .registers 4

    .line 1465
    iget-object v0, p0, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler;

    invoke-static {v0}, Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler;->-$$Nest$fgetmDbg(Lcom/android/x/uwb/com/android/internal/util/StateMachine$SmHandler;)Z

    move-result v0

    if-eqz v0, :cond_1b

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " - unhandledMessage: msg.what="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/android/internal/util/StateMachine;->loge(Ljava/lang/String;)V

    :cond_1b
    return-void
.end method
