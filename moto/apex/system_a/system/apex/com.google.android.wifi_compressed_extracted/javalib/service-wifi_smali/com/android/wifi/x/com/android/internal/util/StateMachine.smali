.class public abstract Lcom/android/wifi/x/com/android/internal/util/StateMachine;
.super Ljava/lang/Object;
.source "StateMachine.java"


# instance fields
.field private mName:Ljava/lang/String;

.field private mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

.field private mSmThread:Landroid/os/HandlerThread;


# direct methods
.method static bridge synthetic -$$Nest$fgetmName(Lcom/android/wifi/x/com/android/internal/util/StateMachine;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSmThread(Lcom/android/wifi/x/com/android/internal/util/StateMachine;)Landroid/os/HandlerThread;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmThread:Landroid/os/HandlerThread;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmSmHandler(Lcom/android/wifi/x/com/android/internal/util/StateMachine;Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmSmThread(Lcom/android/wifi/x/com/android/internal/util/StateMachine;Landroid/os/HandlerThread;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmThread:Landroid/os/HandlerThread;

    return-void
.end method

.method protected constructor <init>(Ljava/lang/String;Landroid/os/Looper;)V
    .registers 3

    .line 1330
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1331
    invoke-direct {p0, p1, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->initStateMachine(Ljava/lang/String;Landroid/os/Looper;)V

    return-void
.end method

.method private initStateMachine(Ljava/lang/String;Landroid/os/Looper;)V
    .registers 4

    .line 1306
    iput-object p1, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mName:Ljava/lang/String;

    .line 1307
    new-instance p1, Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    const/4 v0, 0x0

    invoke-direct {p1, p2, p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;-><init>(Landroid/os/Looper;Lcom/android/wifi/x/com/android/internal/util/StateMachine;Lcom/android/wifi/x/com/android/internal/util/StateMachine-IA;)V

    iput-object p1, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    return-void
.end method


# virtual methods
.method public final addState(Lcom/android/wifi/x/com/android/internal/util/State;)V
    .registers 3

    .line 1374
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;->-$$Nest$maddState(Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    return-void
.end method

.method public final addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V
    .registers 3

    .line 1365
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    invoke-static {p0, p1, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;->-$$Nest$maddState(Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    return-void
.end method

.method public final deferMessage(Landroid/os/Message;)V
    .registers 2

    .line 1456
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    invoke-static {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;->-$$Nest$mdeferMessage(Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;Landroid/os/Message;)V

    return-void
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 5

    .line 2177
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ":"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2178
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, " total records="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getLogRecCount()I

    move-result p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 2179
    :goto_2e
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getLogRecSize()I

    move-result p3

    if-ge p1, p3, :cond_57

    .line 2180
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "  rec["

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "]: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getLogRec(I)Lcom/android/wifi/x/com/android/internal/util/StateMachine$LogRec;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2181
    invoke-virtual {p2}, Ljava/io/PrintWriter;->flush()V

    add-int/lit8 p1, p1, 0x1

    goto :goto_2e

    .line 2183
    :cond_57
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getCurrentState()Lcom/android/wifi/x/com/android/internal/util/IState;

    move-result-object p0

    .line 2184
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, " curState="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez p0, :cond_67

    const-string p0, "<QUIT>"

    goto :goto_6b

    :cond_67
    invoke-interface {p0}, Lcom/android/wifi/x/com/android/internal/util/IState;->getName()Ljava/lang/String;

    move-result-object p0

    :goto_6b
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public final getCurrentState()Lcom/android/wifi/x/com/android/internal/util/IState;
    .registers 1

    .line 1411
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return-object p0

    .line 1413
    :cond_6
    invoke-static {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;->-$$Nest$mgetCurrentState(Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;)Lcom/android/wifi/x/com/android/internal/util/IState;

    move-result-object p0

    return-object p0
.end method

.method public final getHandler()Landroid/os/Handler;
    .registers 1

    .line 1614
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    return-object p0
.end method

.method public final getLogRec(I)Lcom/android/wifi/x/com/android/internal/util/StateMachine$LogRec;
    .registers 2

    .line 1553
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return-object p0

    .line 1555
    :cond_6
    invoke-static {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;->-$$Nest$fgetmLogRecords(Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;)Lcom/android/wifi/x/com/android/internal/util/StateMachine$LogRecords;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine$LogRecords;->get(I)Lcom/android/wifi/x/com/android/internal/util/StateMachine$LogRec;

    move-result-object p0

    return-object p0
.end method

.method public final getLogRecCount()I
    .registers 1

    .line 1543
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 1545
    :cond_6
    invoke-static {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;->-$$Nest$fgetmLogRecords(Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;)Lcom/android/wifi/x/com/android/internal/util/StateMachine$LogRecords;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine$LogRecords;->count()I

    move-result p0

    return p0
.end method

.method public final getLogRecMaxSize()I
    .registers 1

    .line 1533
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 1535
    :cond_6
    invoke-static {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;->-$$Nest$fgetmLogRecords(Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;)Lcom/android/wifi/x/com/android/internal/util/StateMachine$LogRecords;

    move-result-object p0

    invoke-static {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine$LogRecords;->-$$Nest$fgetmMaxSize(Lcom/android/wifi/x/com/android/internal/util/StateMachine$LogRecords;)I

    move-result p0

    return p0
.end method

.method public final getLogRecSize()I
    .registers 1

    .line 1522
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 1524
    :cond_6
    invoke-static {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;->-$$Nest$fgetmLogRecords(Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;)Lcom/android/wifi/x/com/android/internal/util/StateMachine$LogRecords;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine$LogRecords;->size()I

    move-result p0

    return p0
.end method

.method protected getLogRecString(Landroid/os/Message;)Ljava/lang/String;
    .registers 2

    .line 1600
    const-string p0, ""

    return-object p0
.end method

.method public final getName()Ljava/lang/String;
    .registers 1

    .line 1496
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mName:Ljava/lang/String;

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

.method protected final hasDeferredMessages(I)Z
    .registers 6

    .line 2040
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    const/4 v0, 0x0

    if-nez p0, :cond_6

    return v0

    .line 2043
    :cond_6
    invoke-static {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;->-$$Nest$fgetmDeferredMessages(Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;)Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    move v2, v0

    :cond_f
    if-ge v2, v1, :cond_1f

    .line 2045
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Landroid/os/Message;

    .line 2046
    iget v3, v3, Landroid/os/Message;->what:I

    if-ne v3, p1, :cond_f

    const/4 p0, 0x1

    return p0

    :cond_1f
    return v0
.end method

.method protected log(Ljava/lang/String;)V
    .registers 2

    .line 2214
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mName:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected loge(Ljava/lang/String;)V
    .registers 2

    .line 2259
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mName:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected logi(Ljava/lang/String;)V
    .registers 2

    .line 2241
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mName:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected logv(Ljava/lang/String;)V
    .registers 2

    .line 2232
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mName:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected logw(Ljava/lang/String;)V
    .registers 2

    .line 2250
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mName:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final obtainMessage()Landroid/os/Message;
    .registers 1

    .line 1628
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    invoke-static {p0}, Landroid/os/Message;->obtain(Landroid/os/Handler;)Landroid/os/Message;

    move-result-object p0

    return-object p0
.end method

.method public final obtainMessage(I)Landroid/os/Message;
    .registers 2

    .line 1643
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    invoke-static {p0, p1}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object p0

    return-object p0
.end method

.method public final obtainMessage(II)Landroid/os/Message;
    .registers 4

    .line 1678
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Landroid/os/Message;->obtain(Landroid/os/Handler;III)Landroid/os/Message;

    move-result-object p0

    return-object p0
.end method

.method public final obtainMessage(III)Landroid/os/Message;
    .registers 4

    .line 1697
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    invoke-static {p0, p1, p2, p3}, Landroid/os/Message;->obtain(Landroid/os/Handler;III)Landroid/os/Message;

    move-result-object p0

    return-object p0
.end method

.method public final obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;
    .registers 5

    .line 1717
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    invoke-static {p0, p1, p2, p3, p4}, Landroid/os/Message;->obtain(Landroid/os/Handler;IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    return-object p0
.end method

.method public final obtainMessage(ILjava/lang/Object;)Landroid/os/Message;
    .registers 3

    .line 1660
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    invoke-static {p0, p1, p2}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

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

.method public final quitNow()V
    .registers 2

    const/4 v0, 0x1

    .line 2113
    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->quitNow(Z)V

    return-void
.end method

.method public final quitNow(Z)V
    .registers 4

    .line 2094
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    if-nez p0, :cond_d

    if-eqz p1, :cond_7

    return-void

    .line 2097
    :cond_7
    const-string p0, "State machine has quit"

    invoke-static {p0}, Lcom/android/server/wifi/WifiInjector$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    :cond_d
    if-nez p1, :cond_22

    .line 2102
    invoke-virtual {p0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_1a

    goto :goto_22

    .line 2103
    :cond_1a
    new-instance p0, Ljava/lang/IllegalThreadStateException;

    const-string p1, "Must be called on StateMachine looper"

    invoke-direct {p0, p1}, Ljava/lang/IllegalThreadStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 2106
    :cond_22
    :goto_22
    invoke-static {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;->-$$Nest$mquitNow(Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;Z)V

    return-void
.end method

.method protected recordLogRec(Landroid/os/Message;)Z
    .registers 2

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method protected final removeDeferredMessages(I)V
    .registers 3

    .line 2026
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    if-nez p0, :cond_5

    goto :goto_21

    .line 2029
    :cond_5
    invoke-static {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;->-$$Nest$fgetmDeferredMessages(Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;)Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 2030
    :cond_d
    :goto_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 2031
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Message;

    .line 2032
    iget v0, v0, Landroid/os/Message;->what:I

    if-ne v0, p1, :cond_d

    invoke-interface {p0}, Ljava/util/Iterator;->remove()V

    goto :goto_d

    :cond_21
    :goto_21
    return-void
.end method

.method protected final removeMessages(I)V
    .registers 2

    .line 2016
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    if-nez p0, :cond_5

    return-void

    .line 2019
    :cond_5
    invoke-virtual {p0, p1}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method

.method public sendMessage(I)V
    .registers 3

    .line 1771
    iget-object v0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    if-nez v0, :cond_5

    return-void

    .line 1774
    :cond_5
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public sendMessage(II)V
    .registers 4

    .line 1799
    iget-object v0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    if-nez v0, :cond_5

    return-void

    .line 1802
    :cond_5
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(II)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public sendMessage(III)V
    .registers 5

    .line 1812
    iget-object v0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    if-nez v0, :cond_5

    return-void

    .line 1815
    :cond_5
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(III)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public sendMessage(IIILjava/lang/Object;)V
    .registers 6

    .line 1826
    iget-object v0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    if-nez v0, :cond_5

    return-void

    .line 1829
    :cond_5
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public sendMessage(ILjava/lang/Object;)V
    .registers 4

    .line 1785
    iget-object v0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    if-nez v0, :cond_5

    return-void

    .line 1788
    :cond_5
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public sendMessage(Landroid/os/Message;)V
    .registers 2

    .line 1840
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    if-nez p0, :cond_5

    return-void

    .line 1843
    :cond_5
    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method protected final sendMessageAtFrontOfQueue(II)V
    .registers 4

    .line 1961
    iget-object v0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    if-nez v0, :cond_5

    return-void

    .line 1964
    :cond_5
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(II)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    return-void
.end method

.method protected final sendMessageAtFrontOfQueue(IIILjava/lang/Object;)V
    .registers 6

    .line 1990
    iget-object v0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    if-nez v0, :cond_5

    return-void

    .line 1993
    :cond_5
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    return-void
.end method

.method public sendMessageDelayed(IJ)V
    .registers 5

    .line 1853
    iget-object v0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    if-nez v0, :cond_5

    return-void

    .line 1856
    :cond_5
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(I)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {v0, p0, p2, p3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public sendMessageDelayed(ILjava/lang/Object;J)V
    .registers 6

    .line 1866
    iget-object v0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    if-nez v0, :cond_5

    return-void

    .line 1869
    :cond_5
    invoke-virtual {p0, p1, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {v0, p0, p3, p4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public sendMessageDelayed(Landroid/os/Message;J)V
    .registers 4

    .line 1919
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    if-nez p0, :cond_5

    return-void

    .line 1922
    :cond_5
    invoke-virtual {p0, p1, p2, p3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public setDbg(Z)V
    .registers 2

    .line 2134
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    if-nez p0, :cond_5

    return-void

    .line 2137
    :cond_5
    invoke-static {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;->-$$Nest$msetDbg(Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;Z)V

    return-void
.end method

.method public final setInitialState(Lcom/android/wifi/x/com/android/internal/util/State;)V
    .registers 2

    .line 1393
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    invoke-static {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;->-$$Nest$msetInitialState(Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;Lcom/android/wifi/x/com/android/internal/util/State;)V

    return-void
.end method

.method public final setLogOnlyTransitions(Z)V
    .registers 2

    .line 1514
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    invoke-static {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;->-$$Nest$fgetmLogRecords(Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;)Lcom/android/wifi/x/com/android/internal/util/StateMachine$LogRecords;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine$LogRecords;->setLogOnlyTransitions(Z)V

    return-void
.end method

.method public final setLogRecSize(I)V
    .registers 2

    .line 1505
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    invoke-static {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;->-$$Nest$fgetmLogRecords(Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;)Lcom/android/wifi/x/com/android/internal/util/StateMachine$LogRecords;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine$LogRecords;->setSize(I)V

    return-void
.end method

.method public start()V
    .registers 2

    const/4 v0, 0x1

    .line 2145
    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->start(Z)V

    return-void
.end method

.method protected start(Z)V
    .registers 4

    .line 2157
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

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
    invoke-static {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;->-$$Nest$mcompleteConstruction(Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;Z)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 2191
    :try_start_0
    iget-object v0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    invoke-static {v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;->-$$Nest$mgetCurrentState(Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;)Lcom/android/wifi/x/com/android/internal/util/IState;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/wifi/x/com/android/internal/util/IState;->getName()Ljava/lang/String;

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

    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mName:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " state="

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V
    .registers 2

    .line 1432
    iget-object p0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    invoke-static {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;->-$$Nest$mtransitionTo(Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;Lcom/android/wifi/x/com/android/internal/util/IState;)V

    return-void
.end method

.method protected unhandledMessage(Landroid/os/Message;)V
    .registers 4

    .line 1465
    iget-object v0, p0, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->mSmHandler:Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;

    invoke-static {v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;->-$$Nest$fgetmDbg(Lcom/android/wifi/x/com/android/internal/util/StateMachine$SmHandler;)Z

    move-result v0

    if-eqz v0, :cond_1b

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " - unhandledMessage: msg.what="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->loge(Ljava/lang/String;)V

    :cond_1b
    return-void
.end method
