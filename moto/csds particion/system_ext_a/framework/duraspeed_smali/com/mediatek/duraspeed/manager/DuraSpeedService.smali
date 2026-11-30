.class public Lcom/mediatek/duraspeed/manager/DuraSpeedService;
.super Lcom/mediatek/duraspeed/manager/IDuraSpeedService$Stub;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"

# interfaces
.implements Lcom/mediatek/duraspeed/monitor/IHealthCallback;
.implements Lcom/mediatek/duraspeed/manager/IDuraSpeedNative;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/duraspeed/manager/DuraSpeedService$b;
    }
.end annotation


# static fields
.field public static final ACTION_SEND_RESTRICT_NOTIFICATION:Ljava/lang/String; = "mediatek.intent.action.ACTION_SEND_RESTRICT_NOTIFICATION"

.field public static final ACTION_START_DURASPEED_APP:Ljava/lang/String; = "mediatek.intent.action.ACTION_START_DURASPEED_APP"

.field public static final PERMISSION_START_DURASPEED_APP:Ljava/lang/String; = "com.mediatek.duraspeed.START_DURASPEED_APP"

.field private static q:Lcom/mediatek/duraspeed/manager/DuraSpeedService; = null

.field private static final r:Ljava/lang/String; = "setting.duraspeed.enabled"

.field private static final s:I


# instance fields
.field private a:Z

.field private final b:Ljava/lang/String;

.field private final c:Ljava/lang/String;

.field private final d:J

.field private e:Landroid/content/Context;

.field private f:Z

.field private g:Z

.field private h:Landroid/os/HandlerThread;

.field private i:Lcom/mediatek/duraspeed/monitor/a;

.field private j:Lcom/mediatek/duraspeed/monitor/c;

.field private k:Lcom/mediatek/duraspeed/manager/c;

.field private l:Lcom/mediatek/duraspeed/manager/f;

.field private m:I

.field private n:I

.field private o:Ljava/util/Timer;

.field private p:Landroid/content/pm/PackageManager;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    const-string v0, "persist.vendor.duraspeed.app.on"

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    sput v0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->s:I

    .line 9
    .line 10
    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 1
    invoke-direct {p0}, Lcom/mediatek/duraspeed/manager/IDuraSpeedService$Stub;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "persist.vendor.duraspeed.lowmemory.enable"

    .line 5
    .line 6
    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    const-string v1, "1"

    .line 11
    .line 12
    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    iput-boolean v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->a:Z

    .line 17
    .line 18
    const-string v0, "enable_blacklist"

    .line 19
    .line 20
    iput-object v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->b:Ljava/lang/String;

    .line 21
    .line 22
    const-string v0, "enable_print_cpu_loading"

    .line 23
    .line 24
    iput-object v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->c:Ljava/lang/String;

    .line 25
    .line 26
    const-wide/16 v0, 0x4

    .line 27
    .line 28
    iput-wide v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->d:J

    .line 29
    .line 30
    const/4 v0, -0x1

    .line 31
    iput v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->n:I

    .line 32
    .line 33
    new-instance v0, Ljava/util/Timer;

    .line 34
    .line 35
    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    .line 36
    .line 37
    .line 38
    iput-object v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->o:Ljava/util/Timer;

    .line 39
    .line 40
    return-void
.end method

.method static bridge synthetic a(Lcom/mediatek/duraspeed/manager/DuraSpeedService;)Landroid/content/Context;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->e:Landroid/content/Context;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic b(Lcom/mediatek/duraspeed/manager/DuraSpeedService;)Lcom/mediatek/duraspeed/monitor/a;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->i:Lcom/mediatek/duraspeed/monitor/a;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic c(Lcom/mediatek/duraspeed/manager/DuraSpeedService;)Lcom/mediatek/duraspeed/manager/c;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->k:Lcom/mediatek/duraspeed/manager/c;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic d(Lcom/mediatek/duraspeed/manager/DuraSpeedService;)Lcom/mediatek/duraspeed/monitor/c;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->j:Lcom/mediatek/duraspeed/monitor/c;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic e(Lcom/mediatek/duraspeed/manager/DuraSpeedService;Z)V
    .registers 2

    .line 1
    iput-boolean p1, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->g:Z

    .line 2
    .line 3
    return-void
.end method

.method static bridge synthetic f(Lcom/mediatek/duraspeed/manager/DuraSpeedService;)V
    .registers 1

    .line 1
    invoke-direct {p0}, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->j()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private g(I)Z
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->p:Landroid/content/pm/PackageManager;

    .line 2
    .line 3
    if-nez v0, :cond_c

    .line 4
    .line 5
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->e:Landroid/content/Context;

    .line 6
    .line 7
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    iput-object v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->p:Landroid/content/pm/PackageManager;

    .line 12
    .line 13
    :cond_c
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->p:Landroid/content/pm/PackageManager;

    .line 14
    .line 15
    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    const/4 v0, 0x0

    .line 20
    if-eqz p1, :cond_43

    .line 21
    .line 22
    array-length v1, p1

    .line 23
    if-lez v1, :cond_43

    .line 24
    .line 25
    aget-object p1, p1, v0

    .line 26
    .line 27
    :try_start_1a
    iget-object v1, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->p:Landroid/content/pm/PackageManager;

    .line 28
    .line 29
    invoke-virtual {v1, p1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    .line 30
    .line 31
    .line 32
    move-result-object p1

    .line 33
    iget-object p1, p1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 34
    .line 35
    iget p0, p1, Landroid/content/pm/ApplicationInfo;->flags:I
    :try_end_24
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1a .. :try_end_24} :catch_2e

    .line 36
    .line 37
    and-int/lit8 p1, p0, 0x1

    .line 38
    .line 39
    if-nez p1, :cond_2c

    .line 40
    .line 41
    and-int/lit16 p0, p0, 0x80

    .line 42
    .line 43
    if-eqz p0, :cond_43

    .line 44
    .line 45
    :cond_2c
    const/4 v0, 0x1

    .line 46
    goto :goto_43

    .line 47
    :catch_2e
    move-exception p1

    .line 48
    new-instance v1, Ljava/lang/StringBuilder;

    .line 49
    .line 50
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 51
    .line 52
    .line 53
    const-string v2, "PackageManager.NameNotFoundException"

    .line 54
    .line 55
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    .line 57
    .line 58
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object p1

    .line 65
    invoke-static {p0, p1}, Lcom/mediatek/duraspeed/utils/b;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    :cond_43
    :goto_43
    return v0
