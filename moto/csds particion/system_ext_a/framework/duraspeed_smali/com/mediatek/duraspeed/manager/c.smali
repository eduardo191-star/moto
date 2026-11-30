.class public Lcom/mediatek/duraspeed/manager/c;
.super Landroid/os/Handler;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"


# static fields
.field private static final A:I = 0x3ea

.field private static final B:I = 0x3eb

.field private static final C:I = 0x3ec

.field private static final D:I = 0x3ed

.field private static final E:I = 0x3ee

.field private static final F:I = 0x3ef

.field private static final G:I = 0x3f0

.field private static final H:I = 0x3f1

.field private static final I:I = 0x3f2

.field public static final J:I = 0x3f3

.field private static final K:I = 0x3f4

.field private static final L:I = 0x3f5

.field private static final M:I = 0x3f6

.field private static final N:I = 0x3f7

.field private static final O:I = 0x3f8

.field private static final P:I = 0x80

.field private static final Q:I = 0x6

.field private static final R:J = 0x3e8L

.field private static final S:Z

.field private static final T:Z

.field private static final q:Ljava/lang/String; = "package_name"

.field private static final r:Ljava/lang/String; = "health_type"

.field private static final s:Ljava/lang/String; = "release_target"

.field private static final t:Ljava/lang/String; = "duraspeed_enabled"

.field private static final u:Ljava/lang/String; = "app_died_reason"

.field private static final v:I = 0x0

.field private static final w:I = 0xea60

.field private static final x:I = 0x2bf20

.field private static final y:I = 0xdbba0

.field private static final z:I = 0x3e9


# instance fields
.field private a:J

.field private b:I

.field private c:Landroid/content/Context;

.field private d:Lcom/mediatek/duraspeed/collector/c;

.field private e:Lcom/mediatek/duraspeed/policy/a;

.field private f:Lcom/mediatek/duraspeed/monitor/c;

.field private g:Lcom/mediatek/duraspeed/manager/g;

.field private h:Lcom/mediatek/duraspeed/suppress/SuppressAction;

.field private i:Ljava/lang/reflect/Field;

.field private j:Ljava/lang/reflect/Method;

.field private k:Ljava/lang/reflect/Method;

.field private l:Ljava/lang/reflect/Field;

.field private m:Ljava/lang/reflect/Method;

.field private n:Lcom/mediatek/duraspeed/manager/h;

.field private o:Lcom/mediatek/duraspeed/manager/b;

