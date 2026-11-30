.class public final Lcom/mediatek/boostfwk/utils/TasksUtil;
.super Ljava/lang/Object;
.source "TasksUtil.java"


# static fields
.field public static final blacklist BLINK_WEBVIEW_PROCESS:[Ljava/lang/String;

.field public static final blacklist BLINK_WEBVIEW_RENDER_NAME:Ljava/lang/String; = "CrGpuMain"

.field private static final blacklist CMDLINE_OUT:[I

.field public static final blacklist FLUTTER_CRITICAL_TASKS:Ljava/lang/String; = "1.ui,1.raster,JNISurfacseTextu"

.field public static final blacklist FLUTTER_RENDER_TASK:[Ljava/lang/String;

.field public static final blacklist FLUTTER_RENDER_TASKS:Ljava/lang/String; = "JNISurfaceTextu"

.field public static final blacklist FLUTTER_TASKS:Ljava/lang/String; = "1.ui"

.field private static final blacklist GAME_TASKS:[Ljava/lang/String;

.field public static final blacklist GL_MAP_TASKS:[Ljava/lang/String;

.field private static final blacklist GL_TASKS:[Ljava/lang/String;

.field private static final blacklist STRICT_MODE_DETECT_THREAD_DISK_READ:I = 0x2

.field private static final blacklist TAG:Ljava/lang/String; = "TasksUtil"

.field public static final blacklist WEBVIEW_TASKS:Ljava/lang/String; = "Chrome_InProcGp,Chrome_IOThread,hippy.js,CrGpuMain,AcquireImageThr"

.field public static final blacklist WEB_RENDER_NAME:Ljava/lang/String; = "Chrome_InProcGp"

.field private static final blacklist sAppBrandUI:Ljava/lang/String; = "appbrand"

.field private static final blacklist sFlutterEngineName:Ljava/lang/String; = "flutter_engine"

.field private static final blacklist sRenderThreadName:Ljava/lang/String; = "RenderThread"

.field private static final blacklist sSpecialTaskList:[Ljava/lang/String;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 4

    .line 69
    const/16 v0, 0x1000

    filled-new-array {v0}, [I

    move-result-object v0

    sput-object v0, Lcom/mediatek/boostfwk/utils/TasksUtil;->CMDLINE_OUT:[I

    .line 73
    const-string v0, "Chrome_IOThread"

    const-string v1, "hippy.js"

    const-string v2, "Chrome_InProcGp"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/boostfwk/utils/TasksUtil;->sSpecialTaskList:[Ljava/lang/String;

    .line 76
    const-string v0, "MainThread-UE4"

    const-string v1, "UnityChoreograp"

    const-string v2, "UnityMain"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/boostfwk/utils/TasksUtil;->GAME_TASKS:[Ljava/lang/String;

    .line 77
    const-string v0, "GLThread"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/boostfwk/utils/TasksUtil;->GL_TASKS:[Ljava/lang/String;

    .line 78
    const-string v0, "GNaviMap-GL"

    const-string v1, "Tmcom-MapRender"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/boostfwk/utils/TasksUtil;->GL_MAP_TASKS:[Ljava/lang/String;

    .line 79
    const-string v0, "privileged_process"

    const-string v1, "privilege_process"

    const-string v2, "gpu_process"

    const-string v3, "leged_process_"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/boostfwk/utils/TasksUtil;->BLINK_WEBVIEW_PROCESS:[Ljava/lang/String;

    .line 81
    const-string v0, "JNISurfaceTextu"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/boostfwk/utils/TasksUtil;->FLUTTER_RENDER_TASK:[Ljava/lang/String;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 94
    return-void
.end method

.method public static blacklist containTask(I[Ljava/lang/String;Z)Z
    .registers 16
    .param p0, "pid"    # I
    .param p1, "taskList"    # [Ljava/lang/String;
    .param p2, "contain"    # Z

    .line 332
    const/4 v0, 0x0

    .line 333
    .local v0, "taskCount":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/proc/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/task"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 335
    .local v1, "filePath":Ljava/lang/String;
    const/16 v3, 0x400

    new-array v3, v3, [I

    .line 336
    .local v3, "pids":[I
    invoke-static {v1, v3}, Landroid/os/Process;->getPids(Ljava/lang/String;[I)[I

    move-result-object v3

    .line 338
    const/4 v4, 0x0

    if-nez v3, :cond_26

    .line 339
    return v4

    .line 342
    :cond_26
    array-length v5, v3

    move v6, v4

    :goto_28
    if-ge v6, v5, :cond_83

    aget v7, v3, v6

    .line 343
    .local v7, "tmpPid":I
    if-gez v7, :cond_2f

    .line 344
    goto :goto_83

    .line 346
    :cond_2f
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "/task/"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "/comm"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 347
    invoke-static {v1}, Lcom/mediatek/boostfwk/utils/TasksUtil;->readCmdlineFromProcfs(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 348
    .local v8, "taskName":Ljava/lang/String;
    if-eqz v8, :cond_80

    const-string v9, ""

    invoke-virtual {v8, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_80

    .line 349
    array-length v9, p1

    move v10, v4

    :goto_60
    if-ge v10, v9, :cond_80

    aget-object v11, p1, v10

    .line 350
    .local v11, "spTaskName":Ljava/lang/String;
    if-eqz p2, :cond_70

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_7a

    .line 351
    :cond_70
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_7d

    .line 352
    :cond_7a
    add-int/lit8 v0, v0, 0x1

    .line 353
    goto :goto_80

    .line 349
    .end local v11    # "spTaskName":Ljava/lang/String;
    :cond_7d
    add-int/lit8 v10, v10, 0x1

    goto :goto_60

    .line 342
    .end local v7    # "tmpPid":I
    .end local v8    # "taskName":Ljava/lang/String;
    :cond_80
    :goto_80
    add-int/lit8 v6, v6, 0x1

    goto :goto_28

    .line 359
    :cond_83
    :goto_83
    if-nez v0, :cond_86

    .line 360
    return v4

    .line 362
    :cond_86
    const/4 v2, 0x1

    return v2
.end method

.method private static blacklist containTaskOrNot(Ljava/util/Map;[Ljava/lang/String;Z)Ljava/util/List;
    .registers 13
    .param p1, "taskList"    # [Ljava/lang/String;
    .param p2, "contain"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;[",
            "Ljava/lang/String;",
            "Z)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 307
    .local p0, "threadInfo":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    const/4 v0, 0x0

    if-eqz p0, :cond_5b

    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5b

    if-eqz p1, :cond_5b

    array-length v1, p1

    if-nez v1, :cond_f

    goto :goto_5b

    .line 311
    :cond_f
    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 312
    .local v1, "result":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v2, 0x0

    if-eqz p2, :cond_41

    .line 313
    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    .line 314
    .local v3, "theadNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_21
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_40

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 315
    .local v5, "tName":Ljava/lang/String;
    array-length v6, p1

    move v7, v2

    :goto_2f
    if-ge v7, v6, :cond_3f

    aget-object v8, p1, v7

    .line 316
    .local v8, "taskName":Ljava/lang/String;
    invoke-virtual {v5, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_3c

    .line 317
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 315
    .end local v8    # "taskName":Ljava/lang/String;
    :cond_3c
    add-int/lit8 v7, v7, 0x1

    goto :goto_2f

    .line 320
    .end local v5    # "tName":Ljava/lang/String;
    :cond_3f
    goto :goto_21

    .line 321
    .end local v3    # "theadNames":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    :cond_40
    goto :goto_52

    .line 322
    :cond_41
    array-length v3, p1

    :goto_42
    if-ge v2, v3, :cond_52

    aget-object v4, p1, v2

    .line 323
    .local v4, "taskName":Ljava/lang/String;
    invoke-interface {p0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_4f

    .line 324
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 322
    .end local v4    # "taskName":Ljava/lang/String;
    :cond_4f
    add-int/lit8 v2, v2, 0x1

    goto :goto_42

    .line 328
    :cond_52
    :goto_52
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_59

    goto :goto_5a

    :cond_59
    move-object v0, v1

    :goto_5a
    return-object v0

    .line 309
    .end local v1    # "result":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :cond_5b
    :goto_5b
    return-object v0
.end method

.method public static blacklist findFlutterRenderTidForPid()I
    .registers 16
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 137
    const/4 v0, -0x1

    .line 138
    .local v0, "frTid":I
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    .line 139
    .local v1, "pid":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "/proc/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "/task"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 141
    .local v2, "filePath":Ljava/lang/String;
    const/16 v4, 0x400

    new-array v4, v4, [I

    .line 142
    .local v4, "pids":[I
    invoke-static {v2, v4}, Landroid/os/Process;->getPids(Ljava/lang/String;[I)[I

    move-result-object v4

    .line 144
    if-nez v4, :cond_2a

    .line 145
    const/4 v3, -0x1

    return v3

    .line 148
    :cond_2a
    array-length v5, v4

    const/4 v6, 0x0

    move v7, v6

    :goto_2d
    if-ge v7, v5, :cond_9c

    aget v8, v4, v7

    .line 149
    .local v8, "tmpPid":I
    if-gez v8, :cond_34

    .line 150
    goto :goto_9c

    .line 152
    :cond_34
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "/task/"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "/comm"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 153
    invoke-static {v2}, Lcom/mediatek/boostfwk/utils/TasksUtil;->readCmdlineFromProcfs(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 154
    .local v9, "taskName":Ljava/lang/String;
    if-eqz v9, :cond_96

    const-string v10, ""

    invoke-virtual {v9, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_96

    .line 155
    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    .line 156
    .local v10, "tmp":Ljava/lang/String;
    sget-object v11, Lcom/mediatek/boostfwk/utils/TasksUtil;->FLUTTER_RENDER_TASK:[Ljava/lang/String;

    array-length v12, v11

    move v13, v6

    :goto_6b
    if-ge v13, v12, :cond_96

    aget-object v14, v11, v13

    .line 157
    .local v14, "task":Ljava/lang/String;
    invoke-virtual {v10, v14}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_93

    .line 158
    sget-boolean v11, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v11, :cond_91

    .line 159
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "findFlutterRenderTidForPid tid = "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const-string v12, "TasksUtil"

    invoke-static {v12, v11}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    :cond_91
    move v0, v8

    .line 162
    goto :goto_96

    .line 156
    .end local v14    # "task":Ljava/lang/String;
    :cond_93
    add-int/lit8 v13, v13, 0x1

    goto :goto_6b

    .line 166
    .end local v10    # "tmp":Ljava/lang/String;
    :cond_96
    :goto_96
    if-lez v0, :cond_99

    .line 167
    goto :goto_9c

    .line 148
    .end local v8    # "tmpPid":I
    .end local v9    # "taskName":Ljava/lang/String;
    :cond_99
    add-int/lit8 v7, v7, 0x1

    goto :goto_2d

    .line 170
    :cond_9c
    :goto_9c
    return v0
.end method

.method public static blacklist findProThreadInfo()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Thread;",
            ">;"
        }
    .end annotation

    .line 266
    invoke-static {}, Ljava/lang/Thread;->getAllStackTraces()Ljava/util/Map;

    move-result-object v0

    .line 267
    .local v0, "allThreads":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Thread;[Ljava/lang/StackTraceElement;>;"
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    .line 268
    .local v1, "threads":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Thread;>;"
    return-object v1
.end method

.method public static blacklist findRenderTheadTid(I)I
    .registers 11
    .param p0, "pid"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 103
    const/4 v0, -0x1

    .line 104
    .local v0, "rdTid":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/proc/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/task"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 106
    .local v1, "filePath":Ljava/lang/String;
    const/16 v3, 0x400

    new-array v3, v3, [I

    .line 107
    .local v3, "pids":[I
    invoke-static {v1, v3}, Landroid/os/Process;->getPids(Ljava/lang/String;[I)[I

    move-result-object v3

    .line 109
    if-nez v3, :cond_26

    .line 110
    const/4 v2, -0x1

    return v2

    .line 113
    :cond_26
    array-length v4, v3

    const/4 v5, 0x0

    :goto_28
    if-ge v5, v4, :cond_8d

    aget v6, v3, v5

    .line 114
    .local v6, "tmpPid":I
    if-gez v6, :cond_2f

    .line 115
    goto :goto_8d

    .line 117
    :cond_2f
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "/task/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "/comm"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 118
    invoke-static {v1}, Lcom/mediatek/boostfwk/utils/TasksUtil;->readCmdlineFromProcfs(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 119
    .local v7, "taskName":Ljava/lang/String;
    if-eqz v7, :cond_8a

    const-string v8, ""

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_8a

    .line 120
    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    const-string v9, "RenderThread"

    invoke-virtual {v8, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_8a

    .line 121
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v2

    if-eqz v2, :cond_88

    .line 122
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "renderthread tid = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "TasksUtil"

    invoke-static {v4, v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 124
    :cond_88
    move v0, v6

    .line 125
    goto :goto_8d

    .line 113
    .end local v6    # "tmpPid":I
    .end local v7    # "taskName":Ljava/lang/String;
    :cond_8a
    add-int/lit8 v5, v5, 0x1

    goto :goto_28

    .line 129
    :cond_8d
    :goto_8d
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v2

    if-eqz v2, :cond_b5

    .line 130
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "pid = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "render thread id = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "ScrollIdentify"

    invoke-static {v4, v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 132
    :cond_b5
    return v0
.end method

.method public static blacklist getCurProcThreadNameMap()Ljava/util/Map;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 276
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    .line 277
    .local v0, "pid":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/proc/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/task"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 278
    .local v1, "filePath":Ljava/lang/String;
    const/16 v3, 0x400

    new-array v3, v3, [I

    .line 279
    .local v3, "pids":[I
    invoke-static {v1, v3}, Landroid/os/Process;->getPids(Ljava/lang/String;[I)[I

    move-result-object v3

    .line 280
    new-instance v4, Ljava/util/HashMap;

    const/16 v5, 0x64

    invoke-direct {v4, v5}, Ljava/util/HashMap;-><init>(I)V

    .line 282
    .local v4, "idNMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    if-nez v3, :cond_2f

    .line 283
    return-object v4

    .line 286
    :cond_2f
    array-length v5, v3

    const/4 v6, 0x0

    :goto_31
    if-ge v6, v5, :cond_75

    aget v7, v3, v6

    .line 287
    .local v7, "tmpPid":I
    if-gez v7, :cond_38

    .line 288
    goto :goto_75

    .line 290
    :cond_38
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "/task/"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "/comm"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 291
    invoke-static {v1}, Lcom/mediatek/boostfwk/utils/TasksUtil;->readCmdlineFromProcfs(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 292
    .local v8, "taskName":Ljava/lang/String;
    if-eqz v8, :cond_72

    const-string v9, ""

    invoke-virtual {v8, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_72

    .line 293
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v4, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 286
    .end local v7    # "tmpPid":I
    .end local v8    # "taskName":Ljava/lang/String;
    :cond_72
    add-int/lit8 v6, v6, 0x1

    goto :goto_31

    .line 296
    :cond_75
    :goto_75
    return-object v4
.end method

.method public static blacklist hasCompose(Ljava/lang/ClassLoader;)Z
    .registers 6
    .param p0, "loader"    # Ljava/lang/ClassLoader;

    .line 239
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 240
    return v0

    .line 243
    :cond_4
    :try_start_4
    const-string v1, "androidx.compose.ui.platform.AndroidComposeView"

    invoke-virtual {p0, v1}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 244
    .local v1, "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    sget-boolean v2, Lcom/mediatek/boostfwk/utils/LogUtil;->DEBUG:Z

    if-eqz v2, :cond_30

    .line 245
    const-string v2, "TasksUtil"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "------ hasCompose= "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_30} :catch_34

    .line 247
    :cond_30
    if-eqz v1, :cond_33

    const/4 v0, 0x1

    :cond_33
    return v0

    .line 248
    .end local v1    # "cls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :catch_34
    move-exception v1

    .line 249
    .local v1, "e":Ljava/lang/Exception;
    return v0
.end method

.method private static blacklist hasCrossPlatformTaskV1()Z
    .registers 15
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 205
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    .line 206
    .local v0, "pid":I
    const/4 v1, 0x0

    .line 207
    .local v1, "crossPlatformCount":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "/proc/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "/task"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 209
    .local v2, "filePath":Ljava/lang/String;
    const/16 v4, 0x400

    new-array v4, v4, [I

    .line 210
    .local v4, "pids":[I
    invoke-static {v2, v4}, Landroid/os/Process;->getPids(Ljava/lang/String;[I)[I

    move-result-object v4

    .line 212
    const/4 v5, 0x0

    if-nez v4, :cond_2a

    .line 213
    return v5

    .line 216
    :cond_2a
    array-length v6, v4

    move v7, v5

    :goto_2c
    if-ge v7, v6, :cond_7d

    aget v8, v4, v7

    .line 217
    .local v8, "tmpPid":I
    if-gez v8, :cond_33

    .line 218
    goto :goto_7d

    .line 220
    :cond_33
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "/task/"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "/comm"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 221
    invoke-static {v2}, Lcom/mediatek/boostfwk/utils/TasksUtil;->readCmdlineFromProcfs(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 222
    .local v9, "taskName":Ljava/lang/String;
    if-eqz v9, :cond_7a

    const-string v10, ""

    invoke-virtual {v9, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_7a

    .line 223
    sget-object v10, Lcom/mediatek/boostfwk/utils/TasksUtil;->sSpecialTaskList:[Ljava/lang/String;

    array-length v11, v10

    move v12, v5

    :goto_66
    if-ge v12, v11, :cond_7a

    aget-object v13, v10, v12

    .line 224
    .local v13, "spTaskName":Ljava/lang/String;
    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14, v13}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_77

    .line 225
    add-int/lit8 v1, v1, 0x1

    .line 226
    goto :goto_7a

    .line 223
    .end local v13    # "spTaskName":Ljava/lang/String;
    :cond_77
    add-int/lit8 v12, v12, 0x1

    goto :goto_66

    .line 216
    .end local v8    # "tmpPid":I
    .end local v9    # "taskName":Ljava/lang/String;
    :cond_7a
    :goto_7a
    add-int/lit8 v7, v7, 0x1

    goto :goto_2c

    .line 232
    :cond_7d
    :goto_7d
    if-nez v1, :cond_80

    .line 233
    return v5

    .line 235
    :cond_80
    const/4 v3, 0x1

    return v3
.end method

.method public static blacklist hasGLTask(Ljava/util/Map;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;)Z"
        }
    .end annotation

    .line 272
    .local p0, "threadInfo":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    sget-object v0, Lcom/mediatek/boostfwk/utils/TasksUtil;->GL_TASKS:[Ljava/lang/String;

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lcom/mediatek/boostfwk/utils/TasksUtil;->containTaskOrNot(Ljava/util/Map;[Ljava/lang/String;Z)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_a

    goto :goto_b

    :cond_a
    const/4 v1, 0x0

    :goto_b
    return v1
.end method

.method public static blacklist hasMapTask(Ljava/util/Map;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 254
    .local p0, "threadInfo":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 255
    return-object v0

    .line 257
    :cond_4
    sget-object v1, Lcom/mediatek/boostfwk/utils/TasksUtil;->GL_MAP_TASKS:[Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {p0, v1, v2}, Lcom/mediatek/boostfwk/utils/TasksUtil;->containTaskOrNot(Ljava/util/Map;[Ljava/lang/String;Z)Ljava/util/List;

    move-result-object v1

    .line 259
    .local v1, "task":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-eqz v1, :cond_1b

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_14

    goto :goto_1b

    :cond_14
    const/4 v0, 0x0

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :cond_1b
    :goto_1b
    return-object v0
.end method

.method public static blacklist isAPPInStrictMode(Ljava/lang/String;)Z
    .registers 6
    .param p0, "packageName"    # Ljava/lang/String;

    .line 393
    const/4 v0, 0x0

    if-eqz p0, :cond_5f

    const-string v1, "webview"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_c

    goto :goto_5f

    .line 397
    :cond_c
    invoke-static {}, Landroid/os/StrictMode;->getThreadPolicy()Landroid/os/StrictMode$ThreadPolicy;

    move-result-object v1

    .line 398
    .local v1, "policy":Landroid/os/StrictMode$ThreadPolicy;
    if-nez v1, :cond_13

    .line 399
    return v0

    .line 402
    :cond_13
    invoke-virtual {v1}, Landroid/os/StrictMode$ThreadPolicy;->toString()Ljava/lang/String;

    move-result-object v2

    .line 403
    const-string v3, "[StrictMode.ThreadPolicy; mask="

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 404
    const-string v3, "]"

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 405
    .local v2, "mask":Ljava/lang/String;
    if-eqz v2, :cond_5e

    if-ne v2, v4, :cond_2a

    goto :goto_5e

    .line 408
    :cond_2a
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    and-int/lit8 v3, v3, 0x2

    if-eqz v3, :cond_33

    const/4 v0, 0x1

    .line 409
    .local v0, "result":Z
    :cond_33
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v3

    if-eqz v3, :cond_5d

    if-eqz v0, :cond_5d

    .line 410
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "This is app in strictmode -> "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " mask:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "TasksUtil"

    invoke-static {v4, v3}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 412
    :cond_5d
    return v0

    .line 406
    .end local v0    # "result":Z
    :cond_5e
    :goto_5e
    return v0

    .line 394
    .end local v1    # "policy":Landroid/os/StrictMode$ThreadPolicy;
    .end local v2    # "mask":Ljava/lang/String;
    :cond_5f
    :goto_5f
    return v0
.end method

.method public static blacklist isAppBrand()Z
    .registers 3

    .line 185
    invoke-static {}, Landroid/os/Process;->myProcessName()Ljava/lang/String;

    move-result-object v0

    .line 186
    .local v0, "commName":Ljava/lang/String;
    if-eqz v0, :cond_1d

    const-string v1, "appbrand"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1d

    .line 187
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 188
    const-string v1, "TasksUtil"

    const-string v2, "This is app brand."

    invoke-static {v1, v2}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 190
    :cond_1b
    const/4 v1, 0x1

    return v1

    .line 192
    :cond_1d
    const/4 v1, 0x0

    return v1
.end method

.method public static blacklist isFlutterApp(Landroid/content/Context;)Z
    .registers 10
    .param p0, "context"    # Landroid/content/Context;

    .line 372
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    .line 373
    .local v0, "pid":I
    const/4 v1, 0x0

    .line 375
    .local v1, "isFlutter":Z
    invoke-virtual {p0}, Landroid/content/Context;->getCodeCacheDir()Ljava/io/File;

    move-result-object v2

    .line 376
    .local v2, "codeCacheDir":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v3

    .line 377
    .local v3, "fs":[Ljava/io/File;
    if-eqz v3, :cond_35

    array-length v4, v3

    if-eqz v4, :cond_35

    .line 378
    array-length v4, v3

    const/4 v5, 0x0

    :goto_14
    if-ge v5, v4, :cond_35

    aget-object v6, v3, v5

    .line 379
    .local v6, "f":Ljava/io/File;
    const-string v7, "flutter_engine"

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_32

    .line 380
    invoke-static {}, Lcom/mediatek/boostfwk/utils/Config;->isBoostFwkLogEnable()Z

    move-result v7

    if-eqz v7, :cond_31

    .line 381
    const-string v7, "TasksUtil"

    const-string v8, "This is flutter."

    invoke-static {v7, v8}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLogd(Ljava/lang/String;Ljava/lang/String;)V

    .line 383
    :cond_31
    const/4 v1, 0x1

    .line 378
    .end local v6    # "f":Ljava/io/File;
    :cond_32
    add-int/lit8 v5, v5, 0x1

    goto :goto_14

    .line 387
    :cond_35
    return v1
.end method

.method public static blacklist isGameAPP(Ljava/lang/String;)Z
    .registers 4
    .param p0, "packageName"    # Ljava/lang/String;

    .line 366
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    .line 367
    .local v0, "pid":I
    invoke-static {p0}, Lcom/mediatek/boostfwk/utils/Util;->isGameApp(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_13

    sget-object v1, Lcom/mediatek/boostfwk/utils/TasksUtil;->GAME_TASKS:[Ljava/lang/String;

    .line 368
    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/mediatek/boostfwk/utils/TasksUtil;->containTask(I[Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_14

    :cond_13
    const/4 v2, 0x1

    .line 367
    :cond_14
    return v2
.end method

.method public static blacklist isWebview(Ljava/util/Map;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;)Z"
        }
    .end annotation

    .line 197
    .local p0, "threadInfo":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    sget-object v0, Lcom/mediatek/boostfwk/utils/TasksUtil;->sSpecialTaskList:[Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/mediatek/boostfwk/utils/TasksUtil;->containTaskOrNot(Ljava/util/Map;[Ljava/lang/String;Z)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_a

    const/4 v1, 0x1

    :cond_a
    return v1
.end method

.method private static blacklist readCmdlineFromProcfs(Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p0, "filePath"    # Ljava/lang/String;

    .line 174
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    .line 175
    .local v0, "cmdline":[Ljava/lang/String;
    sget-object v1, Lcom/mediatek/boostfwk/utils/TasksUtil;->CMDLINE_OUT:[I

    const/4 v2, 0x0

    invoke-static {p0, v1, v0, v2, v2}, Landroid/os/Process;->readProcFile(Ljava/lang/String;[I[Ljava/lang/String;[J[F)Z

    move-result v1

    if-nez v1, :cond_f

    .line 176
    const-string v1, ""

    return-object v1

    .line 178
    :cond_f
    const/4 v1, 0x0

    aget-object v1, v0, v1

    return-object v1
.end method