.end method

.method public static declared-synchronized getInstance()Lcom/mediatek/duraspeed/manager/DuraSpeedService;
    .registers 2

    .line 1
    const-class v0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    sget-object v1, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->q:Lcom/mediatek/duraspeed/manager/DuraSpeedService;

    .line 5
    .line 6
    if-nez v1, :cond_11

    .line 7
    .line 8
    new-instance v1, Lcom/mediatek/duraspeed/manager/DuraSpeedService;

    .line 9
    .line 10
    invoke-direct {v1}, Lcom/mediatek/duraspeed/manager/DuraSpeedService;-><init>()V

    .line 11
    .line 12
    .line 13
    sput-object v1, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->q:Lcom/mediatek/duraspeed/manager/DuraSpeedService;

    .line 14
    .line 15
    goto :goto_11

    .line 16
    :catchall_f
    move-exception v1

    .line 17
    goto :goto_15

    .line 18
    :cond_11
    :goto_11
    sget-object v1, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->q:Lcom/mediatek/duraspeed/manager/DuraSpeedService;
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_f

    .line 19
    .line 20
    monitor-exit v0

    .line 21
    return-object v1

    .line 22
    :goto_15
    monitor-exit v0

    .line 23
    throw v1
.end method

.method private h()V
    .registers 2

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->o:Ljava/util/Timer;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 4
    .line 5
    .line 6
    invoke-direct {p0}, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->i()V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method private i()V
    .registers 7

    .line 1
    new-instance v0, Ljava/util/Timer;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    .line 4
    .line 5
    .line 6
    iput-object v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->o:Ljava/util/Timer;

    .line 7
    .line 8
    new-instance v1, Lcom/mediatek/duraspeed/manager/DuraSpeedService$a;

    .line 9
    .line 10
    invoke-direct {v1, p0}, Lcom/mediatek/duraspeed/manager/DuraSpeedService$a;-><init>(Lcom/mediatek/duraspeed/manager/DuraSpeedService;)V

    .line 11
    .line 12
    .line 13
    sget-wide v4, Lcom/mediatek/duraspeed/utils/c;->w:J

    .line 14
    .line 15
    move-wide v2, v4

    .line 16
    invoke-virtual/range {v0 .. v5}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    .line 17
    .line 18
    .line 19
    return-void
.end method

.method private j()V
    .registers 4

    .line 1
    new-instance v0, Landroid/content/Intent;

    .line 2
    .line 3
    const-string v1, "mediatek.intent.action.ACTION_SEND_RESTRICT_NOTIFICATION"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    const/high16 v1, 0x1000000

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 11
    .line 12
    .line 13
    iget-object v1, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->e:Landroid/content/Context;

    .line 14
    .line 15
    new-instance v2, Landroid/os/UserHandle;

    .line 16
    .line 17
    iget p0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->m:I

    .line 18
    .line 19
    invoke-direct {v2, p0}, Landroid/os/UserHandle;-><init>(I)V

    .line 20
    .line 21
    .line 22
    const-string p0, "com.mediatek.duraspeed.START_DURASPEED_APP"

    .line 23
    .line 24
    invoke-virtual {v1, v0, v2, p0}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    return-void
.end method