.field private p:Lcom/android/server/am/ActivityManagerService;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    const-string v0, "ro.vendor.mtk_config_max_dram_size"

    .line 2
    .line 3
    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const-string v1, "0x20000000"

    .line 8
    .line 9
    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    sput-boolean v0, Lcom/mediatek/duraspeed/manager/c;->S:Z

    .line 14
    .line 15
    const-string v0, "ro.vendor.product.cpu.abilist64"

    .line 16
    .line 17
    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    const-string v1, ""

    .line 22
    .line 23
    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    xor-int/lit8 v0, v0, 0x1

    .line 28
    .line 29
    sput-boolean v0, Lcom/mediatek/duraspeed/manager/c;->T:Z

    .line 30
    .line 31
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;Landroid/os/HandlerThread;Lcom/mediatek/duraspeed/monitor/c;)V
    .registers 8

    .line 1
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const-wide/16 v0, 0x0

    .line 2
    iput-wide v0, p0, Lcom/mediatek/duraspeed/manager/c;->a:J

    const/4 p3, 0x0

    .line 3
    iput p3, p0, Lcom/mediatek/duraspeed/manager/c;->b:I

    .line 4
    iput-object p1, p0, Lcom/mediatek/duraspeed/manager/c;->c:Landroid/content/Context;

    .line 5
    new-instance v0, Lcom/mediatek/duraspeed/collector/c;

    invoke-direct {v0, p1, p2}, Lcom/mediatek/duraspeed/collector/c;-><init>(Landroid/content/Context;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/mediatek/duraspeed/manager/c;->d:Lcom/mediatek/duraspeed/collector/c;

    .line 6
    new-instance p2, Lcom/mediatek/duraspeed/policy/PolicyImpl;

    invoke-direct {p2, p1}, Lcom/mediatek/duraspeed/policy/PolicyImpl;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/mediatek/duraspeed/manager/c;->e:Lcom/mediatek/duraspeed/policy/a;

    .line 7
    iput-object p4, p0, Lcom/mediatek/duraspeed/manager/c;->f:Lcom/mediatek/duraspeed/monitor/c;

    .line 8
    invoke-static {}, Lcom/mediatek/duraspeed/manager/g;->b()Lcom/mediatek/duraspeed/manager/g;

    move-result-object p1

    iput-object p1, p0, Lcom/mediatek/duraspeed/manager/c;->g:Lcom/mediatek/duraspeed/manager/g;

    .line 9
    invoke-static {}, Lcom/mediatek/duraspeed/suppress/SuppressAction;->getInstance()Lcom/mediatek/duraspeed/suppress/SuppressAction;

    move-result-object p1

    iput-object p1, p0, Lcom/mediatek/duraspeed/manager/c;->h:Lcom/mediatek/duraspeed/suppress/SuppressAction;

    .line 10
    const-class p1, Lcom/android/internal/os/ProcessCpuTracker;

    .line 11
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    const-string p2, "mWorkingProcs"

    invoke-static {p1, p2}, Lcom/mediatek/duraspeed/utils/c;->A(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    iput-object p1, p0, Lcom/mediatek/duraspeed/manager/c;->i:Ljava/lang/reflect/Field;

    .line 12
    const-class p1, Lcom/android/internal/os/ProcessCpuTracker;

    .line 13
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    const-string p2, "buildWorkingProcs"

    new-array p4, p3, [Ljava/lang/Class;

    invoke-static {p1, p2, p4}, Lcom/mediatek/duraspeed/utils/c;->B(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/mediatek/duraspeed/manager/c;->j:Ljava/lang/reflect/Method;

    .line 14
    const-class p1, Lcom/android/server/am/ActivityManagerService;

    .line 15
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x3

    new-array p2, p2, [Ljava/lang/Class;

    const-class p4, Ljava/lang/String;

    aput-object p4, p2, p3

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v1, 0x1

    aput-object v0, p2, v1

    const/4 v2, 0x2

    aput-object p4, p2, v2

    const-string p4, "findProcessLOSP"

    invoke-static {p1, p4, p2}, Lcom/mediatek/duraspeed/utils/c;->B(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/mediatek/duraspeed/manager/c;->k:Ljava/lang/reflect/Method;

    .line 16
    const-class p1, Lcom/android/server/am/ProcessRecord;

    .line 17
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    const-string p2, "mState"

    invoke-static {p1, p2}, Lcom/mediatek/duraspeed/utils/c;->A(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    iput-object p1, p0, Lcom/mediatek/duraspeed/manager/c;->l:Ljava/lang/reflect/Field;

    .line 18
    const-class p1, Lcom/android/server/am/ProcessStateRecord;

    .line 19
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    new-array p2, v1, [Ljava/lang/Class;

    aput-object v0, p2, p3

    const-string p3, "setCurProcState"

    invoke-static {p1, p3, p2}, Lcom/mediatek/duraspeed/utils/c;->B(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/mediatek/duraspeed/manager/c;->m:Ljava/lang/reflect/Method;

    .line 20
    new-instance p1, Lcom/mediatek/duraspeed/manager/b;

    invoke-direct {p1}, Lcom/mediatek/duraspeed/manager/b;-><init>()V

    iput-object p1, p0, Lcom/mediatek/duraspeed/manager/c;->o:Lcom/mediatek/duraspeed/manager/b;

    .line 21
    new-instance p1, Landroid/os/HandlerThread;

    const-string p2, "DSGetMem"

    const/16 p3, 0xa

    invoke-direct {p1, p2, p3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    .line 22
    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 23
    new-instance p2, Lcom/mediatek/duraspeed/manager/h;

    iget-object p3, p0, Lcom/mediatek/duraspeed/manager/c;->c:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p1

    iget-object p4, p0, Lcom/mediatek/duraspeed/manager/c;->d:Lcom/mediatek/duraspeed/collector/c;

    invoke-direct {p2, p3, p1, p0, p4}, Lcom/mediatek/duraspeed/manager/h;-><init>(Landroid/content/Context;Landroid/os/Looper;Landroid/os/Handler;Lcom/mediatek/duraspeed/collector/c;)V

    iput-object p2, p0, Lcom/mediatek/duraspeed/manager/c;->n:Lcom/mediatek/duraspeed/manager/h;

    .line 24
    const-class p1, Lcom/android/server/SystemServiceManager;

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    const-string p2, "mServices"

    invoke-static {p1, p2}, Lcom/mediatek/duraspeed/utils/c;->A(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 25
    const-class p2, Lcom/android/server/SystemServiceManager;

    .line 26
    invoke-static {p2}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/server/SystemServiceManager;

    .line 27
    invoke-static {p1, p2}, Lcom/mediatek/duraspeed/utils/c;->g(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    if-eqz p1, :cond_dd

    .line 28
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_c5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_dd

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/server/SystemService;

    .line 29
    instance-of p3, p2, Lcom/android/server/am/ActivityManagerService$Lifecycle;

    if-eqz p3, :cond_c5

    .line 30
    check-cast p2, Lcom/android/server/am/ActivityManagerService$Lifecycle;

    invoke-virtual {p2}, Lcom/android/server/am/ActivityManagerService$Lifecycle;->getService()Lcom/android/server/am/ActivityManagerService;

    move-result-object p1

    iput-object p1, p0, Lcom/mediatek/duraspeed/manager/c;->p:Lcom/android/server/am/ActivityManagerService;

    :cond_dd
    return-void
.end method

.method private D(I)V
    .registers 4

    .line 1
    packed-switch p1, :pswitch_data_3e

    .line 2
    .line 3
    .line 4
    const-string p0, ""

    .line 5
    .line 6
    goto :goto_26

    .line 7
    :pswitch_6
    const-string p0, "MSG_UPDATE_APP_MEMORY"

    .line 8
    .line 9
    goto :goto_26

    .line 10
    :pswitch_9
    const-string p0, "MSG_DURASPEED_SWITCHED"

    .line 11
    .line 12
    goto :goto_26

    .line 13
    :pswitch_c
    const-string p0, "MSG_POOR_HEALTH"

    .line 14
    .line 15
    goto :goto_26

    .line 16
    :pswitch_f
    const-string p0, "MSG_SHUTDOWN"

    .line 17
    .line 18
    goto :goto_26

    .line 19
    :pswitch_12
    const-string p0, "MSG_END_OF_DAY"

    .line 20
    .line 21
    goto :goto_26

    .line 22
    :pswitch_15
    const-string p0, "MSG_TIME_CHANGED"

    .line 23
    .line 24
    goto :goto_26

    .line 25
    :pswitch_18
    const-string p0, "MSG_SCREEN_OFF"

    .line 26
    .line 27
    goto :goto_26

    .line 28
    :pswitch_1b
    const-string p0, "MSG_SCREEN_ON"

    .line 29
    .line 30
    goto :goto_26

    .line 31
    :pswitch_1e
    const-string p0, "MSG_BOOT_COMPLETED"

    .line 32
    .line 33
    goto :goto_26

    .line 34
    :pswitch_21
    const-string p0, "MSG_SYSTEM_READY"

    .line 35
    .line 36
    goto :goto_26

    .line 37
    :pswitch_24
    const-string p0, "MSG_APP_SWITCHED"

    .line 38
    .line 39
    :goto_26
    new-instance p1, Ljava/lang/StringBuilder;

    .line 40
    .line 41
    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 42
    .line 43
    .line 44
    const-string v0, "handleMessage: "

    .line 45
    .line 46
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 47
    .line 48
    .line 49
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 50
    .line 51
    .line 52
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object p0

    .line 56
    const-wide/16 v0, 0x3e8

    .line 57
    .line 58
    invoke-static {v0, v1, p0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 59
    .line 60
    .line 61
    return-void

    .line 62
    nop

    .line 63
    :pswitch_data_3e
    .packed-switch 0x3e9
        :pswitch_24
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_15
        :pswitch_12
        :pswitch_f
        :pswitch_c
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

.method private G()V
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/c;->e:Lcom/mediatek/duraspeed/policy/a;

    .line 2
    .line 3
    invoke-interface {p0}, Lcom/mediatek/duraspeed/policy/a;->c()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method private H(Landroid/util/ArrayMap;Lcom/mediatek/duraspeed/monitor/HealthType;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/mediatek/duraspeed/manager/a;",
            ">;",
            "Lcom/mediatek/duraspeed/monitor/HealthType;",
            ")V"
        }
    .end annotation

    .line 1
    new-instance v0, Landroid/util/ArrayMap;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 4
    .line 5
    .line 6
    const-wide/16 v1, 0x0

    .line 7
    .line 8
    iput-wide v1, p0, Lcom/mediatek/duraspeed/manager/c;->a:J

    .line 9
    .line 10
    const/4 v1, 0x0

    .line 11
    iput v1, p0, Lcom/mediatek/duraspeed/manager/c;->b:I

    .line 12
    .line 13
    sget-object v2, Lcom/mediatek/duraspeed/monitor/HealthType;->a:Lcom/mediatek/duraspeed/monitor/HealthType;

    .line 14
    .line 15
    const/4 v3, 0x1

    .line 16
    if-ne p2, v2, :cond_2d

    .line 17
    .line 18
    invoke-direct {p0}, Lcom/mediatek/duraspeed/manager/c;->c()Landroid/util/ArrayMap;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    sget-boolean v2, Lcom/mediatek/duraspeed/utils/c;->K:Z

    .line 23
    .line 24
    if-eqz v2, :cond_2d

    .line 25
    .line 26
    new-instance v2, Ljava/lang/StringBuilder;

    .line 27
    .line 28
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 29
    .line 30
    .line 31
    const-string v4, "CPU loading info: "

    .line 32
    .line 33
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 34
    .line 35
    .line 36
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 37
    .line 38
    .line 39
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v2

    .line 43
    invoke-static {p0, v3, v2}, Lcom/mediatek/duraspeed/utils/b;->a(Ljava/lang/Object;ZLjava/lang/String;)V

    .line 44
    .line 45
    .line 46
    :cond_2d
    iget-object v2, p0, Lcom/mediatek/duraspeed/manager/c;->c:Landroid/content/Context;

    .line 47
    .line 48
    invoke-static {v2}, Lcom/mediatek/duraspeed/utils/c;->c(Landroid/content/Context;)Landroid/app/ActivityManager;

    .line 49
    .line 50
    .line 51
    move-result-object v2

    .line 52
    invoke-virtual {v2}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    .line 53
    .line 54
    .line 55
    move-result-object v2

    .line 56
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 57
    .line 58
    .line 59
    move-result-object v2

    .line 60
    :cond_3b
    :goto_3b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 61
    .line 62
    .line 63
    move-result v4

    .line 64
    if-eqz v4, :cond_ca

    .line 65
    .line 66
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    move-result-object v4

    .line 70
    check-cast v4, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 71
    .line 72
    iget-object v5, v4, Landroid/app/ActivityManager$RunningAppProcessInfo;->pkgList:[Ljava/lang/String;

    .line 73
    .line 74
    if-eqz v5, :cond_3b

    .line 75
    .line 76
    array-length v6, v5

    .line 77
    if-lez v6, :cond_3b

    .line 78
    .line 79
    aget-object v5, v5, v1

    .line 80
    .line 81
    sget v6, Lcom/mediatek/duraspeed/utils/c;->D:I

    .line 82
    .line 83
    const/4 v7, 0x6

    .line 84
    if-ne v6, v7, :cond_5e

    .line 85
    .line 86
    sget-object v6, Lcom/mediatek/duraspeed/utils/c;->q:Ljava/util/List;

    .line 87
    .line 88
    invoke-interface {v6, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 89
    .line 90
    .line 91
    move-result v6

    .line 92
    if-eqz v6, :cond_5e

    .line 93
    .line 94
    goto :goto_3b

    .line 95
    :cond_5e
    iget-object v6, p0, Lcom/mediatek/duraspeed/manager/c;->o:Lcom/mediatek/duraspeed/manager/b;

    .line 96
    .line 97
    invoke-virtual {v6}, Lcom/mediatek/duraspeed/manager/b;->b()Landroid/util/ArrayMap;

    .line 98
    .line 99
    .line 100
    move-result-object v6

    .line 101
    invoke-virtual {v6, v5}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    .line 103
    .line 104
    move-result-object v6

    .line 105
    check-cast v6, Lcom/mediatek/duraspeed/manager/a;

    .line 106
    .line 107
    if-nez v6, :cond_7a

    .line 108
    .line 109
    new-instance v6, Lcom/mediatek/duraspeed/manager/a;

    .line 110
    .line 111
    invoke-direct {v6, v5}, Lcom/mediatek/duraspeed/manager/a;-><init>(Ljava/lang/String;)V

    .line 112
    .line 113
    .line 114
    iget-object v7, p0, Lcom/mediatek/duraspeed/manager/c;->o:Lcom/mediatek/duraspeed/manager/b;

    .line 115
    .line 116
    invoke-virtual {v7}, Lcom/mediatek/duraspeed/manager/b;->b()Landroid/util/ArrayMap;

    .line 117
    .line 118
    .line 119
    move-result-object v7

    .line 120
    invoke-virtual {v7, v5, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    .line 122
    .line 123
    :cond_7a
    invoke-virtual {p1, v5, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 124
    .line 125
    .line 126
    iget-object v5, v6, Lcom/mediatek/duraspeed/manager/a;->h:Landroid/util/ArrayMap;

    .line 127
    .line 128
    monitor-enter v5

    .line 129
    :try_start_80
    iget-object v7, v6, Lcom/mediatek/duraspeed/manager/a;->h:Landroid/util/ArrayMap;

    .line 130
    .line 131
    iget-object v8, v4, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    .line 132
    .line 133
    iget v9, v4, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    .line 134
    .line 135
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 136
    .line 137
    .line 138
    move-result-object v9

    .line 139
    invoke-virtual {v7, v8, v9}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 140
    .line 141
    .line 142
    monitor-exit v5
    :try_end_8e
    .catchall {:try_start_80 .. :try_end_8e} :catchall_c7

    .line 143
    sget-object v5, Lcom/mediatek/duraspeed/monitor/HealthType;->a:Lcom/mediatek/duraspeed/monitor/HealthType;

    .line 144
    .line 145
    if-ne p2, v5, :cond_ab

    .line 146
    .line 147
    iget-object v5, v4, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    .line 148
    .line 149
    invoke-virtual {v0, v5}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    .line 150
    .line 151
    .line 152
    move-result v5

    .line 153
    if-eqz v5, :cond_ab

    .line 154
    .line 155
    iget v5, v6, Lcom/mediatek/duraspeed/manager/a;->f:F

    .line 156
    .line 157
    iget-object v7, v4, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    .line 158
    .line 159
    invoke-virtual {v0, v7}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 160
    .line 161
    .line 162
    move-result-object v7

    .line 163
    check-cast v7, Ljava/lang/Float;

    .line 164
    .line 165
    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    .line 166
    .line 167
    .line 168
    move-result v7

    .line 169
    add-float/2addr v5, v7

    .line 170
    iput v5, v6, Lcom/mediatek/duraspeed/manager/a;->f:F

    .line 171
    .line 172
    :cond_ab
    invoke-static {}, Landroid/os/Process;->myPid()I

    .line 173
    .line 174
    .line 175
    move-result v5

    .line 176
    invoke-static {v5}, Landroid/os/Process;->getParentPid(I)I

    .line 177
    .line 178
    .line 179
    move-result v5

    .line 180
    iget v4, v4, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    .line 181
    .line 182
    invoke-static {v4}, Landroid/os/Process;->getParentPid(I)I

    .line 183
    .line 184
    .line 185
    move-result v4

    .line 186
    sget-boolean v7, Lcom/mediatek/duraspeed/manager/c;->T:Z

    .line 187
    .line 188
    if-eqz v7, :cond_c3

    .line 189
    .line 190
    if-ne v5, v4, :cond_c3

    .line 191
    .line 192
    iput-boolean v1, v6, Lcom/mediatek/duraspeed/manager/a;->e:Z

    .line 193
    .line 194
    goto/16 :goto_3b

    .line 195
    .line 196
    :cond_c3
    iput-boolean v3, v6, Lcom/mediatek/duraspeed/manager/a;->e:Z

    .line 197
    .line 198
    goto/16 :goto_3b

    .line 199
    .line 200
    :catchall_c7
    move-exception p0

    .line 201
    :try_start_c8
    monitor-exit v5
    :try_end_c9
    .catchall {:try_start_c8 .. :try_end_c9} :catchall_c7

    .line 202
    throw p0

    .line 203
    :cond_ca
    invoke-virtual {p1}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    .line 204
    .line 205
    .line 206
    move-result-object p1

    .line 207
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 208
    .line 209
    .line 210
    move-result-object p1

    .line 211
    :cond_d2
    :goto_d2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 212
    .line 213
    .line 214
    move-result p2

    .line 215
    if-eqz p2, :cond_f5

    .line 216
    .line 217
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 218
    .line 219
    .line 220
    move-result-object p2

    .line 221
    check-cast p2, Ljava/util/Map$Entry;

    .line 222
    .line 223
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 224
    .line 225
    .line 226
    move-result-object p2

    .line 227
    check-cast p2, Lcom/mediatek/duraspeed/manager/a;

    .line 228
    .line 229
    if-eqz p2, :cond_d2

    .line 230
    .line 231
    iget-wide v0, p0, Lcom/mediatek/duraspeed/manager/c;->a:J

    .line 232
    .line 233
    iget-wide v2, p2, Lcom/mediatek/duraspeed/manager/a;->g:J

    .line 234
    .line 235
    add-long/2addr v0, v2

    .line 236
    iput-wide v0, p0, Lcom/mediatek/duraspeed/manager/c;->a:J

    .line 237
    .line 238
    iget v0, p0, Lcom/mediatek/duraspeed/manager/c;->b:I

    .line 239
    .line 240
    iget p2, p2, Lcom/mediatek/duraspeed/manager/a;->b:I

    .line 241
    .line 242
    add-int/2addr v0, p2

    .line 243
    iput v0, p0, Lcom/mediatek/duraspeed/manager/c;->b:I

    .line 244
    .line 245
    goto :goto_d2

    .line 246
    :cond_f5
    return-void
.end method

.method private a()V
    .registers 6

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    invoke-static {v0, v1}, Lcom/mediatek/duraspeed/utils/c;->j(J)J

    .line 6
    .line 7
    .line 8
    move-result-wide v2

    .line 9
    sub-long/2addr v2, v0

    .line 10
    const-wide/16 v0, 0x0

    .line 11
    .line 12
    cmp-long v4, v2, v0

    .line 13
    .line 14
    if-gez v4, :cond_15

    .line 15
    .line 16
    const-string v2, "checkEndOfDay, midnight is invalid"

    .line 17
    .line 18
    invoke-static {p0, v2}, Lcom/mediatek/duraspeed/utils/b;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    move-wide v2, v0

    .line 22
    :cond_15
    const/16 v0, 0x3ef

    .line 23
    .line 24
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    invoke-virtual {p0, v0, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 32
    .line 33
    .line 34
    return-void
.end method

.method private c()Landroid/util/ArrayMap;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 1
    new-instance v0, Landroid/util/ArrayMap;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-static {}, Lcom/mediatek/duraspeed/utils/c;->l()Lcom/android/internal/os/ProcessCpuTracker;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    iget-object v2, p0, Lcom/mediatek/duraspeed/manager/c;->j:Ljava/lang/reflect/Method;

    .line 11
    .line 12
    const/4 v3, 0x0

    .line 13
    new-array v3, v3, [Ljava/lang/Object;

    .line 14
    .line 15
    invoke-static {v2, v1, v3}, Lcom/mediatek/duraspeed/utils/c;->q(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/c;->i:Ljava/lang/reflect/Field;

    .line 19
    .line 20
    invoke-static {p0, v1}, Lcom/mediatek/duraspeed/utils/c;->g(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    check-cast p0, Ljava/util/ArrayList;

    .line 25
    .line 26
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 27
    .line 28
    .line 29
    move-result-object v2

    .line 30
    const-wide/16 v3, 0x0

    .line 31
    .line 32
    move-wide v5, v3

    .line 33
    :goto_20
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 34
    .line 35
    .line 36
    move-result v7

    .line 37
    if-eqz v7, :cond_34

    .line 38
    .line 39
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    move-result-object v7

    .line 43
    check-cast v7, Lcom/android/internal/os/ProcessCpuTracker$Stats;

    .line 44
    .line 45
    iget v8, v7, Lcom/android/internal/os/ProcessCpuTracker$Stats;->rel_utime:I

    .line 46
    .line 47
    iget v7, v7, Lcom/android/internal/os/ProcessCpuTracker$Stats;->rel_stime:I

    .line 48
    .line 49
    add-int/2addr v8, v7

    .line 50
    int-to-long v7, v8

    .line 51
    add-long/2addr v5, v7

    .line 52
    goto :goto_20

    .line 53
    :cond_34
    invoke-virtual {v1}, Lcom/android/internal/os/ProcessCpuTracker;->getTotalCpuPercent()F

    .line 54
    .line 55
    .line 56
    move-result v1

    .line 57
    cmp-long v2, v5, v3

    .line 58
    .line 59
    if-eqz v2, :cond_68

    .line 60
    .line 61
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    :cond_40
    :goto_40
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 66
    .line 67
    .line 68
    move-result v2

    .line 69
    if-eqz v2, :cond_68

    .line 70
    .line 71
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    move-result-object v2

    .line 75
    check-cast v2, Lcom/android/internal/os/ProcessCpuTracker$Stats;

    .line 76
    .line 77
    iget v3, v2, Lcom/android/internal/os/ProcessCpuTracker$Stats;->rel_utime:I

    .line 78
    .line 79
    iget v4, v2, Lcom/android/internal/os/ProcessCpuTracker$Stats;->rel_stime:I

    .line 80
    .line 81
    add-int/2addr v3, v4

    .line 82
    int-to-float v3, v3

    .line 83
    mul-float/2addr v3, v1

    .line 84
    long-to-float v4, v5

    .line 85
    div-float/2addr v3, v4

    .line 86
    const/4 v4, 0x0

    .line 87
    cmpl-float v4, v3, v4

    .line 88
    .line 89
    if-lez v4, :cond_40

    .line 90
    .line 91
    iget-object v2, v2, Lcom/android/internal/os/ProcessCpuTracker$Stats;->name:Ljava/lang/String;

    .line 92
    .line 93
    invoke-static {v3}, Lcom/mediatek/duraspeed/utils/c;->k(F)F

    .line 94
    .line 95
    .line 96
    move-result v3

    .line 97
    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 98
    .line 99
    .line 100
    move-result-object v3

    .line 101
    invoke-virtual {v0, v2, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    .line 103
    .line 104
    goto :goto_40

    .line 105
    :cond_68
    return-object v0
.end method

.method private d()F
    .registers 5

    .line 1
    invoke-static {}, Lcom/mediatek/duraspeed/utils/c;->l()Lcom/android/internal/os/ProcessCpuTracker;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const/high16 v1, -0x40800000    # -1.0f

    .line 6
    .line 7
    :try_start_6
    invoke-virtual {v0}, Lcom/android/internal/os/ProcessCpuTracker;->update()V

    .line 8
    .line 9
    .line 10
    const-wide/16 v2, 0x3e8

    .line 11
    .line 12
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0}, Lcom/android/internal/os/ProcessCpuTracker;->update()V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_11} :catch_68

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0}, Lcom/android/internal/os/ProcessCpuTracker;->getTotalCpuPercent()F

    .line 19
    .line 20
    .line 21
    move-result v0

    .line 22
    invoke-static {v0}, Lcom/mediatek/duraspeed/utils/c;->k(F)F

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    sget v2, Lcom/mediatek/duraspeed/utils/c;->y:I

    .line 27
    .line 28
    int-to-float v2, v2

    .line 29
    cmpl-float v2, v0, v2

    .line 30
    .line 31
    if-lez v2, :cond_67

    .line 32
    .line 33
    const/high16 v2, 0x42c80000    # 100.0f

    .line 34
    .line 35
    cmpg-float v2, v0, v2

    .line 36
    .line 37
    if-gtz v2, :cond_67

    .line 38
    .line 39
    new-instance v1, Ljava/lang/StringBuilder;

    .line 40
    .line 41
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 42
    .line 43
    .line 44
    const-string v2, "The total CPU loading is "

    .line 45
    .line 46
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 47
    .line 48
    .line 49
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 50
    .line 51
    .line 52
    const-string v3, "%"

    .line 53
    .line 54
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    .line 56
    .line 57
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v1

    .line 61
    const/4 v3, 0x1

    .line 62
    invoke-static {p0, v3, v1}, Lcom/mediatek/duraspeed/utils/b;->a(Ljava/lang/Object;ZLjava/lang/String;)V

    .line 63
    .line 64
    .line 65
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/c;->g:Lcom/mediatek/duraspeed/manager/g;

    .line 66
    .line 67
    new-instance v1, Ljava/util/Date;

    .line 68
    .line 69
    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    .line 70
    .line 71
    .line 72
    new-instance v3, Ljava/lang/StringBuilder;

    .line 73
    .line 74
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 75
    .line 76
    .line 77
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 78
    .line 79
    .line 80
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 81
    .line 82
    .line 83
    const-string v2, "%\n"

    .line 84
    .line 85
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 86
    .line 87
    .line 88
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object v2

    .line 92
    invoke-virtual {p0, v1, v2}, Lcom/mediatek/duraspeed/manager/g;->p(Ljava/util/Date;Ljava/lang/String;)V

    .line 93
    .line 94
    .line 95
    sget p0, Lcom/mediatek/duraspeed/utils/c;->z:I

    .line 96
    .line 97
    int-to-float p0, p0

    .line 98
    sub-float/2addr v0, p0

    .line 99
    invoke-static {v0}, Lcom/mediatek/duraspeed/utils/c;->k(F)F

    .line 100
    .line 101
    .line 102
    move-result p0

    .line 103
    return p0

    .line 104
    :cond_67
    return v1

    .line 105
    :catch_68
    move-exception v0

    .line 106
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 107
    .line 108
    .line 109
    move-result-object v0

    .line 110
    invoke-static {p0, v0}, Lcom/mediatek/duraspeed/utils/b;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 111
    .line 112
    .line 113
    return v1
.end method

.method private e(Ljava/lang/String;Ljava/lang/String;)V
    .registers 9

    .line 1
    sget-boolean v0, Lcom/mediatek/duraspeed/utils/c;->J:Z

    .line 2
    .line 3
    if-eqz v0, :cond_68

    .line 4
    .line 5
    if-eqz p2, :cond_68

    .line 6
    .line 7
    const-string v0, "cch"

    .line 8
    .line 9
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    const-string v1, "\n"

    .line 14
    .line 15
    const-string v2, " is died, "

    .line 16
    .line 17
    const-string v3, "app:"

    .line 18
    .line 19
    if-eqz v0, :cond_3d

    .line 20
    .line 21
    sget v0, Lcom/mediatek/duraspeed/utils/c;->I:I

    .line 22
    .line 23
    add-int/lit8 v0, v0, 0x1

    .line 24
    .line 25
    sput v0, Lcom/mediatek/duraspeed/utils/c;->I:I

    .line 26
    .line 27
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/c;->g:Lcom/mediatek/duraspeed/manager/g;

    .line 28
    .line 29
    new-instance v4, Ljava/util/Date;

    .line 30
    .line 31
    invoke-direct {v4}, Ljava/util/Date;-><init>()V

    .line 32
    .line 33
    .line 34
    new-instance v5, Ljava/lang/StringBuilder;

    .line 35
    .line 36
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 37
    .line 38
    .line 39
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 40
    .line 41
    .line 42
    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 43
    .line 44
    .line 45
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 49
    .line 50
    .line 51
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object p2

    .line 58
    invoke-virtual {v0, v4, p2}, Lcom/mediatek/duraspeed/manager/g;->p(Ljava/util/Date;Ljava/lang/String;)V

    .line 59
    .line 60
    .line 61
    goto :goto_68

    .line 62
    :cond_3d
    const-string v0, "stop "

    .line 63
    .line 64
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 65
    .line 66
    .line 67
    move-result v0

    .line 68
    if-eqz v0, :cond_46

    .line 69
    .line 70
    goto :goto_68

    .line 71
    :cond_46
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/c;->g:Lcom/mediatek/duraspeed/manager/g;

    .line 72
    .line 73
    new-instance v4, Ljava/util/Date;

    .line 74
    .line 75
    invoke-direct {v4}, Ljava/util/Date;-><init>()V

    .line 76
    .line 77
    .line 78
    new-instance v5, Ljava/lang/StringBuilder;

    .line 79
    .line 80
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 81
    .line 82
    .line 83
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 84
    .line 85
    .line 86
    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    .line 88
    .line 89
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    .line 91
    .line 92
    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 93
    .line 94
    .line 95
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 96
    .line 97
    .line 98
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object p2

    .line 102
    invoke-virtual {v0, v4, p2}, Lcom/mediatek/duraspeed/manager/g;->p(Ljava/util/Date;Ljava/lang/String;)V

    .line 103
    .line 104
    .line 105
    :cond_68
    :goto_68
    sget-object p2, Lcom/mediatek/duraspeed/utils/c;->M:Ljava/lang/String;

    .line 106
    .line 107
    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 108
    .line 109
    .line 110
    move-result p2

    .line 111
    if-eqz p2, :cond_71

    .line 112
    .line 113
    return-void

    .line 114
    :cond_71
    invoke-static {}, Lcom/mediatek/duraspeed/suppress/b;->c()Lcom/mediatek/duraspeed/suppress/b;

    .line 115
    .line 116
    .line 117
    move-result-object p2

    .line 118
    invoke-virtual {p2}, Lcom/mediatek/duraspeed/suppress/b;->e()Ljava/util/List;

    .line 119
    .line 120
    .line 121
    move-result-object p2

    .line 122
    invoke-interface {p2, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 123
    .line 124
    .line 125
    move-result p2

    .line 126
    if-eqz p2, :cond_80

    .line 127
    .line 128
    return-void

    .line 129
    :cond_80
    iget-object p2, p0, Lcom/mediatek/duraspeed/manager/c;->c:Landroid/content/Context;

    .line 130
    .line 131
    invoke-static {p2}, Lcom/mediatek/duraspeed/utils/c;->c(Landroid/content/Context;)Landroid/app/ActivityManager;

    .line 132
    .line 133
    .line 134
    move-result-object p2

    .line 135
    invoke-virtual {p2}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    .line 136
    .line 137
    .line 138
    move-result-object p2

    .line 139
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 140
    .line 141
    .line 142
    move-result-object p2

    .line 143
    :cond_8e
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 144
    .line 145
    .line 146
    move-result v0

    .line 147
    if-eqz v0, :cond_b5

    .line 148
    .line 149
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 150
    .line 151
    .line 152
    move-result-object v0

    .line 153
    check-cast v0, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 154
    .line 155
    iget-object v0, v0, Landroid/app/ActivityManager$RunningAppProcessInfo;->pkgList:[Ljava/lang/String;

    .line 156
    .line 157
    if-eqz v0, :cond_8e

    .line 158
    .line 159
    array-length v1, v0

    .line 160
    if-lez v1, :cond_8e

    .line 161
    .line 162
    const/4 v1, 0x0

    .line 163
    aget-object v0, v0, v1

    .line 164
    .line 165
    const-string v1, "com.mediatek.MemEater"

    .line 166
    .line 167
    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 168
    .line 169
    .line 170
    move-result v1

    .line 171
    if-eqz v1, :cond_8e

    .line 172
    .line 173
    iget-object p2, p0, Lcom/mediatek/duraspeed/manager/c;->c:Landroid/content/Context;

    .line 174
    .line 175
    invoke-static {p2}, Lcom/mediatek/duraspeed/utils/c;->c(Landroid/content/Context;)Landroid/app/ActivityManager;

    .line 176
    .line 177
    .line 178
    move-result-object p2

    .line 179
    invoke-virtual {p2, v0}, Landroid/app/ActivityManager;->forceStopPackage(Ljava/lang/String;)V

    .line 180
    .line 181
    .line 182
    :cond_b5
    iget-object p2, p0, Lcom/mediatek/duraspeed/manager/c;->o:Lcom/mediatek/duraspeed/manager/b;

    .line 183
    .line 184
    invoke-virtual {p2}, Lcom/mediatek/duraspeed/manager/b;->a()V

    .line 185
    .line 186
    .line 187
    new-instance p2, Landroid/util/ArrayMap;

    .line 188
    .line 189
    invoke-direct {p2}, Landroid/util/ArrayMap;-><init>()V

    .line 190
    .line 191
    .line 192
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/c;->o:Lcom/mediatek/duraspeed/manager/b;

    .line 193
    .line 194
    invoke-virtual {v0}, Lcom/mediatek/duraspeed/manager/b;->b()Landroid/util/ArrayMap;

    .line 195
    .line 196
    .line 197
    move-result-object v0

    .line 198
    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 199
    .line 200
    .line 201
    move-result-object v0

    .line 202
    check-cast v0, Lcom/mediatek/duraspeed/manager/a;

    .line 203
    .line 204
    if-nez v0, :cond_db

    .line 205
    .line 206
    new-instance v0, Lcom/mediatek/duraspeed/manager/a;

    .line 207
    .line 208
    invoke-direct {v0, p1}, Lcom/mediatek/duraspeed/manager/a;-><init>(Ljava/lang/String;)V

    .line 209
    .line 210
    .line 211
    iget-object v1, p0, Lcom/mediatek/duraspeed/manager/c;->o:Lcom/mediatek/duraspeed/manager/b;

    .line 212
    .line 213
    invoke-virtual {v1}, Lcom/mediatek/duraspeed/manager/b;->b()Landroid/util/ArrayMap;

    .line 214
    .line 215
    .line 216
    move-result-object v1

    .line 217
    invoke-virtual {v1, p1, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 218
    .line 219
    .line 220
    :cond_db
    invoke-virtual {p2, p1, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 221
    .line 222
    .line 223
    iget-object p1, p0, Lcom/mediatek/duraspeed/manager/c;->d:Lcom/mediatek/duraspeed/collector/c;

    .line 224
    .line 225
    invoke-virtual {p1, p2}, Lcom/mediatek/duraspeed/collector/c;->h(Landroid/util/ArrayMap;)V

    .line 226
    .line 227
    .line 228
    iget-object p1, p0, Lcom/mediatek/duraspeed/manager/c;->e:Lcom/mediatek/duraspeed/policy/a;

    .line 229
    .line 230
    invoke-interface {p1, v0}, Lcom/mediatek/duraspeed/policy/a;->a(Lcom/mediatek/duraspeed/manager/a;)V

    .line 231
    .line 232
    .line 233
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/c;->o:Lcom/mediatek/duraspeed/manager/b;

    .line 234
    .line 235
    invoke-virtual {p0}, Lcom/mediatek/duraspeed/manager/b;->d()V

    .line 236
    .line 237
    .line 238
    return-void
.end method

.method private f(Ljava/lang/String;Z)V
    .registers 6

    .line 1
    iget-object p2, p0, Lcom/mediatek/duraspeed/manager/c;->o:Lcom/mediatek/duraspeed/manager/b;

    .line 2
    .line 3
    invoke-virtual {p2}, Lcom/mediatek/duraspeed/manager/b;->a()V

    .line 4
    .line 5
    .line 6
    iget-object p2, p0, Lcom/mediatek/duraspeed/manager/c;->o:Lcom/mediatek/duraspeed/manager/b;

    .line 7
    .line 8
    invoke-virtual {p2}, Lcom/mediatek/duraspeed/manager/b;->b()Landroid/util/ArrayMap;

    .line 9
    .line 10
    .line 11
    move-result-object p2

    .line 12
    invoke-virtual {p2, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object p2

    .line 16
    check-cast p2, Lcom/mediatek/duraspeed/manager/a;

    .line 17
    .line 18
    if-nez p2, :cond_1d

    .line 19
    .line 20
    new-instance p2, Lcom/mediatek/duraspeed/manager/a;

    .line 21
    .line 22
    invoke-direct {p2, p1}, Lcom/mediatek/duraspeed/manager/a;-><init>(Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/c;->o:Lcom/mediatek/duraspeed/manager/b;

    .line 26
    .line 27
    invoke-virtual {v0, p1, p2}, Lcom/mediatek/duraspeed/manager/b;->c(Ljava/lang/String;Lcom/mediatek/duraspeed/manager/a;)V

    .line 28
    .line 29
    .line 30
    :cond_1d
    iget v0, p2, Lcom/mediatek/duraspeed/manager/a;->b:I

    .line 31
    .line 32
    add-int/lit8 v0, v0, 0x1

    .line 33
    .line 34
    iput v0, p2, Lcom/mediatek/duraspeed/manager/a;->b:I

    .line 35
    .line 36
    iget-object p2, p0, Lcom/mediatek/duraspeed/manager/c;->o:Lcom/mediatek/duraspeed/manager/b;

    .line 37
    .line 38
    invoke-virtual {p2}, Lcom/mediatek/duraspeed/manager/b;->d()V

    .line 39
    .line 40
    .line 41
    iget-object p2, p0, Lcom/mediatek/duraspeed/manager/c;->g:Lcom/mediatek/duraspeed/manager/g;

    .line 42
    .line 43
    invoke-virtual {p2, p1}, Lcom/mediatek/duraspeed/manager/g;->n(Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    iget-object p2, p0, Lcom/mediatek/duraspeed/manager/c;->h:Lcom/mediatek/duraspeed/suppress/SuppressAction;

    .line 47
    .line 48
    invoke-virtual {p2, p1}, Lcom/mediatek/duraspeed/suppress/SuppressAction;->removeFromSuppressRestartList(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    iget-object p2, p0, Lcom/mediatek/duraspeed/manager/c;->c:Landroid/content/Context;

    .line 52
    .line 53
    invoke-static {p2}, Lb/b;->c(Landroid/content/Context;)Lb/b;

    .line 54
    .line 55
    .line 56
    move-result-object p2

    .line 57
    invoke-virtual {p2}, Lb/b;->f()Ljava/util/List;

    .line 58
    .line 59
    .line 60
    move-result-object p2

    .line 61
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 62
    .line 63
    .line 64
    move-result-object p2

    .line 65
    :cond_40
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 66
    .line 67
    .line 68
    move-result v0

    .line 69
    const/4 v1, 0x0

    .line 70
    if-eqz v0, :cond_88

    .line 71
    .line 72
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    move-result-object v0

    .line 76
    check-cast v0, Lb/a;

    .line 77
    .line 78
    invoke-virtual {v0}, Lb/a;->b()Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object v0

    .line 82
    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 83
    .line 84
    .line 85
    move-result v0

    .line 86
    if-eqz v0, :cond_40

    .line 87
    .line 88
    iget-object p2, p0, Lcom/mediatek/duraspeed/manager/c;->c:Landroid/content/Context;

    .line 89
    .line 90
    invoke-static {p2}, Lb/b;->c(Landroid/content/Context;)Lb/b;

    .line 91
    .line 92
    .line 93
    move-result-object p2

    .line 94
    invoke-virtual {p2, p1}, Lb/b;->g(Ljava/lang/String;)Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    move-result-object p2

    .line 98
    if-eqz p2, :cond_74

    .line 99
    .line 100
    const-string v0, "1"

    .line 101
    .line 102
    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 103
    .line 104
    .line 105
    move-result p2

    .line 106
    if-eqz p2, :cond_74

    .line 107
    .line 108
    iget-object p2, p0, Lcom/mediatek/duraspeed/manager/c;->c:Landroid/content/Context;

    .line 109
    .line 110
    invoke-static {p2}, Lb/c;->b(Landroid/content/Context;)Lb/c;

    .line 111
    .line 112
    .line 113
    move-result-object p2

    .line 114
    invoke-virtual {p2, p1, v1}, Lb/c;->g(Ljava/lang/String;I)V

    .line 115
    .line 116
    .line 117
    :cond_74
    iget-object p2, p0, Lcom/mediatek/duraspeed/manager/c;->c:Landroid/content/Context;

    .line 118
    .line 119
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/c;->p:Lcom/android/server/am/ActivityManagerService;

    .line 120
    .line 121
    invoke-static {p2, v0, p1}, Lb/c;->f(Landroid/content/Context;Lcom/android/server/am/ActivityManagerService;Ljava/lang/String;)V

    .line 122
    .line 123
    .line 124
    iget-object p2, p0, Lcom/mediatek/duraspeed/manager/c;->c:Landroid/content/Context;

    .line 125
    .line 126
    invoke-static {p2}, Lb/b;->c(Landroid/content/Context;)Lb/b;

    .line 127
    .line 128
    .line 129
    move-result-object p2

    .line 130
    const-string v0, "unrestricted"

    .line 131
    .line 132
    const-string v2, "0"

    .line 133
    .line 134
    invoke-virtual {p2, p1, v0, v2}, Lb/b;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 135
    .line 136
    .line 137
    :cond_88
    sget-object p2, Lcom/mediatek/duraspeed/utils/c;->L:Landroid/util/ArrayMap;

    .line 138
    .line 139
    invoke-virtual {p2}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 140
    .line 141
    .line 142
    move-result-object p2

    .line 143
    invoke-interface {p2, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 144
    .line 145
    .line 146
    move-result p2

    .line 147
    if-eqz p2, :cond_9a

    .line 148
    .line 149
    iget-object p2, p0, Lcom/mediatek/duraspeed/manager/c;->f:Lcom/mediatek/duraspeed/monitor/c;

    .line 150
    .line 151
    const/4 v0, -0x1

    .line 152
    invoke-virtual {p2, v1, v0, v0}, Lcom/mediatek/duraspeed/monitor/c;->h(ZII)V

    .line 153
    .line 154
    .line 155
    :cond_9a
    iget-object p2, p0, Lcom/mediatek/duraspeed/manager/c;->c:Landroid/content/Context;

    .line 156
    .line 157
    invoke-static {p2}, Lcom/mediatek/duraspeed/utils/c;->e(Landroid/content/Context;)Ljava/lang/String;

    .line 158
    .line 159
    .line 160
    move-result-object p2

    .line 161
    if-eqz p1, :cond_cd

    .line 162
    .line 163
    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 164
    .line 165
    .line 166
    move-result p2

    .line 167
    if-nez p2, :cond_cd

    .line 168
    .line 169
    iget-object p2, p0, Lcom/mediatek/duraspeed/manager/c;->d:Lcom/mediatek/duraspeed/collector/c;

    .line 170
    .line 171
    invoke-virtual {p2, p1}, Lcom/mediatek/duraspeed/collector/c;->a(Ljava/lang/String;)V

    .line 172
    .line 173
    .line 174
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/c;->g:Lcom/mediatek/duraspeed/manager/g;

    .line 175
    .line 176
    new-instance p2, Ljava/util/Date;

    .line 177
    .line 178
    invoke-direct {p2}, Ljava/util/Date;-><init>()V

    .line 179
    .line 180
    .line 181
    new-instance v0, Ljava/lang/StringBuilder;

    .line 182
    .line 183
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 184
    .line 185
    .line 186
    const-string v1, "onAppSwitched, packageName:"

    .line 187
    .line 188
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 189
    .line 190
    .line 191
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 192
    .line 193
    .line 194
    const-string p1, "\n"

    .line 195
    .line 196
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 197
    .line 198
    .line 199
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 200
    .line 201
    .line 202
    move-result-object p1

    .line 203
    invoke-virtual {p0, p2, p1}, Lcom/mediatek/duraspeed/manager/g;->p(Ljava/util/Date;Ljava/lang/String;)V

    .line 204
    .line 205
    .line 206
    :cond_cd
    return-void
.end method

.method private g()V
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/c;->d:Lcom/mediatek/duraspeed/collector/c;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/mediatek/duraspeed/collector/c;->b()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method private h(Z)V
    .registers 6

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/c;->d:Lcom/mediatek/duraspeed/collector/c;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lcom/mediatek/duraspeed/collector/c;->c(Z)V

    .line 4
    .line 5
    .line 6
    if-eqz p1, :cond_1e

    .line 7
    .line 8
    :try_start_7
    invoke-static {}, Lcom/mediatek/duraspeed/utils/c;->n()J

    .line 9
    .line 10
    .line 11
    move-result-wide v0

    .line 12
    const-wide/32 v2, 0x200000

    .line 13
    .line 14
    .line 15
    cmp-long p1, v0, v2

    .line 16
    .line 17
    if-lez p1, :cond_3f

    .line 18
    .line 19
    invoke-static {}, Landroid/app/ActivityManager;->getService()Landroid/app/IActivityManager;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    const/16 v0, 0x80

    .line 24
    .line 25
    invoke-interface {p1, v0}, Landroid/app/IActivityManager;->setProcessLimit(I)V

    .line 26
    .line 27
    .line 28
    goto :goto_3f

    .line 29
    :catch_1c
    move-exception p1

    .line 30
    goto :goto_27

    .line 31
    :cond_1e
    invoke-static {}, Landroid/app/ActivityManager;->getService()Landroid/app/IActivityManager;

    .line 32
    .line 33
    .line 34
    move-result-object p1

    .line 35
    const/4 v0, -0x1

    .line 36
    invoke-interface {p1, v0}, Landroid/app/IActivityManager;->setProcessLimit(I)V
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_26} :catch_1c

    .line 37
    .line 38
    .line 39
    goto :goto_3f

    .line 40
    :goto_27
    new-instance v0, Ljava/lang/StringBuilder;

    .line 41
    .line 42
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 43
    .line 44
    .line 45
    const-string v1, "set process limit failed "

    .line 46
    .line 47
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 48
    .line 49
    .line 50
    invoke-virtual {p1}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object p1

    .line 54
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    .line 56
    .line 57
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object p1

    .line 61
    invoke-static {p0, p1}, Lcom/mediatek/duraspeed/utils/b;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    :cond_3f
    :goto_3f
    return-void
.end method

.method private i()V
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/c;->g:Lcom/mediatek/duraspeed/manager/g;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/mediatek/duraspeed/manager/g;->m()V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/c;->g:Lcom/mediatek/duraspeed/manager/g;

    .line 7
    .line 8
    invoke-virtual {v0}, Lcom/mediatek/duraspeed/manager/g;->l()V

    .line 9
    .line 10
    .line 11
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/c;->g:Lcom/mediatek/duraspeed/manager/g;

    .line 12
    .line 13
    invoke-virtual {v0}, Lcom/mediatek/duraspeed/manager/g;->d()V

    .line 14
    .line 15
    .line 16
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/c;->o:Lcom/mediatek/duraspeed/manager/b;

    .line 17
    .line 18
    iget-object v1, p0, Lcom/mediatek/duraspeed/manager/c;->g:Lcom/mediatek/duraspeed/manager/g;

    .line 19
    .line 20
    invoke-virtual {v1}, Lcom/mediatek/duraspeed/manager/g;->e()Landroid/util/ArrayMap;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    invoke-virtual {v0, v1}, Lcom/mediatek/duraspeed/manager/b;->e(Landroid/util/ArrayMap;)V

    .line 25
    .line 26
    .line 27
    invoke-direct {p0}, Lcom/mediatek/duraspeed/manager/c;->a()V

    .line 28
    .line 29
    .line 30
    return-void
.end method

.method private j(F)V
    .registers 3

    .line 1
    sget-object v0, Lcom/mediatek/duraspeed/monitor/HealthType;->b:Lcom/mediatek/duraspeed/monitor/HealthType;

    .line 2
    .line 3
    invoke-virtual {p0, v0, p1}, Lcom/mediatek/duraspeed/manager/c;->k(Lcom/mediatek/duraspeed/monitor/HealthType;F)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method private l()V
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/c;->d:Lcom/mediatek/duraspeed/collector/c;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/mediatek/duraspeed/collector/c;->d()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method private m()V
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/c;->d:Lcom/mediatek/duraspeed/collector/c;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/mediatek/duraspeed/collector/c;->e()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method private n()V
    .registers 2

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/c;->g:Lcom/mediatek/duraspeed/manager/g;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/mediatek/duraspeed/manager/g;->m()V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/c;->g:Lcom/mediatek/duraspeed/manager/g;

    .line 7
    .line 8
    invoke-virtual {v0}, Lcom/mediatek/duraspeed/manager/g;->l()V

    .line 9
    .line 10
    .line 11
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/c;->d:Lcom/mediatek/duraspeed/collector/c;

    .line 12
    .line 13
    invoke-virtual {p0}, Lcom/mediatek/duraspeed/collector/c;->f()V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method private o(Z)V
    .registers 4

    .line 1
    invoke-static {}, Lcom/mediatek/duraspeed/utils/c;->y()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/c;->g:Lcom/mediatek/duraspeed/manager/g;

    .line 5
    .line 6
    invoke-virtual {v0}, Lcom/mediatek/duraspeed/manager/g;->c()V

    .line 7
    .line 8
    .line 9
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/c;->o:Lcom/mediatek/duraspeed/manager/b;

    .line 10
    .line 11
    iget-object v1, p0, Lcom/mediatek/duraspeed/manager/c;->g:Lcom/mediatek/duraspeed/manager/g;

    .line 12
    .line 13
    invoke-virtual {v1}, Lcom/mediatek/duraspeed/manager/g;->e()Landroid/util/ArrayMap;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    invoke-virtual {v0, v1}, Lcom/mediatek/duraspeed/manager/b;->e(Landroid/util/ArrayMap;)V

    .line 18
    .line 19
    .line 20
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/c;->d:Lcom/mediatek/duraspeed/collector/c;

    .line 21
    .line 22
    invoke-virtual {v0}, Lcom/mediatek/duraspeed/collector/c;->g()V

    .line 23
    .line 24
    .line 25
    sget-boolean v0, Lcom/mediatek/duraspeed/utils/c;->B:Z

    .line 26
    .line 27
    if-eqz v0, :cond_5f

    .line 28
    .line 29
    invoke-static {}, Lcom/mediatek/duraspeed/utils/c;->t()Z

    .line 30
    .line 31
    .line 32
    move-result v0

    .line 33
    if-eqz v0, :cond_5f

    .line 34
    .line 35
    sget-boolean v0, Lcom/mediatek/duraspeed/utils/c;->G:Z

    .line 36
    .line 37
    if-eqz v0, :cond_5f

    .line 38
    .line 39
    if-eqz p1, :cond_5f

    .line 40
    .line 41
    invoke-static {}, Lcom/mediatek/duraspeed/suppress/b;->c()Lcom/mediatek/duraspeed/suppress/b;

    .line 42
    .line 43
    .line 44
    move-result-object p1

    .line 45
    sget-object v0, Lcom/mediatek/duraspeed/suppress/b;->t:Ljava/util/List;

    .line 46
    .line 47
    invoke-virtual {p1, v0}, Lcom/mediatek/duraspeed/suppress/b;->a(Ljava/util/List;)V

    .line 48
    .line 49
    .line 50
    :try_start_31
    invoke-static {}, Landroid/app/ActivityManager;->getService()Landroid/app/IActivityManager;

    .line 51
    .line 52
    .line 53
    move-result-object p1

    .line 54
    const/16 v0, 0x80

    .line 55
    .line 56
    invoke-interface {p1, v0}, Landroid/app/IActivityManager;->setProcessLimit(I)V
    :try_end_3a
    .catch Landroid/os/RemoteException; {:try_start_31 .. :try_end_3a} :catch_3b

    .line 57
    .line 58
    .line 59
    goto :goto_54

    .line 60
    :catch_3b
    move-exception p1

    .line 61
    new-instance v0, Ljava/lang/StringBuilder;

    .line 62
    .line 63
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 64
    .line 65
    .line 66
    const-string v1, "set process limit failed "

    .line 67
    .line 68
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 69
    .line 70
    .line 71
    invoke-virtual {p1}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object p1

    .line 75
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 76
    .line 77
    .line 78
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object p1

    .line 82
    invoke-static {p0, p1}, Lcom/mediatek/duraspeed/utils/b;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 83
    .line 84
    .line 85
    :goto_54
    const/4 p1, 0x0

    .line 86
    invoke-virtual {p0, p1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    .line 87
    .line 88
    .line 89
    move-result-object p1

    .line 90
    const-wide/32 v0, 0xea60

    .line 91
    .line 92
    .line 93
    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 94
    .line 95
    .line 96
    :cond_5f
    invoke-direct {p0}, Lcom/mediatek/duraspeed/manager/c;->a()V

    .line 97
    .line 98
    .line 99
    return-void
.end method

.method private p()V
    .registers 2

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/c;->g:Lcom/mediatek/duraspeed/manager/g;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/mediatek/duraspeed/manager/g;->h()V

    .line 4
    .line 5
    .line 6
    invoke-direct {p0}, Lcom/mediatek/duraspeed/manager/c;->a()V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method private q(Ljava/lang/String;IZ)V
    .registers 7

    .line 1
    if-eqz p3, :cond_2f

    .line 2
    .line 3
    :try_start_2
    iget-object p3, p0, Lcom/mediatek/duraspeed/manager/c;->k:Ljava/lang/reflect/Method;

    .line 4
    .line 5
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/c;->p:Lcom/android/server/am/ActivityManagerService;

    .line 6
    .line 7
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    const-string v2, "setProcessMemoryTrimLevel"

    .line 12
    .line 13
    filled-new-array {p1, v1, v2}, [Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    invoke-static {p3, v0, v1}, Lcom/mediatek/duraspeed/utils/c;->q(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object p3

    .line 21
    check-cast p3, Lcom/android/server/am/ProcessRecord;

    .line 22
    .line 23
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/c;->l:Ljava/lang/reflect/Field;

    .line 24
    .line 25
    invoke-static {v0, p3}, Lcom/mediatek/duraspeed/utils/c;->g(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object p3

    .line 29
    check-cast p3, Lcom/android/server/am/ProcessStateRecord;

    .line 30
    .line 31
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/c;->m:Ljava/lang/reflect/Method;

    .line 32
    .line 33
    const/4 v1, 0x7

    .line 34
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 35
    .line 36
    .line 37
    move-result-object v1

    .line 38
    filled-new-array {v1}, [Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object v1

    .line 42
    invoke-static {v0, p3, v1}, Lcom/mediatek/duraspeed/utils/c;->q(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    goto :goto_2f

    .line 46
    :catch_2d
    move-exception p1

    .line 47
    goto :goto_3b

    .line 48
    :cond_2f
    :goto_2f
    iget-object p3, p0, Lcom/mediatek/duraspeed/manager/c;->c:Landroid/content/Context;

    .line 49
    .line 50
    invoke-static {p3}, Lcom/mediatek/duraspeed/utils/c;->c(Landroid/content/Context;)Landroid/app/ActivityManager;

    .line 51
    .line 52
    .line 53
    move-result-object p3

    .line 54
    const/16 v0, 0x50

    .line 55
    .line 56
    invoke-virtual {p3, p1, p2, v0}, Landroid/app/ActivityManager;->setProcessMemoryTrimLevel(Ljava/lang/String;II)Z
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_3a} :catch_2d

    .line 57
    .line 58
    .line 59
    goto :goto_42

    .line 60
    :goto_3b
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object p1

    .line 64
    invoke-static {p0, p1}, Lcom/mediatek/duraspeed/utils/b;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 65
    .line 66
    .line 67
    :goto_42
    return-void
.end method


# virtual methods
.method public A()V
    .registers 2

    .line 1
    const/16 v0, 0x3f0

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public B(Z)V
    .registers 3

    .line 1
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    const/16 v0, 0x3ea

    .line 6
    .line 7
    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method public C()V
    .registers 2

    .line 1
    const/16 v0, 0x3ee

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public E()V
    .registers 2

    .line 1
    const/4 v0, 0x0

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

.method public F(Ljava/lang/String;)V
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/c;->c:Landroid/content/Context;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/c;->p:Lcom/android/server/am/ActivityManagerService;

    .line 4
    .line 5
    invoke-static {v0, p0, p1}, Lb/c;->f(Landroid/content/Context;Lcom/android/server/am/ActivityManagerService;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public I()V
    .registers 3

    .line 1
    new-instance v0, Ljava/lang/Object;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Lcom/mediatek/duraspeed/manager/c$a;

    .line 7
    .line 8
    invoke-direct {v1, p0, v0}, Lcom/mediatek/duraspeed/manager/c$a;-><init>(Lcom/mediatek/duraspeed/manager/c;Ljava/lang/Object;)V

    .line 9
    .line 10
    .line 11
    monitor-enter v0

    .line 12
    :try_start_b
    invoke-virtual {p0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_e
    .catchall {:try_start_b .. :try_end_e} :catchall_12

    .line 13
    .line 14
    .line 15
    :try_start_e
    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_11
    .catch Ljava/lang/InterruptedException; {:try_start_e .. :try_end_11} :catch_14
    .catchall {:try_start_e .. :try_end_11} :catchall_12

    .line 16
    .line 17
    .line 18
    goto :goto_19

    .line 19
    :catchall_12
    move-exception p0

    .line 20
    goto :goto_1b

    .line 21
    :catch_14
    :try_start_14
    const-string v1, "waitDone interrupted"

    .line 22
    .line 23
    invoke-static {p0, v1}, Lcom/mediatek/duraspeed/utils/b;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    :goto_19
    monitor-exit v0

    .line 27
    return-void

    .line 28
    :goto_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_14 .. :try_end_1c} :catchall_12

    .line 29
    throw p0
.end method

.method public b(Ljava/io/PrintWriter;)V
    .registers 6

    .line 1
    const-string v0, "Total launch count: "

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/c;->o:Lcom/mediatek/duraspeed/manager/b;

    .line 7
    .line 8
    invoke-virtual {v0}, Lcom/mediatek/duraspeed/manager/b;->a()V

    .line 9
    .line 10
    .line 11
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/c;->o:Lcom/mediatek/duraspeed/manager/b;

    .line 12
    .line 13
    invoke-virtual {v0}, Lcom/mediatek/duraspeed/manager/b;->b()Landroid/util/ArrayMap;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    invoke-virtual {v0}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    :cond_18
    :goto_18
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 26
    .line 27
    .line 28
    move-result v1

    .line 29
    if-eqz v1, :cond_5a

    .line 30
    .line 31
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    check-cast v1, Lcom/mediatek/duraspeed/manager/a;

    .line 36
    .line 37
    iget v2, v1, Lcom/mediatek/duraspeed/manager/a;->b:I

    .line 38
    .line 39
    if-lez v2, :cond_18

    .line 40
    .line 41
    new-instance v2, Ljava/lang/StringBuilder;

    .line 42
    .line 43
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 44
    .line 45
    .line 46
    const-string v3, " Package name: "

    .line 47
    .line 48
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 49
    .line 50
    .line 51
    iget-object v3, v1, Lcom/mediatek/duraspeed/manager/a;->a:Ljava/lang/String;

    .line 52
    .line 53
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 54
    .line 55
    .line 56
    const-string v3, ","

    .line 57
    .line 58
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object v2

    .line 65
    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    new-instance v2, Ljava/lang/StringBuilder;

    .line 69
    .line 70
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 71
    .line 72
    .line 73
    const-string v3, " launch count: "

    .line 74
    .line 75
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 76
    .line 77
    .line 78
    iget v1, v1, Lcom/mediatek/duraspeed/manager/a;->b:I

    .line 79
    .line 80
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 81
    .line 82
    .line 83
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object v1

    .line 87
    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 88
    .line 89
    .line 90
    goto :goto_18

    .line 91
    :cond_5a
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/c;->o:Lcom/mediatek/duraspeed/manager/b;

    .line 92
    .line 93
    invoke-virtual {v0}, Lcom/mediatek/duraspeed/manager/b;->d()V

    .line 94
    .line 95
    .line 96
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/c;->g:Lcom/mediatek/duraspeed/manager/g;

    .line 97
    .line 98
    invoke-virtual {p0, p1}, Lcom/mediatek/duraspeed/manager/g;->a(Ljava/io/PrintWriter;)V

    .line 99
    .line 100
    .line 101
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .registers 8

    .line 1
    if-eqz p1, :cond_117

    .line 2
    .line 3
    iget v0, p1, Landroid/os/Message;->what:I

    .line 4
    .line 5
    invoke-direct {p0, v0}, Lcom/mediatek/duraspeed/manager/c;->D(I)V

    .line 6
    .line 7
    .line 8
    iget v0, p1, Landroid/os/Message;->what:I

    .line 9
    .line 10
    const/4 v1, 0x0

    .line 11
    const-string v2, "set process limit failed "

    .line 12
    .line 13
    const/4 v3, -0x1

    .line 14
    if-eqz v0, :cond_e8

    .line 15
    .line 16
    const-string v4, "release_target"

    .line 17
    .line 18
    const-string v5, "package_name"

    .line 19
    .line 20
    packed-switch v0, :pswitch_data_118

    .line 21
    .line 22
    .line 23
    goto/16 :goto_112

    .line 24
    .line 25
    :pswitch_18
    invoke-direct {p0}, Lcom/mediatek/duraspeed/manager/c;->G()V

    .line 26
    .line 27
    .line 28
    goto/16 :goto_112

    .line 29
    .line 30
    :pswitch_1d
    :try_start_1d
    invoke-static {}, Landroid/app/ActivityManager;->getService()Landroid/app/IActivityManager;

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    const/4 v0, 0x6

    .line 35
    invoke-interface {p1, v0}, Landroid/app/IActivityManager;->setProcessLimit(I)V

    .line 36
    .line 37
    .line 38
    invoke-static {}, Landroid/app/ActivityManager;->getService()Landroid/app/IActivityManager;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    invoke-interface {p1, v3}, Landroid/app/IActivityManager;->setProcessLimit(I)V
    :try_end_2c
    .catch Landroid/os/RemoteException; {:try_start_1d .. :try_end_2c} :catch_2e

    .line 43
    .line 44
    .line 45
    goto/16 :goto_112

    .line 46
    .line 47
    :catch_2e
    move-exception p1

    .line 48
    new-instance v0, Ljava/lang/StringBuilder;

    .line 49
    .line 50
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 51
    .line 52
    .line 53
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 54
    .line 55
    .line 56
    invoke-virtual {p1}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object p1

    .line 60
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 61
    .line 62
    .line 63
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object p1

    .line 67
    invoke-static {p0, p1}, Lcom/mediatek/duraspeed/utils/b;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 68
    .line 69
    .line 70
    goto/16 :goto_112

    .line 71
    .line 72
    :pswitch_47
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    .line 73
    .line 74
    .line 75
    move-result-object v0

    .line 76
    invoke-virtual {v0, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object v0

    .line 80
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    .line 81
    .line 82
    .line 83
    move-result-object p1

    .line 84
    const-string v1, "app_died_reason"

    .line 85
    .line 86
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object p1

    .line 90
    invoke-direct {p0, v0, p1}, Lcom/mediatek/duraspeed/manager/c;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    .line 92
    .line 93
    goto/16 :goto_112

    .line 94
    .line 95
    :pswitch_5e
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 96
    .line 97
    check-cast v0, Ljava/lang/String;

    .line 98
    .line 99
    iget v2, p1, Landroid/os/Message;->arg1:I

    .line 100
    .line 101
    iget p1, p1, Landroid/os/Message;->arg2:I

    .line 102
    .line 103
    const/4 v3, 0x1

    .line 104
    if-ne p1, v3, :cond_6a

    .line 105
    .line 106
    move v1, v3

    .line 107
    :cond_6a
    invoke-direct {p0, v0, v2, v1}, Lcom/mediatek/duraspeed/manager/c;->q(Ljava/lang/String;IZ)V

    .line 108
    .line 109
    .line 110
    goto/16 :goto_112

    .line 111
    .line 112
    :pswitch_6f
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    .line 113
    .line 114
    .line 115
    move-result-object p1

    .line 116
    invoke-virtual {p1, v4}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;)F

    .line 117
    .line 118
    .line 119
    move-result p1

    .line 120
    invoke-direct {p0, p1}, Lcom/mediatek/duraspeed/manager/c;->j(F)V

    .line 121
    .line 122
    .line 123
    goto/16 :goto_112

    .line 124
    .line 125
    :pswitch_7c
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 126
    .line 127
    if-eqz p1, :cond_112

    .line 128
    .line 129
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/c;->o:Lcom/mediatek/duraspeed/manager/b;

    .line 130
    .line 131
    check-cast p1, Landroid/util/ArrayMap;

    .line 132
    .line 133
    invoke-virtual {p0, p1}, Lcom/mediatek/duraspeed/manager/b;->f(Landroid/util/ArrayMap;)V

    .line 134
    .line 135
    .line 136
    goto/16 :goto_112

    .line 137
    .line 138
    :pswitch_89
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 139
    .line 140
    check-cast p1, Ljava/lang/Boolean;

    .line 141
    .line 142
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 143
    .line 144
    .line 145
    move-result p1

    .line 146
    invoke-direct {p0, p1}, Lcom/mediatek/duraspeed/manager/c;->h(Z)V

    .line 147
    .line 148
    .line 149
    goto/16 :goto_112

    .line 150
    .line 151
    :pswitch_96
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    .line 152
    .line 153
    .line 154
    move-result-object p1

    .line 155
    invoke-static {}, Lcom/mediatek/duraspeed/monitor/HealthType;->values()[Lcom/mediatek/duraspeed/monitor/HealthType;

    .line 156
    .line 157
    .line 158
    move-result-object v0

    .line 159
    const-string v1, "health_type"

    .line 160
    .line 161
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    .line 162
    .line 163
    .line 164
    move-result v1

    .line 165
    aget-object v0, v0, v1

    .line 166
    .line 167
    invoke-virtual {p1, v4}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;)F

    .line 168
    .line 169
    .line 170
    move-result p1

    .line 171
    invoke-virtual {p0, v0, p1}, Lcom/mediatek/duraspeed/manager/c;->k(Lcom/mediatek/duraspeed/monitor/HealthType;F)V

    .line 172
    .line 173
    .line 174
    goto :goto_112

    .line 175
    :pswitch_ae
    invoke-direct {p0}, Lcom/mediatek/duraspeed/manager/c;->n()V

    .line 176
    .line 177
    .line 178
    goto :goto_112

    .line 179
    :pswitch_b2
    invoke-direct {p0}, Lcom/mediatek/duraspeed/manager/c;->i()V

    .line 180
    .line 181
    .line 182
    goto :goto_112

    .line 183
    :pswitch_b6
    invoke-direct {p0}, Lcom/mediatek/duraspeed/manager/c;->p()V

    .line 184
    .line 185
    .line 186
    goto :goto_112

    .line 187
    :pswitch_ba
    invoke-direct {p0}, Lcom/mediatek/duraspeed/manager/c;->l()V

    .line 188
    .line 189
    .line 190
    goto :goto_112

    .line 191
    :pswitch_be
    invoke-direct {p0}, Lcom/mediatek/duraspeed/manager/c;->m()V

    .line 192
    .line 193
    .line 194
    goto :goto_112

    .line 195
    :pswitch_c2
    invoke-direct {p0}, Lcom/mediatek/duraspeed/manager/c;->g()V

    .line 196
    .line 197
    .line 198
    goto :goto_112

    .line 199
    :pswitch_c6
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 200
    .line 201
    check-cast p1, Ljava/lang/Boolean;

    .line 202
    .line 203
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 204
    .line 205
    .line 206
    move-result p1

    .line 207
    invoke-direct {p0, p1}, Lcom/mediatek/duraspeed/manager/c;->o(Z)V

    .line 208
    .line 209
    .line 210
    goto :goto_112

    .line 211
    :pswitch_d2
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    .line 212
    .line 213
    .line 214
    move-result-object v0

    .line 215
    invoke-virtual {v0, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 216
    .line 217
    .line 218
    move-result-object v0

    .line 219
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    .line 220
    .line 221
    .line 222
    move-result-object p1

    .line 223
    const-string v1, "duraspeed_enabled"

    .line 224
    .line 225
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    .line 226
    .line 227
    .line 228
    move-result p1

    .line 229
    invoke-direct {p0, v0, p1}, Lcom/mediatek/duraspeed/manager/c;->f(Ljava/lang/String;Z)V

    .line 230
    .line 231
    .line 232
    goto :goto_112

    .line 233
    :cond_e8
    invoke-static {}, Lcom/mediatek/duraspeed/suppress/b;->c()Lcom/mediatek/duraspeed/suppress/b;

    .line 234
    .line 235
    .line 236
    move-result-object p1

    .line 237
    sget-object v0, Lcom/mediatek/duraspeed/suppress/b;->t:Ljava/util/List;

    .line 238
    .line 239
    invoke-virtual {p1, v0}, Lcom/mediatek/duraspeed/suppress/b;->i(Ljava/util/List;)V

    .line 240
    .line 241
    .line 242
    sput-boolean v1, Lcom/mediatek/duraspeed/utils/c;->G:Z

    .line 243
    .line 244
    :try_start_f3
    invoke-static {}, Landroid/app/ActivityManager;->getService()Landroid/app/IActivityManager;

    .line 245
    .line 246
    .line 247
    move-result-object p1

    .line 248
    invoke-interface {p1, v3}, Landroid/app/IActivityManager;->setProcessLimit(I)V
    :try_end_fa
    .catch Landroid/os/RemoteException; {:try_start_f3 .. :try_end_fa} :catch_fb

    .line 249
    .line 250
    .line 251
    goto :goto_112

    .line 252
    :catch_fb
    move-exception p1

    .line 253
    new-instance v0, Ljava/lang/StringBuilder;

    .line 254
    .line 255
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 256
    .line 257
    .line 258
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 259
    .line 260
    .line 261
    invoke-virtual {p1}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    .line 262
    .line 263
    .line 264
    move-result-object p1

    .line 265
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 266
    .line 267
    .line 268
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 269
    .line 270
    .line 271
    move-result-object p1

    .line 272
    invoke-static {p0, p1}, Lcom/mediatek/duraspeed/utils/b;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 273
    .line 274
    .line 275
    :cond_112
    :goto_112
    const-wide/16 p0, 0x3e8

    .line 276
    .line 277
    invoke-static {p0, p1}, Landroid/os/Trace;->traceEnd(J)V

    .line 278
    .line 279
    .line 280
    :cond_117
    return-void

    .line 281
    :pswitch_data_118
    .packed-switch 0x3e9
        :pswitch_d2
        :pswitch_c6
        :pswitch_c2
        :pswitch_be
        :pswitch_ba
        :pswitch_b6
        :pswitch_b2
        :pswitch_ae
        :pswitch_96
        :pswitch_89
        :pswitch_7c
        :pswitch_6f
        :pswitch_5e
        :pswitch_47
        :pswitch_1d
        :pswitch_18
    .end packed-switch
.end method

.method public k(Lcom/mediatek/duraspeed/monitor/HealthType;F)V
    .registers 10

    .line 1
    new-instance v1, Landroid/util/ArrayMap;

    .line 2
    .line 3
    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/c;->o:Lcom/mediatek/duraspeed/manager/b;

    .line 7
    .line 8
    invoke-virtual {v0}, Lcom/mediatek/duraspeed/manager/b;->a()V

    .line 9
    .line 10
    .line 11
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/c;->o:Lcom/mediatek/duraspeed/manager/b;

    .line 12
    .line 13
    invoke-virtual {v0}, Lcom/mediatek/duraspeed/manager/b;->b()Landroid/util/ArrayMap;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    invoke-virtual {v0}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    :goto_18
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 26
    .line 27
    .line 28
    move-result v2

    .line 29
    if-eqz v2, :cond_37

    .line 30
    .line 31
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v2

    .line 35
    check-cast v2, Lcom/mediatek/duraspeed/manager/a;

    .line 36
    .line 37
    const/4 v3, 0x1

    .line 38
    iput v3, v2, Lcom/mediatek/duraspeed/manager/a;->c:I

    .line 39
    .line 40
    const/4 v3, 0x0

    .line 41
    iput v3, v2, Lcom/mediatek/duraspeed/manager/a;->f:F

    .line 42
    .line 43
    iget-object v3, v2, Lcom/mediatek/duraspeed/manager/a;->h:Landroid/util/ArrayMap;

    .line 44
    .line 45
    monitor-enter v3

    .line 46
    :try_start_2d
    iget-object v2, v2, Lcom/mediatek/duraspeed/manager/a;->h:Landroid/util/ArrayMap;

    .line 47
    .line 48
    invoke-virtual {v2}, Landroid/util/ArrayMap;->clear()V

    .line 49
    .line 50
    .line 51
    monitor-exit v3

    .line 52
    goto :goto_18

    .line 53
    :catchall_34
    move-exception p0

    .line 54
    monitor-exit v3
    :try_end_36
    .catchall {:try_start_2d .. :try_end_36} :catchall_34

    .line 55
    throw p0

    .line 56
    :cond_37
    sget-object v0, Lcom/mediatek/duraspeed/monitor/HealthType;->a:Lcom/mediatek/duraspeed/monitor/HealthType;

    .line 57
    .line 58
    if-ne p1, v0, :cond_4f

    .line 59
    .line 60
    const/high16 v0, -0x40800000    # -1.0f

    .line 61
    .line 62
    cmpl-float v2, p2, v0

    .line 63
    .line 64
    if-nez v2, :cond_45

    .line 65
    .line 66
    invoke-direct {p0}, Lcom/mediatek/duraspeed/manager/c;->d()F

    .line 67
    .line 68
    .line 69
    move-result p2

    .line 70
    :cond_45
    cmpl-float v0, p2, v0

    .line 71
    .line 72
    if-nez v0, :cond_4f

    .line 73
    .line 74
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/c;->o:Lcom/mediatek/duraspeed/manager/b;

    .line 75
    .line 76
    invoke-virtual {p0}, Lcom/mediatek/duraspeed/manager/b;->d()V

    .line 77
    .line 78
    .line 79
    return-void

    .line 80
    :cond_4f
    move v6, p2

    .line 81
    invoke-direct {p0, v1, p1}, Lcom/mediatek/duraspeed/manager/c;->H(Landroid/util/ArrayMap;Lcom/mediatek/duraspeed/monitor/HealthType;)V

    .line 82
    .line 83
    .line 84
    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    .line 85
    .line 86
    .line 87
    move-result p2

    .line 88
    if-lez p2, :cond_68

    .line 89
    .line 90
    iget-object p2, p0, Lcom/mediatek/duraspeed/manager/c;->d:Lcom/mediatek/duraspeed/collector/c;

    .line 91
    .line 92
    invoke-virtual {p2, v1}, Lcom/mediatek/duraspeed/collector/c;->h(Landroid/util/ArrayMap;)V

    .line 93
    .line 94
    .line 95
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/c;->e:Lcom/mediatek/duraspeed/policy/a;

    .line 96
    .line 97
    iget-wide v2, p0, Lcom/mediatek/duraspeed/manager/c;->a:J

    .line 98
    .line 99
    iget v4, p0, Lcom/mediatek/duraspeed/manager/c;->b:I

    .line 100
    .line 101
    move-object v5, p1

    .line 102
    invoke-interface/range {v0 .. v6}, Lcom/mediatek/duraspeed/policy/a;->b(Landroid/util/ArrayMap;JILcom/mediatek/duraspeed/monitor/HealthType;F)V

    .line 103
    .line 104
    .line 105
    :cond_68
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/c;->o:Lcom/mediatek/duraspeed/manager/b;

    .line 106
    .line 107
    invoke-virtual {p0}, Lcom/mediatek/duraspeed/manager/b;->d()V

    .line 108
    .line 109
    .line 110
    return-void
.end method

.method public r(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/c;->n:Lcom/mediatek/duraspeed/manager/h;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/mediatek/duraspeed/manager/h;->d()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public s(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 1
    if-eqz p2, :cond_2c

    .line 2
    .line 3
    if-nez p1, :cond_5

    .line 4
    .line 5
    goto :goto_2c

    .line 6
    :cond_5
    invoke-virtual {p2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 7
    .line 8
    .line 9
    move-result p1

    .line 10
    if-nez p1, :cond_c

    .line 11
    .line 12
    return-void

    .line 13
    :cond_c
    const-string p1, "android"

    .line 14
    .line 15
    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    move-result p1

    .line 19
    if-eqz p1, :cond_15

    .line 20
    .line 21
    return-void

    .line 22
    :cond_15
    const/16 p1, 0x3f6

    .line 23
    .line 24
    invoke-virtual {p0, p1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    const-string v1, "package_name"

    .line 33
    .line 34
    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    const-string p2, "app_died_reason"

    .line 38
    .line 39
    invoke-virtual {v0, p2, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 43
    .line 44
    .line 45
    :cond_2c
    :goto_2c
    return-void
.end method

.method public t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)V
    .registers 11

    const/4 p4, 0x1

    if-eqz p6, :cond_17

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onAppSwitched, packageName:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p4, v0}, Lcom/mediatek/duraspeed/utils/b;->a(Ljava/lang/Object;ZLjava/lang/String;)V

    :cond_17
    const/16 v0, 0x3e9

    .line 2
    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 3
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    .line 4
    const-string v2, "package_name"

    invoke-virtual {v1, v2, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    const-string v2, "duraspeed_enabled"

    invoke-virtual {v1, v2, p6}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 6
    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 7
    sget-boolean p6, Lcom/mediatek/duraspeed/utils/c;->B:Z

    if-eqz p6, :cond_60

    .line 8
    iget-object p6, p0, Lcom/mediatek/duraspeed/manager/c;->c:Landroid/content/Context;

    invoke-static {p6}, Lcom/mediatek/duraspeed/utils/c;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p6

    .line 9
    invoke-virtual {p3, p6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-wide/16 v1, 0x3e8

    const/16 v3, 0x3f5

    if-eqz v0, :cond_4d

    if-eqz p2, :cond_4d

    const/4 p1, 0x0

    .line 10
    invoke-virtual {p0, v3, p5, p1, p2}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 11
    invoke-virtual {p0, p1, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_60

    .line 12
    :cond_4d
    invoke-virtual {p1, p6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_60

    .line 13
    invoke-virtual {p3, p6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_60

    .line 14
    invoke-virtual {p0, v3, p5, p4, p2}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 15
    invoke-virtual {p0, p1, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    :cond_60
    :goto_60
    return-void
.end method

.method public u()V
    .registers 4

    .line 1
    const/16 v0, 0x3eb

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 8
    .line 9
    .line 10
    sget-boolean v0, Lcom/mediatek/duraspeed/utils/c;->B:Z

    .line 11
    .line 12
    if-eqz v0, :cond_1f

    .line 13
    .line 14
    invoke-static {}, Lcom/mediatek/duraspeed/utils/c;->t()Z

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    if-eqz v0, :cond_1f

    .line 19
    .line 20
    const/16 v0, 0x3f7

    .line 21
    .line 22
    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    const-wide/32 v1, 0x2bf20

    .line 27
    .line 28
    .line 29
    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 30
    .line 31
    .line 32
    :cond_1f
    invoke-static {}, Lcom/mediatek/duraspeed/utils/c;->w()Z

    .line 33
    .line 34
    .line 35
    move-result v0

    .line 36
    if-nez v0, :cond_31

    .line 37
    .line 38
    invoke-static {}, Lcom/mediatek/duraspeed/utils/c;->r()Z

    .line 39
    .line 40
    .line 41
    move-result v0

    .line 42
    if-eqz v0, :cond_3d

    .line 43
    .line 44
    invoke-static {}, Lcom/mediatek/duraspeed/utils/c;->t()Z

    .line 45
    .line 46
    .line 47
    move-result v0

    .line 48
    if-eqz v0, :cond_3d

    .line 49
    .line 50
    :cond_31
    const/16 v0, 0x3f8

    .line 51
    .line 52
    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    .line 53
    .line 54
    .line 55
    move-result-object v0

    .line 56
    const-wide/32 v1, 0xdbba0

    .line 57
    .line 58
    .line 59
    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 60
    .line 61
    .line 62
    :cond_3d
    return-void
.end method

.method public v(Z)V
    .registers 3

    .line 1
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    const/16 v0, 0x3f2

    .line 6
    .line 7
    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method public w(F)V
    .registers 5

    .line 1
    const/16 v0, 0x3f4

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    const-string v2, "release_target"

    .line 12
    .line 13
    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 17
    .line 18
    .line 19
    invoke-virtual {p0}, Lcom/mediatek/duraspeed/manager/c;->I()V

    .line 20
    .line 21
    .line 22
    return-void
.end method

.method public x(Lcom/mediatek/duraspeed/monitor/HealthType;F)V
    .registers 6

    .line 1
    const/16 v0, 0x3f1

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    const-string v2, "health_type"

    .line 12
    .line 13
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 14
    .line 15
    .line 16
    move-result p1

    .line 17
    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 18
    .line 19
    .line 20
    const-string p1, "release_target"

    .line 21
    .line 22
    invoke-virtual {v1, p1, p2}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 26
    .line 27
    .line 28
    return-void
.end method

.method public y()V
    .registers 5

    .line 1
    const/16 v0, 0x3ed

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 11
    .line 12
    .line 13
    sget-boolean v0, Lcom/mediatek/duraspeed/utils/c;->t:Z

    .line 14
    .line 15
    if-eqz v0, :cond_30

    .line 16
    .line 17
    const/16 v0, 0x3f1

    .line 18
    .line 19
    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    invoke-virtual {v0}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    sget-object v2, Lcom/mediatek/duraspeed/monitor/HealthType;->c:Lcom/mediatek/duraspeed/monitor/HealthType;

    .line 28
    .line 29
    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    .line 30
    .line 31
    .line 32
    move-result v2

    .line 33
    const-string v3, "health_type"

    .line 34
    .line 35
    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 36
    .line 37
    .line 38
    const-string v2, "release_target"

    .line 39
    .line 40
    const/4 v3, 0x0

    .line 41
    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    .line 42
    .line 43
    .line 44
    sget-wide v1, Lcom/mediatek/duraspeed/utils/c;->u:J

    .line 45
    .line 46
    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 47
    .line 48
    .line 49
    :cond_30
    return-void
.end method

.method public z()V
    .registers 2

    .line 1
    const/16 v0, 0x3ec

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 11
    .line 12
    .line 13
    const/16 v0, 0x3f1

    .line 14
    .line 15
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 16
    .line 17
    .line 18
    return-void
.end method
