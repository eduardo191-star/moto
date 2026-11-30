.class Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRecords;
.super Ljava/lang/Object;
.source "StateMachine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/internal/util/StateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "LogRecords"
.end annotation


# instance fields
.field private mCount:I

.field private mLogOnlyTransitions:Z

.field private mLogRecVector:Ljava/util/Vector;

.field private mMaxSize:I

.field private mOldestIndex:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmMaxSize(Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRecords;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRecords;->mMaxSize:I

    return p0
.end method

.method private constructor <init>()V
    .registers 2

    .line 590
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 581
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRecords;->mLogRecVector:Ljava/util/Vector;

    const/16 v0, 0x14

    .line 582
    iput v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRecords;->mMaxSize:I

    const/4 v0, 0x0

    .line 583
    iput v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRecords;->mOldestIndex:I

    .line 584
    iput v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRecords;->mCount:I

    .line 585
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRecords;->mLogOnlyTransitions:Z

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/internal/util/StateMachine-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRecords;-><init>()V

    return-void
.end method


# virtual methods
.method declared-synchronized add(Landroid/net/connectivity/com/android/internal/util/StateMachine;Landroid/os/Message;Ljava/lang/String;Landroid/net/connectivity/com/android/internal/util/IState;Landroid/net/connectivity/com/android/internal/util/IState;Landroid/net/connectivity/com/android/internal/util/IState;)V
    .registers 17

    monitor-enter p0

    .line 668
    :try_start_1
    iget v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRecords;->mCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRecords;->mCount:I

    .line 669
    iget-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRecords;->mLogRecVector:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    iget v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRecords;->mMaxSize:I
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_23

    .line 672
    iget-object v2, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRecords;->mLogRecVector:Ljava/util/Vector;

    if-ge v0, v1, :cond_26

    .line 670
    :try_start_13
    new-instance v3, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRec;

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    move-object v8, p5

    move-object/from16 v9, p6

    invoke-direct/range {v3 .. v9}, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRec;-><init>(Landroid/net/connectivity/com/android/internal/util/StateMachine;Landroid/os/Message;Ljava/lang/String;Landroid/net/connectivity/com/android/internal/util/IState;Landroid/net/connectivity/com/android/internal/util/IState;Landroid/net/connectivity/com/android/internal/util/IState;)V

    invoke-virtual {v2, v3}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    goto :goto_45

    :catchall_23
    move-exception v0

    move-object p1, v0

    goto :goto_47

    .line 672
    :cond_26
    iget v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRecords;->mOldestIndex:I

    invoke-virtual {v2, v0}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRec;

    .line 673
    iget v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRecords;->mOldestIndex:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRecords;->mOldestIndex:I

    .line 674
    iget v2, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRecords;->mMaxSize:I

    if-lt v1, v2, :cond_3b

    const/4 v1, 0x0

    .line 675
    iput v1, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRecords;->mOldestIndex:I

    :cond_3b
    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object/from16 v6, p6

    .line 677
    invoke-virtual/range {v0 .. v6}, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRec;->update(Landroid/net/connectivity/com/android/internal/util/StateMachine;Landroid/os/Message;Ljava/lang/String;Landroid/net/connectivity/com/android/internal/util/IState;Landroid/net/connectivity/com/android/internal/util/IState;Landroid/net/connectivity/com/android/internal/util/IState;)V
    :try_end_45
    .catchall {:try_start_13 .. :try_end_45} :catchall_23

    .line 679
    :goto_45
    monitor-exit p0

    return-void

    :goto_47
    :try_start_47
    monitor-exit p0
    :try_end_48
    .catchall {:try_start_47 .. :try_end_48} :catchall_23

    throw p1
.end method

.method declared-synchronized cleanup()V
    .registers 2

    monitor-enter p0

    .line 634
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRecords;->mLogRecVector:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->clear()V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_8

    .line 635
    monitor-exit p0

    return-void

    :catchall_8
    move-exception v0

    :try_start_9
    monitor-exit p0
    :try_end_a
    .catchall {:try_start_9 .. :try_end_a} :catchall_8

    throw v0
.end method

.method declared-synchronized logOnlyTransitions()Z
    .registers 2

    monitor-enter p0

    .line 613
    :try_start_1
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/internal/util/StateMachine$LogRecords;->mLogOnlyTransitions:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method