# virtual methods
.method protected dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 15

    .line 1
    iget-object v2, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->e:Landroid/content/Context;

    const-string v3, "android.permission.DUMP"

    invoke-virtual {v2, v3}, Landroid/content/Context;->checkCallingPermission(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_37

    .line 2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Permission Denial: can\'t dump duraspeed from pid = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", uid = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " without permission "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 4
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    .line 5
    :cond_37
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v9

    if-eqz p3, :cond_1bc

    .line 6
    :try_start_3d
    array-length v2, p3

    if-lez v2, :cond_1bc

    const/4 v2, 0x0

    .line 7
    aget-object v3, p3, v2

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v4
    :try_end_47
    .catchall {:try_start_3d .. :try_end_47} :catchall_5c

    const-string v5, "enable_print_cpu_loading"

    const-string v7, "enable_blacklist"

    const/4 v8, 0x1

    sparse-switch v4, :sswitch_data_1c8

    goto/16 :goto_b6

    :sswitch_51
    :try_start_51
    const-string v4, "dump_app_switch_debug_log"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b6

    const/16 v3, 0x8

    goto :goto_b7

    :catchall_5c
    move-exception v0

    goto/16 :goto_1c3

    :sswitch_5f
    invoke-virtual {v3, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b6

    const/4 v3, 0x4

    goto :goto_b7

    :sswitch_67
    invoke-virtual {v3, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b6

    const/16 v3, 0x9

    goto :goto_b7

    :sswitch_70
    const-string v4, "notificationdelaytime"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b6

    const/4 v3, 0x6

    goto :goto_b7

    :sswitch_7a
    const-string v4, "enable_app_switch_debug"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b6

    const/4 v3, 0x7

    goto :goto_b7

    :sswitch_84
    const-string v4, "suppress_list"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b6

    const/4 v3, 0x5

    goto :goto_b7

    :sswitch_8e
    const-string v4, "launchcount"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b6

    const/4 v3, 0x3

    goto :goto_b7

    :sswitch_98
    const-string v4, "status"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b6

    move v3, v2

    goto :goto_b7

    :sswitch_a2
    const-string v4, "trigger"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b6

    const/4 v3, 0x2

    goto :goto_b7

    :sswitch_ac
    const-string v4, "config"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_b2
    .catchall {:try_start_51 .. :try_end_b2} :catchall_5c

    if-eqz v3, :cond_b6

    move v3, v8

    goto :goto_b7

    :cond_b6
    :goto_b6
    const/4 v3, -0x1

    :goto_b7
    const-string v4, "Argument required!"

    packed-switch v3, :pswitch_data_1f2

    .line 8
    :try_start_bc
    new-instance v1, Lcom/mediatek/duraspeed/utils/a;

    iget-object v2, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->e:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/mediatek/duraspeed/utils/a;-><init>(Landroid/content/Context;)V

    new-instance v8, Landroid/os/ResultReceiver;

    const/4 v2, 0x0

    invoke-direct {v8, v2}, Landroid/os/ResultReceiver;-><init>(Landroid/os/Handler;)V

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    move-object v4, p1

    move-object v6, p3

    invoke-virtual/range {v1 .. v8}, Landroid/os/ShellCommand;->exec(Landroid/os/Binder;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;Landroid/os/ShellCallback;Landroid/os/ResultReceiver;)I

    goto/16 :goto_1bf

    .line 9
    :pswitch_d4
    aget-object v3, p3, v8

    invoke-static {v3}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_ee

    .line 10
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->e:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v0, v5, v8}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 11
    const-string v0, "enable print cpu loading"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 12
    sput-boolean v8, Lcom/mediatek/duraspeed/utils/c;->K:Z

    goto/16 :goto_1bf

    .line 13
    :cond_ee
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->e:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v0, v5, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 14
    const-string v0, "disable print cpu loading"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 15
    sput-boolean v2, Lcom/mediatek/duraspeed/utils/c;->K:Z

    goto/16 :goto_1bf

    .line 16
    :pswitch_100
    invoke-static {}, Lcom/mediatek/duraspeed/manager/g;->b()Lcom/mediatek/duraspeed/manager/g;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/mediatek/duraspeed/manager/g;->j(Ljava/io/PrintWriter;)V

    .line 17
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cpu count:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v2, Lcom/mediatek/duraspeed/utils/c;->H:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", memory count:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v2, Lcom/mediatek/duraspeed/utils/c;->I:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto/16 :goto_1bf

    .line 18
    :pswitch_129
    aget-object v0, p3, v8

    if-eqz v0, :cond_149

    .line 19
    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 20
    sput-boolean v0, Lcom/mediatek/duraspeed/utils/c;->J:Z

    .line 21
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "set app switch debug "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto/16 :goto_1bf

    .line 22
    :cond_149
    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto/16 :goto_1bf

    .line 23
    :pswitch_14e
    array-length v2, p3

    if-le v2, v8, :cond_16b

    aget-object v2, p3, v8

    if-eqz v2, :cond_16b

    .line 24
    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-ltz v4, :cond_165

    .line 25
    sput-wide v2, Lcom/mediatek/duraspeed/utils/c;->w:J

    .line 26
    invoke-direct {p0}, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->h()V

    goto :goto_1bf

    .line 27
    :cond_165
    const-string v0, "Argument must be equal or greater than 0!"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_1bf

    .line 28
    :cond_16b
    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_1bf

    .line 29
    :pswitch_16f
    invoke-static {p2}, Lcom/mediatek/duraspeed/utils/c;->b(Ljava/io/PrintWriter;)V

    goto :goto_1bf

    .line 30
    :pswitch_173
    aget-object v3, p3, v8

    invoke-static {v3}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_18a

    .line 31
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->e:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v0, v7, v8}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 32
    const-string v0, "enable blacklist success"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_1bf

    .line 33
    :cond_18a
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->e:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v0, v7, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 34
    const-string v0, "disable blacklist success"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_1bf

    .line 35
    :pswitch_199
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->k:Lcom/mediatek/duraspeed/manager/c;

    invoke-virtual {v0, p2}, Lcom/mediatek/duraspeed/manager/c;->b(Ljava/io/PrintWriter;)V

    goto :goto_1bf

    .line 36
    :pswitch_19f
    iget-boolean v2, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->g:Z

    if-eqz v2, :cond_1ac

    .line 37
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->k:Lcom/mediatek/duraspeed/manager/c;

    sget-object v1, Lcom/mediatek/duraspeed/monitor/HealthType;->c:Lcom/mediatek/duraspeed/monitor/HealthType;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/mediatek/duraspeed/manager/c;->k(Lcom/mediatek/duraspeed/monitor/HealthType;F)V

    goto :goto_1bf

    .line 38
    :cond_1ac
    const-string v0, "DuraSpeed is disabled!"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_1bf

    .line 39
    :pswitch_1b2
    invoke-static {p2}, Lcom/mediatek/duraspeed/utils/c;->a(Ljava/io/PrintWriter;)V

    goto :goto_1bf

    .line 40
    :pswitch_1b6
    iget-boolean v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->g:Z

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Z)V

    goto :goto_1bf

    .line 41
    :cond_1bc
    invoke-static {p2}, Lcom/mediatek/duraspeed/utils/a;->a(Ljava/io/PrintWriter;)V
    :try_end_1bf
    .catchall {:try_start_bc .. :try_end_1bf} :catchall_5c

    .line 42
    :goto_1bf
    invoke-static {v9, v10}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :goto_1c3
    invoke-static {v9, v10}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 43
    throw v0

    nop

    :sswitch_data_1c8
    .sparse-switch
        -0x50c07cbe -> :sswitch_ac
        -0x3f2caa48 -> :sswitch_a2
        -0x3532300e -> :sswitch_98
        -0xd807ac4 -> :sswitch_8e
        0x3ca3abe8 -> :sswitch_84
        0x3efc3a22 -> :sswitch_7a
        0x4d61e245 -> :sswitch_70
        0x541f2b57 -> :sswitch_67
        0x71e78161 -> :sswitch_5f
        0x7e9cf7d6 -> :sswitch_51
    .end sparse-switch

    :pswitch_data_1f2
    .packed-switch 0x0
        :pswitch_1b6
        :pswitch_1b2
        :pswitch_19f
        :pswitch_199
        :pswitch_173
        :pswitch_16f
        :pswitch_14e
        :pswitch_129
        :pswitch_100
        :pswitch_d4
    .end packed-switch
