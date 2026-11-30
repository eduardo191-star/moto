.class public Lcom/android/server/wifi/util/StateMachineObituary;
.super Ljava/lang/Object;
.source "StateMachineObituary.java"


# instance fields
.field private final mLastStateName:Ljava/lang/String;

.field private final mLogRecs:Ljava/util/List;

.field private final mName:Ljava/lang/String;

.field private final mTotalProcessedRecords:I


# direct methods
.method public constructor <init>(Lcom/android/wifi/x/com/android/internal/util/StateMachine;)V
    .registers 6

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/util/StateMachineObituary;->mLogRecs:Ljava/util/List;

    .line 48
    invoke-virtual {p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/util/StateMachineObituary;->mName:Ljava/lang/String;

    .line 50
    invoke-virtual {p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getLogRecCount()I

    move-result v0

    iput v0, p0, Lcom/android/server/wifi/util/StateMachineObituary;->mTotalProcessedRecords:I

    .line 52
    invoke-virtual {p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getLogRecSize()I

    move-result v0

    const/4 v1, 0x0

    :goto_1b
    if-ge v1, v0, :cond_2f

    .line 56
    invoke-virtual {p1, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getLogRec(I)Lcom/android/wifi/x/com/android/internal/util/StateMachine$LogRec;

    move-result-object v2

    if-eqz v2, :cond_2c

    .line 58
    iget-object v3, p0, Lcom/android/server/wifi/util/StateMachineObituary;->mLogRecs:Ljava/util/List;

    invoke-virtual {v2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine$LogRec;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2c
    add-int/lit8 v1, v1, 0x1

    goto :goto_1b

    .line 61
    :cond_2f
    invoke-virtual {p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getCurrentState()Lcom/android/wifi/x/com/android/internal/util/IState;

    move-result-object p1

    if-nez p1, :cond_38

    .line 62
    const-string p1, "<QUIT>"

    goto :goto_3c

    :cond_38
    invoke-interface {p1}, Lcom/android/wifi/x/com/android/internal/util/IState;->getName()Ljava/lang/String;

    move-result-object p1

    :goto_3c
    iput-object p1, p0, Lcom/android/server/wifi/util/StateMachineObituary;->mLastStateName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 7

    .line 67
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p3, p0, Lcom/android/server/wifi/util/StateMachineObituary;->mName:Ljava/lang/String;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ":"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 68
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, " total records="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p3, p0, Lcom/android/server/wifi/util/StateMachineObituary;->mTotalProcessedRecords:I

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 70
    iget-object p1, p0, Lcom/android/server/wifi/util/StateMachineObituary;->mLogRecs:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 p3, 0x0

    :goto_30
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 71
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " rec["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 72
    invoke-virtual {p2}, Ljava/io/PrintWriter;->flush()V

    add-int/lit8 p3, p3, 0x1

    goto :goto_30

    .line 75
    :cond_5b
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "curState="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/util/StateMachineObituary;->mLastStateName:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method
