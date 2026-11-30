.class Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;
.super Landroid/os/Handler;
.source "StateMachine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/internal/util/StateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SmHandler"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;,
        Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$QuittingState;,
        Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$HaltingState;
    }
.end annotation


# static fields
.field private static final mSmHandlerObj:Ljava/lang/Object;


# instance fields
.field private mDbg:Z

.field private final mDeferredMessages:Ljava/util/ArrayList;

.field private mDestState:Landroid/net/connectivity/com/android/internal/util/State;

.field private final mHaltingState:Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$HaltingState;

.field private mHasQuit:Z

.field private mInitialState:Landroid/net/connectivity/com/android/internal/util/State;

.field private mIsConstructionCompleted:Z

.field private final mLogRecords:Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRecords;

.field private mMsg:Landroid/os/Message;

.field private final mQuittingState:Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$QuittingState;

.field private mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

.field private final mStateInfo:Ljava/util/HashMap;

.field private mStateStack:[Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

.field private mStateStackTopIndex:I

.field private mTempStateStack:[Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

.field private mTempStateStackCount:I

.field private mTransitionInProgress:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetmDbg(Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDbg:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLogRecords(Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;)Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRecords;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mLogRecords:Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRecords;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSm(Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;)Landroid/net/connectivity/com/android/internal/util/StateMachine;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$maddState(Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;Landroid/net/connectivity/com/android/internal/util/State;Landroid/net/connectivity/com/android/internal/util/State;)Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->addState(Landroid/net/connectivity/com/android/internal/util/State;Landroid/net/connectivity/com/android/internal/util/State;)Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcompleteConstruction(Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->completeConstruction(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdeferMessage(Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;Landroid/os/Message;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->deferMessage(Landroid/os/Message;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetCurrentState(Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;)Landroid/net/connectivity/com/android/internal/util/IState;
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->getCurrentState()Landroid/net/connectivity/com/android/internal/util/IState;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mquitNow(Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->quitNow(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetDbg(Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->setDbg(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetInitialState(Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;Landroid/net/connectivity/com/android/internal/util/State;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->setInitialState(Landroid/net/connectivity/com/android/internal/util/State;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtransitionTo(Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;Landroid/net/connectivity/com/android/internal/util/IState;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->transitionTo(Landroid/net/connectivity/com/android/internal/util/IState;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 691
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSmHandlerObj:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>(Landroid/os/Looper;Landroid/net/connectivity/com/android/internal/util/StateMachine;)V
    .registers 7

    .line 1227
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const/4 p1, 0x0

    .line 685
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mHasQuit:Z

    .line 688
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDbg:Z

    .line 697
    new-instance v0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRecords;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRecords;-><init>(Landroid/net/connectivity/com/android/internal/util/StateMachine-IA;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mLogRecords:Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRecords;

    const/4 v0, -0x1

    .line 706
    iput v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mStateStackTopIndex:I

    .line 715
    new-instance v0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$HaltingState;

    invoke-direct {v0, p0, v1}, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$HaltingState;-><init>(Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;Landroid/net/connectivity/com/android/internal/util/StateMachine-IA;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mHaltingState:Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$HaltingState;

    .line 718
    new-instance v2, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$QuittingState;

    invoke-direct {v2, v1}, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$QuittingState;-><init>(Landroid/net/connectivity/com/android/internal/util/StateMachine-IA;)V

    iput-object v2, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mQuittingState:Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$QuittingState;

    .line 757
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mStateInfo:Ljava/util/HashMap;

    .line 771
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mTransitionInProgress:Z

    .line 774
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDeferredMessages:Ljava/util/ArrayList;

    .line 1228
    iput-object p2, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    .line 1230
    invoke-direct {p0, v0, v1}, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->addState(Landroid/net/connectivity/com/android/internal/util/State;Landroid/net/connectivity/com/android/internal/util/State;)Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    .line 1231
    invoke-direct {p0, v2, v1}, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->addState(Landroid/net/connectivity/com/android/internal/util/State;Landroid/net/connectivity/com/android/internal/util/State;)Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Looper;Landroid/net/connectivity/com/android/internal/util/StateMachine;Landroid/net/connectivity/com/android/internal/util/StateMachine-IA;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;-><init>(Landroid/os/Looper;Landroid/net/connectivity/com/android/internal/util/StateMachine;)V

    return-void
.end method

.method private final addState(Landroid/net/connectivity/com/android/internal/util/State;Landroid/net/connectivity/com/android/internal/util/State;)Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;
    .registers 6

    .line 1175
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v0, :cond_2c

    .line 1176
    iget-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "addStateInternal: E state="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/State;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ",parent="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p2, :cond_1e

    .line 1177
    const-string v2, ""

    goto :goto_22

    :cond_1e
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/internal/util/State;->getName()Ljava/lang/String;

    move-result-object v2

    :goto_22
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1176
    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    :cond_2c
    const/4 v0, 0x0

    if-eqz p2, :cond_3f

    .line 1181
    iget-object v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mStateInfo:Ljava/util/HashMap;

    invoke-virtual {v1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    if-nez v1, :cond_3e

    .line 1184
    invoke-direct {p0, p2, v0}, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->addState(Landroid/net/connectivity/com/android/internal/util/State;Landroid/net/connectivity/com/android/internal/util/State;)Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    move-result-object v0

    goto :goto_3f

    :cond_3e
    move-object v0, v1

    .line 1187
    :cond_3f
    :goto_3f
    iget-object p2, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mStateInfo:Ljava/util/HashMap;

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    if-nez p2, :cond_53

    .line 1189
    new-instance p2, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    invoke-direct {p2, p1, v0}, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;-><init>(Landroid/net/connectivity/com/android/internal/util/State;Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;)V

    .line 1190
    iget-object v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mStateInfo:Ljava/util/HashMap;

    invoke-virtual {v1, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1194
    :cond_53
    iget-object p1, p2, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;->parentStateInfo:Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    if-eqz p1, :cond_62

    if-ne p1, v0, :cond_5a

    goto :goto_62

    .line 1196
    :cond_5a
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "state already added"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1198
    :cond_62
    :goto_62
    iget-boolean p1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz p1, :cond_79

    iget-object p0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "addStateInternal: X stateInfo: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    :cond_79
    return-object p2
.end method

.method private final cleanupAfterQuitting()V
    .registers 3

    .line 936
    iget-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    invoke-static {v0}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->-$$Nest$fgetmSmThread(Landroid/net/connectivity/com/android/internal/util/StateMachine;)Landroid/os/HandlerThread;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_15

    .line 938
    invoke-virtual {p0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->quit()V

    .line 939
    iget-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->-$$Nest$fputmSmThread(Landroid/net/connectivity/com/android/internal/util/StateMachine;Landroid/os/HandlerThread;)V

    .line 942
    :cond_15
    iget-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->-$$Nest$fputmSmHandler(Landroid/net/connectivity/com/android/internal/util/StateMachine;Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;)V

    .line 943
    iput-object v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    .line 944
    iput-object v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mMsg:Landroid/os/Message;

    .line 945
    iget-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mLogRecords:Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRecords;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRecords;->cleanup()V

    .line 946
    iput-object v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mStateStack:[Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    .line 947
    iput-object v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mTempStateStack:[Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    .line 948
    iget-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mStateInfo:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 949
    iput-object v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mInitialState:Landroid/net/connectivity/com/android/internal/util/State;

    .line 950
    iput-object v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDestState:Landroid/net/connectivity/com/android/internal/util/State;

    .line 951
    iget-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDeferredMessages:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v0, 0x1

    .line 952
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mHasQuit:Z

    return-void
.end method

.method private final completeConstruction(Z)V
    .registers 7

    .line 959
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v0, :cond_b

    iget-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    const-string v1, "completeConstruction: E"

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    .line 966
    :cond_b
    iget-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mStateInfo:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :cond_17
    :goto_17
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    move v4, v1

    :goto_24
    if-eqz v3, :cond_2b

    .line 969
    iget-object v3, v3, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;->parentStateInfo:Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    add-int/lit8 v4, v4, 0x1

    goto :goto_24

    :cond_2b
    if-ge v2, v4, :cond_17

    move v2, v4

    goto :goto_17

    .line 975
    :cond_2f
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v0, :cond_46

    iget-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "completeConstruction: maxDepth="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    .line 977
    :cond_46
    new-array v0, v2, [Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    iput-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mStateStack:[Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    .line 978
    new-array v0, v2, [Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    iput-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mTempStateStack:[Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    .line 979
    invoke-direct {p0}, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->setupInitialStateStack()V

    const/4 v0, -0x2

    if-eqz p1, :cond_5e

    .line 983
    sget-object p1, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSmHandlerObj:Ljava/lang/Object;

    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    goto :goto_67

    .line 986
    :cond_5e
    sget-object p1, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSmHandlerObj:Ljava/lang/Object;

    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->dispatchMessage(Landroid/os/Message;)V

    .line 989
    :goto_67
    iget-boolean p1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz p1, :cond_72

    iget-object p0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    const-string p1, "completeConstruction: X"

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    :cond_72
    return-void
.end method

.method private final deferMessage(Landroid/os/Message;)V
    .registers 5

    .line 1252
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v0, :cond_19

    iget-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "deferMessage: msg="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    .line 1255
    :cond_19
    invoke-virtual {p0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    .line 1256
    invoke-virtual {v0, p1}, Landroid/os/Message;->copyFrom(Landroid/os/Message;)V

    .line 1258
    iget-object p0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDeferredMessages:Ljava/util/ArrayList;

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private final getCurrentState()Landroid/net/connectivity/com/android/internal/util/IState;
    .registers 2

    .line 1162
    iget-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mStateStack:[Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    iget p0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mStateStackTopIndex:I

    aget-object p0, v0, p0

    iget-object p0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;->state:Landroid/net/connectivity/com/android/internal/util/State;

    return-object p0
.end method

.method private final invokeEnterMethods(I)V
    .registers 6

    move v0, p1

    .line 1042
    :goto_1
    iget v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mStateStackTopIndex:I

    const/4 v2, 0x0

    if-gt v0, v1, :cond_3e

    if-ne p1, v1, :cond_a

    .line 1045
    iput-boolean v2, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mTransitionInProgress:Z

    .line 1047
    :cond_a
    iget-boolean v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v1, :cond_2b

    iget-object v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "invokeEnterMethods: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mStateStack:[Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    aget-object v3, v3, v0

    iget-object v3, v3, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;->state:Landroid/net/connectivity/com/android/internal/util/State;

    invoke-virtual {v3}, Landroid/net/connectivity/com/android/internal/util/State;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    .line 1048
    :cond_2b
    iget-object v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mStateStack:[Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    aget-object v1, v1, v0

    iget-object v1, v1, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;->state:Landroid/net/connectivity/com/android/internal/util/State;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/internal/util/State;->enter()V

    .line 1049
    iget-object v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mStateStack:[Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    aget-object v1, v1, v0

    const/4 v2, 0x1

    iput-boolean v2, v1, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;->active:Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 1051
    :cond_3e
    iput-boolean v2, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mTransitionInProgress:Z

    return-void
.end method

.method private final invokeExitMethods(Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;)V
    .registers 6

    .line 1028
    :goto_0
    iget v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mStateStackTopIndex:I

    if-ltz v0, :cond_38

    iget-object v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mStateStack:[Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    aget-object v0, v1, v0

    if-eq v0, p1, :cond_38

    .line 1030
    iget-object v0, v0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;->state:Landroid/net/connectivity/com/android/internal/util/State;

    .line 1031
    iget-boolean v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v1, :cond_27

    iget-object v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "invokeExitMethods: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/internal/util/State;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    .line 1032
    :cond_27
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/internal/util/State;->exit()V

    .line 1033
    iget-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mStateStack:[Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    iget v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mStateStackTopIndex:I

    aget-object v0, v0, v1

    const/4 v2, 0x0

    iput-boolean v2, v0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;->active:Z

    add-int/lit8 v1, v1, -0x1

    .line 1034
    iput v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mStateStackTopIndex:I

    goto :goto_0

    :cond_38
    return-void
.end method

.method private final isQuit(Landroid/os/Message;)Z
    .registers 3

    .line 1281
    iget p0, p1, Landroid/os/Message;->what:I

    const/4 v0, -0x1

    if-ne p0, v0, :cond_d

    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    sget-object p1, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSmHandlerObj:Ljava/lang/Object;

    if-ne p0, p1, :cond_d

    const/4 p0, 0x1

    return p0

    :cond_d
    const/4 p0, 0x0

    return p0
.end method

.method private final moveDeferredMessageAtFrontOfQueue()V
    .registers 6

    .line 1064
    iget-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDeferredMessages:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .line 1069
    :goto_8
    iget-object v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDeferredMessages:Ljava/util/ArrayList;

    if-ltz v0, :cond_31

    .line 1065
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Message;

    .line 1066
    iget-boolean v2, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v2, :cond_2b

    iget-object v2, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "moveDeferredMessageAtFrontOfQueue; what="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, v1, Landroid/os/Message;->what:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    .line 1067
    :cond_2b
    invoke-virtual {p0, v1}, Landroid/os/Handler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    .line 1069
    :cond_31
    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method private final moveTempStateStackToStateStack()I
    .registers 7

    .line 1080
    iget v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mStateStackTopIndex:I

    add-int/lit8 v0, v0, 0x1

    .line 1081
    iget v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mTempStateStackCount:I

    add-int/lit8 v1, v1, -0x1

    move v2, v0

    :goto_9
    if-ltz v1, :cond_37

    .line 1084
    iget-boolean v3, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v3, :cond_2a

    iget-object v3, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "moveTempStackToStateStack: i="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ",j="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    .line 1085
    :cond_2a
    iget-object v3, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mStateStack:[Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    iget-object v4, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mTempStateStack:[Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    aget-object v4, v4, v1

    aput-object v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v1, v1, -0x1

    goto :goto_9

    :cond_37
    add-int/lit8 v2, v2, -0x1

    .line 1090
    iput v2, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mStateStackTopIndex:I

    .line 1091
    iget-boolean v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v1, :cond_70

    .line 1092
    iget-object v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "moveTempStackToStateStack: X mStateStackTop="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mStateStackTopIndex:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ",startingIndex="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ",Top="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mStateStack:[Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    iget p0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mStateStackTopIndex:I

    aget-object p0, v3, p0

    iget-object p0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;->state:Landroid/net/connectivity/com/android/internal/util/State;

    .line 1094
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/internal/util/State;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1092
    invoke-virtual {v1, p0}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    :cond_70
    return v0
.end method

.method private performTransitions(Landroid/net/connectivity/com/android/internal/util/State;Landroid/os/Message;)V
    .registers 12

    .line 850
    iget-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mStateStack:[Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    iget v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mStateStackTopIndex:I

    aget-object v0, v0, v1

    iget-object v6, v0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;->state:Landroid/net/connectivity/com/android/internal/util/State;

    .line 857
    iget-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    invoke-virtual {v0, p2}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->recordLogRec(Landroid/os/Message;)Z

    move-result v0

    const/4 v8, 0x1

    if-eqz v0, :cond_19

    iget-object v0, p2, Landroid/os/Message;->obj:Ljava/lang/Object;

    sget-object v1, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSmHandlerObj:Ljava/lang/Object;

    if-eq v0, v1, :cond_19

    move v0, v8

    goto :goto_1a

    :cond_19
    const/4 v0, 0x0

    .line 859
    :goto_1a
    iget-object v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mLogRecords:Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRecords;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRecords;->logOnlyTransitions()Z

    move-result v1

    if-eqz v1, :cond_36

    .line 861
    iget-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDestState:Landroid/net/connectivity/com/android/internal/util/State;

    if-eqz v0, :cond_47

    .line 862
    iget-object v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mLogRecords:Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRecords;

    iget-object v2, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    invoke-virtual {v2, p2}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->getLogRecString(Landroid/os/Message;)Ljava/lang/String;

    move-result-object v4

    iget-object v7, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDestState:Landroid/net/connectivity/com/android/internal/util/State;

    move-object v5, p1

    move-object v3, p2

    invoke-virtual/range {v1 .. v7}, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRecords;->add(Landroid/net/connectivity/com/android/internal/util/StateMachine;Landroid/os/Message;Ljava/lang/String;Landroid/net/connectivity/com/android/internal/util/IState;Landroid/net/connectivity/com/android/internal/util/IState;Landroid/net/connectivity/com/android/internal/util/IState;)V

    goto :goto_47

    :cond_36
    move-object v5, p1

    move-object v3, p2

    if-eqz v0, :cond_47

    .line 867
    iget-object v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mLogRecords:Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRecords;

    iget-object v2, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    invoke-virtual {v2, v3}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->getLogRecString(Landroid/os/Message;)Ljava/lang/String;

    move-result-object v4

    iget-object v7, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDestState:Landroid/net/connectivity/com/android/internal/util/State;

    invoke-virtual/range {v1 .. v7}, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRecords;->add(Landroid/net/connectivity/com/android/internal/util/StateMachine;Landroid/os/Message;Ljava/lang/String;Landroid/net/connectivity/com/android/internal/util/IState;Landroid/net/connectivity/com/android/internal/util/IState;Landroid/net/connectivity/com/android/internal/util/IState;)V

    .line 871
    :cond_47
    :goto_47
    iget-object p1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDestState:Landroid/net/connectivity/com/android/internal/util/State;

    if-eqz p1, :cond_72

    .line 877
    :goto_4b
    iget-boolean p2, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz p2, :cond_56

    iget-object p2, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    const-string v0, "handleMessage: new destination call exit/enter"

    invoke-virtual {p2, v0}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    .line 884
    :cond_56
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->setupTempStateStackWithStatesToEnter(Landroid/net/connectivity/com/android/internal/util/State;)Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    move-result-object p2

    .line 886
    iput-boolean v8, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mTransitionInProgress:Z

    .line 887
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->invokeExitMethods(Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;)V

    .line 888
    invoke-direct {p0}, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->moveTempStateStackToStateStack()I

    move-result p2

    .line 889
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->invokeEnterMethods(I)V

    .line 897
    invoke-direct {p0}, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->moveDeferredMessageAtFrontOfQueue()V

    .line 899
    iget-object p2, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDestState:Landroid/net/connectivity/com/android/internal/util/State;

    if-eq p1, p2, :cond_6f

    move-object p1, p2

    goto :goto_4b

    :cond_6f
    const/4 p2, 0x0

    .line 907
    iput-object p2, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDestState:Landroid/net/connectivity/com/android/internal/util/State;

    :cond_72
    if-eqz p1, :cond_8a

    .line 915
    iget-object p2, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mQuittingState:Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$QuittingState;

    if-ne p1, p2, :cond_81

    .line 919
    iget-object p1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->onQuitting()V

    .line 920
    invoke-direct {p0}, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->cleanupAfterQuitting()V

    return-void

    .line 921
    :cond_81
    iget-object p2, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mHaltingState:Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$HaltingState;

    if-ne p1, p2, :cond_8a

    .line 927
    iget-object p0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->onHalting()V

    :cond_8a
    return-void
.end method

.method private final processMsg(Landroid/os/Message;)Landroid/net/connectivity/com/android/internal/util/State;
    .registers 7

    .line 999
    iget-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mStateStack:[Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    iget v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mStateStackTopIndex:I

    aget-object v0, v0, v1

    .line 1000
    iget-boolean v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDbg:Z

    const-string v2, "processMsg: "

    if-eqz v1, :cond_23

    .line 1001
    iget-object v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;->state:Landroid/net/connectivity/com/android/internal/util/State;

    invoke-virtual {v4}, Landroid/net/connectivity/com/android/internal/util/State;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    .line 1004
    :cond_23
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->isQuit(Landroid/os/Message;)Z

    move-result v1

    if-eqz v1, :cond_2f

    .line 1005
    iget-object p1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mQuittingState:Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$QuittingState;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->transitionTo(Landroid/net/connectivity/com/android/internal/util/IState;)V

    goto :goto_5d

    .line 1007
    :cond_2f
    :goto_2f
    iget-object v1, v0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;->state:Landroid/net/connectivity/com/android/internal/util/State;

    invoke-virtual {v1, p1}, Landroid/net/connectivity/com/android/internal/util/State;->processMessage(Landroid/os/Message;)Z

    move-result v1

    if-nez v1, :cond_5d

    .line 1009
    iget-object v0, v0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;->parentStateInfo:Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    if-nez v0, :cond_41

    .line 1012
    iget-object p0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->unhandledMessage(Landroid/os/Message;)V

    goto :goto_5d

    .line 1015
    :cond_41
    iget-boolean v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v1, :cond_2f

    .line 1016
    iget-object v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;->state:Landroid/net/connectivity/com/android/internal/util/State;

    invoke-virtual {v4}, Landroid/net/connectivity/com/android/internal/util/State;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    goto :goto_2f

    :cond_5d
    :goto_5d
    if-eqz v0, :cond_62

    .line 1020
    iget-object p0, v0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;->state:Landroid/net/connectivity/com/android/internal/util/State;

    return-object p0

    :cond_62
    const/4 p0, 0x0

    return-object p0
.end method

.method private final quitNow(Z)V
    .registers 4

    .line 1269
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v0, :cond_b

    iget-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    const-string v1, "quitNow:"

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    :cond_b
    const/4 v0, -0x1

    if-eqz p1, :cond_18

    .line 1272
    sget-object p1, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSmHandlerObj:Ljava/lang/Object;

    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    return-void

    .line 1275
    :cond_18
    sget-object p1, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSmHandlerObj:Ljava/lang/Object;

    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->dispatchMessage(Landroid/os/Message;)V

    return-void
.end method

.method private final setDbg(Z)V
    .registers 2

    .line 1291
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDbg:Z

    return-void
.end method

.method private final setInitialState(Landroid/net/connectivity/com/android/internal/util/State;)V
    .registers 5

    .line 1236
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v0, :cond_1b

    iget-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setInitialState: initialState="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/State;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    .line 1237
    :cond_1b
    iput-object p1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mInitialState:Landroid/net/connectivity/com/android/internal/util/State;

    return-void
.end method

.method private final setupInitialStateStack()V
    .registers 4

    .line 1135
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v0, :cond_1d

    .line 1136
    iget-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setupInitialStateStack: E mInitialState="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mInitialState:Landroid/net/connectivity/com/android/internal/util/State;

    invoke-virtual {v2}, Landroid/net/connectivity/com/android/internal/util/State;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    .line 1139
    :cond_1d
    iget-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mStateInfo:Ljava/util/HashMap;

    iget-object v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mInitialState:Landroid/net/connectivity/com/android/internal/util/State;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    const/4 v1, 0x0

    .line 1140
    iput v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mTempStateStackCount:I

    :goto_2a
    if-eqz v0, :cond_39

    .line 1141
    iget-object v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mTempStateStack:[Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    iget v2, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mTempStateStackCount:I

    aput-object v0, v1, v2

    .line 1142
    iget-object v0, v0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;->parentStateInfo:Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    add-int/lit8 v2, v2, 0x1

    .line 1140
    iput v2, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mTempStateStackCount:I

    goto :goto_2a

    :cond_39
    const/4 v0, -0x1

    .line 1146
    iput v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mStateStackTopIndex:I

    .line 1148
    invoke-direct {p0}, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->moveTempStateStackToStateStack()I

    return-void
.end method

.method private final setupTempStateStackWithStatesToEnter(Landroid/net/connectivity/com/android/internal/util/State;)Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;
    .registers 5

    const/4 v0, 0x0

    .line 1117
    iput v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mTempStateStackCount:I

    .line 1118
    iget-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mStateInfo:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    .line 1120
    :cond_b
    iget-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mTempStateStack:[Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    iget v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mTempStateStackCount:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mTempStateStackCount:I

    aput-object p1, v0, v1

    .line 1121
    iget-object p1, p1, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;->parentStateInfo:Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;

    if-eqz p1, :cond_1d

    .line 1122
    iget-boolean v0, p1, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler$StateInfo;->active:Z

    if-eqz v0, :cond_b

    .line 1124
    :cond_1d
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v0, :cond_3e

    .line 1125
    iget-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setupTempStateStackWithStatesToEnter: X mTempStateStackCount="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mTempStateStackCount:I

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ",curStateInfo: "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    :cond_3e
    return-object p1
.end method

.method private final transitionTo(Landroid/net/connectivity/com/android/internal/util/IState;)V
    .registers 5

    .line 1242
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mTransitionInProgress:Z

    if-eqz v0, :cond_25

    .line 1243
    iget-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    invoke-static {v0}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->-$$Nest$fgetmName(Landroid/net/connectivity/com/android/internal/util/StateMachine;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "transitionTo called while transition already in progress to "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDestState:Landroid/net/connectivity/com/android/internal/util/State;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", new target state="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 1246
    :cond_25
    check-cast p1, Landroid/net/connectivity/com/android/internal/util/State;

    iput-object p1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDestState:Landroid/net/connectivity/com/android/internal/util/State;

    .line 1247
    iget-boolean p1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz p1, :cond_46

    iget-object p1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "transitionTo: destState="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDestState:Landroid/net/connectivity/com/android/internal/util/State;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/internal/util/State;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    :cond_46
    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .registers 7

    .line 805
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mHasQuit:Z

    if-nez v0, :cond_84

    .line 806
    iget-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    const/4 v1, -0x1

    const/4 v2, -0x2

    if-eqz v0, :cond_13

    iget v3, p1, Landroid/os/Message;->what:I

    if-eq v3, v2, :cond_13

    if-eq v3, v1, :cond_13

    .line 807
    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->onPreHandleMessage(Landroid/os/Message;)V

    .line 810
    :cond_13
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v0, :cond_2c

    iget-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "handleMessage: E msg.what="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, p1, Landroid/os/Message;->what:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    .line 814
    :cond_2c
    invoke-virtual {p0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mMsg:Landroid/os/Message;

    .line 815
    invoke-virtual {v0, p1}, Landroid/os/Message;->copyFrom(Landroid/os/Message;)V

    .line 818
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mIsConstructionCompleted:Z

    if-nez v0, :cond_63

    iget v0, p1, Landroid/os/Message;->what:I

    if-ne v0, v1, :cond_3e

    goto :goto_63

    :cond_3e
    if-ne v0, v2, :cond_4f

    .line 821
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    sget-object v3, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSmHandlerObj:Ljava/lang/Object;

    if-ne v0, v3, :cond_4f

    const/4 v0, 0x1

    .line 823
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mIsConstructionCompleted:Z

    const/4 v0, 0x0

    .line 824
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->invokeEnterMethods(I)V

    const/4 v0, 0x0

    goto :goto_67

    .line 826
    :cond_4f
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "StateMachine.handleMessage: The start method not called, received msg: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 820
    :cond_63
    :goto_63
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->processMsg(Landroid/os/Message;)Landroid/net/connectivity/com/android/internal/util/State;

    move-result-object v0

    .line 829
    :goto_67
    invoke-direct {p0, v0, p1}, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->performTransitions(Landroid/net/connectivity/com/android/internal/util/State;Landroid/os/Message;)V

    .line 832
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mDbg:Z

    if-eqz v0, :cond_77

    iget-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    if-eqz v0, :cond_77

    const-string v3, "handleMessage: X"

    invoke-virtual {v0, v3}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->log(Ljava/lang/String;)V

    .line 834
    :cond_77
    iget-object p0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$SmHandler;->mSm:Landroid/net/connectivity/com/android/internal/util/StateMachine;

    if-eqz p0, :cond_84

    iget v0, p1, Landroid/os/Message;->what:I

    if-eq v0, v2, :cond_84

    if-eq v0, v1, :cond_84

    .line 835
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->onPostHandleMessage(Landroid/os/Message;)V

    :cond_84
    return-void
.end method
