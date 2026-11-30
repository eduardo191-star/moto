.class public Ljava/lang/ThreadGroup;
.super Ljava/lang/Object;
.source "ThreadGroup.java"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# static fields
.field static final greylist-max-r mainThreadGroup:Ljava/lang/ThreadGroup;

.field static final greylist systemThreadGroup:Ljava/lang/ThreadGroup;


# instance fields
.field greylist-max-o daemon:Z

.field greylist-max-o destroyed:Z

.field greylist groups:[Ljava/lang/ThreadGroup;

.field greylist-max-o maxPriority:I

.field greylist-max-o nUnstartedThreads:I

.field greylist-max-r name:Ljava/lang/String;

.field greylist ngroups:I

.field greylist-max-o nthreads:I

.field private final greylist parent:Ljava/lang/ThreadGroup;

.field greylist-max-o threads:[Ljava/lang/Thread;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 3

    .line 57
    new-instance v0, Ljava/lang/ThreadGroup;

    invoke-direct {v0}, Ljava/lang/ThreadGroup;-><init>()V

    sput-object v0, Ljava/lang/ThreadGroup;->systemThreadGroup:Ljava/lang/ThreadGroup;

    .line 59
    new-instance v0, Ljava/lang/ThreadGroup;

    sget-object v1, Ljava/lang/ThreadGroup;->systemThreadGroup:Ljava/lang/ThreadGroup;

    const-string v2, "main"

    invoke-direct {v0, v1, v2}, Ljava/lang/ThreadGroup;-><init>(Ljava/lang/ThreadGroup;Ljava/lang/String;)V

    sput-object v0, Ljava/lang/ThreadGroup;->mainThreadGroup:Ljava/lang/ThreadGroup;

    return-void
.end method

.method private constructor greylist-max-o <init>()V
    .registers 2

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    const/4 v0, 0x0

    iput v0, p0, Ljava/lang/ThreadGroup;->nUnstartedThreads:I

    .line 79
    const-string v0, "system"

    iput-object v0, p0, Ljava/lang/ThreadGroup;->name:Ljava/lang/String;

    .line 80
    const/16 v0, 0xa

    iput v0, p0, Ljava/lang/ThreadGroup;->maxPriority:I

    .line 81
    const/4 v0, 0x0

    iput-object v0, p0, Ljava/lang/ThreadGroup;->parent:Ljava/lang/ThreadGroup;

    .line 82
    return-void
.end method

.method public constructor whitelist test-api <init>(Ljava/lang/String;)V
    .registers 3
    .param p1, "name"    # Ljava/lang/String;

    .line 98
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getThreadGroup()Ljava/lang/ThreadGroup;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Ljava/lang/ThreadGroup;-><init>(Ljava/lang/ThreadGroup;Ljava/lang/String;)V

    .line 99
    return-void
.end method

.method public constructor whitelist test-api <init>(Ljava/lang/ThreadGroup;Ljava/lang/String;)V
    .registers 4
    .param p1, "parent"    # Ljava/lang/ThreadGroup;
    .param p2, "name"    # Ljava/lang/String;

    .line 119
    invoke-static {p1}, Ljava/lang/ThreadGroup;->checkParentAccess(Ljava/lang/ThreadGroup;)Ljava/lang/Void;

    move-result-object v0

    invoke-direct {p0, v0, p1, p2}, Ljava/lang/ThreadGroup;-><init>(Ljava/lang/Void;Ljava/lang/ThreadGroup;Ljava/lang/String;)V

    .line 120
    return-void
.end method

.method private constructor greylist-max-o <init>(Ljava/lang/Void;Ljava/lang/ThreadGroup;Ljava/lang/String;)V
    .registers 5
    .param p1, "unused"    # Ljava/lang/Void;
    .param p2, "parent"    # Ljava/lang/ThreadGroup;
    .param p3, "name"    # Ljava/lang/String;

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    const/4 v0, 0x0

    iput v0, p0, Ljava/lang/ThreadGroup;->nUnstartedThreads:I

    .line 123
    iput-object p3, p0, Ljava/lang/ThreadGroup;->name:Ljava/lang/String;

    .line 124
    iget v0, p2, Ljava/lang/ThreadGroup;->maxPriority:I

    iput v0, p0, Ljava/lang/ThreadGroup;->maxPriority:I

    .line 125
    iget-boolean v0, p2, Ljava/lang/ThreadGroup;->daemon:Z

    iput-boolean v0, p0, Ljava/lang/ThreadGroup;->daemon:Z

    .line 126
    iput-object p2, p0, Ljava/lang/ThreadGroup;->parent:Ljava/lang/ThreadGroup;

    .line 127
    invoke-direct {p2, p0}, Ljava/lang/ThreadGroup;->add(Ljava/lang/ThreadGroup;)V

    .line 128
    return-void
.end method

.method private final greylist-max-o add(Ljava/lang/ThreadGroup;)V
    .registers 4
    .param p1, "g"    # Ljava/lang/ThreadGroup;

    .line 849
    monitor-enter p0

    .line 850
    :try_start_1
    iget-boolean v0, p0, Ljava/lang/ThreadGroup;->destroyed:Z

    if-nez v0, :cond_34

    .line 853
    iget-object v0, p0, Ljava/lang/ThreadGroup;->groups:[Ljava/lang/ThreadGroup;

    if-nez v0, :cond_11

    .line 854
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/ThreadGroup;

    iput-object v0, p0, Ljava/lang/ThreadGroup;->groups:[Ljava/lang/ThreadGroup;

    goto :goto_26

    .line 863
    :catchall_f
    move-exception v0

    goto :goto_3a

    .line 855
    :cond_11
    iget v0, p0, Ljava/lang/ThreadGroup;->ngroups:I

    iget-object v1, p0, Ljava/lang/ThreadGroup;->groups:[Ljava/lang/ThreadGroup;

    array-length v1, v1

    if-ne v0, v1, :cond_26

    .line 856
    iget-object v0, p0, Ljava/lang/ThreadGroup;->groups:[Ljava/lang/ThreadGroup;

    iget v1, p0, Ljava/lang/ThreadGroup;->ngroups:I

    mul-int/lit8 v1, v1, 0x2

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/ThreadGroup;

    iput-object v0, p0, Ljava/lang/ThreadGroup;->groups:[Ljava/lang/ThreadGroup;

    .line 858
    :cond_26
    :goto_26
    iget-object v0, p0, Ljava/lang/ThreadGroup;->groups:[Ljava/lang/ThreadGroup;

    iget v1, p0, Ljava/lang/ThreadGroup;->ngroups:I

    aput-object p1, v0, v1

    .line 862
    iget v0, p0, Ljava/lang/ThreadGroup;->ngroups:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljava/lang/ThreadGroup;->ngroups:I

    .line 863
    monitor-exit p0

    .line 864
    return-void

    .line 851
    :cond_34
    new-instance v0, Ljava/lang/IllegalThreadStateException;

    invoke-direct {v0}, Ljava/lang/IllegalThreadStateException;-><init>()V

    .end local p0    # "this":Ljava/lang/ThreadGroup;
    .end local p1    # "g":Ljava/lang/ThreadGroup;
    throw v0

    .line 863
    .restart local p0    # "this":Ljava/lang/ThreadGroup;
    .restart local p1    # "g":Ljava/lang/ThreadGroup;
    :goto_3a
    monitor-exit p0
    :try_end_3b
    .catchall {:try_start_1 .. :try_end_3b} :catchall_f

    throw v0
.end method

.method private static greylist-max-o checkParentAccess(Ljava/lang/ThreadGroup;)Ljava/lang/Void;
    .registers 2
    .param p0, "parent"    # Ljava/lang/ThreadGroup;

    .line 136
    invoke-virtual {p0}, Ljava/lang/ThreadGroup;->checkAccess()V

    .line 137
    const/4 v0, 0x0

    return-object v0
.end method

.method private greylist-max-o enumerate([Ljava/lang/Thread;IZ)I
    .registers 10
    .param p1, "list"    # [Ljava/lang/Thread;
    .param p2, "n"    # I
    .param p3, "recurse"    # Z

    .line 462
    const/4 v0, 0x0

    .line 463
    .local v0, "ngroupsSnapshot":I
    const/4 v1, 0x0

    .line 464
    .local v1, "groupsSnapshot":[Ljava/lang/ThreadGroup;
    monitor-enter p0

    .line 465
    :try_start_3
    iget-boolean v2, p0, Ljava/lang/ThreadGroup;->destroyed:Z

    if-eqz v2, :cond_b

    .line 466
    monitor-exit p0

    return p2

    .line 485
    :catchall_9
    move-exception v2

    goto :goto_57

    .line 468
    :cond_b
    iget v2, p0, Ljava/lang/ThreadGroup;->nthreads:I

    .line 469
    .local v2, "nt":I
    array-length v3, p1

    sub-int/2addr v3, p2

    if-le v2, v3, :cond_14

    .line 470
    array-length v3, p1

    sub-int v2, v3, p2

    .line 472
    :cond_14
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_15
    if-ge v3, v2, :cond_31

    .line 473
    iget-object v4, p0, Ljava/lang/ThreadGroup;->threads:[Ljava/lang/Thread;

    aget-object v4, v4, v3

    invoke-virtual {v4}, Ljava/lang/Thread;->isAlive()Z

    move-result v4
    :try_end_1f
    .catchall {:try_start_3 .. :try_end_1f} :catchall_9

    if-eqz v4, :cond_2e

    .line 474
    add-int/lit8 v4, p2, 0x1

    .end local p2    # "n":I
    .local v4, "n":I
    :try_start_23
    iget-object v5, p0, Ljava/lang/ThreadGroup;->threads:[Ljava/lang/Thread;

    aget-object v5, v5, v3

    aput-object v5, p1, p2
    :try_end_29
    .catchall {:try_start_23 .. :try_end_29} :catchall_2b

    move p2, v4

    goto :goto_2e

    .line 485
    .end local v2    # "nt":I
    .end local v3    # "i":I
    :catchall_2b
    move-exception v2

    move p2, v4

    goto :goto_57

    .line 472
    .end local v4    # "n":I
    .restart local v2    # "nt":I
    .restart local v3    # "i":I
    .restart local p2    # "n":I
    :cond_2e
    :goto_2e
    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    :cond_31
    nop

    .line 477
    .end local v3    # "i":I
    if-eqz p3, :cond_46

    .line 478
    :try_start_34
    iget v3, p0, Ljava/lang/ThreadGroup;->ngroups:I

    move v0, v3

    .line 479
    iget-object v3, p0, Ljava/lang/ThreadGroup;->groups:[Ljava/lang/ThreadGroup;

    if-eqz v3, :cond_45

    .line 480
    iget-object v3, p0, Ljava/lang/ThreadGroup;->groups:[Ljava/lang/ThreadGroup;

    invoke-static {v3, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/ThreadGroup;

    move-object v1, v3

    goto :goto_46

    .line 482
    :cond_45
    const/4 v1, 0x0

    .line 485
    .end local v2    # "nt":I
    :cond_46
    :goto_46
    monitor-exit p0
    :try_end_47
    .catchall {:try_start_34 .. :try_end_47} :catchall_9

    .line 486
    if-eqz p3, :cond_56

    .line 487
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_4a
    if-ge v2, v0, :cond_56

    .line 488
    aget-object v3, v1, v2

    const/4 v4, 0x1

    invoke-direct {v3, p1, p2, v4}, Ljava/lang/ThreadGroup;->enumerate([Ljava/lang/Thread;IZ)I

    move-result p2

    .line 487
    add-int/lit8 v2, v2, 0x1

    goto :goto_4a

    .line 491
    .end local v2    # "i":I
    :cond_56
    return p2

    .line 485
    :goto_57
    :try_start_57
    monitor-exit p0
    :try_end_58
    .catchall {:try_start_57 .. :try_end_58} :catchall_9

    throw v2
.end method

.method private greylist-max-o enumerate([Ljava/lang/ThreadGroup;IZ)I
    .registers 9
    .param p1, "list"    # [Ljava/lang/ThreadGroup;
    .param p2, "n"    # I
    .param p3, "recurse"    # Z

    .line 596
    const/4 v0, 0x0

    .line 597
    .local v0, "ngroupsSnapshot":I
    const/4 v1, 0x0

    .line 598
    .local v1, "groupsSnapshot":[Ljava/lang/ThreadGroup;
    monitor-enter p0

    .line 599
    :try_start_3
    iget-boolean v2, p0, Ljava/lang/ThreadGroup;->destroyed:Z

    if-eqz v2, :cond_b

    .line 600
    monitor-exit p0

    return p2

    .line 618
    :catchall_9
    move-exception v2

    goto :goto_42

    .line 602
    :cond_b
    iget v2, p0, Ljava/lang/ThreadGroup;->ngroups:I

    .line 603
    .local v2, "ng":I
    array-length v3, p1

    sub-int/2addr v3, p2

    if-le v2, v3, :cond_14

    .line 604
    array-length v3, p1

    sub-int v2, v3, p2

    .line 606
    :cond_14
    if-lez v2, :cond_1d

    .line 607
    iget-object v3, p0, Ljava/lang/ThreadGroup;->groups:[Ljava/lang/ThreadGroup;

    const/4 v4, 0x0

    invoke-static {v3, v4, p1, p2, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 608
    add-int/2addr p2, v2

    .line 610
    :cond_1d
    if-eqz p3, :cond_31

    .line 611
    iget v3, p0, Ljava/lang/ThreadGroup;->ngroups:I

    move v0, v3

    .line 612
    iget-object v3, p0, Ljava/lang/ThreadGroup;->groups:[Ljava/lang/ThreadGroup;

    if-eqz v3, :cond_30

    .line 613
    iget-object v3, p0, Ljava/lang/ThreadGroup;->groups:[Ljava/lang/ThreadGroup;

    invoke-static {v3, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/ThreadGroup;

    move-object v1, v3

    goto :goto_31

    .line 615
    :cond_30
    const/4 v1, 0x0

    .line 618
    .end local v2    # "ng":I
    :cond_31
    :goto_31
    monitor-exit p0
    :try_end_32
    .catchall {:try_start_3 .. :try_end_32} :catchall_9

    .line 619
    if-eqz p3, :cond_41

    .line 620
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_35
    if-ge v2, v0, :cond_41

    .line 621
    aget-object v3, v1, v2

    const/4 v4, 0x1

    invoke-direct {v3, p1, p2, v4}, Ljava/lang/ThreadGroup;->enumerate([Ljava/lang/ThreadGroup;IZ)I

    move-result p2

    .line 620
    add-int/lit8 v2, v2, 0x1

    goto :goto_35

    .line 624
    .end local v2    # "i":I
    :cond_41
    return p2

    .line 618
    :goto_42
    :try_start_42
    monitor-exit p0
    :try_end_43
    .catchall {:try_start_42 .. :try_end_43} :catchall_9

    throw v2
.end method

.method private greylist-max-o remove(Ljava/lang/Thread;)V
    .registers 7
    .param p1, "t"    # Ljava/lang/Thread;

    .line 1004
    monitor-enter p0

    .line 1005
    :try_start_1
    iget-boolean v0, p0, Ljava/lang/ThreadGroup;->destroyed:Z

    if-eqz v0, :cond_9

    .line 1006
    monitor-exit p0

    return-void

    .line 1017
    :catchall_7
    move-exception v0

    goto :goto_31

    .line 1008
    :cond_9
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_a
    iget v1, p0, Ljava/lang/ThreadGroup;->nthreads:I

    if-ge v0, v1, :cond_2f

    .line 1009
    iget-object v1, p0, Ljava/lang/ThreadGroup;->threads:[Ljava/lang/Thread;

    aget-object v1, v1, v0

    if-ne v1, p1, :cond_2c

    .line 1010
    iget-object v1, p0, Ljava/lang/ThreadGroup;->threads:[Ljava/lang/Thread;

    add-int/lit8 v2, v0, 0x1

    iget-object v3, p0, Ljava/lang/ThreadGroup;->threads:[Ljava/lang/Thread;

    iget v4, p0, Ljava/lang/ThreadGroup;->nthreads:I

    add-int/lit8 v4, v4, -0x1

    iput v4, p0, Ljava/lang/ThreadGroup;->nthreads:I

    sub-int/2addr v4, v0

    invoke-static {v1, v2, v3, v0, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1013
    iget-object v1, p0, Ljava/lang/ThreadGroup;->threads:[Ljava/lang/Thread;

    iget v2, p0, Ljava/lang/ThreadGroup;->nthreads:I

    const/4 v3, 0x0

    aput-object v3, v1, v2

    .line 1014
    goto :goto_2f

    .line 1008
    :cond_2c
    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    .line 1017
    .end local v0    # "i":I
    :cond_2f
    :goto_2f
    monitor-exit p0

    .line 1018
    return-void

    .line 1017
    :goto_31
    monitor-exit p0
    :try_end_32
    .catchall {:try_start_1 .. :try_end_32} :catchall_7

    throw v0
.end method

.method private greylist-max-o remove(Ljava/lang/ThreadGroup;)V
    .registers 7
    .param p1, "g"    # Ljava/lang/ThreadGroup;

    .line 872
    monitor-enter p0

    .line 873
    :try_start_1
    iget-boolean v0, p0, Ljava/lang/ThreadGroup;->destroyed:Z

    if-eqz v0, :cond_9

    .line 874
    monitor-exit p0

    return-void

    .line 894
    :catchall_7
    move-exception v0

    goto :goto_4d

    .line 876
    :cond_9
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_a
    iget v1, p0, Ljava/lang/ThreadGroup;->ngroups:I

    if-ge v0, v1, :cond_31

    .line 877
    iget-object v1, p0, Ljava/lang/ThreadGroup;->groups:[Ljava/lang/ThreadGroup;

    aget-object v1, v1, v0

    if-ne v1, p1, :cond_2e

    .line 878
    iget v1, p0, Ljava/lang/ThreadGroup;->ngroups:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Ljava/lang/ThreadGroup;->ngroups:I

    .line 879
    iget-object v1, p0, Ljava/lang/ThreadGroup;->groups:[Ljava/lang/ThreadGroup;

    add-int/lit8 v2, v0, 0x1

    iget-object v3, p0, Ljava/lang/ThreadGroup;->groups:[Ljava/lang/ThreadGroup;

    iget v4, p0, Ljava/lang/ThreadGroup;->ngroups:I

    sub-int/2addr v4, v0

    invoke-static {v1, v2, v3, v0, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 882
    iget-object v1, p0, Ljava/lang/ThreadGroup;->groups:[Ljava/lang/ThreadGroup;

    iget v2, p0, Ljava/lang/ThreadGroup;->ngroups:I

    const/4 v3, 0x0

    aput-object v3, v1, v2

    .line 883
    goto :goto_31

    .line 876
    :cond_2e
    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    .line 886
    .end local v0    # "i":I
    :cond_31
    :goto_31
    iget v0, p0, Ljava/lang/ThreadGroup;->nthreads:I

    if-nez v0, :cond_38

    .line 887
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    .line 889
    :cond_38
    iget-boolean v0, p0, Ljava/lang/ThreadGroup;->daemon:Z

    if-eqz v0, :cond_4b

    iget v0, p0, Ljava/lang/ThreadGroup;->nthreads:I

    if-nez v0, :cond_4b

    iget v0, p0, Ljava/lang/ThreadGroup;->nUnstartedThreads:I

    if-nez v0, :cond_4b

    iget v0, p0, Ljava/lang/ThreadGroup;->ngroups:I

    if-nez v0, :cond_4b

    .line 892
    invoke-virtual {p0}, Ljava/lang/ThreadGroup;->destroy()V

    .line 894
    :cond_4b
    monitor-exit p0

    .line 895
    return-void

    .line 894
    :goto_4d
    monitor-exit p0
    :try_end_4e
    .catchall {:try_start_1 .. :try_end_4e} :catchall_7

    throw v0
.end method

.method private greylist-max-o stopOrSuspend(Z)Z
    .registers 8
    .param p1, "suspend"    # Z

    .line 724
    const/4 v0, 0x0

    .line 725
    .local v0, "suicide":Z
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    .line 727
    .local v1, "us":Ljava/lang/Thread;
    const/4 v2, 0x0

    .line 728
    .local v2, "groupsSnapshot":[Ljava/lang/ThreadGroup;
    monitor-enter p0

    .line 729
    :try_start_7
    invoke-virtual {p0}, Ljava/lang/ThreadGroup;->checkAccess()V

    .line 730
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_b
    iget v4, p0, Ljava/lang/ThreadGroup;->nthreads:I

    if-ge v3, v4, :cond_2d

    .line 731
    iget-object v4, p0, Ljava/lang/ThreadGroup;->threads:[Ljava/lang/Thread;

    aget-object v4, v4, v3

    if-ne v4, v1, :cond_17

    .line 732
    const/4 v0, 0x1

    goto :goto_2a

    .line 733
    :cond_17
    if-eqz p1, :cond_23

    .line 734
    iget-object v4, p0, Ljava/lang/ThreadGroup;->threads:[Ljava/lang/Thread;

    aget-object v4, v4, v3

    invoke-virtual {v4}, Ljava/lang/Thread;->suspend()V

    goto :goto_2a

    .line 743
    .end local v3    # "i":I
    :catchall_21
    move-exception v3

    goto :goto_55

    .line 736
    .restart local v3    # "i":I
    :cond_23
    iget-object v4, p0, Ljava/lang/ThreadGroup;->threads:[Ljava/lang/Thread;

    aget-object v4, v4, v3

    invoke-virtual {v4}, Ljava/lang/Thread;->stop()V

    .line 730
    :goto_2a
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    :cond_2d
    nop

    .line 739
    .end local v3    # "i":I
    iget v3, p0, Ljava/lang/ThreadGroup;->ngroups:I

    .line 740
    .local v3, "ngroupsSnapshot":I
    iget-object v4, p0, Ljava/lang/ThreadGroup;->groups:[Ljava/lang/ThreadGroup;

    if-eqz v4, :cond_3d

    .line 741
    iget-object v4, p0, Ljava/lang/ThreadGroup;->groups:[Ljava/lang/ThreadGroup;

    invoke-static {v4, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/ThreadGroup;

    move-object v2, v4

    .line 743
    :cond_3d
    monitor-exit p0
    :try_end_3e
    .catchall {:try_start_7 .. :try_end_3e} :catchall_21

    .line 744
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_3f
    if-ge v4, v3, :cond_53

    .line 745
    aget-object v5, v2, v4

    invoke-direct {v5, p1}, Ljava/lang/ThreadGroup;->stopOrSuspend(Z)Z

    move-result v5

    if-nez v5, :cond_4b

    if-eqz v0, :cond_4c

    :cond_4b
    goto :goto_4e

    :cond_4c
    const/4 v5, 0x0

    goto :goto_4f

    :goto_4e
    const/4 v5, 0x1

    :goto_4f
    move v0, v5

    .line 744
    add-int/lit8 v4, v4, 0x1

    goto :goto_3f

    :cond_53
    nop

    .line 747
    .end local v4    # "i":I
    return v0

    .line 743
    .end local v3    # "ngroupsSnapshot":I
    :goto_55
    :try_start_55
    monitor-exit p0
    :try_end_56
    .catchall {:try_start_55 .. :try_end_56} :catchall_21

    throw v3
.end method


# virtual methods
.method public whitelist test-api activeCount()I
    .registers 6

    .line 378
    monitor-enter p0

    .line 379
    :try_start_1
    iget-boolean v0, p0, Ljava/lang/ThreadGroup;->destroyed:Z

    if-eqz v0, :cond_a

    .line 380
    monitor-exit p0

    const/4 v0, 0x0

    return v0

    .line 389
    :catchall_8
    move-exception v0

    goto :goto_2c

    .line 382
    :cond_a
    iget v0, p0, Ljava/lang/ThreadGroup;->nthreads:I

    .line 383
    .local v0, "result":I
    iget v1, p0, Ljava/lang/ThreadGroup;->ngroups:I

    .line 384
    .local v1, "ngroupsSnapshot":I
    iget-object v2, p0, Ljava/lang/ThreadGroup;->groups:[Ljava/lang/ThreadGroup;

    if-eqz v2, :cond_1b

    .line 385
    iget-object v2, p0, Ljava/lang/ThreadGroup;->groups:[Ljava/lang/ThreadGroup;

    invoke-static {v2, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/ThreadGroup;

    .local v2, "groupsSnapshot":[Ljava/lang/ThreadGroup;
    goto :goto_1c

    .line 387
    .end local v2    # "groupsSnapshot":[Ljava/lang/ThreadGroup;
    :cond_1b
    const/4 v2, 0x0

    .line 389
    .restart local v2    # "groupsSnapshot":[Ljava/lang/ThreadGroup;
    :goto_1c
    monitor-exit p0
    :try_end_1d
    .catchall {:try_start_1 .. :try_end_1d} :catchall_8

    .line 390
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1e
    if-ge v3, v1, :cond_2a

    .line 391
    aget-object v4, v2, v3

    invoke-virtual {v4}, Ljava/lang/ThreadGroup;->activeCount()I

    move-result v4

    add-int/2addr v0, v4

    .line 390
    add-int/lit8 v3, v3, 0x1

    goto :goto_1e

    :cond_2a
    nop

    .line 393
    .end local v3    # "i":I
    return v0

    .line 389
    .end local v0    # "result":I
    .end local v1    # "ngroupsSnapshot":I
    .end local v2    # "groupsSnapshot":[Ljava/lang/ThreadGroup;
    :goto_2c
    :try_start_2c
    monitor-exit p0
    :try_end_2d
    .catchall {:try_start_2c .. :try_end_2d} :catchall_8

    throw v0
.end method

.method public whitelist test-api activeGroupCount()I
    .registers 6

    .line 512
    monitor-enter p0

    .line 513
    :try_start_1
    iget-boolean v0, p0, Ljava/lang/ThreadGroup;->destroyed:Z

    if-eqz v0, :cond_a

    .line 514
    monitor-exit p0

    const/4 v0, 0x0

    return v0

    .line 522
    :catchall_8
    move-exception v0

    goto :goto_2b

    .line 516
    :cond_a
    iget v0, p0, Ljava/lang/ThreadGroup;->ngroups:I

    .line 517
    .local v0, "ngroupsSnapshot":I
    iget-object v1, p0, Ljava/lang/ThreadGroup;->groups:[Ljava/lang/ThreadGroup;

    if-eqz v1, :cond_19

    .line 518
    iget-object v1, p0, Ljava/lang/ThreadGroup;->groups:[Ljava/lang/ThreadGroup;

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/ThreadGroup;

    .local v1, "groupsSnapshot":[Ljava/lang/ThreadGroup;
    goto :goto_1a

    .line 520
    .end local v1    # "groupsSnapshot":[Ljava/lang/ThreadGroup;
    :cond_19
    const/4 v1, 0x0

    .line 522
    .restart local v1    # "groupsSnapshot":[Ljava/lang/ThreadGroup;
    :goto_1a
    monitor-exit p0
    :try_end_1b
    .catchall {:try_start_1 .. :try_end_1b} :catchall_8

    .line 523
    move v2, v0

    .line 524
    .local v2, "n":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1d
    if-ge v3, v0, :cond_29

    .line 525
    aget-object v4, v1, v3

    invoke-virtual {v4}, Ljava/lang/ThreadGroup;->activeGroupCount()I

    move-result v4

    add-int/2addr v2, v4

    .line 524
    add-int/lit8 v3, v3, 0x1

    goto :goto_1d

    :cond_29
    nop

    .line 527
    .end local v3    # "i":I
    return v2

    .line 522
    .end local v0    # "ngroupsSnapshot":I
    .end local v1    # "groupsSnapshot":[Ljava/lang/ThreadGroup;
    .end local v2    # "n":I
    :goto_2b
    :try_start_2b
    monitor-exit p0
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_8

    throw v0
.end method

.method greylist-max-r add(Ljava/lang/Thread;)V
    .registers 4
    .param p1, "t"    # Ljava/lang/Thread;

    .line 928
    monitor-enter p0

    .line 929
    :try_start_1
    iget-boolean v0, p0, Ljava/lang/ThreadGroup;->destroyed:Z

    if-nez v0, :cond_3a

    .line 932
    iget-object v0, p0, Ljava/lang/ThreadGroup;->threads:[Ljava/lang/Thread;

    if-nez v0, :cond_11

    .line 933
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Thread;

    iput-object v0, p0, Ljava/lang/ThreadGroup;->threads:[Ljava/lang/Thread;

    goto :goto_26

    .line 948
    :catchall_f
    move-exception v0

    goto :goto_40

    .line 934
    :cond_11
    iget v0, p0, Ljava/lang/ThreadGroup;->nthreads:I

    iget-object v1, p0, Ljava/lang/ThreadGroup;->threads:[Ljava/lang/Thread;

    array-length v1, v1

    if-ne v0, v1, :cond_26

    .line 935
    iget-object v0, p0, Ljava/lang/ThreadGroup;->threads:[Ljava/lang/Thread;

    iget v1, p0, Ljava/lang/ThreadGroup;->nthreads:I

    mul-int/lit8 v1, v1, 0x2

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Thread;

    iput-object v0, p0, Ljava/lang/ThreadGroup;->threads:[Ljava/lang/Thread;

    .line 937
    :cond_26
    :goto_26
    iget-object v0, p0, Ljava/lang/ThreadGroup;->threads:[Ljava/lang/Thread;

    iget v1, p0, Ljava/lang/ThreadGroup;->nthreads:I

    aput-object p1, v0, v1

    .line 941
    iget v0, p0, Ljava/lang/ThreadGroup;->nthreads:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljava/lang/ThreadGroup;->nthreads:I

    .line 947
    iget v0, p0, Ljava/lang/ThreadGroup;->nUnstartedThreads:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Ljava/lang/ThreadGroup;->nUnstartedThreads:I

    .line 948
    monitor-exit p0

    .line 949
    return-void

    .line 930
    :cond_3a
    new-instance v0, Ljava/lang/IllegalThreadStateException;

    invoke-direct {v0}, Ljava/lang/IllegalThreadStateException;-><init>()V

    .end local p0    # "this":Ljava/lang/ThreadGroup;
    .end local p1    # "t":Ljava/lang/Thread;
    throw v0

    .line 948
    .restart local p0    # "this":Ljava/lang/ThreadGroup;
    .restart local p1    # "t":Ljava/lang/Thread;
    :goto_40
    monitor-exit p0
    :try_end_41
    .catchall {:try_start_1 .. :try_end_41} :catchall_f

    throw v0
.end method

.method greylist-max-o addUnstarted()V
    .registers 2

    .line 906
    monitor-enter p0

    .line 907
    :try_start_1
    iget-boolean v0, p0, Ljava/lang/ThreadGroup;->destroyed:Z

    if-nez v0, :cond_f

    .line 910
    iget v0, p0, Ljava/lang/ThreadGroup;->nUnstartedThreads:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljava/lang/ThreadGroup;->nUnstartedThreads:I

    .line 911
    monitor-exit p0

    .line 912
    return-void

    .line 911
    :catchall_d
    move-exception v0

    goto :goto_15

    .line 908
    :cond_f
    new-instance v0, Ljava/lang/IllegalThreadStateException;

    invoke-direct {v0}, Ljava/lang/IllegalThreadStateException;-><init>()V

    .end local p0    # "this":Ljava/lang/ThreadGroup;
    throw v0

    .line 911
    .restart local p0    # "this":Ljava/lang/ThreadGroup;
    :goto_15
    monitor-exit p0
    :try_end_16
    .catchall {:try_start_1 .. :try_end_16} :catchall_d

    throw v0
.end method

.method public whitelist test-api allowThreadSuspension(Z)Z
    .registers 3
    .param p1, "b"    # Z
    .annotation runtime Ljava/lang/Deprecated;
        forRemoval = true
        since = "1.2"
    .end annotation

    .line 1119
    const/4 v0, 0x1

    return v0
.end method

.method public final whitelist test-api checkAccess()V
    .registers 1
    .annotation runtime Ljava/lang/Deprecated;
        forRemoval = true
        since = "17"
    .end annotation

    .line 353
    return-void
.end method

.method public final whitelist test-api destroy()V
    .registers 5
    .annotation runtime Ljava/lang/Deprecated;
        forRemoval = true
        since = "16"
    .end annotation

    .line 816
    monitor-enter p0

    .line 817
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/ThreadGroup;->checkAccess()V

    .line 818
    iget-boolean v0, p0, Ljava/lang/ThreadGroup;->destroyed:Z

    if-nez v0, :cond_46

    iget v0, p0, Ljava/lang/ThreadGroup;->nthreads:I

    if-gtz v0, :cond_46

    .line 821
    iget v0, p0, Ljava/lang/ThreadGroup;->ngroups:I

    .line 822
    .local v0, "ngroupsSnapshot":I
    iget-object v1, p0, Ljava/lang/ThreadGroup;->groups:[Ljava/lang/ThreadGroup;

    if-eqz v1, :cond_1d

    .line 823
    iget-object v1, p0, Ljava/lang/ThreadGroup;->groups:[Ljava/lang/ThreadGroup;

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/ThreadGroup;

    .local v1, "groupsSnapshot":[Ljava/lang/ThreadGroup;
    goto :goto_1e

    .line 834
    .end local v0    # "ngroupsSnapshot":I
    .end local v1    # "groupsSnapshot":[Ljava/lang/ThreadGroup;
    :catchall_1b
    move-exception v0

    goto :goto_4c

    .line 825
    .restart local v0    # "ngroupsSnapshot":I
    :cond_1d
    const/4 v1, 0x0

    .line 827
    .restart local v1    # "groupsSnapshot":[Ljava/lang/ThreadGroup;
    :goto_1e
    iget-object v2, p0, Ljava/lang/ThreadGroup;->parent:Ljava/lang/ThreadGroup;

    if-eqz v2, :cond_2f

    .line 828
    const/4 v2, 0x1

    iput-boolean v2, p0, Ljava/lang/ThreadGroup;->destroyed:Z

    .line 829
    const/4 v2, 0x0

    iput v2, p0, Ljava/lang/ThreadGroup;->ngroups:I

    .line 830
    const/4 v3, 0x0

    iput-object v3, p0, Ljava/lang/ThreadGroup;->groups:[Ljava/lang/ThreadGroup;

    .line 831
    iput v2, p0, Ljava/lang/ThreadGroup;->nthreads:I

    .line 832
    iput-object v3, p0, Ljava/lang/ThreadGroup;->threads:[Ljava/lang/Thread;

    .line 834
    :cond_2f
    monitor-exit p0
    :try_end_30
    .catchall {:try_start_1 .. :try_end_30} :catchall_1b

    .line 835
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_31
    if-ge v2, v0, :cond_3b

    .line 836
    aget-object v3, v1, v2

    invoke-virtual {v3}, Ljava/lang/ThreadGroup;->destroy()V

    .line 835
    add-int/lit8 v2, v2, 0x1

    goto :goto_31

    :cond_3b
    nop

    .line 838
    .end local v2    # "i":I
    iget-object v2, p0, Ljava/lang/ThreadGroup;->parent:Ljava/lang/ThreadGroup;

    if-eqz v2, :cond_45

    .line 839
    iget-object v2, p0, Ljava/lang/ThreadGroup;->parent:Ljava/lang/ThreadGroup;

    invoke-direct {v2, p0}, Ljava/lang/ThreadGroup;->remove(Ljava/lang/ThreadGroup;)V

    .line 841
    :cond_45
    return-void

    .line 819
    .end local v0    # "ngroupsSnapshot":I
    .end local v1    # "groupsSnapshot":[Ljava/lang/ThreadGroup;
    :cond_46
    :try_start_46
    new-instance v0, Ljava/lang/IllegalThreadStateException;

    invoke-direct {v0}, Ljava/lang/IllegalThreadStateException;-><init>()V

    .end local p0    # "this":Ljava/lang/ThreadGroup;
    throw v0

    .line 834
    .restart local p0    # "this":Ljava/lang/ThreadGroup;
    :goto_4c
    monitor-exit p0
    :try_end_4d
    .catchall {:try_start_46 .. :try_end_4d} :catchall_1b

    throw v0
.end method

.method public whitelist test-api enumerate([Ljava/lang/Thread;)I
    .registers 4
    .param p1, "list"    # [Ljava/lang/Thread;

    .line 419
    invoke-virtual {p0}, Ljava/lang/ThreadGroup;->checkAccess()V

    .line 420
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, p1, v0, v1}, Ljava/lang/ThreadGroup;->enumerate([Ljava/lang/Thread;IZ)I

    move-result v0

    return v0
.end method

.method public whitelist test-api enumerate([Ljava/lang/Thread;Z)I
    .registers 4
    .param p1, "list"    # [Ljava/lang/Thread;
    .param p2, "recurse"    # Z

    .line 457
    invoke-virtual {p0}, Ljava/lang/ThreadGroup;->checkAccess()V

    .line 458
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2}, Ljava/lang/ThreadGroup;->enumerate([Ljava/lang/Thread;IZ)I

    move-result v0

    return v0
.end method

.method public whitelist test-api enumerate([Ljava/lang/ThreadGroup;)I
    .registers 4
    .param p1, "list"    # [Ljava/lang/ThreadGroup;

    .line 553
    invoke-virtual {p0}, Ljava/lang/ThreadGroup;->checkAccess()V

    .line 554
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, p1, v0, v1}, Ljava/lang/ThreadGroup;->enumerate([Ljava/lang/ThreadGroup;IZ)I

    move-result v0

    return v0
.end method

.method public whitelist test-api enumerate([Ljava/lang/ThreadGroup;Z)I
    .registers 4
    .param p1, "list"    # [Ljava/lang/ThreadGroup;
    .param p2, "recurse"    # Z

    .line 591
    invoke-virtual {p0}, Ljava/lang/ThreadGroup;->checkAccess()V

    .line 592
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2}, Ljava/lang/ThreadGroup;->enumerate([Ljava/lang/ThreadGroup;IZ)I

    move-result v0

    return v0
.end method

.method public final whitelist test-api getMaxPriority()I
    .registers 2

    .line 183
    iget v0, p0, Ljava/lang/ThreadGroup;->maxPriority:I

    return v0
.end method

.method public final whitelist test-api getName()Ljava/lang/String;
    .registers 2

    .line 147
    iget-object v0, p0, Ljava/lang/ThreadGroup;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final whitelist test-api getParent()Ljava/lang/ThreadGroup;
    .registers 2

    .line 167
    iget-object v0, p0, Ljava/lang/ThreadGroup;->parent:Ljava/lang/ThreadGroup;

    if-eqz v0, :cond_9

    .line 168
    iget-object v0, p0, Ljava/lang/ThreadGroup;->parent:Ljava/lang/ThreadGroup;

    invoke-virtual {v0}, Ljava/lang/ThreadGroup;->checkAccess()V

    .line 169
    :cond_9
    iget-object v0, p0, Ljava/lang/ThreadGroup;->parent:Ljava/lang/ThreadGroup;

    return-object v0
.end method

.method public final whitelist test-api interrupt()V
    .registers 5

    .line 672
    monitor-enter p0

    .line 673
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/ThreadGroup;->checkAccess()V

    .line 674
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_5
    iget v1, p0, Ljava/lang/ThreadGroup;->nthreads:I

    if-ge v0, v1, :cond_15

    .line 675
    iget-object v1, p0, Ljava/lang/ThreadGroup;->threads:[Ljava/lang/Thread;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 674
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 683
    .end local v0    # "i":I
    :catchall_13
    move-exception v0

    goto :goto_34

    .line 674
    .restart local v0    # "i":I
    :cond_15
    nop

    .line 677
    .end local v0    # "i":I
    iget v0, p0, Ljava/lang/ThreadGroup;->ngroups:I

    .line 678
    .local v0, "ngroupsSnapshot":I
    iget-object v1, p0, Ljava/lang/ThreadGroup;->groups:[Ljava/lang/ThreadGroup;

    if-eqz v1, :cond_25

    .line 679
    iget-object v1, p0, Ljava/lang/ThreadGroup;->groups:[Ljava/lang/ThreadGroup;

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/ThreadGroup;

    .local v1, "groupsSnapshot":[Ljava/lang/ThreadGroup;
    goto :goto_26

    .line 681
    .end local v1    # "groupsSnapshot":[Ljava/lang/ThreadGroup;
    :cond_25
    const/4 v1, 0x0

    .line 683
    .restart local v1    # "groupsSnapshot":[Ljava/lang/ThreadGroup;
    :goto_26
    monitor-exit p0
    :try_end_27
    .catchall {:try_start_1 .. :try_end_27} :catchall_13

    .line 684
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_28
    if-ge v2, v0, :cond_32

    .line 685
    aget-object v3, v1, v2

    invoke-virtual {v3}, Ljava/lang/ThreadGroup;->interrupt()V

    .line 684
    add-int/lit8 v2, v2, 0x1

    goto :goto_28

    :cond_32
    nop

    .line 687
    .end local v2    # "i":I
    return-void

    .line 683
    .end local v0    # "ngroupsSnapshot":I
    .end local v1    # "groupsSnapshot":[Ljava/lang/ThreadGroup;
    :goto_34
    :try_start_34
    monitor-exit p0
    :try_end_35
    .catchall {:try_start_34 .. :try_end_35} :catchall_13

    throw v0
.end method

.method public final whitelist test-api isDaemon()Z
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
        forRemoval = true
        since = "16"
    .end annotation

    .line 202
    iget-boolean v0, p0, Ljava/lang/ThreadGroup;->daemon:Z

    return v0
.end method

.method public declared-synchronized whitelist test-api isDestroyed()Z
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
        forRemoval = true
        since = "16"
    .end annotation

    monitor-enter p0

    .line 217
    :try_start_1
    iget-boolean v0, p0, Ljava/lang/ThreadGroup;->destroyed:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    .end local p0    # "this":Ljava/lang/ThreadGroup;
    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method

.method public whitelist test-api list()V
    .registers 3

    .line 1027
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/lang/ThreadGroup;->list(Ljava/io/PrintStream;I)V

    .line 1028
    return-void
.end method

.method greylist-max-o list(Ljava/io/PrintStream;I)V
    .registers 7
    .param p1, "out"    # Ljava/io/PrintStream;
    .param p2, "indent"    # I

    .line 1032
    monitor-enter p0

    .line 1033
    const/4 v0, 0x0

    .local v0, "j":I
    :goto_2
    if-ge v0, p2, :cond_e

    .line 1034
    :try_start_4
    const-string v1, " "

    invoke-virtual {p1, v1}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 1033
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 1050
    .end local v0    # "j":I
    :catchall_c
    move-exception v0

    goto :goto_4e

    .line 1033
    .restart local v0    # "j":I
    :cond_e
    nop

    .line 1036
    .end local v0    # "j":I
    invoke-virtual {p1, p0}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    .line 1037
    add-int/lit8 p2, p2, 0x4

    .line 1038
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_15
    iget v1, p0, Ljava/lang/ThreadGroup;->nthreads:I

    if-ge v0, v1, :cond_2f

    .line 1039
    const/4 v1, 0x0

    .local v1, "j":I
    :goto_1a
    if-ge v1, p2, :cond_24

    .line 1040
    const-string v2, " "

    invoke-virtual {p1, v2}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 1039
    add-int/lit8 v1, v1, 0x1

    goto :goto_1a

    :cond_24
    nop

    .line 1042
    .end local v1    # "j":I
    iget-object v1, p0, Ljava/lang/ThreadGroup;->threads:[Ljava/lang/Thread;

    aget-object v1, v1, v0

    invoke-virtual {p1, v1}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    .line 1038
    add-int/lit8 v0, v0, 0x1

    goto :goto_15

    :cond_2f
    nop

    .line 1044
    .end local v0    # "i":I
    iget v0, p0, Ljava/lang/ThreadGroup;->ngroups:I

    .line 1045
    .local v0, "ngroupsSnapshot":I
    iget-object v1, p0, Ljava/lang/ThreadGroup;->groups:[Ljava/lang/ThreadGroup;

    if-eqz v1, :cond_3f

    .line 1046
    iget-object v1, p0, Ljava/lang/ThreadGroup;->groups:[Ljava/lang/ThreadGroup;

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/ThreadGroup;

    .local v1, "groupsSnapshot":[Ljava/lang/ThreadGroup;
    goto :goto_40

    .line 1048
    .end local v1    # "groupsSnapshot":[Ljava/lang/ThreadGroup;
    :cond_3f
    const/4 v1, 0x0

    .line 1050
    .restart local v1    # "groupsSnapshot":[Ljava/lang/ThreadGroup;
    :goto_40
    monitor-exit p0
    :try_end_41
    .catchall {:try_start_4 .. :try_end_41} :catchall_c

    .line 1051
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_42
    if-ge v2, v0, :cond_4c

    .line 1052
    aget-object v3, v1, v2

    invoke-virtual {v3, p1, p2}, Ljava/lang/ThreadGroup;->list(Ljava/io/PrintStream;I)V

    .line 1051
    add-int/lit8 v2, v2, 0x1

    goto :goto_42

    :cond_4c
    nop

    .line 1054
    .end local v2    # "i":I
    return-void

    .line 1050
    .end local v0    # "ngroupsSnapshot":I
    .end local v1    # "groupsSnapshot":[Ljava/lang/ThreadGroup;
    :goto_4e
    :try_start_4e
    monitor-exit p0
    :try_end_4f
    .catchall {:try_start_4e .. :try_end_4f} :catchall_c

    throw v0
.end method

.method public final whitelist test-api parentOf(Ljava/lang/ThreadGroup;)Z
    .registers 3
    .param p1, "g"    # Ljava/lang/ThreadGroup;

    .line 318
    nop

    :goto_1
    if-eqz p1, :cond_a

    .line 319
    if-ne p1, p0, :cond_7

    .line 320
    const/4 v0, 0x1

    return v0

    .line 318
    :cond_7
    iget-object p1, p1, Ljava/lang/ThreadGroup;->parent:Ljava/lang/ThreadGroup;

    goto :goto_1

    .line 323
    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public final whitelist test-api resume()V
    .registers 5
    .annotation runtime Ljava/lang/Deprecated;
        forRemoval = true
        since = "1.2"
    .end annotation

    .line 776
    monitor-enter p0

    .line 777
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/ThreadGroup;->checkAccess()V

    .line 778
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_5
    iget v1, p0, Ljava/lang/ThreadGroup;->nthreads:I

    if-ge v0, v1, :cond_15

    .line 779
    iget-object v1, p0, Ljava/lang/ThreadGroup;->threads:[Ljava/lang/Thread;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Ljava/lang/Thread;->resume()V

    .line 778
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 787
    .end local v0    # "i":I
    :catchall_13
    move-exception v0

    goto :goto_34

    .line 778
    .restart local v0    # "i":I
    :cond_15
    nop

    .line 781
    .end local v0    # "i":I
    iget v0, p0, Ljava/lang/ThreadGroup;->ngroups:I

    .line 782
    .local v0, "ngroupsSnapshot":I
    iget-object v1, p0, Ljava/lang/ThreadGroup;->groups:[Ljava/lang/ThreadGroup;

    if-eqz v1, :cond_25

    .line 783
    iget-object v1, p0, Ljava/lang/ThreadGroup;->groups:[Ljava/lang/ThreadGroup;

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/ThreadGroup;

    .local v1, "groupsSnapshot":[Ljava/lang/ThreadGroup;
    goto :goto_26

    .line 785
    .end local v1    # "groupsSnapshot":[Ljava/lang/ThreadGroup;
    :cond_25
    const/4 v1, 0x0

    .line 787
    .restart local v1    # "groupsSnapshot":[Ljava/lang/ThreadGroup;
    :goto_26
    monitor-exit p0
    :try_end_27
    .catchall {:try_start_1 .. :try_end_27} :catchall_13

    .line 788
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_28
    if-ge v2, v0, :cond_32

    .line 789
    aget-object v3, v1, v2

    invoke-virtual {v3}, Ljava/lang/ThreadGroup;->resume()V

    .line 788
    add-int/lit8 v2, v2, 0x1

    goto :goto_28

    :cond_32
    nop

    .line 791
    .end local v2    # "i":I
    return-void

    .line 787
    .end local v0    # "ngroupsSnapshot":I
    .end local v1    # "groupsSnapshot":[Ljava/lang/ThreadGroup;
    :goto_34
    :try_start_34
    monitor-exit p0
    :try_end_35
    .catchall {:try_start_34 .. :try_end_35} :catchall_13

    throw v0
.end method

.method public final whitelist test-api setDaemon(Z)V
    .registers 2
    .param p1, "daemon"    # Z
    .annotation runtime Ljava/lang/Deprecated;
        forRemoval = true
        since = "16"
    .end annotation

    .line 245
    invoke-virtual {p0}, Ljava/lang/ThreadGroup;->checkAccess()V

    .line 246
    iput-boolean p1, p0, Ljava/lang/ThreadGroup;->daemon:Z

    .line 247
    return-void
.end method

.method public final whitelist test-api setMaxPriority(I)V
    .registers 6
    .param p1, "pri"    # I

    .line 279
    monitor-enter p0

    .line 280
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/ThreadGroup;->checkAccess()V

    .line 286
    const/4 v0, 0x1

    if-ge p1, v0, :cond_8

    .line 287
    const/4 p1, 0x1

    .line 289
    :cond_8
    const/16 v0, 0xa

    if-le p1, v0, :cond_e

    .line 290
    const/16 p1, 0xa

    .line 294
    :cond_e
    iget-object v0, p0, Ljava/lang/ThreadGroup;->parent:Ljava/lang/ThreadGroup;

    if-eqz v0, :cond_1d

    iget-object v0, p0, Ljava/lang/ThreadGroup;->parent:Ljava/lang/ThreadGroup;

    iget v0, v0, Ljava/lang/ThreadGroup;->maxPriority:I

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    goto :goto_1e

    .line 301
    :catchall_1b
    move-exception v0

    goto :goto_3e

    .line 294
    :cond_1d
    move v0, p1

    :goto_1e
    iput v0, p0, Ljava/lang/ThreadGroup;->maxPriority:I

    .line 295
    iget v0, p0, Ljava/lang/ThreadGroup;->ngroups:I

    .line 296
    .local v0, "ngroupsSnapshot":I
    iget-object v1, p0, Ljava/lang/ThreadGroup;->groups:[Ljava/lang/ThreadGroup;

    if-eqz v1, :cond_2f

    .line 297
    iget-object v1, p0, Ljava/lang/ThreadGroup;->groups:[Ljava/lang/ThreadGroup;

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/ThreadGroup;

    .local v1, "groupsSnapshot":[Ljava/lang/ThreadGroup;
    goto :goto_30

    .line 299
    .end local v1    # "groupsSnapshot":[Ljava/lang/ThreadGroup;
    :cond_2f
    const/4 v1, 0x0

    .line 301
    .restart local v1    # "groupsSnapshot":[Ljava/lang/ThreadGroup;
    :goto_30
    monitor-exit p0
    :try_end_31
    .catchall {:try_start_1 .. :try_end_31} :catchall_1b

    .line 302
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_32
    if-ge v2, v0, :cond_3c

    .line 303
    aget-object v3, v1, v2

    invoke-virtual {v3, p1}, Ljava/lang/ThreadGroup;->setMaxPriority(I)V

    .line 302
    add-int/lit8 v2, v2, 0x1

    goto :goto_32

    :cond_3c
    nop

    .line 305
    .end local v2    # "i":I
    return-void

    .line 301
    .end local v0    # "ngroupsSnapshot":I
    .end local v1    # "groupsSnapshot":[Ljava/lang/ThreadGroup;
    :goto_3e
    :try_start_3e
    monitor-exit p0
    :try_end_3f
    .catchall {:try_start_3e .. :try_end_3f} :catchall_1b

    throw v0
.end method

.method public final whitelist test-api stop()V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
        forRemoval = true
        since = "1.2"
    .end annotation

    .line 648
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Ljava/lang/ThreadGroup;->stopOrSuspend(Z)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 649
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->stop()V

    .line 650
    :cond_e
    return-void
.end method

.method public final whitelist test-api suspend()V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
        forRemoval = true
        since = "1.2"
    .end annotation

    .line 711
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Ljava/lang/ThreadGroup;->stopOrSuspend(Z)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 712
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->suspend()V

    .line 713
    :cond_e
    return-void
.end method

.method greylist-max-o threadStartFailed(Ljava/lang/Thread;)V
    .registers 3
    .param p1, "t"    # Ljava/lang/Thread;

    .line 964
    monitor-enter p0

    .line 965
    :try_start_1
    invoke-direct {p0, p1}, Ljava/lang/ThreadGroup;->remove(Ljava/lang/Thread;)V

    .line 966
    iget v0, p0, Ljava/lang/ThreadGroup;->nUnstartedThreads:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljava/lang/ThreadGroup;->nUnstartedThreads:I

    .line 967
    monitor-exit p0

    .line 968
    return-void

    .line 967
    :catchall_c
    move-exception v0

    monitor-exit p0
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_c

    throw v0
.end method

.method greylist-max-r threadTerminated(Ljava/lang/Thread;)V
    .registers 3
    .param p1, "t"    # Ljava/lang/Thread;

    .line 982
    monitor-enter p0

    .line 983
    :try_start_1
    invoke-direct {p0, p1}, Ljava/lang/ThreadGroup;->remove(Ljava/lang/Thread;)V

    .line 985
    iget v0, p0, Ljava/lang/ThreadGroup;->nthreads:I

    if-nez v0, :cond_e

    .line 986
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    goto :goto_e

    .line 993
    :catchall_c
    move-exception v0

    goto :goto_23

    .line 988
    :cond_e
    :goto_e
    iget-boolean v0, p0, Ljava/lang/ThreadGroup;->daemon:Z

    if-eqz v0, :cond_21

    iget v0, p0, Ljava/lang/ThreadGroup;->nthreads:I

    if-nez v0, :cond_21

    iget v0, p0, Ljava/lang/ThreadGroup;->nUnstartedThreads:I

    if-nez v0, :cond_21

    iget v0, p0, Ljava/lang/ThreadGroup;->ngroups:I

    if-nez v0, :cond_21

    .line 991
    invoke-virtual {p0}, Ljava/lang/ThreadGroup;->destroy()V

    .line 993
    :cond_21
    monitor-exit p0

    .line 994
    return-void

    .line 993
    :goto_23
    monitor-exit p0
    :try_end_24
    .catchall {:try_start_1 .. :try_end_24} :catchall_c

    throw v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 1129
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "[name="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/ThreadGroup;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",maxpri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ljava/lang/ThreadGroup;->maxPriority:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 7
    .param p1, "t"    # Ljava/lang/Thread;
    .param p2, "e"    # Ljava/lang/Throwable;

    .line 1092
    iget-object v0, p0, Ljava/lang/ThreadGroup;->parent:Ljava/lang/ThreadGroup;

    if-eqz v0, :cond_a

    .line 1093
    iget-object v0, p0, Ljava/lang/ThreadGroup;->parent:Ljava/lang/ThreadGroup;

    invoke-virtual {v0, p1, p2}, Ljava/lang/ThreadGroup;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    goto :goto_3c

    .line 1096
    :cond_a
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    .line 1097
    .local v0, "ueh":Ljava/lang/Thread$UncaughtExceptionHandler;
    if-eqz v0, :cond_14

    .line 1098
    invoke-interface {v0, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    goto :goto_3c

    .line 1099
    :cond_14
    instance-of v1, p2, Ljava/lang/ThreadDeath;

    if-nez v1, :cond_3c

    .line 1100
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Exception in thread \""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1101
    invoke-virtual {p1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\" "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1100
    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->print(Ljava/lang/String;)V

    .line 1102
    sget-object v1, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {p2, v1}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintStream;)V

    .line 1105
    .end local v0    # "ueh":Ljava/lang/Thread$UncaughtExceptionHandler;
    :cond_3c
    :goto_3c
    return-void
.end method
