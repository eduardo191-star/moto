.class public Lcom/mediatek/server/wm/mwc/MwcAppList;
.super Ljava/lang/Object;
.source "MwcAppList.java"


# static fields
.field public static ENABLE_LOG:Z = false

.field private static final PERF_RES_PEAK_POWER_FAVOR_MULTISCENE:I = 0x3c04200

.field static final TAG:Ljava/lang/String; = "MwcAppList"

.field private static volatile sInstance:Lcom/mediatek/server/wm/mwc/MwcAppList;


# instance fields
.field protected final amsExt:Lcom/mediatek/server/am/AmsExtImpl;

.field private final mFloatWindows:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/os/IBinder;",
            ">;"
        }
    .end annotation
.end field

.field private mHandler:Landroid/os/Handler;

.field private mLastMultiWindowState:Z

.field private final mPowerHalWrapper:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

.field private final mWindowsInfos:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/mediatek/server/wm/mwc/WindowsInfo;",
            ">;"
        }
    .end annotation
.end field

.field private prePowerHalHandle:I


# direct methods
.method public static synthetic $r8$lambda$-chZJ0_vr3kAcZG16s49RWgdqm8(Lcom/mediatek/server/wm/mwc/MwcAppList;Lcom/mediatek/server/wm/mwc/MwcDeathRecipient;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/server/wm/mwc/MwcAppList;->lambda$windowBinderDead$0(Lcom/mediatek/server/wm/mwc/MwcDeathRecipient;)V

    return-void
.end method

.method public static synthetic $r8$lambda$TLaIEtHptrWmtFW3P31tgjKzrCU(Lcom/mediatek/server/wm/mwc/MwcAppList;Ljava/lang/String;Ljava/lang/String;IIIIILandroid/os/IBinder;I)V
    .registers 10

    invoke-direct/range {p0 .. p9}, Lcom/mediatek/server/wm/mwc/MwcAppList;->lambda$reportUpdateWindowForMwcFeature$2(Ljava/lang/String;Ljava/lang/String;IIIIILandroid/os/IBinder;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$a3E6Zie6mQiJXYR6RrfrZ4dPED8(Lcom/mediatek/server/wm/mwc/MwcAppList;Ljava/lang/String;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/mediatek/server/wm/mwc/MwcAppList;->lambda$reportFocusChangedForMwcFeature$1(Ljava/lang/String;I)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 64
    const-string v0, "debug.wms.mwc.log"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/server/wm/mwc/MwcAppList;->ENABLE_LOG:Z

    return-void
.end method

.method private constructor <init>()V
    .registers 5

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->mWindowsInfos:Ljava/util/ArrayList;

    .line 78
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->mFloatWindows:Ljava/util/ArrayList;

    .line 82
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->mLastMultiWindowState:Z

    .line 84
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->prePowerHalHandle:I

    .line 87
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "MwcAppList"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 88
    .local v0, "handlerThread":Landroid/os/HandlerThread;
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 89
    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    .line 90
    .local v2, "looper":Landroid/os/Looper;
    if-nez v2, :cond_38

    .line 91
    const-string v3, "MwcAppList thread looper is null! Use main looper!"

    invoke-static {v1, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 92
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->mHandler:Landroid/os/Handler;

    goto :goto_3f

    .line 94
    :cond_38
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->mHandler:Landroid/os/Handler;

    .line 96
    :goto_3f
    invoke-static {}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->getInstance()Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->mPowerHalWrapper:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    .line 97
    invoke-static {}, Lcom/mediatek/server/MtkSystemServiceFactoryImpl;->getInstance()Lcom/mediatek/server/MtkSystemServiceFactory;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mediatek/server/MtkSystemServiceFactory;->makeAmsExt()Lcom/mediatek/server/am/AmsExt;

    move-result-object v1

    check-cast v1, Lcom/mediatek/server/am/AmsExtImpl;

    iput-object v1, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->amsExt:Lcom/mediatek/server/am/AmsExtImpl;

    .line 98
    return-void
.end method

.method public static getInstance()Lcom/mediatek/server/wm/mwc/MwcAppList;
    .registers 2

    .line 101
    sget-object v0, Lcom/mediatek/server/wm/mwc/MwcAppList;->sInstance:Lcom/mediatek/server/wm/mwc/MwcAppList;

    if-nez v0, :cond_17

    .line 102
    const-class v0, Lcom/mediatek/server/wm/mwc/MwcAppList;

    monitor-enter v0

    .line 103
    :try_start_7
    sget-object v1, Lcom/mediatek/server/wm/mwc/MwcAppList;->sInstance:Lcom/mediatek/server/wm/mwc/MwcAppList;

    if-nez v1, :cond_12

    .line 104
    new-instance v1, Lcom/mediatek/server/wm/mwc/MwcAppList;

    invoke-direct {v1}, Lcom/mediatek/server/wm/mwc/MwcAppList;-><init>()V

    sput-object v1, Lcom/mediatek/server/wm/mwc/MwcAppList;->sInstance:Lcom/mediatek/server/wm/mwc/MwcAppList;

    .line 106
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw v1

    .line 108
    :cond_17
    :goto_17
    sget-object v0, Lcom/mediatek/server/wm/mwc/MwcAppList;->sInstance:Lcom/mediatek/server/wm/mwc/MwcAppList;

    return-object v0
.end method

.method public static isFloatWindow(II)Z
    .registers 3
    .param p0, "windowMode"    # I
    .param p1, "windowType"    # I

    .line 312
    const/4 v0, 0x2

    if-eq p0, v0, :cond_a

    const/16 v0, 0x7f6

    if-ne p1, v0, :cond_8

    goto :goto_a

    :cond_8
    const/4 v0, 0x0

    goto :goto_b

    :cond_a
    :goto_a
    const/4 v0, 0x1

    :goto_b
    return v0
.end method

.method public static isMultiWindow(II)Z
    .registers 3
    .param p0, "windowMode"    # I
    .param p1, "windowType"    # I

    .line 306
    const/4 v0, 0x6

    if-eq p0, v0, :cond_d

    const/4 v0, 0x2

    if-eq p0, v0, :cond_d

    const/16 v0, 0x7f6

    if-ne p1, v0, :cond_b

    goto :goto_d

    :cond_b
    const/4 v0, 0x0

    goto :goto_e

    :cond_d
    :goto_d
    const/4 v0, 0x1

    :goto_e
    return v0
.end method

.method private synthetic lambda$reportFocusChangedForMwcFeature$1(Ljava/lang/String;I)V
    .registers 3
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "pid"    # I

    .line 168
    invoke-virtual {p0, p1, p2}, Lcom/mediatek/server/wm/mwc/MwcAppList;->handleReportFocusChangedForMwcFeature(Ljava/lang/String;I)V

    .line 169
    return-void
.end method

.method private synthetic lambda$reportUpdateWindowForMwcFeature$2(Ljava/lang/String;Ljava/lang/String;IIIIILandroid/os/IBinder;I)V
    .registers 10
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "activityName"    # Ljava/lang/String;
    .param p3, "activityId"    # I
    .param p4, "pid"    # I
    .param p5, "uid"    # I
    .param p6, "windowMode"    # I
    .param p7, "windowType"    # I
    .param p8, "client"    # Landroid/os/IBinder;
    .param p9, "viewVisibility"    # I

    .line 200
    invoke-virtual/range {p0 .. p9}, Lcom/mediatek/server/wm/mwc/MwcAppList;->handleUpdateWindowForMwcFeature(Ljava/lang/String;Ljava/lang/String;IIIIILandroid/os/IBinder;I)V

    .line 202
    return-void
.end method

.method private synthetic lambda$windowBinderDead$0(Lcom/mediatek/server/wm/mwc/MwcDeathRecipient;)V
    .registers 2
    .param p1, "mwcDeathRecipient"    # Lcom/mediatek/server/wm/mwc/MwcDeathRecipient;

    .line 136
    invoke-virtual {p0, p1}, Lcom/mediatek/server/wm/mwc/MwcAppList;->handleWindowBinderDead(Lcom/mediatek/server/wm/mwc/MwcDeathRecipient;)V

    .line 137
    return-void
.end method

.method private notifyAppFocus(Lcom/mediatek/server/wm/mwc/WindowsInfo;)V
    .registers 2
    .param p1, "windowsInfo"    # Lcom/mediatek/server/wm/mwc/WindowsInfo;

    .line 349
    return-void
.end method


# virtual methods
.method public addFloatWindow(Landroid/os/IBinder;)V
    .registers 5
    .param p1, "client"    # Landroid/os/IBinder;

    .line 278
    iget-object v0, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->mFloatWindows:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_49

    .line 279
    iget-object v0, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->mFloatWindows:Ljava/util/ArrayList;

    monitor-enter v0

    .line 280
    :try_start_b
    iget-object v1, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->mFloatWindows:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 281
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_b .. :try_end_11} :catchall_46

    .line 282
    sget-boolean v0, Lcom/mediatek/server/wm/mwc/MwcAppList;->ENABLE_LOG:Z

    if-eqz v0, :cond_49

    .line 283
    const-string v0, "MwcAppList"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "FloatWindow: add-total="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->mFloatWindows:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", client="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 284
    invoke-interface {p1}, Landroid/os/IBinder;->hashCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 283
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_49

    .line 281
    :catchall_46
    move-exception v1

    :try_start_47
    monitor-exit v0
    :try_end_48
    .catchall {:try_start_47 .. :try_end_48} :catchall_46

    throw v1

    .line 287
    :cond_49
    :goto_49
    return-void
.end method

.method public dump(Ljava/io/PrintWriter;)V
    .registers 6
    .param p1, "pw"    # Ljava/io/PrintWriter;

    .line 112
    const-string v0, "debug.wms.mwc.log"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/server/wm/mwc/MwcAppList;->ENABLE_LOG:Z

    .line 113
    const-string v0, ""

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 114
    const-string v0, "-MWC dump:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 115
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  enable log:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-boolean v1, Lcom/mediatek/server/wm/mwc/MwcAppList;->ENABLE_LOG:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 116
    const-string v0, "  Windows:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 117
    iget-object v0, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->mWindowsInfos:Ljava/util/ArrayList;

    monitor-enter v0

    .line 118
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_34
    :try_start_34
    iget-object v2, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->mWindowsInfos:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_4a

    .line 119
    iget-object v2, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->mWindowsInfos:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/server/wm/mwc/WindowsInfo;

    .line 120
    .local v2, "windowsInfo":Lcom/mediatek/server/wm/mwc/WindowsInfo;
    invoke-virtual {v2, p1}, Lcom/mediatek/server/wm/mwc/WindowsInfo;->dump(Ljava/io/PrintWriter;)V

    .line 118
    .end local v2    # "windowsInfo":Lcom/mediatek/server/wm/mwc/WindowsInfo;
    add-int/lit8 v1, v1, 0x1

    goto :goto_34

    .line 122
    .end local v1    # "i":I
    :cond_4a
    monitor-exit v0
    :try_end_4b
    .catchall {:try_start_34 .. :try_end_4b} :catchall_8a

    .line 123
    const-string v0, "  FloatWindows:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 124
    iget-object v1, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->mFloatWindows:Ljava/util/ArrayList;

    monitor-enter v1

    .line 125
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_54
    :try_start_54
    iget-object v2, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->mFloatWindows:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_85

    .line 126
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "    "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->mFloatWindows:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 125
    add-int/lit8 v0, v0, 0x1

    goto :goto_54

    .line 128
    .end local v0    # "i":I
    :cond_85
    monitor-exit v1

    .line 129
    return-void

    .line 128
    :catchall_87
    move-exception v0

    monitor-exit v1
    :try_end_89
    .catchall {:try_start_54 .. :try_end_89} :catchall_87

    throw v0

    .line 122
    :catchall_8a
    move-exception v1

    :try_start_8b
    monitor-exit v0
    :try_end_8c
    .catchall {:try_start_8b .. :try_end_8c} :catchall_8a

    throw v1
.end method

.method public findWindowsInfoByPid(I)Lcom/mediatek/server/wm/mwc/WindowsInfo;
    .registers 5
    .param p1, "pid"    # I

    .line 269
    iget-object v0, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->mWindowsInfos:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/server/wm/mwc/WindowsInfo;

    .line 270
    .local v1, "windowsInfo":Lcom/mediatek/server/wm/mwc/WindowsInfo;
    invoke-virtual {v1}, Lcom/mediatek/server/wm/mwc/WindowsInfo;->getPid()I

    move-result v2

    if-ne v2, p1, :cond_19

    .line 271
    return-object v1

    .line 273
    .end local v1    # "windowsInfo":Lcom/mediatek/server/wm/mwc/WindowsInfo;
    :cond_19
    goto :goto_6

    .line 274
    :cond_1a
    const/4 v0, 0x0

    return-object v0
.end method

.method public handleReportFocusChangedForMwcFeature(Ljava/lang/String;I)V
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "pid"    # I

    .line 176
    invoke-virtual {p0, p2}, Lcom/mediatek/server/wm/mwc/MwcAppList;->findWindowsInfoByPid(I)Lcom/mediatek/server/wm/mwc/WindowsInfo;

    move-result-object v0

    .line 177
    .local v0, "windowsInfo":Lcom/mediatek/server/wm/mwc/WindowsInfo;
    if-eqz v0, :cond_2d

    invoke-virtual {v0}, Lcom/mediatek/server/wm/mwc/WindowsInfo;->getVisibilityMultiWindowSize()I

    move-result v1

    if-nez v1, :cond_d

    goto :goto_2d

    .line 180
    :cond_d
    sget-boolean v1, Lcom/mediatek/server/wm/mwc/MwcAppList;->ENABLE_LOG:Z

    if-eqz v1, :cond_29

    .line 181
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "reportFocusChangedForMwcFeature: focusInfo="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MwcAppList"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    :cond_29
    invoke-direct {p0, v0}, Lcom/mediatek/server/wm/mwc/MwcAppList;->notifyAppFocus(Lcom/mediatek/server/wm/mwc/WindowsInfo;)V

    .line 184
    return-void

    .line 178
    :cond_2d
    :goto_2d
    return-void
.end method

.method public handleUpdateWindowForMwcFeature(Ljava/lang/String;Ljava/lang/String;IIIIILandroid/os/IBinder;I)V
    .registers 26
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "activityName"    # Ljava/lang/String;
    .param p3, "activityId"    # I
    .param p4, "pid"    # I
    .param p5, "uid"    # I
    .param p6, "windowMode"    # I
    .param p7, "windowType"    # I
    .param p8, "client"    # Landroid/os/IBinder;
    .param p9, "viewVisibility"    # I

    .line 220
    move-object/from16 v1, p0

    move-object/from16 v11, p1

    move/from16 v12, p4

    move/from16 v13, p6

    move/from16 v14, p7

    sget-boolean v0, Lcom/mediatek/server/wm/mwc/MwcAppList;->ENABLE_LOG:Z

    if-eqz v0, :cond_44

    .line 221
    const-string v0, "MwcAppList"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateWindowForMwcFeature packageName="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", pid="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", WindowMode="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", WindowType="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    :cond_44
    invoke-virtual {v1, v12}, Lcom/mediatek/server/wm/mwc/MwcAppList;->findWindowsInfoByPid(I)Lcom/mediatek/server/wm/mwc/WindowsInfo;

    move-result-object v0

    .line 226
    .local v0, "windowsInfo":Lcom/mediatek/server/wm/mwc/WindowsInfo;
    if-nez v0, :cond_a5

    .line 227
    if-eqz p9, :cond_58

    .line 228
    sget-boolean v2, Lcom/mediatek/server/wm/mwc/MwcAppList;->ENABLE_LOG:Z

    if-eqz v2, :cond_57

    .line 229
    const-string v2, "MwcAppList"

    const-string v3, "updateWindow: add windows fail due to window not visibility"

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 231
    :cond_57
    return-void

    .line 233
    :cond_58
    sget-boolean v2, Lcom/mediatek/server/wm/mwc/MwcAppList;->ENABLE_LOG:Z

    if-eqz v2, :cond_92

    .line 234
    const-string v2, "MwcAppList"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "updateWindowForMwcFeature: new WINDOW - ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "], mode="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", type="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 237
    :cond_92
    new-instance v2, Lcom/mediatek/server/wm/mwc/WindowsInfo;

    invoke-direct {v2, v11, v12, v1}, Lcom/mediatek/server/wm/mwc/WindowsInfo;-><init>(Ljava/lang/String;ILcom/mediatek/server/wm/mwc/MwcAppList;)V

    .line 238
    .end local v0    # "windowsInfo":Lcom/mediatek/server/wm/mwc/WindowsInfo;
    .local v2, "windowsInfo":Lcom/mediatek/server/wm/mwc/WindowsInfo;
    iget-object v3, v1, Lcom/mediatek/server/wm/mwc/MwcAppList;->mWindowsInfos:Ljava/util/ArrayList;

    monitor-enter v3

    .line 239
    :try_start_9a
    iget-object v0, v1, Lcom/mediatek/server/wm/mwc/MwcAppList;->mWindowsInfos:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 240
    monitor-exit v3

    move-object v15, v2

    goto :goto_a6

    :catchall_a2
    move-exception v0

    monitor-exit v3
    :try_end_a4
    .catchall {:try_start_9a .. :try_end_a4} :catchall_a2

    throw v0

    .line 226
    .end local v2    # "windowsInfo":Lcom/mediatek/server/wm/mwc/WindowsInfo;
    .restart local v0    # "windowsInfo":Lcom/mediatek/server/wm/mwc/WindowsInfo;
    :cond_a5
    move-object v15, v0

    .line 242
    .end local v0    # "windowsInfo":Lcom/mediatek/server/wm/mwc/WindowsInfo;
    .local v15, "windowsInfo":Lcom/mediatek/server/wm/mwc/WindowsInfo;
    :goto_a6
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/server/wm/mwc/MwcAppList;->hasFloatWindow()Z

    move-result v10

    .line 243
    .local v10, "hasFloatWindow":Z
    move-object v2, v15

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    move v11, v10

    .end local v10    # "hasFloatWindow":Z
    .local v11, "hasFloatWindow":Z
    move/from16 v10, p9

    invoke-virtual/range {v2 .. v10}, Lcom/mediatek/server/wm/mwc/WindowsInfo;->updateWindow(Ljava/lang/String;Ljava/lang/String;IIIILandroid/os/IBinder;I)V

    .line 245
    invoke-virtual {v15}, Lcom/mediatek/server/wm/mwc/WindowsInfo;->getVisibilityWindowSize()I

    move-result v0

    if-nez v0, :cond_d2

    .line 246
    iget-object v2, v1, Lcom/mediatek/server/wm/mwc/MwcAppList;->mWindowsInfos:Ljava/util/ArrayList;

    monitor-enter v2

    .line 247
    :try_start_c8
    iget-object v0, v1, Lcom/mediatek/server/wm/mwc/MwcAppList;->mWindowsInfos:Ljava/util/ArrayList;

    invoke-virtual {v0, v15}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 248
    monitor-exit v2

    goto :goto_d2

    :catchall_cf
    move-exception v0

    monitor-exit v2
    :try_end_d1
    .catchall {:try_start_c8 .. :try_end_d1} :catchall_cf

    throw v0

    .line 250
    :cond_d2
    :goto_d2
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/server/wm/mwc/MwcAppList;->hasFloatWindow()Z

    move-result v0

    if-eq v11, v0, :cond_110

    .line 251
    sget-boolean v0, Lcom/mediatek/server/wm/mwc/MwcAppList;->ENABLE_LOG:Z

    if-eqz v0, :cond_f4

    .line 252
    const-string v0, "MwcAppList"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Float window changed: hasFloatWindow="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 254
    :cond_f4
    iget-object v0, v1, Lcom/mediatek/server/wm/mwc/MwcAppList;->mWindowsInfos:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_fa
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_110

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/server/wm/mwc/WindowsInfo;

    .line 255
    .local v2, "info":Lcom/mediatek/server/wm/mwc/WindowsInfo;
    invoke-virtual {v2}, Lcom/mediatek/server/wm/mwc/WindowsInfo;->getPid()I

    move-result v3

    if-eq v12, v3, :cond_10f

    .line 256
    invoke-virtual {v2}, Lcom/mediatek/server/wm/mwc/WindowsInfo;->updateWindowForFloatWindow()V

    .line 258
    .end local v2    # "info":Lcom/mediatek/server/wm/mwc/WindowsInfo;
    :cond_10f
    goto :goto_fa

    .line 260
    :cond_110
    return-void
.end method

.method handleWindowBinderDead(Lcom/mediatek/server/wm/mwc/MwcDeathRecipient;)V
    .registers 15
    .param p1, "mwcDeathRecipient"    # Lcom/mediatek/server/wm/mwc/MwcDeathRecipient;

    .line 146
    invoke-virtual {p1}, Lcom/mediatek/server/wm/mwc/MwcDeathRecipient;->getWindowInfo()Lcom/mediatek/server/wm/mwc/WindowInfo;

    move-result-object v0

    .line 147
    .local v0, "windowInfo":Lcom/mediatek/server/wm/mwc/WindowInfo;
    invoke-virtual {v0}, Lcom/mediatek/server/wm/mwc/WindowInfo;->getPid()I

    move-result v11

    .line 148
    .local v11, "pid":I
    invoke-virtual {p0, v11}, Lcom/mediatek/server/wm/mwc/MwcAppList;->findWindowsInfoByPid(I)Lcom/mediatek/server/wm/mwc/WindowsInfo;

    move-result-object v12

    .line 149
    .local v12, "windowsForBinderDead":Lcom/mediatek/server/wm/mwc/WindowsInfo;
    if-nez v12, :cond_f

    .line 150
    return-void

    .line 152
    :cond_f
    sget-boolean v1, Lcom/mediatek/server/wm/mwc/MwcAppList;->ENABLE_LOG:Z

    if-eqz v1, :cond_2b

    .line 153
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleWindowBinderDead: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MwcAppList"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    :cond_2b
    invoke-virtual {v0}, Lcom/mediatek/server/wm/mwc/WindowInfo;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lcom/mediatek/server/wm/mwc/WindowInfo;->getActivityName()Ljava/lang/String;

    move-result-object v3

    .line 156
    invoke-virtual {v0}, Lcom/mediatek/server/wm/mwc/WindowInfo;->getActivityId()I

    move-result v4

    invoke-virtual {v0}, Lcom/mediatek/server/wm/mwc/WindowInfo;->getUid()I

    move-result v6

    invoke-virtual {v0}, Lcom/mediatek/server/wm/mwc/WindowInfo;->getWindowMode()I

    move-result v7

    .line 157
    invoke-virtual {v0}, Lcom/mediatek/server/wm/mwc/WindowInfo;->getWindowType()I

    move-result v8

    invoke-virtual {v0}, Lcom/mediatek/server/wm/mwc/WindowInfo;->getClient()Landroid/os/IBinder;

    move-result-object v9

    .line 155
    const/16 v10, 0x8

    move-object v1, p0

    move v5, v11

    invoke-virtual/range {v1 .. v10}, Lcom/mediatek/server/wm/mwc/MwcAppList;->handleUpdateWindowForMwcFeature(Ljava/lang/String;Ljava/lang/String;IIIIILandroid/os/IBinder;I)V

    .line 158
    return-void
.end method

.method public hasFloatWindow()Z
    .registers 2

    .line 302
    iget-object v0, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->mFloatWindows:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public notifyWindowsMultiStatusChange(Lcom/mediatek/server/wm/mwc/WindowsInfo;Z)V
    .registers 8
    .param p1, "windowsInfo"    # Lcom/mediatek/server/wm/mwc/WindowsInfo;
    .param p2, "visibility"    # Z

    .line 318
    const/4 v0, 0x0

    .line 319
    .local v0, "multiWindowState":Z
    iget-object v1, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->mWindowsInfos:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_22

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mediatek/server/wm/mwc/WindowsInfo;

    .line 320
    .local v2, "mWindowsInfo":Lcom/mediatek/server/wm/mwc/WindowsInfo;
    invoke-virtual {v2}, Lcom/mediatek/server/wm/mwc/WindowsInfo;->getVisibilityMultiWindowSize()I

    move-result v3

    if-lez v3, :cond_1e

    .line 321
    const/4 v3, 0x6

    invoke-virtual {v2, v3}, Lcom/mediatek/server/wm/mwc/WindowsInfo;->existVisibilityWindowByMode(I)Z

    move-result v0

    .line 324
    :cond_1e
    if-eqz v0, :cond_21

    .line 325
    goto :goto_22

    .line 327
    .end local v2    # "mWindowsInfo":Lcom/mediatek/server/wm/mwc/WindowsInfo;
    :cond_21
    goto :goto_7

    .line 328
    :cond_22
    :goto_22
    iget-boolean v1, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->mLastMultiWindowState:Z

    if-eq v0, v1, :cond_7a

    .line 329
    sget-boolean v1, Lcom/mediatek/server/wm/mwc/MwcAppList;->ENABLE_LOG:Z

    if-eqz v1, :cond_42

    .line 330
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Changing multi window status to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "MwcAppList"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 332
    :cond_42
    iput-boolean v0, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->mLastMultiWindowState:Z

    .line 333
    iget v1, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->prePowerHalHandle:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_50

    .line 334
    iget-object v1, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->mPowerHalWrapper:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    iget v2, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->prePowerHalHandle:I

    invoke-virtual {v1, v2}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->perfLockRelease(I)V

    .line 336
    :cond_50
    const v1, 0x3c04200

    const/4 v2, 0x0

    if-eqz v0, :cond_69

    .line 337
    iget-object v3, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->mPowerHalWrapper:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    const/4 v4, 0x1

    filled-new-array {v1, v4}, [I

    move-result-object v1

    invoke-virtual {v3, v2, v2, v1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->perfLockAcquire(II[I)I

    move-result v1

    iput v1, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->prePowerHalHandle:I

    .line 339
    iget-object v1, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->amsExt:Lcom/mediatek/server/am/AmsExtImpl;

    invoke-virtual {v1, v4}, Lcom/mediatek/server/am/AmsExtImpl;->notifyMultiWindow(Z)V

    goto :goto_7a

    .line 341
    :cond_69
    iget-object v3, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->mPowerHalWrapper:Lcom/mediatek/powerhalwrapper/PowerHalWrapper;

    filled-new-array {v1, v2}, [I

    move-result-object v1

    invoke-virtual {v3, v2, v2, v1}, Lcom/mediatek/powerhalwrapper/PowerHalWrapper;->perfLockAcquire(II[I)I

    move-result v1

    iput v1, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->prePowerHalHandle:I

    .line 343
    iget-object v1, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->amsExt:Lcom/mediatek/server/am/AmsExtImpl;

    invoke-virtual {v1, v2}, Lcom/mediatek/server/am/AmsExtImpl;->notifyMultiWindow(Z)V

    .line 346
    :cond_7a
    :goto_7a
    return-void
.end method

.method public reduceFloatWindow(Landroid/os/IBinder;)V
    .registers 5
    .param p1, "client"    # Landroid/os/IBinder;

    .line 290
    iget-object v0, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->mFloatWindows:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_49

    .line 291
    iget-object v0, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->mFloatWindows:Ljava/util/ArrayList;

    monitor-enter v0

    .line 292
    :try_start_b
    iget-object v1, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->mFloatWindows:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 293
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_b .. :try_end_11} :catchall_46

    .line 294
    sget-boolean v0, Lcom/mediatek/server/wm/mwc/MwcAppList;->ENABLE_LOG:Z

    if-eqz v0, :cond_49

    .line 295
    const-string v0, "MwcAppList"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "FloatWindow: reduce-total="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->mFloatWindows:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", client="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 296
    invoke-interface {p1}, Landroid/os/IBinder;->hashCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 295
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_49

    .line 293
    :catchall_46
    move-exception v1

    :try_start_47
    monitor-exit v0
    :try_end_48
    .catchall {:try_start_47 .. :try_end_48} :catchall_46

    throw v1

    .line 299
    :cond_49
    :goto_49
    return-void
.end method

.method public reportFocusChangedForMwcFeature(Ljava/lang/String;I)V
    .registers 5
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "pid"    # I

    .line 167
    iget-object v0, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/mediatek/server/wm/mwc/MwcAppList$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, p2}, Lcom/mediatek/server/wm/mwc/MwcAppList$$ExternalSyntheticLambda2;-><init>(Lcom/mediatek/server/wm/mwc/MwcAppList;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 170
    return-void
.end method

.method public reportUpdateWindowForMwcFeature(Ljava/lang/String;Ljava/lang/String;IIIIILandroid/os/IBinder;I)V
    .registers 24
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "activityName"    # Ljava/lang/String;
    .param p3, "activityId"    # I
    .param p4, "pid"    # I
    .param p5, "uid"    # I
    .param p6, "windowMode"    # I
    .param p7, "windowType"    # I
    .param p8, "client"    # Landroid/os/IBinder;
    .param p9, "viewVisibility"    # I

    .line 199
    move-object v11, p0

    iget-object v12, v11, Lcom/mediatek/server/wm/mwc/MwcAppList;->mHandler:Landroid/os/Handler;

    new-instance v13, Lcom/mediatek/server/wm/mwc/MwcAppList$$ExternalSyntheticLambda1;

    move-object v0, v13

    move-object v1, p0

    move-object v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    move/from16 v10, p9

    invoke-direct/range {v0 .. v10}, Lcom/mediatek/server/wm/mwc/MwcAppList$$ExternalSyntheticLambda1;-><init>(Lcom/mediatek/server/wm/mwc/MwcAppList;Ljava/lang/String;Ljava/lang/String;IIIIILandroid/os/IBinder;I)V

    invoke-virtual {v12, v13}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 203
    return-void
.end method

.method windowBinderDead(Lcom/mediatek/server/wm/mwc/MwcDeathRecipient;)V
    .registers 4
    .param p1, "mwcDeathRecipient"    # Lcom/mediatek/server/wm/mwc/MwcDeathRecipient;

    .line 135
    iget-object v0, p0, Lcom/mediatek/server/wm/mwc/MwcAppList;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/mediatek/server/wm/mwc/MwcAppList$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/mediatek/server/wm/mwc/MwcAppList$$ExternalSyntheticLambda0;-><init>(Lcom/mediatek/server/wm/mwc/MwcAppList;Lcom/mediatek/server/wm/mwc/MwcDeathRecipient;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 138
    return-void
.end method