.end method

.method public getPlatformWhitelist()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    invoke-direct {p0, v0}, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->g(I)Z

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    if-nez p0, :cond_c

    .line 10
    .line 11
    const/4 p0, 0x0

    .line 12
    return-object p0

    .line 13
    :cond_c
    sget-object p0, Lcom/mediatek/duraspeed/utils/c;->n:Ljava/util/List;

    .line 14
    .line 15
    return-object p0
.end method

.method public getRestrictList()Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    invoke-direct {p0, v0}, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->g(I)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-nez v0, :cond_c

    .line 10
    .line 11
    const/4 p0, 0x0

    .line 12
    return-object p0

    .line 13
    :cond_c
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->e:Landroid/content/Context;

    .line 14
    .line 15
    invoke-static {p0}, Lb/b;->c(Landroid/content/Context;)Lb/b;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    invoke-virtual {p0}, Lb/b;->f()Ljava/util/List;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    new-instance v0, Ljava/util/ArrayList;

    .line 24
    .line 25
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 26
    .line 27
    .line 28
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    :goto_1f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 33
    .line 34
    .line 35
    move-result v1

    .line 36
    if-eqz v1, :cond_63

    .line 37
    .line 38
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object v1

    .line 42
    check-cast v1, Lb/a;

    .line 43
    .line 44
    new-instance v2, Ljava/lang/StringBuilder;

    .line 45
    .line 46
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 47
    .line 48
    .line 49
    invoke-virtual {v1}, Lb/a;->b()Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v3

    .line 53
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 54
    .line 55
    .line 56
    const-string v3, "&&"

    .line 57
    .line 58
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    invoke-virtual {v1}, Lb/a;->a()I

    .line 62
    .line 63
    .line 64
    move-result v4

    .line 65
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 66
    .line 67
    .line 68
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 69
    .line 70
    .line 71
    invoke-virtual {v1}, Lb/a;->d()J

    .line 72
    .line 73
    .line 74
    move-result-wide v4

    .line 75
    invoke-static {v4, v5}, Lb/c;->a(J)Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object v4

    .line 79
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 80
    .line 81
    .line 82
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    .line 84
    .line 85
    invoke-virtual {v1}, Lb/a;->c()Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object v1

    .line 89
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    .line 91
    .line 92
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    move-result-object v1

    .line 96
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 97
    .line 98
    .line 99
    goto :goto_1f

    .line 100
    :cond_63
    return-object v0
.end method

.method public handleMemoryKillSupress(II)V
    .registers 5

    .line 1
    iput p1, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->n:I

    .line 2
    .line 3
    new-instance v0, Ljava/lang/StringBuilder;

    .line 4
    .line 5
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 6
    .line 7
    .line 8
    const-string v1, "handleMemoryKillSupress, pid: "

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 14
    .line 15
    .line 16
    const-string p1, ", killReason: "

    .line 17
    .line 18
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    const/4 p2, 0x1

    .line 29
    invoke-static {p0, p2, p1}, Lcom/mediatek/duraspeed/utils/b;->a(Ljava/lang/Object;ZLjava/lang/String;)V

    .line 30
    .line 31
    .line 32
    return-void
.end method

.method public isDuraSpeedEnabled()Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->g:Z

    .line 2
    .line 3
    return p0
.end method

