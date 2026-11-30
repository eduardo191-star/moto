.class public Lcom/mediatek/duraspeed/manager/h;
.super Landroid/os/Handler;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"


# static fields
.field private static final f:I = 0x1


# instance fields
.field private a:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/mediatek/duraspeed/manager/a;",
            ">;"
        }
    .end annotation
.end field

.field private b:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private c:Landroid/content/Context;

.field private d:Lcom/mediatek/duraspeed/collector/c;

.field private e:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;Landroid/os/Handler;Lcom/mediatek/duraspeed/collector/c;)V
    .registers 5

    .line 1
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 2
    .line 3
    .line 4
    new-instance p2, Landroid/util/ArrayMap;

    .line 5
    .line 6
    invoke-direct {p2}, Landroid/util/ArrayMap;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object p2, p0, Lcom/mediatek/duraspeed/manager/h;->a:Landroid/util/ArrayMap;

    .line 10
    .line 11
    new-instance p2, Landroid/util/ArrayMap;

    .line 12
    .line 13
    invoke-direct {p2}, Landroid/util/ArrayMap;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object p2, p0, Lcom/mediatek/duraspeed/manager/h;->b:Landroid/util/ArrayMap;

    .line 17
    .line 18
    iput-object p1, p0, Lcom/mediatek/duraspeed/manager/h;->c:Landroid/content/Context;

    .line 19
    .line 20
    iput-object p4, p0, Lcom/mediatek/duraspeed/manager/h;->d:Lcom/mediatek/duraspeed/collector/c;

    .line 21
    .line 22
    iput-object p3, p0, Lcom/mediatek/duraspeed/manager/h;->e:Landroid/os/Handler;

    .line 23
    .line 24
    return-void
.end method