.method public onActivityIdle(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 1
    iget-boolean v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->g:Z

    .line 2
    .line 3
    if-eqz v0, :cond_d

    .line 4
    .line 5
    iget-boolean v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->f:Z

    .line 6
    .line 7
    if-eqz v0, :cond_d

    .line 8
    .line 9
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->k:Lcom/mediatek/duraspeed/manager/c;

    .line 10
    .line 11
    invoke-virtual {p0, p1, p2}, Lcom/mediatek/duraspeed/manager/c;->r(Landroid/content/Context;Landroid/content/Intent;)V

    .line 12
    .line 13
    .line 14
    :cond_d
    return-void
.end method

.method public onAppProcessDied(Lcom/android/server/am/ProcessRecord;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 1
    iget v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->n:I

    .line 2
    .line 3
    iget v1, p1, Lcom/android/server/am/ProcessRecord;->mPid:I

    .line 4
    .line 5
    if-ne v0, v1, :cond_34

    .line 6
    .line 7
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->k:Lcom/mediatek/duraspeed/manager/c;

    .line 8
    .line 9
    iget-object v1, p1, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    .line 10
    .line 11
    invoke-virtual {v0, v1, p2, p3}, Lcom/mediatek/duraspeed/manager/c;->s(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    new-instance v0, Ljava/lang/StringBuilder;

    .line 15
    .line 16
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 17
    .line 18
    .line 19
    const-string v1, "onAppProcessDied, packageName: "

    .line 20
    .line 21
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    const-string p2, ", pid: "

    .line 28
    .line 29
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    .line 31
    .line 32
    iget p1, p1, Lcom/android/server/am/ProcessRecord;->mPid:I

    .line 33
    .line 34
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 35
    .line 36
    .line 37
    const-string p1, ", reason: "

    .line 38
    .line 39
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 40
    .line 41
    .line 42
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 43
    .line 44
    .line 45
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object p1

    .line 49
    const/4 p2, 0x1

    .line 50
    invoke-static {p0, p2, p1}, Lcom/mediatek/duraspeed/utils/b;->a(Ljava/lang/Object;ZLjava/lang/String;)V

    .line 51
    .line 52
    .line 53
    :cond_34
    return-void
.end method

.method public onBeforeActivitySwitch(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;ZI)V
    .registers 12

    .line 1
    iget-object v1, p1, Lcom/android/server/wm/ActivityRecord;->packageName:Ljava/lang/String;

    .line 2
    iget-object v3, p2, Lcom/android/server/wm/ActivityRecord;->packageName:Ljava/lang/String;

    .line 3
    sget-boolean p3, Lcom/mediatek/duraspeed/utils/c;->B:Z

    if-eqz p3, :cond_1f

    invoke-static {}, Lcom/mediatek/duraspeed/utils/c;->t()Z

    move-result p3

    if-eqz p3, :cond_1f

    sget-boolean p3, Lcom/mediatek/duraspeed/utils/c;->G:Z

    if-eqz p3, :cond_1f

    .line 4
    const-string p3, "com.google.android.setupwizard"

    invoke-virtual {p3, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1f

    .line 5
    iget-object p3, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->k:Lcom/mediatek/duraspeed/manager/c;

    invoke-virtual {p3}, Lcom/mediatek/duraspeed/manager/c;->E()V

    :cond_1f
    if-eqz v1, :cond_28

    .line 6
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_28

    return-void

    .line 7
    :cond_28
    sget-object p3, Lcom/mediatek/duraspeed/utils/c;->M:Ljava/lang/String;

    if-eqz p3, :cond_33

    .line 8
    invoke-virtual {p3, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_33

    return-void

    .line 9
    :cond_33
    iget-boolean p3, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->f:Z

    if-eqz p3, :cond_5a

    .line 10
    invoke-static {v3}, Lcom/mediatek/duraspeed/utils/c;->C(Ljava/lang/String;)V

    .line 11
    iget-object p1, p1, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    iget-object p1, p1, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    const/4 p3, 0x0

    if-eqz p1, :cond_45

    .line 12
    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->processName:Ljava/lang/String;

    move-object v2, p1

    goto :goto_46

    :cond_45
    move-object v2, p3

    .line 13
    :goto_46
    iget-object p1, p2, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    iget-object p1, p1, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz p1, :cond_50

    .line 14
    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->processName:Ljava/lang/String;

    move-object v4, p1

    goto :goto_51

    :cond_50
    move-object v4, p3

    .line 15
    :goto_51
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->k:Lcom/mediatek/duraspeed/manager/c;

    iget v5, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->m:I

    iget-boolean v6, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->g:Z

    invoke-virtual/range {v0 .. v6}, Lcom/mediatek/duraspeed/manager/c;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)V

    :cond_5a
    return-void
.end method

.method public onBootCompleted()V
    .registers 3

    .line 1
    const-string v0, "onBootCompleted"

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-static {p0, v1, v0}, Lcom/mediatek/duraspeed/utils/b;->a(Ljava/lang/Object;ZLjava/lang/String;)V

    .line 5
    .line 6
    .line 7
    iput-boolean v1, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->f:Z

    .line 8
    .line 9
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->i:Lcom/mediatek/duraspeed/monitor/a;

    .line 10
    .line 11
    invoke-virtual {v0}, Lcom/mediatek/duraspeed/monitor/a;->d()V

    .line 12
    .line 13
    .line 14
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->k:Lcom/mediatek/duraspeed/manager/c;

    .line 15
    .line 16
    invoke-virtual {v0}, Lcom/mediatek/duraspeed/manager/c;->u()V

    .line 17
    .line 18
    .line 19
    invoke-direct {p0}, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->i()V

    .line 20
    .line 21
    .line 22
    return-void
.end method

.method public onLowMemoryHint(F)V
    .registers 3

    .line 1
    iget-boolean v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->g:Z

    .line 2
    .line 3
    if-eqz v0, :cond_d

    .line 4
    .line 5
    iget-boolean v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->f:Z

    .line 6
    .line 7
    if-eqz v0, :cond_d

    .line 8
    .line 9
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->k:Lcom/mediatek/duraspeed/manager/c;

    .line 10
    .line 11
    invoke-virtual {p0, p1}, Lcom/mediatek/duraspeed/manager/c;->w(F)V

    .line 12
    .line 13
    .line 14
    :cond_d
    return-void
.end method

.method public onPoorHealth(Lcom/mediatek/duraspeed/monitor/HealthType;F)V
    .registers 4

    .line 1
    iget-boolean v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->g:Z

    .line 2
    .line 3
    if-eqz v0, :cond_d

    .line 4
    .line 5
    iget-boolean v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->f:Z

    .line 6
    .line 7
    if-eqz v0, :cond_d

    .line 8
    .line 9
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->k:Lcom/mediatek/duraspeed/manager/c;

    .line 10
    .line 11
    invoke-virtual {p0, p1, p2}, Lcom/mediatek/duraspeed/manager/c;->x(Lcom/mediatek/duraspeed/monitor/HealthType;F)V

    .line 12
    .line 13
    .line 14
    :cond_d
    return-void
.end method

.method public onShutdown()V
    .registers 2

    .line 1
    iget-boolean v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->g:Z

    .line 2
    .line 3
    if-eqz v0, :cond_d

    .line 4
    .line 5
    iget-boolean v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->f:Z

    .line 6
    .line 7
    if-eqz v0, :cond_d

    .line 8
    .line 9
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->k:Lcom/mediatek/duraspeed/manager/c;

    .line 10
    .line 11
    invoke-virtual {p0}, Lcom/mediatek/duraspeed/manager/c;->A()V

    .line 12
    .line 13
    .line 14
    :cond_d
    return-void
.end method

.method public onSystemReady()V
    .registers 8

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->l:Lcom/mediatek/duraspeed/manager/f;

    .line 2
    .line 3
    invoke-virtual {v0, v0}, Lcom/mediatek/duraspeed/manager/f;->a(Landroid/content/BroadcastReceiver;)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->e:Landroid/content/Context;

    .line 7
    .line 8
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    const-string v1, "setting.duraspeed.enabled"

    .line 13
    .line 14
    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    new-instance v3, Lcom/mediatek/duraspeed/manager/DuraSpeedService$b;

    .line 19
    .line 20
    iget-object v4, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->k:Lcom/mediatek/duraspeed/manager/c;

    .line 21
    .line 22
    invoke-direct {v3, p0, v4}, Lcom/mediatek/duraspeed/manager/DuraSpeedService$b;-><init>(Lcom/mediatek/duraspeed/manager/DuraSpeedService;Landroid/os/Handler;)V

    .line 23
    .line 24
    .line 25
    const/4 v4, 0x0

    .line 26
    invoke-virtual {v0, v2, v4, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 27
    .line 28
    .line 29
    sget-boolean v0, Lcom/mediatek/duraspeed/utils/c;->B:Z

    .line 30
    .line 31
    const/4 v2, 0x1

    .line 32
    if-eqz v0, :cond_39

    .line 33
    .line 34
    invoke-static {}, Lcom/mediatek/duraspeed/utils/c;->t()Z

    .line 35
    .line 36
    .line 37
    move-result v0

    .line 38
    if-eqz v0, :cond_39

    .line 39
    .line 40
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->e:Landroid/content/Context;

    .line 41
    .line 42
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    sget-boolean v3, Lcom/mediatek/duraspeed/utils/c;->G:Z

    .line 47
    .line 48
    const-string v5, "enable_blacklist"

    .line 49
    .line 50
    invoke-static {v0, v5, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    .line 51
    .line 52
    .line 53
    move-result v0

    .line 54
    if-ne v0, v2, :cond_39

    .line 55
    .line 56
    move v0, v2

    .line 57
    goto :goto_3a

    .line 58
    :cond_39
    move v0, v4

    .line 59
    :goto_3a
    sput-boolean v0, Lcom/mediatek/duraspeed/utils/c;->G:Z

    .line 60
    .line 61
    iget-object v3, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->e:Landroid/content/Context;

    .line 62
    .line 63
    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 64
    .line 65
    .line 66
    move-result-object v3

    .line 67
    sget-boolean v5, Lcom/mediatek/duraspeed/utils/c;->K:Z

    .line 68
    .line 69
    const-string v6, "enable_print_cpu_loading"

    .line 70
    .line 71
    invoke-static {v3, v6, v5}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    .line 72
    .line 73
    .line 74
    move-result v3

    .line 75
    if-ne v3, v2, :cond_4e

    .line 76
    .line 77
    move v3, v2

    .line 78
    goto :goto_4f

    .line 79
    :cond_4e
    move v3, v4

    .line 80
    :goto_4f
    sput-boolean v3, Lcom/mediatek/duraspeed/utils/c;->K:Z

    .line 81
    .line 82
    iget-object v3, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->e:Landroid/content/Context;

    .line 83
    .line 84
    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 85
    .line 86
    .line 87
    move-result-object v3

    .line 88
    sget v5, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->s:I

    .line 89
    .line 90
    invoke-static {v3, v1, v5, v4}, Landroid/provider/Settings$System;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    .line 91
    .line 92
    .line 93
    move-result v1

    .line 94
    if-ne v1, v2, :cond_60

    .line 95
    .line 96
    move v4, v2

    .line 97
    :cond_60
    iget-object v1, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->k:Lcom/mediatek/duraspeed/manager/c;

    .line 98
    .line 99
    invoke-virtual {v1, v4}, Lcom/mediatek/duraspeed/manager/c;->B(Z)V

    .line 100
    .line 101
    .line 102
    new-instance v1, Ljava/lang/StringBuilder;

    .line 103
    .line 104
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 105
    .line 106
    .line 107
    const-string v3, "onSystemReady, enableSuppressBlacklist:"

    .line 108
    .line 109
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 110
    .line 111
    .line 112
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 113
    .line 114
    .line 115
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 116
    .line 117
    .line 118
    move-result-object v0

    .line 119
    invoke-static {p0, v2, v0}, Lcom/mediatek/duraspeed/utils/b;->a(Ljava/lang/Object;ZLjava/lang/String;)V

    .line 120
    .line 121
    .line 122
    return-void
.end method

.method public onTimeChanged()V
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->k:Lcom/mediatek/duraspeed/manager/c;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/mediatek/duraspeed/manager/c;->C()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public onUserSwitched(I)V
    .registers 6

    .line 1
    iput p1, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->m:I

    .line 2
    .line 3
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->e:Landroid/content/Context;

    .line 4
    .line 5
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    const-string v1, "setting.duraspeed.enabled"

    .line 10
    .line 11
    sget v2, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->s:I

    .line 12
    .line 13
    invoke-static {v0, v1, v2, p1}, Landroid/provider/Settings$System;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    const/4 v1, 0x1

    .line 18
    if-ne v0, v1, :cond_15

    .line 19
    .line 20
    move v0, v1

    .line 21
    goto :goto_16

    .line 22
    :cond_15
    const/4 v0, 0x0

    .line 23
    :goto_16
    if-eqz v0, :cond_23

    .line 24
    .line 25
    iget-object v2, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->i:Lcom/mediatek/duraspeed/monitor/a;

    .line 26
    .line 27
    invoke-virtual {v2}, Lcom/mediatek/duraspeed/monitor/a;->e()V

    .line 28
    .line 29
    .line 30
    iget-object v2, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->j:Lcom/mediatek/duraspeed/monitor/c;

    .line 31
    .line 32
    invoke-virtual {v2}, Lcom/mediatek/duraspeed/monitor/c;->f()V

    .line 33
    .line 34
    .line 35
    goto :goto_2d

    .line 36
    :cond_23
    iget-object v2, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->i:Lcom/mediatek/duraspeed/monitor/a;

    .line 37
    .line 38
    invoke-virtual {v2}, Lcom/mediatek/duraspeed/monitor/a;->f()V

    .line 39
    .line 40
    .line 41
    iget-object v2, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->j:Lcom/mediatek/duraspeed/monitor/c;

    .line 42
    .line 43
    invoke-virtual {v2}, Lcom/mediatek/duraspeed/monitor/c;->g()V

    .line 44
    .line 45
    .line 46
    :goto_2d
    iget-boolean v2, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->g:Z

    .line 47
    .line 48
    if-eq v2, v0, :cond_38

    .line 49
    .line 50
    iput-boolean v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->g:Z

    .line 51
    .line 52
    iget-object v2, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->k:Lcom/mediatek/duraspeed/manager/c;

    .line 53
    .line 54
    invoke-virtual {v2, v0}, Lcom/mediatek/duraspeed/manager/c;->v(Z)V

    .line 55
    .line 56
    .line 57
    :cond_38
    new-instance v0, Landroid/content/Intent;

    .line 58
    .line 59
    const-string v2, "mediatek.intent.action.ACTION_START_DURASPEED_APP"

    .line 60
    .line 61
    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    const/high16 v2, 0x1000000

    .line 65
    .line 66
    invoke-virtual {v0, v2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 67
    .line 68
    .line 69
    iget-object v2, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->e:Landroid/content/Context;

    .line 70
    .line 71
    new-instance v3, Landroid/os/UserHandle;

    .line 72
    .line 73
    invoke-direct {v3, p1}, Landroid/os/UserHandle;-><init>(I)V

    .line 74
    .line 75
    .line 76
    const-string p1, "com.mediatek.duraspeed.START_DURASPEED_APP"

    .line 77
    .line 78
    invoke-virtual {v2, v0, v3, p1}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;)V

    .line 79
    .line 80
    .line 81
    new-instance p1, Ljava/lang/StringBuilder;

    .line 82
    .line 83
    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 84
    .line 85
    .line 86
    const-string v0, "onUserSwitched, mDuraSpeedEnabled:"

    .line 87
    .line 88
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    .line 90
    .line 91
    iget-boolean v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->g:Z

    .line 92
    .line 93
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 94
    .line 95
    .line 96
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object p1

    .line 100
    invoke-static {p0, v1, p1}, Lcom/mediatek/duraspeed/utils/b;->a(Ljava/lang/Object;ZLjava/lang/String;)V

    .line 101
    .line 102
    .line 103
    return-void
.end method

.method public onWakefulnessChanged(I)V
    .registers 3

    .line 1
    iget-boolean v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->g:Z

    .line 2
    .line 3
    if-eqz v0, :cond_19

    .line 4
    .line 5
    iget-boolean v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->f:Z

    .line 6
    .line 7
    if-eqz v0, :cond_19

    .line 8
    .line 9
    if-eqz p1, :cond_14

    .line 10
    .line 11
    const/4 v0, 0x1

    .line 12
    if-eq p1, v0, :cond_e

    .line 13
    .line 14
    goto :goto_19

    .line 15
    :cond_e
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->k:Lcom/mediatek/duraspeed/manager/c;

    .line 16
    .line 17
    invoke-virtual {p0}, Lcom/mediatek/duraspeed/manager/c;->z()V

    .line 18
    .line 19
    .line 20
    goto :goto_19

    .line 21
    :cond_14
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->k:Lcom/mediatek/duraspeed/manager/c;

    .line 22
    .line 23
    invoke-virtual {p0}, Lcom/mediatek/duraspeed/manager/c;->y()V

    .line 24
    .line 25
    .line 26
    :cond_19
    :goto_19
    return-void
.end method

.method public setAppWhitelist(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    invoke-direct {p0, v0}, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->g(I)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-nez v0, :cond_b

    .line 10
    .line 11
    return-void

    .line 12
    :cond_b
    sput-object p1, Lcom/mediatek/duraspeed/utils/c;->o:Ljava/util/List;

    .line 13
    .line 14
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    :goto_11
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 19
    .line 20
    .line 21
    move-result v0

    .line 22
    if-eqz v0, :cond_63

    .line 23
    .line 24
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    check-cast v0, Ljava/lang/String;

    .line 29
    .line 30
    new-instance v1, Ljava/lang/StringBuilder;

    .line 31
    .line 32
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 33
    .line 34
    .line 35
    const-string v2, "setAppWhitelist, appWhitelist, packageName: "

    .line 36
    .line 37
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v1

    .line 47
    const/4 v2, 0x1

    .line 48
    invoke-static {p0, v2, v1}, Lcom/mediatek/duraspeed/utils/b;->a(Ljava/lang/Object;ZLjava/lang/String;)V

    .line 49
    .line 50
    .line 51
    iget-object v1, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->e:Landroid/content/Context;

    .line 52
    .line 53
    invoke-static {v1}, Lb/b;->c(Landroid/content/Context;)Lb/b;

    .line 54
    .line 55
    .line 56
    move-result-object v1

    .line 57
    invoke-virtual {v1, v0}, Lb/b;->g(Ljava/lang/String;)Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v1

    .line 61
    if-eqz v1, :cond_50

    .line 62
    .line 63
    const-string v2, "1"

    .line 64
    .line 65
    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 66
    .line 67
    .line 68
    move-result v1

    .line 69
    if-eqz v1, :cond_50

    .line 70
    .line 71
    iget-object v1, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->e:Landroid/content/Context;

    .line 72
    .line 73
    invoke-static {v1}, Lb/c;->b(Landroid/content/Context;)Lb/c;

    .line 74
    .line 75
    .line 76
    move-result-object v1

    .line 77
    const/4 v2, 0x0

    .line 78
    invoke-virtual {v1, v0, v2}, Lb/c;->g(Ljava/lang/String;I)V

    .line 79
    .line 80
    .line 81
    :cond_50
    iget-object v1, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->k:Lcom/mediatek/duraspeed/manager/c;

    .line 82
    .line 83
    invoke-virtual {v1, v0}, Lcom/mediatek/duraspeed/manager/c;->F(Ljava/lang/String;)V

    .line 84
    .line 85
    .line 86
    iget-object v1, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->e:Landroid/content/Context;

    .line 87
    .line 88
    invoke-static {v1}, Lb/b;->c(Landroid/content/Context;)Lb/b;

    .line 89
    .line 90
    .line 91
    move-result-object v1

    .line 92
    const-string v2, "unrestricted"

    .line 93
    .line 94
    const-string v3, "0"

    .line 95
    .line 96
    invoke-virtual {v1, v0, v2, v3}, Lb/b;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    .line 98
    .line 99
    goto :goto_11

    .line 100
    :cond_63
    return-void
.end method

.method public startDuraSpeedService(Landroid/content/Context;)V
    .registers 6

    .line 1
    new-instance v0, Lcom/mediatek/common/jpe/A;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/mediatek/common/jpe/A;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0}, Lcom/mediatek/common/jpe/A;->A()V

    .line 7
    .line 8
    .line 9
    iput-object p1, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->e:Landroid/content/Context;

    .line 10
    .line 11
    const/4 v0, 0x0

    .line 12
    iput-boolean v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->f:Z

    .line 13
    .line 14
    iput-boolean v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->g:Z

    .line 15
    .line 16
    new-instance v0, Landroid/os/HandlerThread;

    .line 17
    .line 18
    const-string v1, "DSEventThread"

    .line 19
    .line 20
    const/16 v2, 0xa

    .line 21
    .line 22
    invoke-direct {v0, v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    .line 23
    .line 24
    .line 25
    iput-object v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->h:Landroid/os/HandlerThread;

    .line 26
    .line 27
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 28
    .line 29
    .line 30
    new-instance v0, Lcom/mediatek/duraspeed/monitor/a;

    .line 31
    .line 32
    invoke-direct {v0, p0}, Lcom/mediatek/duraspeed/monitor/a;-><init>(Lcom/mediatek/duraspeed/monitor/IHealthCallback;)V

    .line 33
    .line 34
    .line 35
    iput-object v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->i:Lcom/mediatek/duraspeed/monitor/a;

    .line 36
    .line 37
    new-instance v0, Lcom/mediatek/duraspeed/monitor/c;

    .line 38
    .line 39
    invoke-direct {v0, p1, p0}, Lcom/mediatek/duraspeed/monitor/c;-><init>(Landroid/content/Context;Lcom/mediatek/duraspeed/monitor/IHealthCallback;)V

    .line 40
    .line 41
    .line 42
    iput-object v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->j:Lcom/mediatek/duraspeed/monitor/c;

    .line 43
    .line 44
    new-instance v0, Lcom/mediatek/duraspeed/manager/c;

    .line 45
    .line 46
    iget-object v1, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->h:Landroid/os/HandlerThread;

    .line 47
    .line 48
    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    .line 49
    .line 50
    .line 51
    move-result-object v1

    .line 52
    iget-object v2, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->h:Landroid/os/HandlerThread;

    .line 53
    .line 54
    iget-object v3, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->j:Lcom/mediatek/duraspeed/monitor/c;

    .line 55
    .line 56
    invoke-direct {v0, p1, v1, v2, v3}, Lcom/mediatek/duraspeed/manager/c;-><init>(Landroid/content/Context;Landroid/os/Looper;Landroid/os/HandlerThread;Lcom/mediatek/duraspeed/monitor/c;)V

    .line 57
    .line 58
    .line 59
    iput-object v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->k:Lcom/mediatek/duraspeed/manager/c;

    .line 60
    .line 61
    new-instance v0, Lcom/mediatek/duraspeed/manager/f;

    .line 62
    .line 63
    invoke-direct {v0, p1, p0}, Lcom/mediatek/duraspeed/manager/f;-><init>(Landroid/content/Context;Lcom/mediatek/duraspeed/manager/DuraSpeedService;)V

    .line 64
    .line 65
    .line 66
    iput-object v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->l:Lcom/mediatek/duraspeed/manager/f;

    .line 67
    .line 68
    iget-boolean p1, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->a:Z

    .line 69
    .line 70
    if-eqz p1, :cond_4e

    .line 71
    .line 72
    invoke-static {}, Lcom/mediatek/duraspeed/manager/d;->c()Lcom/mediatek/duraspeed/manager/d;

    .line 73
    .line 74
    .line 75
    move-result-object p1

    .line 76
    invoke-virtual {p1, p0}, Lcom/mediatek/duraspeed/manager/d;->d(Lcom/mediatek/duraspeed/manager/DuraSpeedService;)V

    .line 77
    .line 78
    .line 79
    :cond_4e
    return-void
.end method

.method public triggerMemory(II)V
    .registers 4

    .line 1
    iget-boolean v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->g:Z

    .line 2
    .line 3
    if-eqz v0, :cond_e

    .line 4
    .line 5
    iget-boolean v0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->f:Z

    .line 6
    .line 7
    if-eqz v0, :cond_e

    .line 8
    .line 9
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->j:Lcom/mediatek/duraspeed/monitor/c;

    .line 10
    .line 11
    const/4 v0, 0x1

    .line 12
    invoke-virtual {p0, v0, p2, p1}, Lcom/mediatek/duraspeed/monitor/c;->h(ZII)V

    .line 13
    .line 14
    .line 15
    :cond_e
    return-void
.end method