.method private a()V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/h;->c:Landroid/content/Context;

    .line 2
    .line 3
    sget-object v1, Lcom/mediatek/duraspeed/utils/c;->M:Ljava/lang/String;

    .line 4
    .line 5
    invoke-static {v0, v1}, Lcom/mediatek/duraspeed/utils/c;->v(Landroid/content/Context;Ljava/lang/String;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-eqz v0, :cond_b

    .line 10
    .line 11
    return-void

    .line 12
    :cond_b
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/h;->b:Landroid/util/ArrayMap;

    .line 13
    .line 14
    invoke-virtual {v0}, Landroid/util/ArrayMap;->clear()V

    .line 15
    .line 16
    .line 17
    invoke-direct {p0}, Lcom/mediatek/duraspeed/manager/h;->e()V

    .line 18
    .line 19
    .line 20
    invoke-direct {p0}, Lcom/mediatek/duraspeed/manager/h;->b()V

    .line 21
    .line 22
    .line 23
    invoke-direct {p0}, Lcom/mediatek/duraspeed/manager/h;->c()V

    .line 24
    .line 25
    .line 26
    new-instance v0, Landroid/util/ArrayMap;

    .line 27
    .line 28
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 29
    .line 30
    .line 31
    iget-object v1, p0, Lcom/mediatek/duraspeed/manager/h;->a:Landroid/util/ArrayMap;

    .line 32
    .line 33
    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->putAll(Landroid/util/ArrayMap;)V

    .line 34
    .line 35
    .line 36
    iget-object v1, p0, Lcom/mediatek/duraspeed/manager/h;->e:Landroid/os/Handler;

    .line 37
    .line 38
    const/16 v2, 0x3f3

    .line 39
    .line 40
    invoke-virtual {v1, v2, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/h;->e:Landroid/os/Handler;

    .line 45
    .line 46
    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 47
    .line 48
    .line 49
    return-void
.end method

.method private b()V
    .registers 6

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lcom/mediatek/duraspeed/manager/h;->a:Landroid/util/ArrayMap;

    .line 7
    .line 8
    invoke-virtual {v1}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    :cond_f
    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 17
    .line 18
    .line 19
    move-result v2

    .line 20
    if-eqz v2, :cond_27

    .line 21
    .line 22
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object v2

    .line 26
    check-cast v2, Ljava/lang/String;

    .line 27
    .line 28
    iget-object v3, p0, Lcom/mediatek/duraspeed/manager/h;->b:Landroid/util/ArrayMap;

    .line 29
    .line 30
    invoke-virtual {v3, v2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object v3

    .line 34
    if-nez v3, :cond_f

    .line 35
    .line 36
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 37
    .line 38
    .line 39
    goto :goto_f

    .line 40
    :cond_27
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 41
    .line 42
    .line 43
    move-result v1

    .line 44
    if-nez v1, :cond_3f

    .line 45
    .line 46
    invoke-interface {v0}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    array-length v1, v0

    .line 51
    const/4 v2, 0x0

    .line 52
    :goto_33
    if-ge v2, v1, :cond_3f

    .line 53
    .line 54
    iget-object v3, p0, Lcom/mediatek/duraspeed/manager/h;->a:Landroid/util/ArrayMap;

    .line 55
    .line 56
    aget-object v4, v0, v2

    .line 57
    .line 58
    invoke-virtual {v3, v4}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    add-int/lit8 v2, v2, 0x1

    .line 62
    .line 63
    goto :goto_33

    .line 64
    :cond_3f
    return-void
.end method

.method private c()V
    .registers 10

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/h;->a:Landroid/util/ArrayMap;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    if-eqz v1, :cond_61

    .line 16
    .line 17
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    check-cast v1, Ljava/lang/String;

    .line 22
    .line 23
    iget-object v2, p0, Lcom/mediatek/duraspeed/manager/h;->a:Landroid/util/ArrayMap;

    .line 24
    .line 25
    invoke-virtual {v2, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    check-cast v1, Lcom/mediatek/duraspeed/manager/a;

    .line 30
    .line 31
    if-eqz v1, :cond_a

    .line 32
    .line 33
    iget-wide v2, v1, Lcom/mediatek/duraspeed/manager/a;->g:J

    .line 34
    .line 35
    const-wide/16 v4, -0x1

    .line 36
    .line 37
    cmp-long v2, v2, v4

    .line 38
    .line 39
    if-nez v2, :cond_a

    .line 40
    .line 41
    const-wide/16 v2, 0x0

    .line 42
    .line 43
    iput-wide v2, v1, Lcom/mediatek/duraspeed/manager/a;->g:J

    .line 44
    .line 45
    iget-object v2, v1, Lcom/mediatek/duraspeed/manager/a;->h:Landroid/util/ArrayMap;

    .line 46
    .line 47
    monitor-enter v2

    .line 48
    :try_start_2f
    iget-object v3, v1, Lcom/mediatek/duraspeed/manager/a;->h:Landroid/util/ArrayMap;

    .line 49
    .line 50
    invoke-virtual {v3}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 51
    .line 52
    .line 53
    move-result-object v3

    .line 54
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 55
    .line 56
    .line 57
    move-result-object v3

    .line 58
    :goto_39
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 59
    .line 60
    .line 61
    move-result v4

    .line 62
    if-eqz v4, :cond_5d

    .line 63
    .line 64
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    move-result-object v4

    .line 68
    check-cast v4, Ljava/lang/String;

    .line 69
    .line 70
    iget-wide v5, v1, Lcom/mediatek/duraspeed/manager/a;->g:J

    .line 71
    .line 72
    iget-object v7, v1, Lcom/mediatek/duraspeed/manager/a;->h:Landroid/util/ArrayMap;

    .line 73
    .line 74
    invoke-virtual {v7, v4}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    move-result-object v4

    .line 78
    check-cast v4, Ljava/lang/Integer;

    .line 79
    .line 80
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 81
    .line 82
    .line 83
    move-result v4

    .line 84
    invoke-static {v4}, Lcom/mediatek/duraspeed/utils/c;->m(I)J

    .line 85
    .line 86
    .line 87
    move-result-wide v7

    .line 88
    add-long/2addr v5, v7

    .line 89
    iput-wide v5, v1, Lcom/mediatek/duraspeed/manager/a;->g:J

    .line 90
    .line 91
    goto :goto_39

    .line 92
    :catchall_5b
    move-exception p0

    .line 93
    goto :goto_5f

    .line 94
    :cond_5d
    monitor-exit v2

    .line 95
    goto :goto_a

    .line 96
    :goto_5f
    monitor-exit v2
    :try_end_60
    .catchall {:try_start_2f .. :try_end_60} :catchall_5b

    .line 97
    throw p0

    .line 98
    :cond_61
    return-void
.end method

.method private e()V
    .registers 8

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/h;->c:Landroid/content/Context;

    .line 2
    .line 3
    invoke-static {v0}, Lcom/mediatek/duraspeed/utils/c;->c(Landroid/content/Context;)Landroid/app/ActivityManager;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {v0}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    :cond_e
    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    if-eqz v1, :cond_66

    .line 20
    .line 21
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    check-cast v1, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 26
    .line 27
    iget-object v2, v1, Landroid/app/ActivityManager$RunningAppProcessInfo;->pkgList:[Ljava/lang/String;

    .line 28
    .line 29
    if-eqz v2, :cond_e

    .line 30
    .line 31
    array-length v3, v2

    .line 32
    if-lez v3, :cond_e

    .line 33
    .line 34
    const/4 v3, 0x0

    .line 35
    aget-object v2, v2, v3

    .line 36
    .line 37
    sget v3, Lcom/mediatek/duraspeed/utils/c;->D:I

    .line 38
    .line 39
    const/4 v4, 0x6

    .line 40
    if-ne v3, v4, :cond_32

    .line 41
    .line 42
    sget-object v3, Lcom/mediatek/duraspeed/utils/c;->p:Ljava/util/List;

    .line 43
    .line 44
    invoke-interface {v3, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 45
    .line 46
    .line 47
    move-result v3

    .line 48
    if-eqz v3, :cond_32

    .line 49
    .line 50
    goto :goto_e

    .line 51
    :cond_32
    iget-object v3, p0, Lcom/mediatek/duraspeed/manager/h;->a:Landroid/util/ArrayMap;

    .line 52
    .line 53
    invoke-virtual {v3, v2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    move-result-object v3

    .line 57
    check-cast v3, Lcom/mediatek/duraspeed/manager/a;

    .line 58
    .line 59
    if-nez v3, :cond_46

    .line 60
    .line 61
    new-instance v3, Lcom/mediatek/duraspeed/manager/a;

    .line 62
    .line 63
    invoke-direct {v3, v2}, Lcom/mediatek/duraspeed/manager/a;-><init>(Ljava/lang/String;)V

    .line 64
    .line 65
    .line 66
    iget-object v4, p0, Lcom/mediatek/duraspeed/manager/h;->a:Landroid/util/ArrayMap;

    .line 67
    .line 68
    invoke-virtual {v4, v2, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    :cond_46
    iget-object v4, v3, Lcom/mediatek/duraspeed/manager/a;->h:Landroid/util/ArrayMap;

    .line 72
    .line 73
    monitor-enter v4

    .line 74
    :try_start_49
    iget-object v3, v3, Lcom/mediatek/duraspeed/manager/a;->h:Landroid/util/ArrayMap;

    .line 75
    .line 76
    iget-object v5, v1, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    .line 77
    .line 78
    iget v6, v1, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    .line 79
    .line 80
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 81
    .line 82
    .line 83
    move-result-object v6

    .line 84
    invoke-virtual {v3, v5, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    .line 86
    .line 87
    monitor-exit v4
    :try_end_57
    .catchall {:try_start_49 .. :try_end_57} :catchall_63

    .line 88
    iget-object v3, p0, Lcom/mediatek/duraspeed/manager/h;->b:Landroid/util/ArrayMap;

    .line 89
    .line 90
    iget v1, v1, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    .line 91
    .line 92
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 93
    .line 94
    .line 95
    move-result-object v1

    .line 96
    invoke-virtual {v3, v2, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    goto :goto_e

    .line 100
    :catchall_63
    move-exception p0

    .line 101
    :try_start_64
    monitor-exit v4
    :try_end_65
    .catchall {:try_start_64 .. :try_end_65} :catchall_63

    .line 102
    throw p0

    .line 103
    :cond_66
    return-void
.end method


# virtual methods
.method public d()V
    .registers 2

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 3
    .line 4
    .line 5
    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .registers 4

    .line 1
    iget p1, p1, Landroid/os/Message;->what:I

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    if-eq p1, v0, :cond_6

    .line 5
    .line 6
    goto :goto_13

    .line 7
    :cond_6
    const-string p1, "handleMessage: MSG_ACTIVITY_IDLE"

    .line 8
    .line 9
    const-wide/16 v0, 0x3e8

    .line 10
    .line 11
    invoke-static {v0, v1, p1}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 12
    .line 13
    .line 14
    invoke-direct {p0}, Lcom/mediatek/duraspeed/manager/h;->a()V

    .line 15
    .line 16
    .line 17
    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    .line 18
    .line 19
    .line 20
    :goto_13
    return-void
.end method
