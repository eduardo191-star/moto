.class public final Lcom/mediatek/server/anr/AnrManagerService;
.super Lcom/mediatek/anr/AnrManagerNative;
.source "AnrManagerService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/server/anr/AnrManagerService$AnrMonitorHandler;,
        Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;,
        Lcom/mediatek/server/anr/AnrManagerService$BinderDumpThread;,
        Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;,
        Lcom/mediatek/server/anr/AnrManagerService$BinderWatchdog;
    }
.end annotation


# static fields
.field private static final ACTIVE_SERVICES:Ljava/lang/String; = "com.android.server.am.ActiveServices"

.field private static final ACTIVITY_MANAGER:Ljava/lang/String; = "com.android.server.am.ActivityManagerService"

.field private static final ACTIVITY_RECORD:Ljava/lang/String; = "com.android.server.wm.ActivityRecord"

.field private static final ANR_BOOT_DEFER_TIME:J = 0x7530L

.field private static final ANR_CPU_DEFER_TIME:J = 0x1f40L

.field private static final ANR_CPU_THRESHOLD:F = 90.0f

.field private static final APP_ERRORS:Ljava/lang/String; = "com.android.server.am.AppErrors"

.field private static final APP_PROFILER:Ljava/lang/String; = "com.android.server.am.AppProfiler"

.field private static final ATM_SERVICE:Ljava/lang/String; = "com.android.server.wm.ActivityTaskManagerService"

.field private static final BATTERY_STATS:Ljava/lang/String; = "com.android.server.am.BatteryStatsService"

.field private static final BINDERINFO_PATH:Ljava/lang/String; = "/dev/binderfs/binder_logs"

.field private static final DISABLE_ALL_ANR_MECHANISM:I = 0x0

.field private static final DISABLE_ANR_DUMP_FOR_3RD_APP:I = 0x0

.field private static final DISABLE_PARTIAL_ANR_MECHANISM:I = 0x1

.field private static final ENABLE_ALL_ANR_MECHANISM:I = 0x2

.field private static final ENABLE_ANR_DUMP_FOR_3RD_APP:I = 0x1

.field private static final EVENT_BOOT_COMPLETED:I = 0x2329

.field private static final INVALID_ANR_FLOW:I = -0x1

.field private static final INVALID_ANR_OPTION:I = -0x1

.field private static final IS_USER_BUILD:Z

.field private static final IS_USER_LOAD:Z

.field private static final MAX_MTK_TRACE_COUNT:I = 0xa

.field private static final MESSAGE_MAP_BUFFER_COUNT_MAX:I = 0x5

.field private static final MESSAGE_MAP_BUFFER_SIZE_MAX:I = 0xc350

.field private static final MONITOR_CPU_MIN_TIME:J = 0x9c4L

.field private static NATIVE_STACKS_OF_INTEREST:[Ljava/lang/String; = null

.field private static final NORMAL_ANR_FLOW:I = 0x0

.field private static final PROCESS_ERROR_STATE_RECORD:Ljava/lang/String; = "com.android.server.am.ProcessErrorStateRecord"

.field private static final PROCESS_LIST:Ljava/lang/String; = "com.android.server.am.ProcessList"

.field private static final PROCESS_RECORD:Ljava/lang/String; = "com.android.server.am.ProcessRecord"

.field private static final REMOVE_KEYDISPATCHING_TIMEOUT_MSG:I = 0x3ed

.field private static final SERVICE_TIMEOUT:I = 0x4e20

.field private static final SKIP_ANR_FLOW:I = 0x1

.field private static final SKIP_ANR_FLOW_AND_KILL:I = 0x2

.field private static final START_ANR_DUMP_MSG:I = 0x3eb

.field private static final START_MONITOR_BROADCAST_TIMEOUT_MSG:I = 0x3e9

.field private static final START_MONITOR_KEYDISPATCHING_TIMEOUT_MSG:I = 0x3ec

.field private static final START_MONITOR_SERVICE_TIMEOUT_MSG:I = 0x3ea

.field private static final TAG:Ljava/lang/String; = "AnrManager"

.field private static lock:Ljava/lang/Object;

.field private static final mAnrProcessStats:Lcom/android/internal/os/ProcessCpuTracker;

.field private static final mDumpStackTraces:Ljava/lang/Object;

.field private static mMessageMap:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static mZygotePids:[I

.field private static sEnhanceEnable:Z

.field private static sInstance:Lcom/mediatek/server/anr/AnrManagerService;


# instance fields
.field private aInfo:Landroid/content/pm/ApplicationInfo;

.field private anrDialogDelayMs:J

.field private exceptionLog:Lcom/mediatek/aee/ExceptionLog;

.field private final firstPidEndOffset:Ljava/util/concurrent/atomic/AtomicLong;

.field private incrementalMetrics:Landroid/os/incremental/IncrementalMetrics;

.field private loadingProgress:F

.field private mAMS:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private mActiveServicesField:Ljava/lang/reflect/Field;

.field private mAmsPid:I

.field private mAnrDumpManager:Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;

.field private mAnrFlow:I

.field private mAnrHandler:Lcom/mediatek/server/anr/AnrManagerService$AnrMonitorHandler;

.field private mAnrOption:I

.field private mAppProfiler:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private mBatteryStatsServiceField:Ljava/lang/reflect/Field;

.field private mControllerField:Ljava/lang/reflect/Field;

.field private mCpuDeferred:J

.field private mCrashingField:Ljava/lang/reflect/Field;

.field private mEventBootCompleted:J

.field private mInfoField:Ljava/lang/reflect/Field;

.field private mKill:Ljava/lang/reflect/Method;

.field private final mLastCpuUpdateTime:Ljava/util/concurrent/atomic/AtomicLong;

.field private mLruProcessesField:Ljava/lang/reflect/Field;

.field private mMakeAppNotRespondingLocked:Ljava/lang/reflect/Method;

.field private mMonitorCpuUsageField:Ljava/lang/reflect/Field;

.field private mNotRespondingField:Ljava/lang/reflect/Field;

.field private mNoteProcessANR:Ljava/lang/reflect/Method;

.field private mParentAppField:Ljava/lang/reflect/Field;

.field private mParentPidField:Ljava/lang/reflect/Field;

.field private mPersistentField:Ljava/lang/reflect/Field;

.field private mPidField:Ljava/lang/reflect/Field;

.field private mPkgListField:Ljava/lang/reflect/Field;

.field private mProcessCpuTrackerField:Ljava/lang/reflect/Field;

.field private mProcessErrorStateRecord:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private mProcessListField:Ljava/lang/reflect/Field;

.field private mProcessNameField:Ljava/lang/reflect/Field;

.field private mProcessRecord:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private mScheduleServiceTimeoutLocked:Ljava/lang/reflect/Method;

.field private mService:Lcom/android/server/am/ActivityManagerService;

.field private mShowNotRespondingUiMsgField:Ljava/lang/reflect/Field;

.field private mThreadField:Ljava/lang/reflect/Field;

.field private mTracesFile:Ljava/io/File;

.field private mUiHandlerField:Ljava/lang/reflect/Field;

.field private mUidField:Ljava/lang/reflect/Field;

.field private mUpdateCpuStatsNow:Ljava/lang/reflect/Method;

.field private mUserIdField:Ljava/lang/reflect/Field;


# direct methods
.method static bridge synthetic -$$Nest$fgetaInfo(Lcom/mediatek/server/anr/AnrManagerService;)Landroid/content/pm/ApplicationInfo;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/server/anr/AnrManagerService;->aInfo:Landroid/content/pm/ApplicationInfo;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetanrDialogDelayMs(Lcom/mediatek/server/anr/AnrManagerService;)J
    .registers 3

    iget-wide v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->anrDialogDelayMs:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetfirstPidEndOffset(Lcom/mediatek/server/anr/AnrManagerService;)Ljava/util/concurrent/atomic/AtomicLong;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/server/anr/AnrManagerService;->firstPidEndOffset:Ljava/util/concurrent/atomic/AtomicLong;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetincrementalMetrics(Lcom/mediatek/server/anr/AnrManagerService;)Landroid/os/incremental/IncrementalMetrics;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/server/anr/AnrManagerService;->incrementalMetrics:Landroid/os/incremental/IncrementalMetrics;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetloadingProgress(Lcom/mediatek/server/anr/AnrManagerService;)F
    .registers 1

    iget p0, p0, Lcom/mediatek/server/anr/AnrManagerService;->loadingProgress:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmAmsPid(Lcom/mediatek/server/anr/AnrManagerService;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mAmsPid:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmAnrHandler(Lcom/mediatek/server/anr/AnrManagerService;)Lcom/mediatek/server/anr/AnrManagerService$AnrMonitorHandler;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mAnrHandler:Lcom/mediatek/server/anr/AnrManagerService$AnrMonitorHandler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLruProcessesField(Lcom/mediatek/server/anr/AnrManagerService;)Ljava/lang/reflect/Field;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mLruProcessesField:Ljava/lang/reflect/Field;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPersistentField(Lcom/mediatek/server/anr/AnrManagerService;)Ljava/lang/reflect/Field;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mPersistentField:Ljava/lang/reflect/Field;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPidField(Lcom/mediatek/server/anr/AnrManagerService;)Ljava/lang/reflect/Field;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mPidField:Ljava/lang/reflect/Field;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmProcessCpuTrackerField(Lcom/mediatek/server/anr/AnrManagerService;)Ljava/lang/reflect/Field;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mProcessCpuTrackerField:Ljava/lang/reflect/Field;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmProcessListField(Lcom/mediatek/server/anr/AnrManagerService;)Ljava/lang/reflect/Field;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mProcessListField:Ljava/lang/reflect/Field;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmService(Lcom/mediatek/server/anr/AnrManagerService;)Lcom/android/server/am/ActivityManagerService;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mService:Lcom/android/server/am/ActivityManagerService;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmThreadField(Lcom/mediatek/server/anr/AnrManagerService;)Ljava/lang/reflect/Field;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mThreadField:Ljava/lang/reflect/Field;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUpdateCpuStatsNow(Lcom/mediatek/server/anr/AnrManagerService;)Ljava/lang/reflect/Method;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mUpdateCpuStatsNow:Ljava/lang/reflect/Method;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputanrDialogDelayMs(Lcom/mediatek/server/anr/AnrManagerService;J)V
    .registers 3

    iput-wide p1, p0, Lcom/mediatek/server/anr/AnrManagerService;->anrDialogDelayMs:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputincrementalMetrics(Lcom/mediatek/server/anr/AnrManagerService;Landroid/os/incremental/IncrementalMetrics;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/server/anr/AnrManagerService;->incrementalMetrics:Landroid/os/incremental/IncrementalMetrics;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputloadingProgress(Lcom/mediatek/server/anr/AnrManagerService;F)V
    .registers 2

    iput p1, p0, Lcom/mediatek/server/anr/AnrManagerService;->loadingProgress:F

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmTracesFile(Lcom/mediatek/server/anr/AnrManagerService;Ljava/io/File;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/server/anr/AnrManagerService;->mTracesFile:Ljava/io/File;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetNATIVE_STACKS_OF_INTEREST()[Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/mediatek/server/anr/AnrManagerService;->NATIVE_STACKS_OF_INTEREST:[Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 25

    .line 122
    const/4 v0, 0x1

    sput-boolean v0, Lcom/mediatek/server/anr/AnrManagerService;->sEnhanceEnable:Z

    .line 143
    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    const-string v2, "user"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x0

    if-nez v1, :cond_1b

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    .line 144
    const-string v4, "userdebug"

    invoke-virtual {v4, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_19

    goto :goto_1b

    :cond_19
    move v0, v3

    goto :goto_1c

    :cond_1b
    :goto_1b
    nop

    :goto_1c
    sput-boolean v0, Lcom/mediatek/server/anr/AnrManagerService;->IS_USER_BUILD:Z

    .line 146
    sget-object v0, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/server/anr/AnrManagerService;->IS_USER_LOAD:Z

    .line 149
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/server/anr/AnrManagerService;->mZygotePids:[I

    .line 152
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    sput-object v1, Lcom/mediatek/server/anr/AnrManagerService;->mDumpStackTraces:Ljava/lang/Object;

    .line 153
    const-string v23, "/vendor/bin/hw/android.hardware.media.c2-mediatek-64b"

    const-string v24, "/vendor/bin/hw/android.hardware.media.c2-mediatek"

    const-string v4, "/system/bin/netd"

    const-string v5, "/system/bin/audioserver"

    const-string v6, "/system/bin/cameraserver"

    const-string v7, "/system/bin/drmserver"

    const-string v8, "/system/bin/mediadrmserver"

    const-string v9, "/system/bin/mediaserver"

    const-string v10, "/system/bin/sdcard"

    const-string v11, "/system/bin/surfaceflinger"

    const-string v12, "vendor/bin/hw/camerahalserver"

    const-string v13, "/system/bin/vold"

    const-string v14, "media.extractor"

    const-string v15, "media.metrics"

    const-string v16, "media.codec"

    const-string v17, "media.swcodec"

    const-string v18, "media.transcoding"

    const-string v19, "com.android.bluetooth"

    const-string v20, "/apex/com.android.os.statsd/bin/statsd"

    const-string v21, "/vendor/bin/hw/android.hardware.media.c2@1.2-mediatek-64b"

    const-string v22, "/vendor/bin/hw/android.hardware.media.c2@1.2-mediatek"

    filled-new-array/range {v4 .. v24}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/mediatek/server/anr/AnrManagerService;->NATIVE_STACKS_OF_INTEREST:[Ljava/lang/String;

    .line 172
    new-instance v1, Lcom/android/internal/os/ProcessCpuTracker;

    invoke-direct {v1, v3}, Lcom/android/internal/os/ProcessCpuTracker;-><init>(Z)V

    sput-object v1, Lcom/mediatek/server/anr/AnrManagerService;->mAnrProcessStats:Lcom/android/internal/os/ProcessCpuTracker;

    .line 177
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v1, Lcom/mediatek/server/anr/AnrManagerService;->mMessageMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 201
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    sput-object v1, Lcom/mediatek/server/anr/AnrManagerService;->lock:Ljava/lang/Object;

    .line 202
    sput-object v0, Lcom/mediatek/server/anr/AnrManagerService;->sInstance:Lcom/mediatek/server/anr/AnrManagerService;

    return-void
.end method

.method public constructor <init>()V
    .registers 7

    .line 120
    invoke-direct {p0}, Lcom/mediatek/anr/AnrManagerNative;-><init>()V

    .line 174
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mLastCpuUpdateTime:Ljava/util/concurrent/atomic/AtomicLong;

    .line 208
    iput-wide v1, p0, Lcom/mediatek/server/anr/AnrManagerService;->mEventBootCompleted:J

    .line 209
    iput-wide v1, p0, Lcom/mediatek/server/anr/AnrManagerService;->mCpuDeferred:J

    .line 210
    const/4 v0, -0x1

    iput v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mAnrFlow:I

    .line 211
    iput v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mAnrOption:I

    .line 212
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->exceptionLog:Lcom/mediatek/aee/ExceptionLog;

    .line 213
    iput-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mTracesFile:Ljava/io/File;

    .line 214
    new-instance v3, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v4, -0x1

    invoke-direct {v3, v4, v5}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object v3, p0, Lcom/mediatek/server/anr/AnrManagerService;->firstPidEndOffset:Ljava/util/concurrent/atomic/AtomicLong;

    .line 215
    const/high16 v3, 0x3f800000    # 1.0f

    iput v3, p0, Lcom/mediatek/server/anr/AnrManagerService;->loadingProgress:F

    .line 216
    iput-wide v1, p0, Lcom/mediatek/server/anr/AnrManagerService;->anrDialogDelayMs:J

    .line 217
    iput-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->incrementalMetrics:Landroid/os/incremental/IncrementalMetrics;

    .line 219
    invoke-direct {p0}, Lcom/mediatek/server/anr/AnrManagerService;->getProcessRecord()Ljava/lang/Class;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mProcessRecord:Ljava/lang/Class;

    .line 220
    invoke-direct {p0}, Lcom/mediatek/server/anr/AnrManagerService;->getProcessErrorStateRecord()Ljava/lang/Class;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mProcessErrorStateRecord:Ljava/lang/Class;

    .line 221
    invoke-direct {p0}, Lcom/mediatek/server/anr/AnrManagerService;->getActivityManagerService()Ljava/lang/Class;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mAMS:Ljava/lang/Class;

    .line 222
    invoke-direct {p0}, Lcom/mediatek/server/anr/AnrManagerService;->getAppProfiler()Ljava/lang/Class;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mAppProfiler:Ljava/lang/Class;

    .line 224
    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/Class;

    const-class v2, Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x1

    aput-object v2, v1, v4

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x2

    aput-object v2, v1, v5

    const-string v2, "killLocked"

    invoke-direct {p0, v2, v1}, Lcom/mediatek/server/anr/AnrManagerService;->getProcessRecordMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/server/anr/AnrManagerService;->mKill:Ljava/lang/reflect/Method;

    .line 226
    const-string v1, "updateCpuStatsNow"

    invoke-direct {p0, v1}, Lcom/mediatek/server/anr/AnrManagerService;->getAMSMethod(Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/server/anr/AnrManagerService;->mUpdateCpuStatsNow:Ljava/lang/reflect/Method;

    .line 227
    new-array v1, v5, [Ljava/lang/Class;

    const-class v2, Ljava/lang/String;

    aput-object v2, v1, v3

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, v4

    const-string v2, "noteProcessAnr"

    invoke-direct {p0, v2, v1}, Lcom/mediatek/server/anr/AnrManagerService;->getBatteryStatsServiceMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/server/anr/AnrManagerService;->mNoteProcessANR:Ljava/lang/reflect/Method;

    .line 229
    new-array v1, v4, [Ljava/lang/Class;

    const-class v2, Lcom/android/server/am/ProcessRecord;

    aput-object v2, v1, v3

    const-string v2, "scheduleServiceTimeoutLocked"

    invoke-direct {p0, v2, v1}, Lcom/mediatek/server/anr/AnrManagerService;->getActiveServicesMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/server/anr/AnrManagerService;->mScheduleServiceTimeoutLocked:Ljava/lang/reflect/Method;

    .line 231
    new-array v0, v0, [Ljava/lang/Class;

    const-class v1, Ljava/lang/String;

    aput-object v1, v0, v3

    const-class v1, Ljava/lang/String;

    aput-object v1, v0, v4

    const-class v1, Ljava/lang/String;

    aput-object v1, v0, v5

    const-string v1, "makeAppNotRespondingLSP"

    invoke-direct {p0, v1, v0}, Lcom/mediatek/server/anr/AnrManagerService;->getProcessErrorStateRecordMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mMakeAppNotRespondingLocked:Ljava/lang/reflect/Method;

    .line 235
    const-string v0, "mPid"

    invoke-direct {p0, v0}, Lcom/mediatek/server/anr/AnrManagerService;->getProcessRecordField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/server/anr/AnrManagerService;->mPidField:Ljava/lang/reflect/Field;

    .line 236
    const-string v1, "processName"

    invoke-direct {p0, v1}, Lcom/mediatek/server/anr/AnrManagerService;->getProcessRecordField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/server/anr/AnrManagerService;->mProcessNameField:Ljava/lang/reflect/Field;

    .line 237
    const-string v1, "mThread"

    invoke-direct {p0, v1}, Lcom/mediatek/server/anr/AnrManagerService;->getProcessRecordField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/server/anr/AnrManagerService;->mThreadField:Ljava/lang/reflect/Field;

    .line 238
    const-string v1, "mNotResponding"

    invoke-direct {p0, v1}, Lcom/mediatek/server/anr/AnrManagerService;->getProcessErrorStateRecordField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/server/anr/AnrManagerService;->mNotRespondingField:Ljava/lang/reflect/Field;

    .line 239
    const-string v1, "mCrashing"

    invoke-direct {p0, v1}, Lcom/mediatek/server/anr/AnrManagerService;->getProcessErrorStateRecordField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/server/anr/AnrManagerService;->mCrashingField:Ljava/lang/reflect/Field;

    .line 240
    const-string v1, "userId"

    invoke-direct {p0, v1}, Lcom/mediatek/server/anr/AnrManagerService;->getProcessRecordField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/server/anr/AnrManagerService;->mUserIdField:Ljava/lang/reflect/Field;

    .line 241
    const-string v1, "uid"

    invoke-direct {p0, v1}, Lcom/mediatek/server/anr/AnrManagerService;->getProcessRecordField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/server/anr/AnrManagerService;->mUidField:Ljava/lang/reflect/Field;

    .line 242
    const-string v1, "info"

    invoke-direct {p0, v1}, Lcom/mediatek/server/anr/AnrManagerService;->getProcessRecordField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/server/anr/AnrManagerService;->mInfoField:Ljava/lang/reflect/Field;

    .line 243
    const-string v1, "mPkgList"

    invoke-direct {p0, v1}, Lcom/mediatek/server/anr/AnrManagerService;->getProcessRecordField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/server/anr/AnrManagerService;->mPkgListField:Ljava/lang/reflect/Field;

    .line 244
    const-string v1, "mPersistent"

    invoke-direct {p0, v1}, Lcom/mediatek/server/anr/AnrManagerService;->getProcessRecordField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/server/anr/AnrManagerService;->mPersistentField:Ljava/lang/reflect/Field;

    .line 245
    invoke-direct {p0, v0}, Lcom/mediatek/server/anr/AnrManagerService;->getProcessRecordField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mParentPidField:Ljava/lang/reflect/Field;

    .line 246
    const-string v0, "app"

    invoke-direct {p0, v0}, Lcom/mediatek/server/anr/AnrManagerService;->getActivityRecordField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mParentAppField:Ljava/lang/reflect/Field;

    .line 250
    const-string v0, "mLruProcesses"

    invoke-direct {p0, v0}, Lcom/mediatek/server/anr/AnrManagerService;->getPLField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mLruProcessesField:Ljava/lang/reflect/Field;

    .line 251
    const-string v0, "mProcessList"

    invoke-direct {p0, v0}, Lcom/mediatek/server/anr/AnrManagerService;->getAMSField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mProcessListField:Ljava/lang/reflect/Field;

    .line 252
    const-string v0, "mProcessCpuTracker"

    invoke-direct {p0, v0}, Lcom/mediatek/server/anr/AnrManagerService;->getAppProfilerField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mProcessCpuTrackerField:Ljava/lang/reflect/Field;

    .line 253
    const-string v0, "MONITOR_CPU_USAGE"

    invoke-direct {p0, v0}, Lcom/mediatek/server/anr/AnrManagerService;->getAppProfilerField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mMonitorCpuUsageField:Ljava/lang/reflect/Field;

    .line 254
    const-string v0, "SHOW_NOT_RESPONDING_UI_MSG"

    invoke-direct {p0, v0}, Lcom/mediatek/server/anr/AnrManagerService;->getAMSField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mShowNotRespondingUiMsgField:Ljava/lang/reflect/Field;

    .line 255
    const-string v0, "mBatteryStatsService"

    invoke-direct {p0, v0}, Lcom/mediatek/server/anr/AnrManagerService;->getAMSField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mBatteryStatsServiceField:Ljava/lang/reflect/Field;

    .line 256
    const-string v0, "mServices"

    invoke-direct {p0, v0}, Lcom/mediatek/server/anr/AnrManagerService;->getAMSField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mActiveServicesField:Ljava/lang/reflect/Field;

    .line 257
    const-string v0, "mUiHandler"

    invoke-direct {p0, v0}, Lcom/mediatek/server/anr/AnrManagerService;->getAMSField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mUiHandlerField:Ljava/lang/reflect/Field;

    .line 258
    const-string v0, "mController"

    invoke-direct {p0, v0}, Lcom/mediatek/server/anr/AnrManagerService;->getATMField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mControllerField:Ljava/lang/reflect/Field;

    return-void
.end method

.method private getAMSField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    .registers 5
    .param p1, "var"    # Ljava/lang/String;

    .line 387
    :try_start_0
    iget-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mAMS:Ljava/lang/Class;

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 388
    .local v0, "field":Ljava/lang/reflect/Field;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_a} :catch_b

    .line 389
    return-object v0

    .line 390
    .end local v0    # "field":Ljava/lang/reflect/Field;
    :catch_b
    move-exception v0

    .line 391
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "get Field failed:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AnrManager"

    invoke-static {v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 392
    const/4 v1, 0x0

    return-object v1
.end method

.method private getAMSMethod(Ljava/lang/String;)Ljava/lang/reflect/Method;
    .registers 4
    .param p1, "func"    # Ljava/lang/String;

    .line 315
    :try_start_0
    iget-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mAMS:Ljava/lang/Class;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 316
    .local v0, "method":Ljava/lang/reflect/Method;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_d} :catch_e

    .line 317
    return-object v0

    .line 318
    .end local v0    # "method":Ljava/lang/reflect/Method;
    :catch_e
    move-exception v0

    .line 319
    .local v0, "e":Ljava/lang/Exception;
    const/4 v1, 0x0

    return-object v1
.end method

.method private getATMField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    .registers 5
    .param p1, "var"    # Ljava/lang/String;

    .line 409
    :try_start_0
    const-string v0, "com.android.server.wm.ActivityTaskManagerService"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 410
    .local v0, "mATM":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 411
    .local v1, "field":Ljava/lang/reflect/Field;
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_e} :catch_f

    .line 412
    return-object v1

    .line 413
    .end local v0    # "mATM":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v1    # "field":Ljava/lang/reflect/Field;
    :catch_f
    move-exception v0

    .line 414
    .local v0, "e":Ljava/lang/Exception;
    const/4 v1, 0x0

    return-object v1
.end method

.method private getActiveServicesMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .registers 5
    .param p1, "func"    # Ljava/lang/String;
    .param p2, "cls"    # [Ljava/lang/Class;

    .line 336
    :try_start_0
    const-string v0, "com.android.server.am.ActiveServices"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 337
    .local v0, "activeServices":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_a} :catch_b

    return-object v1

    .line 338
    .end local v0    # "activeServices":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :catch_b
    move-exception v0

    .line 339
    .local v0, "e":Ljava/lang/Exception;
    const/4 v1, 0x0

    return-object v1
.end method

.method private getActivityManagerService()Ljava/lang/Class;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 277
    :try_start_0
    const-string v0, "com.android.server.am.ActivityManagerService"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 278
    :catch_7
    move-exception v0

    .line 279
    .local v0, "e":Ljava/lang/Exception;
    const/4 v1, 0x0

    return-object v1
.end method

.method private getActivityRecordField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    .registers 5
    .param p1, "var"    # Ljava/lang/String;

    .line 376
    :try_start_0
    const-string v0, "com.android.server.wm.ActivityRecord"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 377
    .local v0, "mActivityRecord":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 378
    .local v1, "field":Ljava/lang/reflect/Field;
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_e} :catch_f

    .line 379
    return-object v1

    .line 380
    .end local v0    # "mActivityRecord":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v1    # "field":Ljava/lang/reflect/Field;
    :catch_f
    move-exception v0

    .line 381
    .local v0, "e":Ljava/lang/Exception;
    const/4 v1, 0x0

    return-object v1
.end method

.method private getAppErrorsMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .registers 6
    .param p1, "func"    # Ljava/lang/String;
    .param p2, "cls"    # [Ljava/lang/Class;

    .line 345
    :try_start_0
    const-string v0, "com.android.server.am.AppErrors"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 346
    .local v0, "appErrors":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 347
    .local v1, "method":Ljava/lang/reflect/Method;
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_e} :catch_f

    .line 348
    return-object v1

    .line 349
    .end local v0    # "appErrors":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v1    # "method":Ljava/lang/reflect/Method;
    :catch_f
    move-exception v0

    .line 350
    .local v0, "e":Ljava/lang/Exception;
    const/4 v1, 0x0

    return-object v1
.end method

.method private getAppProfiler()Ljava/lang/Class;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 285
    :try_start_0
    const-string v0, "com.android.server.am.AppProfiler"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 286
    :catch_7
    move-exception v0

    .line 287
    .local v0, "e":Ljava/lang/Exception;
    const/4 v1, 0x0

    return-object v1
.end method

.method private getAppProfilerField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    .registers 5
    .param p1, "var"    # Ljava/lang/String;

    .line 398
    :try_start_0
    iget-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mAppProfiler:Ljava/lang/Class;

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 399
    .local v0, "field":Ljava/lang/reflect/Field;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_a} :catch_b

    .line 400
    return-object v0

    .line 401
    .end local v0    # "field":Ljava/lang/reflect/Field;
    :catch_b
    move-exception v0

    .line 402
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "get Field failed:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AnrManager"

    invoke-static {v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 403
    const/4 v1, 0x0

    return-object v1
.end method

.method private getBatteryStatsServiceMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .registers 6
    .param p1, "func"    # Ljava/lang/String;
    .param p2, "cls"    # [Ljava/lang/Class;

    .line 325
    :try_start_0
    const-string v0, "com.android.server.am.BatteryStatsService"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 326
    .local v0, "batteryStatsService":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 327
    .local v1, "method":Ljava/lang/reflect/Method;
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_e} :catch_f

    .line 328
    return-object v1

    .line 329
    .end local v0    # "batteryStatsService":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v1    # "method":Ljava/lang/reflect/Method;
    :catch_f
    move-exception v0

    .line 330
    .local v0, "e":Ljava/lang/Exception;
    const/4 v1, 0x0

    return-object v1
.end method

.method public static getInstance()Lcom/mediatek/server/anr/AnrManagerService;
    .registers 2

    .line 430
    sget-object v0, Lcom/mediatek/server/anr/AnrManagerService;->sInstance:Lcom/mediatek/server/anr/AnrManagerService;

    if-nez v0, :cond_17

    .line 431
    sget-object v0, Lcom/mediatek/server/anr/AnrManagerService;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 432
    :try_start_7
    sget-object v1, Lcom/mediatek/server/anr/AnrManagerService;->sInstance:Lcom/mediatek/server/anr/AnrManagerService;

    if-nez v1, :cond_12

    .line 433
    new-instance v1, Lcom/mediatek/server/anr/AnrManagerService;

    invoke-direct {v1}, Lcom/mediatek/server/anr/AnrManagerService;-><init>()V

    sput-object v1, Lcom/mediatek/server/anr/AnrManagerService;->sInstance:Lcom/mediatek/server/anr/AnrManagerService;

    .line 435
    :cond_12
    monitor-exit v0

    goto :goto_17

    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_14

    throw v1

    .line 437
    :cond_17
    :goto_17
    sget-object v0, Lcom/mediatek/server/anr/AnrManagerService;->sInstance:Lcom/mediatek/server/anr/AnrManagerService;

    return-object v0
.end method

.method private getPLField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    .registers 5
    .param p1, "var"    # Ljava/lang/String;

    .line 420
    :try_start_0
    const-string v0, "com.android.server.am.ProcessList"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 421
    .local v0, "mATM":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 422
    .local v1, "field":Ljava/lang/reflect/Field;
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_e} :catch_f

    .line 423
    return-object v1

    .line 424
    .end local v0    # "mATM":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v1    # "field":Ljava/lang/reflect/Field;
    :catch_f
    move-exception v0

    .line 425
    .local v0, "e":Ljava/lang/Exception;
    const/4 v1, 0x0

    return-object v1
.end method

.method private getProcessErrorStateRecord()Ljava/lang/Class;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 269
    :try_start_0
    const-string v0, "com.android.server.am.ProcessErrorStateRecord"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 270
    :catch_7
    move-exception v0

    .line 271
    .local v0, "e":Ljava/lang/Exception;
    const/4 v1, 0x0

    return-object v1
.end method

.method private getProcessErrorStateRecordField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    .registers 4
    .param p1, "var"    # Ljava/lang/String;

    .line 366
    :try_start_0
    iget-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mProcessErrorStateRecord:Ljava/lang/Class;

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 367
    .local v0, "field":Ljava/lang/reflect/Field;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_a} :catch_b

    .line 368
    return-object v0

    .line 369
    .end local v0    # "field":Ljava/lang/reflect/Field;
    :catch_b
    move-exception v0

    .line 370
    .local v0, "e":Ljava/lang/Exception;
    const/4 v1, 0x0

    return-object v1
.end method

.method private getProcessErrorStateRecordMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .registers 6
    .param p1, "func"    # Ljava/lang/String;
    .param p2, "cls"    # [Ljava/lang/Class;

    .line 304
    :try_start_0
    iget-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mProcessErrorStateRecord:Ljava/lang/Class;

    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 305
    .local v0, "method":Ljava/lang/reflect/Method;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_a} :catch_b

    .line 306
    return-object v0

    .line 307
    .end local v0    # "method":Ljava/lang/reflect/Method;
    :catch_b
    move-exception v0

    .line 308
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getProcessErrorStateRecordMethod Exception: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AnrManager"

    invoke-static {v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 309
    const/4 v1, 0x0

    return-object v1
.end method

.method private getProcessRecord()Ljava/lang/Class;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 261
    :try_start_0
    const-string v0, "com.android.server.am.ProcessRecord"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_6} :catch_7

    return-object v0

    .line 262
    :catch_7
    move-exception v0

    .line 263
    .local v0, "e":Ljava/lang/Exception;
    const/4 v1, 0x0

    return-object v1
.end method

.method private getProcessRecordField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    .registers 4
    .param p1, "var"    # Ljava/lang/String;

    .line 356
    :try_start_0
    iget-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mProcessRecord:Ljava/lang/Class;

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 357
    .local v0, "field":Ljava/lang/reflect/Field;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_a} :catch_b

    .line 358
    return-object v0

    .line 359
    .end local v0    # "field":Ljava/lang/reflect/Field;
    :catch_b
    move-exception v0

    .line 360
    .local v0, "e":Ljava/lang/Exception;
    const/4 v1, 0x0

    return-object v1
.end method

.method private getProcessRecordMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    .registers 6
    .param p1, "func"    # Ljava/lang/String;
    .param p2, "cls"    # [Ljava/lang/Class;

    .line 293
    :try_start_0
    iget-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mProcessRecord:Ljava/lang/Class;

    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 294
    .local v0, "method":Ljava/lang/reflect/Method;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_a} :catch_b

    .line 295
    return-object v0

    .line 296
    .end local v0    # "method":Ljava/lang/reflect/Method;
    :catch_b
    move-exception v0

    .line 297
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getProcessRecordMethod Exception: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AnrManager"

    invoke-static {v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 298
    const/4 v1, 0x0

    return-object v1
.end method

.method private isBuiltinApp(Landroid/content/pm/ApplicationInfo;)Z
    .registers 4
    .param p1, "appInfo"    # Landroid/content/pm/ApplicationInfo;

    .line 1830
    iget v0, p1, Landroid/content/pm/ApplicationInfo;->flags:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-nez v0, :cond_e

    iget v0, p1, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_d

    goto :goto_e

    :cond_d
    const/4 v1, 0x0

    :cond_e
    :goto_e
    return v1
.end method

.method private isException()Ljava/lang/Boolean;
    .registers 4

    .line 1453
    :try_start_0
    const-string v0, "free"

    .line 1455
    .local v0, "status":Ljava/lang/String;
    const-string v1, "vendor.debug.mtk.aee.status"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_38

    const-string v1, "vendor.debug.mtk.aee.status64"

    .line 1457
    invoke-static {v1, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_38

    const-string v1, "vendor.debug.mtk.aee.vstatus"

    .line 1459
    invoke-static {v1, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_38

    const-string v1, "vendor.debug.mtk.aee.vstatus64"

    .line 1461
    invoke-static {v1, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_38

    .line 1463
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1
    :try_end_37
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_37} :catch_39

    return-object v1

    .line 1467
    .end local v0    # "status":Ljava/lang/String;
    :cond_38
    goto :goto_56

    .line 1465
    :catch_39
    move-exception v0

    .line 1466
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isException: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AnrManager"

    invoke-static {v2, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1468
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_56
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method private needAnrDump(Landroid/content/pm/ApplicationInfo;)Z
    .registers 4
    .param p1, "appInfo"    # Landroid/content/pm/ApplicationInfo;

    .line 1838
    invoke-direct {p0, p1}, Lcom/mediatek/server/anr/AnrManagerService;->isBuiltinApp(Landroid/content/pm/ApplicationInfo;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_11

    const-string v0, "persist.vendor.anr.dumpthr"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_11

    :cond_10
    const/4 v1, 0x0

    :cond_11
    :goto_11
    return v1
.end method

.method private writeStringToFile(Ljava/lang/String;Ljava/lang/String;)V
    .registers 12
    .param p1, "filepath"    # Ljava/lang/String;
    .param p2, "string"    # Ljava/lang/String;

    .line 1799
    const-string v0, "writeStringToFile close error: "

    const-string v1, " "

    const-string v2, "AnrManager"

    if-nez p1, :cond_9

    .line 1800
    return-void

    .line 1803
    :cond_9
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1804
    .local v3, "file":Ljava/io/File;
    const/4 v4, 0x0

    .line 1806
    .local v4, "out":Ljava/io/FileOutputStream;
    invoke-static {}, Landroid/os/StrictMode;->allowThreadDiskReads()Landroid/os/StrictMode$ThreadPolicy;

    move-result-object v5

    .line 1807
    .local v5, "oldPolicy":Landroid/os/StrictMode$ThreadPolicy;
    invoke-static {}, Landroid/os/StrictMode;->allowThreadDiskWrites()Landroid/os/StrictMode$ThreadPolicy;

    .line 1810
    :try_start_16
    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move-object v4, v6

    .line 1811
    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/io/FileOutputStream;->write([B)V

    .line 1812
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->flush()V
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_26} :catch_52
    .catchall {:try_start_16 .. :try_end_26} :catchall_50

    .line 1817
    nop

    .line 1819
    :try_start_27
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_2a
    .catch Ljava/io/IOException; {:try_start_27 .. :try_end_2a} :catch_2b

    .line 1823
    :goto_2a
    goto :goto_4c

    .line 1820
    :catch_2b
    move-exception v6

    .line 1821
    .local v6, "ioe":Ljava/io/IOException;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    :goto_31
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1822
    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1821
    invoke-static {v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1825
    .end local v6    # "ioe":Ljava/io/IOException;
    :cond_4c
    :goto_4c
    invoke-static {v5}, Landroid/os/StrictMode;->setThreadPolicy(Landroid/os/StrictMode$ThreadPolicy;)V

    .line 1826
    goto :goto_83

    .line 1817
    :catchall_50
    move-exception v6

    goto :goto_84

    .line 1813
    :catch_52
    move-exception v6

    .line 1814
    .local v6, "e":Ljava/io/IOException;
    :try_start_53
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "writeStringToFile error: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 1815
    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 1814
    invoke-static {v2, v7}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_75
    .catchall {:try_start_53 .. :try_end_75} :catchall_50

    .line 1817
    nop

    .end local v6    # "e":Ljava/io/IOException;
    if-eqz v4, :cond_4c

    .line 1819
    :try_start_78
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_7b
    .catch Ljava/io/IOException; {:try_start_78 .. :try_end_7b} :catch_7c

    goto :goto_2a

    .line 1820
    :catch_7c
    move-exception v6

    .line 1821
    .local v6, "ioe":Ljava/io/IOException;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    goto :goto_31

    .line 1827
    .end local v6    # "ioe":Ljava/io/IOException;
    :goto_83
    return-void

    .line 1817
    :goto_84
    if-eqz v4, :cond_ab

    .line 1819
    :try_start_86
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_89
    .catch Ljava/io/IOException; {:try_start_86 .. :try_end_89} :catch_8a

    .line 1823
    goto :goto_ab

    .line 1820
    :catch_8a
    move-exception v7

    .line 1821
    .local v7, "ioe":Ljava/io/IOException;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1822
    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1821
    invoke-static {v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1825
    .end local v7    # "ioe":Ljava/io/IOException;
    :cond_ab
    :goto_ab
    invoke-static {v5}, Landroid/os/StrictMode;->setThreadPolicy(Landroid/os/StrictMode$ThreadPolicy;)V

    .line 1826
    throw v6
.end method


# virtual methods
.method public checkAnrDebugMechanism()I
    .registers 4

    .line 1489
    sget-boolean v0, Lcom/mediatek/server/anr/AnrManagerService;->sEnhanceEnable:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 1490
    return v1

    .line 1492
    :cond_6
    const/4 v0, -0x1

    iget v2, p0, Lcom/mediatek/server/anr/AnrManagerService;->mAnrOption:I

    if-ne v0, v2, :cond_19

    .line 1493
    const/4 v0, 0x2

    .line 1494
    .local v0, "option":I
    sget-boolean v2, Lcom/mediatek/server/anr/AnrManagerService;->IS_USER_LOAD:Z

    if-eqz v2, :cond_11

    .line 1495
    const/4 v0, 0x1

    .line 1497
    :cond_11
    const-string v2, "persist.vendor.anr.enhancement"

    invoke-static {v2, v0}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/mediatek/server/anr/AnrManagerService;->mAnrOption:I

    .line 1500
    .end local v0    # "option":I
    :cond_19
    iget v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mAnrOption:I

    const/4 v2, 0x2

    packed-switch v0, :pswitch_data_24

    .line 1508
    return v2

    .line 1502
    :pswitch_20
    return v2

    .line 1504
    :pswitch_21
    const/4 v0, 0x1

    return v0

    .line 1506
    :pswitch_23
    return v1

    :pswitch_data_24
    .packed-switch 0x0
        :pswitch_23
        :pswitch_21
        :pswitch_20
    .end packed-switch
.end method

.method public copyFile(Ljava/io/File;Ljava/io/File;)Z
    .registers 7
    .param p1, "srcFile"    # Ljava/io/File;
    .param p2, "destFile"    # Ljava/io/File;

    .line 1656
    const/4 v0, 0x0

    .line 1658
    .local v0, "result":Z
    :try_start_1
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_8

    .line 1659
    return v0

    .line 1661
    :cond_8
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1b

    .line 1662
    invoke-virtual {p2}, Ljava/io/File;->createNewFile()Z

    .line 1663
    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x1b6

    const/4 v3, -0x1

    invoke-static {v1, v2, v3, v3}, Landroid/os/FileUtils;->setPermissions(Ljava/lang/String;III)I

    .line 1666
    :cond_1b
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_20
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_20} :catch_30

    .line 1668
    .local v1, "in":Ljava/io/InputStream;
    :try_start_20
    invoke-virtual {p0, v1, p2}, Lcom/mediatek/server/anr/AnrManagerService;->copyToFile(Ljava/io/InputStream;Ljava/io/File;)Z

    move-result v2
    :try_end_24
    .catchall {:try_start_20 .. :try_end_24} :catchall_2a

    move v0, v2

    .line 1670
    :try_start_25
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 1671
    nop

    .line 1675
    .end local v1    # "in":Ljava/io/InputStream;
    goto :goto_39

    .line 1670
    .restart local v1    # "in":Ljava/io/InputStream;
    :catchall_2a
    move-exception v2

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 1671
    nop

    .end local v0    # "result":Z
    .end local p0    # "this":Lcom/mediatek/server/anr/AnrManagerService;
    .end local p1    # "srcFile":Ljava/io/File;
    .end local p2    # "destFile":Ljava/io/File;
    throw v2
    :try_end_30
    .catch Ljava/io/IOException; {:try_start_25 .. :try_end_30} :catch_30

    .line 1672
    .end local v1    # "in":Ljava/io/InputStream;
    .restart local v0    # "result":Z
    .restart local p0    # "this":Lcom/mediatek/server/anr/AnrManagerService;
    .restart local p1    # "srcFile":Ljava/io/File;
    .restart local p2    # "destFile":Ljava/io/File;
    :catch_30
    move-exception v1

    .line 1673
    .local v1, "e":Ljava/io/IOException;
    const-string v2, "AnrManager"

    const-string v3, "createFile fail"

    invoke-static {v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1674
    const/4 v0, 0x0

    .line 1676
    .end local v1    # "e":Ljava/io/IOException;
    :goto_39
    return v0
.end method

.method public copyToFile(Ljava/io/InputStream;Ljava/io/File;)Z
    .registers 11
    .param p1, "inputStream"    # Ljava/io/InputStream;
    .param p2, "destFile"    # Ljava/io/File;

    .line 1680
    const-string v0, "close failed.."

    const-string v1, "AnrManager"

    const/4 v2, 0x0

    .line 1682
    .local v2, "out":Ljava/io/FileOutputStream;
    const/4 v3, 0x0

    :try_start_6
    new-instance v4, Ljava/io/FileOutputStream;

    const/4 v5, 0x1

    invoke-direct {v4, p2, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    move-object v2, v4

    .line 1683
    const/16 v4, 0x1000

    new-array v4, v4, [B

    .line 1685
    .local v4, "buffer":[B
    :goto_11
    invoke-virtual {p1, v4}, Ljava/io/InputStream;->read([B)I

    move-result v6

    move v7, v6

    .local v7, "bytesRead":I
    if-ltz v6, :cond_1c

    .line 1686
    invoke-virtual {v2, v4, v3, v7}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_11

    .line 1688
    :cond_1c
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->flush()V

    .line 1689
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/FileDescriptor;->sync()V
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_26} :catch_32
    .catchall {:try_start_6 .. :try_end_26} :catchall_30

    .line 1695
    .end local v4    # "buffer":[B
    .end local v7    # "bytesRead":I
    :try_start_26
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_29
    .catch Ljava/io/IOException; {:try_start_26 .. :try_end_29} :catch_2a

    .line 1698
    goto :goto_2f

    .line 1696
    :catch_2a
    move-exception v3

    .line 1697
    .local v3, "e":Ljava/io/IOException;
    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1699
    .end local v3    # "e":Ljava/io/IOException;
    nop

    .line 1700
    :goto_2f
    return v5

    .line 1694
    :catchall_30
    move-exception v3

    goto :goto_46

    .line 1690
    :catch_32
    move-exception v4

    .line 1691
    .local v4, "e":Ljava/io/IOException;
    :try_start_33
    const-string v5, "copyToFile fail"

    invoke-static {v1, v5, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_38
    .catchall {:try_start_33 .. :try_end_38} :catchall_30

    .line 1692
    nop

    .line 1695
    if-eqz v2, :cond_44

    :try_start_3b
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_3e
    .catch Ljava/io/IOException; {:try_start_3b .. :try_end_3e} :catch_3f

    goto :goto_44

    .line 1696
    :catch_3f
    move-exception v5

    .line 1697
    .local v5, "e":Ljava/io/IOException;
    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_45

    .line 1698
    .end local v5    # "e":Ljava/io/IOException;
    :cond_44
    :goto_44
    nop

    .line 1692
    :goto_45
    return v3

    .line 1695
    .end local v4    # "e":Ljava/io/IOException;
    :goto_46
    if-eqz v2, :cond_51

    :try_start_48
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_4b
    .catch Ljava/io/IOException; {:try_start_48 .. :try_end_4b} :catch_4c

    goto :goto_51

    .line 1696
    :catch_4c
    move-exception v4

    .line 1697
    .restart local v4    # "e":Ljava/io/IOException;
    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_52

    .line 1698
    .end local v4    # "e":Ljava/io/IOException;
    :cond_51
    :goto_51
    nop

    .line 1699
    :goto_52
    throw v3
.end method

.method public createFile(Ljava/lang/String;)Ljava/io/File;
    .registers 5
    .param p1, "filepath"    # Ljava/lang/String;

    .line 1647
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1648
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_25

    .line 1649
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " isn\'t exist"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AnrManager"

    invoke-static {v2, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1650
    const/4 v1, 0x0

    return-object v1

    .line 1652
    :cond_25
    return-object v0
.end method

.method public dumpBinderInfo(I)V
    .registers 8
    .param p1, "pid"    # I

    .line 1726
    const-string v0, "AnrManager"

    const-string v1, "/data/anr/binderinfo"

    :try_start_4
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1727
    .local v2, "binderinfo":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_31

    .line 1728
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    move-result v3

    if-nez v3, :cond_1b

    .line 1729
    const-string v1, "dumpBinderInfo fail due to file likely to be locked by others"

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1731
    return-void

    .line 1733
    :cond_1b
    invoke-virtual {v2}, Ljava/io/File;->createNewFile()Z

    move-result v3

    if-nez v3, :cond_27

    .line 1734
    const-string v1, "dumpBinderInfo fail due to file cannot be created"

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1736
    return-void

    .line 1738
    :cond_27
    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x1b6

    const/4 v5, -0x1

    invoke-static {v3, v4, v5, v5}, Landroid/os/FileUtils;->setPermissions(Ljava/lang/String;III)I

    .line 1741
    :cond_31
    const-string v3, "/dev/binderfs/binder_logs/failed_transaction_log"

    invoke-virtual {p0, v3}, Lcom/mediatek/server/anr/AnrManagerService;->createFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    .line 1742
    .local v3, "file":Ljava/io/File;
    if-eqz v3, :cond_41

    .line 1743
    const-string v4, "------ BINDER FAILED TRANSACTION LOG ------\n"

    invoke-virtual {p0, v1, v4}, Lcom/mediatek/server/anr/AnrManagerService;->stringToFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 1745
    invoke-virtual {p0, v3, v2}, Lcom/mediatek/server/anr/AnrManagerService;->copyFile(Ljava/io/File;Ljava/io/File;)Z

    .line 1748
    :cond_41
    const-string v4, "/dev/binderfs/binder_logs/timeout_log"

    invoke-virtual {p0, v4}, Lcom/mediatek/server/anr/AnrManagerService;->createFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    move-object v3, v4

    .line 1749
    if-eqz v3, :cond_52

    .line 1750
    const-string v4, "------ BINDER TIMEOUT LOG ------\n"

    invoke-virtual {p0, v1, v4}, Lcom/mediatek/server/anr/AnrManagerService;->stringToFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 1752
    invoke-virtual {p0, v3, v2}, Lcom/mediatek/server/anr/AnrManagerService;->copyFile(Ljava/io/File;Ljava/io/File;)Z

    .line 1755
    :cond_52
    const-string v4, "/dev/binderfs/binder_logs/transaction_log"

    invoke-virtual {p0, v4}, Lcom/mediatek/server/anr/AnrManagerService;->createFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    move-object v3, v4

    .line 1756
    if-eqz v3, :cond_63

    .line 1757
    const-string v4, "------ BINDER TRANSACTION LOG ------\n"

    invoke-virtual {p0, v1, v4}, Lcom/mediatek/server/anr/AnrManagerService;->stringToFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 1759
    invoke-virtual {p0, v3, v2}, Lcom/mediatek/server/anr/AnrManagerService;->copyFile(Ljava/io/File;Ljava/io/File;)Z

    .line 1762
    :cond_63
    const-string v4, "/dev/binderfs/binder_logs/transactions"

    invoke-virtual {p0, v4}, Lcom/mediatek/server/anr/AnrManagerService;->createFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    move-object v3, v4

    .line 1763
    if-eqz v3, :cond_74

    .line 1764
    const-string v4, "------ BINDER TRANSACTIONS ------\n"

    invoke-virtual {p0, v1, v4}, Lcom/mediatek/server/anr/AnrManagerService;->stringToFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 1766
    invoke-virtual {p0, v3, v2}, Lcom/mediatek/server/anr/AnrManagerService;->copyFile(Ljava/io/File;Ljava/io/File;)Z

    .line 1769
    :cond_74
    const-string v4, "/dev/binderfs/binder_logs/stats"

    invoke-virtual {p0, v4}, Lcom/mediatek/server/anr/AnrManagerService;->createFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    move-object v3, v4

    .line 1770
    if-eqz v3, :cond_85

    .line 1771
    const-string v4, "------ BINDER STATS ------\n"

    invoke-virtual {p0, v1, v4}, Lcom/mediatek/server/anr/AnrManagerService;->stringToFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 1773
    invoke-virtual {p0, v3, v2}, Lcom/mediatek/server/anr/AnrManagerService;->copyFile(Ljava/io/File;Ljava/io/File;)Z

    .line 1776
    :cond_85
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "/dev/binderfs/binder_logs/proc/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 1777
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1778
    .local v4, "filepath":Ljava/lang/String;
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v3, v5

    .line 1780
    nop

    .line 1781
    const-string v5, "------ BINDER PROCESS STATE: $i ------\n"

    invoke-virtual {p0, v1, v5}, Lcom/mediatek/server/anr/AnrManagerService;->stringToFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 1783
    invoke-virtual {p0, v3, v2}, Lcom/mediatek/server/anr/AnrManagerService;->copyFile(Ljava/io/File;Ljava/io/File;)Z
    :try_end_ab
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_ab} :catch_ac

    .line 1788
    .end local v2    # "binderinfo":Ljava/io/File;
    .end local v3    # "file":Ljava/io/File;
    .end local v4    # "filepath":Ljava/lang/String;
    goto :goto_b2

    .line 1786
    :catch_ac
    move-exception v1

    .line 1787
    .local v1, "e":Ljava/io/IOException;
    const-string v2, "dumpBinderInfo fail"

    invoke-static {v0, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1789
    .end local v1    # "e":Ljava/io/IOException;
    :goto_b2
    return-void
.end method

.method public enableTraceLog(Z)V
    .registers 4
    .param p1, "enable"    # Z

    .line 1792
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "enableTraceLog: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AnrManager"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1793
    iget-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->exceptionLog:Lcom/mediatek/aee/ExceptionLog;

    if-eqz v0, :cond_21

    .line 1794
    iget-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->exceptionLog:Lcom/mediatek/aee/ExceptionLog;

    invoke-virtual {v0, p1}, Lcom/mediatek/aee/ExceptionLog;->switchFtrace(I)V

    .line 1796
    :cond_21
    return-void
.end method

.method public getAndroidTime()Ljava/lang/String;
    .registers 7

    .line 1635
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd HH:mm:ss.SS"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 1637
    .local v0, "simpleDateFormat":Ljava/text/SimpleDateFormat;
    new-instance v1, Ljava/util/Date;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V

    .line 1638
    .local v1, "date":Ljava/util/Date;
    new-instance v2, Ljava/util/Formatter;

    invoke-direct {v2}, Ljava/util/Formatter;-><init>()V

    .line 1639
    .local v2, "formatter":Ljava/util/Formatter;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Android time :["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1640
    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "] ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1643
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    long-to-float v4, v4

    const/high16 v5, 0x447a0000    # 1000.0f

    div-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    .line 1642
    const-string v5, "%.3f"

    invoke-virtual {v2, v5, v4}, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "]\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1639
    return-object v3
.end method

.method public getProcessState()Ljava/lang/String;
    .registers 5

    .line 1628
    sget-object v0, Lcom/mediatek/server/anr/AnrManagerService;->mAnrProcessStats:Lcom/android/internal/os/ProcessCpuTracker;

    monitor-enter v0

    .line 1629
    :try_start_3
    sget-object v1, Lcom/mediatek/server/anr/AnrManagerService;->mAnrProcessStats:Lcom/android/internal/os/ProcessCpuTracker;

    .line 1630
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 1629
    invoke-virtual {v1, v2, v3}, Lcom/android/internal/os/ProcessCpuTracker;->printCurrentState(J)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 1631
    :catchall_f
    move-exception v1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw v1
.end method

.method public informMessageDump(Ljava/lang/String;I)V
    .registers 6
    .param p1, "MessageInfo"    # Ljava/lang/String;
    .param p2, "pid"    # I

    .line 1472
    sget-object v0, Lcom/mediatek/server/anr/AnrManagerService;->mMessageMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 1473
    sget-object v0, Lcom/mediatek/server/anr/AnrManagerService;->mMessageMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1474
    .local v0, "tmpString":Ljava/lang/String;
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const v2, 0xc350

    if-le v1, v2, :cond_23

    .line 1475
    const-string v0, ""

    .line 1477
    :cond_23
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1478
    sget-object v1, Lcom/mediatek/server/anr/AnrManagerService;->mMessageMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1479
    .end local v0    # "tmpString":Ljava/lang/String;
    goto :goto_55

    .line 1480
    :cond_3e
    sget-object v0, Lcom/mediatek/server/anr/AnrManagerService;->mMessageMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v0

    const/4 v1, 0x5

    if-le v0, v1, :cond_4c

    .line 1481
    sget-object v0, Lcom/mediatek/server/anr/AnrManagerService;->mMessageMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 1483
    :cond_4c
    sget-object v0, Lcom/mediatek/server/anr/AnrManagerService;->mMessageMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1485
    :goto_55
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "informMessageDump pid= "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AnrManager"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1486
    return-void
.end method

.method public isAnrDeferrable()Z
    .registers 18

    .line 1533
    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/server/anr/AnrManagerService;->checkAnrDebugMechanism()I

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_a

    .line 1534
    return v2

    .line 1537
    :cond_a
    const-string v1, "dexopt"

    const-string v3, "vendor.anr.autotest"

    invoke-static {v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v4, 0x1

    const-string v5, "AnrManager"

    if-eqz v1, :cond_21

    .line 1538
    const-string v1, "We are doing TestDexOptSkipANR; return true in this case"

    invoke-static {v5, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1540
    return v4

    .line 1542
    :cond_21
    const-string v1, "enable"

    invoke-static {v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_33

    .line 1543
    const-string v1, "Do Auto Test, don\'t skip ANR"

    invoke-static {v5, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1544
    return v2

    .line 1547
    :cond_33
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    .line 1548
    .local v6, "now":J
    sget-boolean v1, Lcom/mediatek/server/anr/AnrManagerService;->IS_USER_BUILD:Z

    if-nez v1, :cond_fc

    .line 1549
    iget-wide v8, v0, Lcom/mediatek/server/anr/AnrManagerService;->mEventBootCompleted:J

    const-wide/16 v10, 0x0

    cmp-long v1, v8, v10

    if-eqz v1, :cond_d9

    iget-wide v8, v0, Lcom/mediatek/server/anr/AnrManagerService;->mEventBootCompleted:J

    sub-long v8, v6, v8

    const-wide/16 v12, 0x7530

    cmp-long v1, v8, v12

    if-gez v1, :cond_4f

    goto/16 :goto_d9

    .line 1556
    :cond_4f
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/server/anr/AnrManagerService;->isException()Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_5f

    .line 1557
    const-string v1, "isAnrDeferrable(): true since exception"

    invoke-static {v5, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1558
    return v4

    .line 1560
    :cond_5f
    sget-object v1, Lcom/mediatek/server/anr/AnrManagerService;->mAnrProcessStats:Lcom/android/internal/os/ProcessCpuTracker;

    invoke-virtual {v1}, Lcom/android/internal/os/ProcessCpuTracker;->getTotalCpuPercent()F

    move-result v1

    .line 1561
    .local v1, "lastCpuUsage":F
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/server/anr/AnrManagerService;->updateProcessStats()V

    .line 1562
    sget-object v3, Lcom/mediatek/server/anr/AnrManagerService;->mAnrProcessStats:Lcom/android/internal/os/ProcessCpuTracker;

    invoke-virtual {v3}, Lcom/android/internal/os/ProcessCpuTracker;->getTotalCpuPercent()F

    move-result v3

    .line 1563
    .local v3, "currentCpuUsage":F
    const/high16 v8, 0x42b40000    # 90.0f

    cmpl-float v9, v1, v8

    if-lez v9, :cond_d6

    cmpl-float v8, v3, v8

    if-lez v8, :cond_d6

    .line 1565
    iget-wide v8, v0, Lcom/mediatek/server/anr/AnrManagerService;->mCpuDeferred:J

    cmp-long v8, v8, v10

    const-string v9, ", mCpuDeferred = "

    const-string v12, "isAnrDeferrable(): true since CpuUsage = "

    if-nez v8, :cond_a3

    .line 1566
    iput-wide v6, v0, Lcom/mediatek/server/anr/AnrManagerService;->mCpuDeferred:J

    .line 1567
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v8, v0, Lcom/mediatek/server/anr/AnrManagerService;->mCpuDeferred:J

    invoke-virtual {v2, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1570
    return v4

    .line 1571
    :cond_a3
    iget-wide v13, v0, Lcom/mediatek/server/anr/AnrManagerService;->mCpuDeferred:J

    sub-long v13, v6, v13

    const-wide/16 v15, 0x1f40

    cmp-long v8, v13, v15

    if-gez v8, :cond_d6

    .line 1572
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v8, v0, Lcom/mediatek/server/anr/AnrManagerService;->mCpuDeferred:J

    invoke-virtual {v2, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v8, ", now = "

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1575
    return v4

    .line 1578
    :cond_d6
    iput-wide v10, v0, Lcom/mediatek/server/anr/AnrManagerService;->mCpuDeferred:J

    goto :goto_fc

    .line 1552
    .end local v1    # "lastCpuUsage":F
    .end local v3    # "currentCpuUsage":F
    :cond_d9
    :goto_d9
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isAnrDeferrable(): true since mEventBootCompleted = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, v0, Lcom/mediatek/server/anr/AnrManagerService;->mEventBootCompleted:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " now = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1555
    return v4

    .line 1581
    :cond_fc
    :goto_fc
    return v2
.end method

.method public isAnrFlowSkipped(ILjava/lang/String;Ljava/lang/String;Lcom/android/server/am/ProcessRecord;)Z
    .registers 11
    .param p1, "appPid"    # I
    .param p2, "appProcessName"    # Ljava/lang/String;
    .param p3, "annotation"    # Ljava/lang/String;
    .param p4, "mApp"    # Lcom/android/server/am/ProcessRecord;

    .line 1591
    const/4 v0, -0x1

    iget v1, p0, Lcom/mediatek/server/anr/AnrManagerService;->mAnrFlow:I

    const/4 v2, 0x0

    if-ne v0, v1, :cond_e

    .line 1592
    const-string v0, "persist.vendor.dbg.anrflow"

    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mAnrFlow:I

    .line 1595
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isANRFlowSkipped() AnrFlow = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/server/anr/AnrManagerService;->mAnrFlow:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AnrManager"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1597
    iget v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mAnrFlow:I

    const/4 v3, 0x1

    const-string v4, "Skipping ANR flow: "

    const-string v5, " "

    packed-switch v0, :pswitch_data_a6

    .line 1613
    return v2

    .line 1605
    :pswitch_33
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    if-eq p1, v0, :cond_7e

    .line 1606
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1608
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Skipping ANR flow and Kill process dicectly("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ") due to ANR"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1609
    iget-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v0, p4}, Lcom/android/server/am/ActivityManagerService;->killAppAtUsersRequest(Lcom/android/server/am/ProcessRecord;)V

    .line 1611
    :cond_7e
    return v3

    .line 1601
    :pswitch_7f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1603
    return v3

    .line 1599
    :pswitch_a4
    return v2

    nop

    :pswitch_data_a6
    .packed-switch 0x0
        :pswitch_a4
        :pswitch_7f
        :pswitch_33
    .end packed-switch
.end method

.method public isJavaProcess(I)Z
    .registers 8
    .param p1, "pid"    # I

    .line 1427
    const/4 v0, 0x0

    if-gtz p1, :cond_4

    .line 1428
    return v0

    .line 1431
    :cond_4
    sget-object v1, Lcom/mediatek/server/anr/AnrManagerService;->mZygotePids:[I

    if-nez v1, :cond_16

    .line 1432
    const-string v1, "zygote64"

    const-string v2, "zygote"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 1436
    .local v1, "commands":[Ljava/lang/String;
    invoke-static {v1}, Landroid/os/Process;->getPidsForCommands([Ljava/lang/String;)[I

    move-result-object v2

    sput-object v2, Lcom/mediatek/server/anr/AnrManagerService;->mZygotePids:[I

    .line 1439
    .end local v1    # "commands":[Ljava/lang/String;
    :cond_16
    sget-object v1, Lcom/mediatek/server/anr/AnrManagerService;->mZygotePids:[I

    if-eqz v1, :cond_2d

    .line 1440
    invoke-static {p1}, Landroid/os/Process;->getParentPid(I)I

    move-result v1

    .line 1441
    .local v1, "parentPid":I
    sget-object v2, Lcom/mediatek/server/anr/AnrManagerService;->mZygotePids:[I

    array-length v3, v2

    move v4, v0

    :goto_22
    if-ge v4, v3, :cond_2d

    aget v5, v2, v4

    .line 1442
    .local v5, "zygotePid":I
    if-ne v1, v5, :cond_2a

    .line 1443
    const/4 v0, 0x1

    return v0

    .line 1441
    .end local v5    # "zygotePid":I
    :cond_2a
    add-int/lit8 v4, v4, 0x1

    goto :goto_22

    .line 1447
    .end local v1    # "parentPid":I
    :cond_2d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pid: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " is not a Java process"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AnrManager"

    invoke-static {v2, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1448
    return v0
.end method

.method public prepareStackTraceFile(Ljava/lang/String;)V
    .registers 8
    .param p1, "filePath"    # Ljava/lang/String;

    .line 1010
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "prepareStackTraceFile: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AnrManager"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1011
    if-eqz p1, :cond_6b

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_21

    goto :goto_6b

    .line 1015
    :cond_21
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1018
    .local v0, "traceFile":Ljava/io/File;
    :try_start_26
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    .line 1019
    .local v2, "traceDir":Ljava/io/File;
    const/4 v3, -0x1

    if-eqz v2, :cond_3f

    .line 1020
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_36

    .line 1021
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 1024
    :cond_36
    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x1fd

    invoke-static {v4, v5, v3, v3}, Landroid/os/FileUtils;->setPermissions(Ljava/lang/String;III)I

    .line 1027
    :cond_3f
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_48

    .line 1028
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z

    .line 1030
    :cond_48
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x1b6

    invoke-static {v4, v5, v3, v3}, Landroid/os/FileUtils;->setPermissions(Ljava/lang/String;III)I
    :try_end_51
    .catch Ljava/io/IOException; {:try_start_26 .. :try_end_51} :catch_53

    .line 1033
    nop

    .end local v2    # "traceDir":Ljava/io/File;
    goto :goto_6a

    .line 1031
    :catch_53
    move-exception v2

    .line 1032
    .local v2, "e":Ljava/io/IOException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unable to prepare stack trace file: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1034
    .end local v2    # "e":Ljava/io/IOException;
    :goto_6a
    return-void

    .line 1012
    .end local v0    # "traceFile":Ljava/io/File;
    :cond_6b
    :goto_6b
    return-void
.end method

.method public removeBroadcastMonitorMessage()V
    .registers 3

    .line 487
    const/4 v0, 0x2

    invoke-virtual {p0}, Lcom/mediatek/server/anr/AnrManagerService;->checkAnrDebugMechanism()I

    move-result v1

    if-ne v0, v1, :cond_e

    .line 488
    iget-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mAnrHandler:Lcom/mediatek/server/anr/AnrManagerService$AnrMonitorHandler;

    const/16 v1, 0x3e9

    invoke-virtual {v0, v1}, Lcom/mediatek/server/anr/AnrManagerService$AnrMonitorHandler;->removeMessages(I)V

    .line 490
    :cond_e
    return-void
.end method

.method public removeServiceMonitorMessage()V
    .registers 3

    .line 503
    const/4 v0, 0x2

    invoke-virtual {p0}, Lcom/mediatek/server/anr/AnrManagerService;->checkAnrDebugMechanism()I

    move-result v1

    if-ne v0, v1, :cond_e

    .line 504
    iget-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mAnrHandler:Lcom/mediatek/server/anr/AnrManagerService$AnrMonitorHandler;

    const/16 v1, 0x3ea

    invoke-virtual {v0, v1}, Lcom/mediatek/server/anr/AnrManagerService$AnrMonitorHandler;->removeMessages(I)V

    .line 506
    :cond_e
    return-void
.end method

.method public sendBroadcastMonitorMessage(JJ)V
    .registers 9
    .param p1, "timeoutTime"    # J
    .param p3, "mTimeoutPeriod"    # J

    .line 478
    const/4 v0, 0x2

    invoke-virtual {p0}, Lcom/mediatek/server/anr/AnrManagerService;->checkAnrDebugMechanism()I

    move-result v1

    if-ne v0, v1, :cond_1a

    .line 479
    iget-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mAnrHandler:Lcom/mediatek/server/anr/AnrManagerService$AnrMonitorHandler;

    .line 480
    const/16 v1, 0x3e9

    invoke-virtual {v0, v1}, Lcom/mediatek/server/anr/AnrManagerService$AnrMonitorHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 481
    .local v0, "broadcastMonitor":Landroid/os/Message;
    iget-object v1, p0, Lcom/mediatek/server/anr/AnrManagerService;->mAnrHandler:Lcom/mediatek/server/anr/AnrManagerService$AnrMonitorHandler;

    const-wide/16 v2, 0x2

    div-long v2, p3, v2

    sub-long v2, p1, v2

    invoke-virtual {v1, v0, v2, v3}, Lcom/mediatek/server/anr/AnrManagerService$AnrMonitorHandler;->sendMessageAtTime(Landroid/os/Message;J)Z

    .line 484
    .end local v0    # "broadcastMonitor":Landroid/os/Message;
    :cond_1a
    return-void
.end method

.method public sendServiceMonitorMessage()V
    .registers 7

    .line 493
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 494
    .local v0, "now":J
    const/4 v2, 0x2

    invoke-virtual {p0}, Lcom/mediatek/server/anr/AnrManagerService;->checkAnrDebugMechanism()I

    move-result v3

    if-ne v2, v3, :cond_1b

    .line 495
    iget-object v2, p0, Lcom/mediatek/server/anr/AnrManagerService;->mAnrHandler:Lcom/mediatek/server/anr/AnrManagerService$AnrMonitorHandler;

    .line 496
    const/16 v3, 0x3ea

    invoke-virtual {v2, v3}, Lcom/mediatek/server/anr/AnrManagerService$AnrMonitorHandler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    .line 497
    .local v2, "serviceMonitor":Landroid/os/Message;
    iget-object v3, p0, Lcom/mediatek/server/anr/AnrManagerService;->mAnrHandler:Lcom/mediatek/server/anr/AnrManagerService$AnrMonitorHandler;

    const-wide/16 v4, 0x3415

    add-long/2addr v4, v0

    invoke-virtual {v3, v2, v4, v5}, Lcom/mediatek/server/anr/AnrManagerService$AnrMonitorHandler;->sendMessageAtTime(Landroid/os/Message;J)Z

    .line 500
    .end local v2    # "serviceMonitor":Landroid/os/Message;
    :cond_1b
    return-void
.end method

.method public startAnrDump(Lcom/android/server/am/ActivityManagerService;Lcom/android/server/am/ProcessErrorStateRecord;Ljava/lang/String;Landroid/content/pm/ApplicationInfo;Ljava/lang/String;Lcom/android/server/am/ProcessRecord;ZLjava/lang/String;ZJZLjava/util/UUID;Ljava/lang/String;Ljava/util/concurrent/ExecutorService;Lcom/android/internal/os/anr/AnrLatencyTracker;Ljava/lang/String;Ljava/util/concurrent/Future;ZLjava/util/concurrent/Future;)Z
    .registers 69
    .param p1, "service"    # Lcom/android/server/am/ActivityManagerService;
    .param p2, "processESR"    # Lcom/android/server/am/ProcessErrorStateRecord;
    .param p3, "activityShortComponentName"    # Ljava/lang/String;
    .param p4, "apInfo"    # Landroid/content/pm/ApplicationInfo;
    .param p5, "parentShortComponentName"    # Ljava/lang/String;
    .param p6, "parentProcess"    # Lcom/android/server/am/ProcessRecord;
    .param p7, "aboveSystem"    # Z
    .param p8, "annotation"    # Ljava/lang/String;
    .param p9, "isSilentANR"    # Z
    .param p10, "anrTime"    # J
    .param p12, "onlyDumpSelf"    # Z
    .param p13, "errorId"    # Ljava/util/UUID;
    .param p14, "criticalEventLog"    # Ljava/lang/String;
    .param p15, "auxiliaryTaskExecutor"    # Ljava/util/concurrent/ExecutorService;
    .param p16, "latencyTracker"    # Lcom/android/internal/os/anr/AnrLatencyTracker;
    .param p17, "memoryHeaders"    # Ljava/lang/String;
    .param p19, "isContinuousAnr"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/am/ActivityManagerService;",
            "Lcom/android/server/am/ProcessErrorStateRecord;",
            "Ljava/lang/String;",
            "Landroid/content/pm/ApplicationInfo;",
            "Ljava/lang/String;",
            "Lcom/android/server/am/ProcessRecord;",
            "Z",
            "Ljava/lang/String;",
            "ZJZ",
            "Ljava/util/UUID;",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/ExecutorService;",
            "Lcom/android/internal/os/anr/AnrLatencyTracker;",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/Future<",
            "*>;Z",
            "Ljava/util/concurrent/Future<",
            "Ljava/io/File;",
            ">;)Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 515
    .local p18, "updateCpuStatsNowFirstCall":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    .local p20, "firstPidFilePromise":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/io/File;>;"
    move-object/from16 v14, p0

    move-object/from16 v15, p2

    move-object/from16 v13, p3

    move-object/from16 v12, p6

    move-object/from16 v11, p8

    const-string v0, "AnrManager"

    const-string v1, "startAnrDump"

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 516
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/server/anr/AnrManagerService;->checkAnrDebugMechanism()I

    move-result v0

    const/4 v10, 0x0

    if-nez v0, :cond_19

    .line 517
    return v10

    .line 519
    :cond_19
    iget-object v9, v15, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    .line 520
    .local v9, "app":Lcom/android/server/am/ProcessRecord;
    move-object/from16 v8, p4

    iput-object v8, v14, Lcom/mediatek/server/anr/AnrManagerService;->aInfo:Landroid/content/pm/ApplicationInfo;

    .line 521
    move-object/from16 v7, p1

    iput-object v7, v14, Lcom/mediatek/server/anr/AnrManagerService;->mService:Lcom/android/server/am/ActivityManagerService;

    .line 522
    invoke-virtual {v9}, Lcom/android/server/am/ProcessRecord;->getPid()I

    move-result v6

    .line 523
    .local v6, "pid":I
    iget v5, v9, Lcom/android/server/am/ProcessRecord;->uid:I

    .line 524
    .local v5, "uid":I
    iget v4, v9, Lcom/android/server/am/ProcessRecord;->userId:I

    .line 525
    .local v4, "userid":I
    iget-object v3, v9, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    .line 526
    .local v3, "processName":Ljava/lang/String;
    iget-object v2, v9, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    .line 527
    .local v2, "appInfo":Landroid/content/pm/ApplicationInfo;
    iget-object v0, v14, Lcom/mediatek/server/anr/AnrManagerService;->mControllerField:Ljava/lang/reflect/Field;

    iget-object v1, v14, Lcom/mediatek/server/anr/AnrManagerService;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mActivityTaskManager:Lcom/android/server/wm/ActivityTaskManagerService;

    .line 528
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/app/IActivityController;

    .line 529
    .local v1, "controller":Landroid/app/IActivityController;
    iget-object v0, v14, Lcom/mediatek/server/anr/AnrManagerService;->mService:Lcom/android/server/am/ActivityManagerService;

    .line 530
    invoke-virtual {v0}, Lcom/android/server/am/ActivityManagerService;->getPackageManagerInternal()Landroid/content/pm/PackageManagerInternal;

    move-result-object v29

    .line 532
    .local v29, "packageManagerInternal":Landroid/content/pm/PackageManagerInternal;
    const/4 v0, -0x1

    .line 533
    .local v0, "parentPid":I
    if-eqz v12, :cond_54

    .line 534
    iget-object v10, v14, Lcom/mediatek/server/anr/AnrManagerService;->mParentPidField:Ljava/lang/reflect/Field;

    invoke-virtual {v10, v12}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v0

    move/from16 v30, v0

    goto :goto_56

    .line 533
    :cond_54
    move/from16 v30, v0

    .line 537
    .end local v0    # "parentPid":I
    .local v30, "parentPid":I
    :goto_56
    invoke-virtual {v14, v6, v3, v11, v9}, Lcom/mediatek/server/anr/AnrManagerService;->isAnrFlowSkipped(ILjava/lang/String;Ljava/lang/String;Lcom/android/server/am/ProcessRecord;)Z

    move-result v0

    const/16 v31, 0x1

    if-eqz v0, :cond_5f

    .line 538
    return v31

    .line 541
    :cond_5f
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/server/anr/AnrManagerService;->checkAnrDebugMechanism()I

    move-result v0

    const/4 v10, 0x2

    if-ne v10, v0, :cond_87

    .line 543
    :try_start_66
    iget-object v0, v14, Lcom/mediatek/server/anr/AnrManagerService;->mThreadField:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v9}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/IApplicationThread;

    iget v10, v14, Lcom/mediatek/server/anr/AnrManagerService;->mAmsPid:I

    if-ne v6, v10, :cond_75

    move/from16 v10, v31

    goto :goto_76

    :cond_75
    const/4 v10, 0x0

    .line 544
    :goto_76
    invoke-interface {v0, v10}, Landroid/app/IApplicationThread;->dumpMessage(Z)V
    :try_end_79
    .catch Ljava/lang/Exception; {:try_start_66 .. :try_end_79} :catch_7c

    .line 547
    move-object/from16 v18, v1

    goto :goto_89

    .line 545
    :catch_7c
    move-exception v0

    .line 546
    .local v0, "e":Ljava/lang/Exception;
    const-string v10, "AnrManager"

    move-object/from16 v18, v1

    .end local v1    # "controller":Landroid/app/IActivityController;
    .local v18, "controller":Landroid/app/IActivityController;
    const-string v1, "Error happens when dumping message history"

    invoke-static {v10, v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_89

    .line 541
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v18    # "controller":Landroid/app/IActivityController;
    .restart local v1    # "controller":Landroid/app/IActivityController;
    :cond_87
    move-object/from16 v18, v1

    .line 549
    .end local v1    # "controller":Landroid/app/IActivityController;
    .restart local v18    # "controller":Landroid/app/IActivityController;
    :goto_89
    const/4 v0, 0x0

    .line 551
    .local v0, "anrDumpRecord":Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;
    invoke-direct {v14, v2}, Lcom/mediatek/server/anr/AnrManagerService;->needAnrDump(Landroid/content/pm/ApplicationInfo;)Z

    move-result v1

    const/4 v10, 0x0

    if-eqz v1, :cond_199

    .line 552
    const/4 v1, 0x0

    invoke-virtual {v14, v1}, Lcom/mediatek/server/anr/AnrManagerService;->enableTraceLog(Z)V

    .line 553
    new-instance v1, Lcom/mediatek/server/anr/AnrManagerService$BinderDumpThread;

    invoke-direct {v1, v14, v6}, Lcom/mediatek/server/anr/AnrManagerService$BinderDumpThread;-><init>(Lcom/mediatek/server/anr/AnrManagerService;I)V

    invoke-virtual {v1}, Lcom/mediatek/server/anr/AnrManagerService$BinderDumpThread;->start()V

    .line 554
    iget-object v1, v14, Lcom/mediatek/server/anr/AnrManagerService;->mAnrDumpManager:Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;

    iget-object v1, v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->mDumpList:Ljava/util/HashMap;

    invoke-virtual {v1, v9}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13f

    .line 555
    new-instance v19, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;

    const/4 v1, -0x1

    if-eqz v9, :cond_af

    move/from16 v20, v6

    goto :goto_b1

    :cond_af
    move/from16 v20, v1

    .line 557
    :goto_b1
    if-eqz v9, :cond_b6

    move-object/from16 v21, v3

    goto :goto_b8

    :cond_b6
    move-object/from16 v21, v10

    .line 558
    :goto_b8
    if-eqz v9, :cond_bf

    invoke-virtual {v9}, Lcom/android/server/am/ProcessRecord;->toString()Ljava/lang/String;

    move-result-object v22

    goto :goto_c1

    :cond_bf
    move-object/from16 v22, v10

    .line 560
    :goto_c1
    if-eqz v12, :cond_c6

    move/from16 v23, v30

    goto :goto_c8

    :cond_c6
    move/from16 v23, v1

    :goto_c8
    const/16 v24, 0x0

    move-object/from16 v32, v18

    const/16 v16, 0x0

    .end local v18    # "controller":Landroid/app/IActivityController;
    .local v32, "controller":Landroid/app/IActivityController;
    move-object/from16 v1, v19

    move-object/from16 v33, v2

    .end local v2    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .local v33, "appInfo":Landroid/content/pm/ApplicationInfo;
    move-object/from16 v2, p0

    move-object/from16 v34, v3

    .end local v3    # "processName":Ljava/lang/String;
    .local v34, "processName":Ljava/lang/String;
    move/from16 v3, v20

    move/from16 v35, v4

    .end local v4    # "userid":I
    .local v35, "userid":I
    move v4, v5

    move/from16 v36, v5

    .end local v5    # "uid":I
    .local v36, "uid":I
    move/from16 v5, v35

    move/from16 v37, v6

    .end local v6    # "pid":I
    .local v37, "pid":I
    move-object/from16 v6, v33

    move/from16 v7, v24

    move-object/from16 v8, v21

    move-object/from16 v38, v9

    .end local v9    # "app":Lcom/android/server/am/ProcessRecord;
    .local v38, "app":Lcom/android/server/am/ProcessRecord;
    move-object/from16 v9, v22

    move/from16 v22, v16

    move-object/from16 v10, p3

    move/from16 v11, v23

    move-object/from16 v12, p5

    move-object/from16 v13, p8

    move-wide/from16 v14, p10

    invoke-direct/range {v1 .. v15}, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;-><init>(Lcom/mediatek/server/anr/AnrManagerService;IIILandroid/content/pm/ApplicationInfo;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;J)V

    move-object/from16 v0, v19

    .line 563
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/server/anr/AnrManagerService;->checkAnrDebugMechanism()I

    move-result v1

    const/4 v10, 0x2

    if-ne v10, v1, :cond_130

    .line 564
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/server/anr/AnrManagerService;->updateProcessStats()V

    .line 565
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/server/anr/AnrManagerService;->getAndroidTime()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/server/anr/AnrManagerService;->getProcessState()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 566
    .local v1, "cpuInfo":Ljava/lang/String;
    iput-object v1, v0, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mCpuInfo:Ljava/lang/String;

    .line 567
    const-string v2, "AnrManager"

    invoke-virtual {v1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 569
    .end local v1    # "cpuInfo":Ljava/lang/String;
    :cond_130
    move-object/from16 v9, p0

    iget-object v1, v9, Lcom/mediatek/server/anr/AnrManagerService;->mAnrDumpManager:Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;

    iget-object v1, v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->mDumpList:Ljava/util/HashMap;

    invoke-static/range {v37 .. v37}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v1, v0

    goto :goto_152

    .line 554
    .end local v32    # "controller":Landroid/app/IActivityController;
    .end local v33    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .end local v34    # "processName":Ljava/lang/String;
    .end local v35    # "userid":I
    .end local v36    # "uid":I
    .end local v37    # "pid":I
    .end local v38    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v2    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .restart local v3    # "processName":Ljava/lang/String;
    .restart local v4    # "userid":I
    .restart local v5    # "uid":I
    .restart local v6    # "pid":I
    .restart local v9    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v18    # "controller":Landroid/app/IActivityController;
    :cond_13f
    move-object/from16 v33, v2

    move-object/from16 v34, v3

    move/from16 v35, v4

    move/from16 v36, v5

    move/from16 v37, v6

    move-object/from16 v38, v9

    move-object v9, v14

    move-object/from16 v32, v18

    const/4 v10, 0x2

    const/16 v22, 0x0

    .end local v2    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .end local v3    # "processName":Ljava/lang/String;
    .end local v4    # "userid":I
    .end local v5    # "uid":I
    .end local v6    # "pid":I
    .end local v9    # "app":Lcom/android/server/am/ProcessRecord;
    .end local v18    # "controller":Landroid/app/IActivityController;
    .restart local v32    # "controller":Landroid/app/IActivityController;
    .restart local v33    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .restart local v34    # "processName":Ljava/lang/String;
    .restart local v35    # "userid":I
    .restart local v36    # "uid":I
    .restart local v37    # "pid":I
    .restart local v38    # "app":Lcom/android/server/am/ProcessRecord;
    move-object v1, v0

    .line 576
    .end local v0    # "anrDumpRecord":Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;
    .local v1, "anrDumpRecord":Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;
    :goto_152
    if-eqz v1, :cond_171

    .line 577
    monitor-enter v1

    .line 578
    :try_start_155
    iget-object v11, v9, Lcom/mediatek/server/anr/AnrManagerService;->mAnrDumpManager:Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;

    const/4 v13, 0x0

    move-object v12, v1

    move/from16 v14, p9

    move-object/from16 v15, p14

    move-object/from16 v16, p15

    move-object/from16 v17, p16

    move-object/from16 v18, v38

    move-object/from16 v19, p18

    move-object/from16 v20, p17

    move-object/from16 v21, p20

    invoke-virtual/range {v11 .. v21}, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->dumpAnrDebugInfo(Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;ZZLjava/lang/String;Ljava/util/concurrent/ExecutorService;Lcom/android/internal/os/anr/AnrLatencyTracker;Lcom/android/server/am/ProcessRecord;Ljava/util/concurrent/Future;Ljava/lang/String;Ljava/util/concurrent/Future;)V

    .line 579
    monitor-exit v1

    goto :goto_171

    :catchall_16e
    move-exception v0

    monitor-exit v1
    :try_end_170
    .catchall {:try_start_155 .. :try_end_170} :catchall_16e

    throw v0

    .line 581
    :cond_171
    :goto_171
    iget-object v0, v9, Lcom/mediatek/server/anr/AnrManagerService;->mAnrDumpManager:Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;

    invoke-virtual {v0, v1}, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->removeDumpRecord(Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;)V

    .line 583
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mCpuInfo:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lcom/mediatek/server/anr/AnrManagerService;->mMessageMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static/range {v37 .. v37}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mCpuInfo:Ljava/lang/String;

    move-object v12, v1

    goto :goto_1ac

    .line 551
    .end local v1    # "anrDumpRecord":Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;
    .end local v32    # "controller":Landroid/app/IActivityController;
    .end local v33    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .end local v34    # "processName":Ljava/lang/String;
    .end local v35    # "userid":I
    .end local v36    # "uid":I
    .end local v37    # "pid":I
    .end local v38    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v0    # "anrDumpRecord":Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;
    .restart local v2    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .restart local v3    # "processName":Ljava/lang/String;
    .restart local v4    # "userid":I
    .restart local v5    # "uid":I
    .restart local v6    # "pid":I
    .restart local v9    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v18    # "controller":Landroid/app/IActivityController;
    :cond_199
    move-object/from16 v33, v2

    move-object/from16 v34, v3

    move/from16 v35, v4

    move/from16 v36, v5

    move/from16 v37, v6

    move-object/from16 v38, v9

    move-object v9, v14

    move-object/from16 v32, v18

    const/4 v10, 0x2

    const/16 v22, 0x0

    .end local v2    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .end local v3    # "processName":Ljava/lang/String;
    .end local v4    # "userid":I
    .end local v5    # "uid":I
    .end local v6    # "pid":I
    .end local v9    # "app":Lcom/android/server/am/ProcessRecord;
    .end local v18    # "controller":Landroid/app/IActivityController;
    .restart local v32    # "controller":Landroid/app/IActivityController;
    .restart local v33    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .restart local v34    # "processName":Ljava/lang/String;
    .restart local v35    # "userid":I
    .restart local v36    # "uid":I
    .restart local v37    # "pid":I
    .restart local v38    # "app":Lcom/android/server/am/ProcessRecord;
    move-object v12, v0

    .line 587
    .end local v0    # "anrDumpRecord":Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;
    .local v12, "anrDumpRecord":Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;
    :goto_1ac
    iget-object v0, v9, Lcom/mediatek/server/anr/AnrManagerService;->mTracesFile:Ljava/io/File;

    if-nez v0, :cond_1b7

    .line 589
    const/4 v0, 0x3

    move/from16 v13, v37

    .end local v37    # "pid":I
    .local v13, "pid":I
    invoke-static {v13, v0}, Landroid/os/Process;->sendSignal(II)V

    goto :goto_1e3

    .line 590
    .end local v13    # "pid":I
    .restart local v37    # "pid":I
    :cond_1b7
    move/from16 v13, v37

    .end local v37    # "pid":I
    .restart local v13    # "pid":I
    iget-object v0, v9, Lcom/mediatek/server/anr/AnrManagerService;->firstPidEndOffset:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_1e3

    .line 594
    const-wide/16 v14, 0x0

    .line 595
    .local v14, "startOffset":J
    iget-object v0, v9, Lcom/mediatek/server/anr/AnrManagerService;->firstPidEndOffset:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v16

    .line 596
    .local v16, "endOffset":J
    iget-object v0, v9, Lcom/mediatek/server/anr/AnrManagerService;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mProcessList:Lcom/android/server/am/ProcessList;

    iget-object v0, v0, Lcom/android/server/am/ProcessList;->mAppExitInfoTracker:Lcom/android/server/am/AppExitInfoTracker;

    .line 597
    invoke-virtual/range {v38 .. v38}, Lcom/android/server/am/ProcessRecord;->getPackageList()[Ljava/lang/String;

    move-result-object v3

    iget-object v4, v9, Lcom/mediatek/server/anr/AnrManagerService;->mTracesFile:Ljava/io/File;

    .line 596
    const-wide/16 v5, 0x0

    move v1, v13

    move/from16 v2, v36

    move-wide/from16 v7, v16

    invoke-virtual/range {v0 .. v8}, Lcom/android/server/am/AppExitInfoTracker;->scheduleLogAnrTrace(II[Ljava/lang/String;Ljava/io/File;JJ)V

    .line 600
    .end local v14    # "startOffset":J
    .end local v16    # "endOffset":J
    :cond_1e3
    :goto_1e3
    iget-object v0, v9, Lcom/mediatek/server/anr/AnrManagerService;->mUidField:Ljava/lang/reflect/Field;

    .line 601
    move-object/from16 v11, v38

    .end local v38    # "app":Lcom/android/server/am/ProcessRecord;
    .local v11, "app":Lcom/android/server/am/ProcessRecord;
    invoke-virtual {v0, v11}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 602
    move-object/from16 v8, v33

    .end local v33    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .local v8, "appInfo":Landroid/content/pm/ApplicationInfo;
    if-eqz v8, :cond_200

    invoke-virtual {v8}, Landroid/content/pm/ApplicationInfo;->isInstantApp()Z

    move-result v0

    if-eqz v0, :cond_1fd

    .line 603
    move v6, v10

    goto :goto_202

    .line 604
    :cond_1fd
    move/from16 v6, v31

    goto :goto_202

    .line 605
    :cond_200
    move/from16 v6, v22

    .line 606
    :goto_202
    if-eqz v11, :cond_20f

    invoke-virtual {v11}, Lcom/android/server/am/ProcessRecord;->isInterestingToUserLocked()Z

    move-result v0

    if-eqz v0, :cond_20c

    .line 607
    move v7, v10

    goto :goto_211

    .line 608
    :cond_20c
    move/from16 v7, v31

    goto :goto_211

    .line 609
    :cond_20f
    move/from16 v7, v22

    .line 610
    :goto_211
    if-eqz v11, :cond_218

    invoke-virtual {v11}, Lcom/android/server/am/ProcessRecord;->getProcessClassEnum()I

    move-result v0

    goto :goto_21a

    :cond_218
    move/from16 v0, v22

    .line 611
    :goto_21a
    if-eqz v8, :cond_21f

    iget-object v1, v8, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    goto :goto_221

    :cond_21f
    const-string v1, ""

    :goto_221
    move-object/from16 v33, v1

    iget-object v1, v9, Lcom/mediatek/server/anr/AnrManagerService;->incrementalMetrics:Landroid/os/incremental/IncrementalMetrics;

    if-eqz v1, :cond_22a

    move/from16 v37, v31

    goto :goto_22c

    :cond_22a
    move/from16 v37, v22

    :goto_22c
    iget v5, v9, Lcom/mediatek/server/anr/AnrManagerService;->loadingProgress:F

    .line 612
    iget-object v1, v9, Lcom/mediatek/server/anr/AnrManagerService;->incrementalMetrics:Landroid/os/incremental/IncrementalMetrics;

    if-eqz v1, :cond_239

    .line 613
    iget-object v1, v9, Lcom/mediatek/server/anr/AnrManagerService;->incrementalMetrics:Landroid/os/incremental/IncrementalMetrics;

    invoke-virtual {v1}, Landroid/os/incremental/IncrementalMetrics;->getMillisSinceOldestPendingRead()J

    move-result-wide v3

    goto :goto_23b

    :cond_239
    const-wide/16 v3, -0x1

    :goto_23b
    move-wide/from16 v39, v3

    .line 600
    const/16 v1, 0x4f

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const-wide/16 v17, 0x0

    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const-wide/16 v24, 0x0

    const/16 v26, 0x0

    const-wide/16 v27, -0x1

    move-object/from16 v3, v34

    move-object/from16 v4, p3

    move/from16 v38, v5

    move-object/from16 v5, p8

    move-object/from16 v41, v8

    .end local v8    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .local v41, "appInfo":Landroid/content/pm/ApplicationInfo;
    move v8, v0

    move-object/from16 v9, v33

    move/from16 v10, v37

    move-object/from16 v42, v11

    .end local v11    # "app":Lcom/android/server/am/ProcessRecord;
    .local v42, "app":Lcom/android/server/am/ProcessRecord;
    move/from16 v11, v38

    move-object/from16 v44, v12

    move/from16 v43, v13

    .end local v12    # "anrDumpRecord":Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;
    .end local v13    # "pid":I
    .local v43, "pid":I
    .local v44, "anrDumpRecord":Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;
    move-wide/from16 v12, v39

    invoke-static/range {v1 .. v28}, Lcom/android/internal/util/FrameworkStatsLog;->write(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;ZFJIIZJJIIIJIJ)V

    .line 625
    const-string v0, "AnrManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "addErrorToDropBox app = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v15, v42

    .end local v42    # "app":Lcom/android/server/am/ProcessRecord;
    .local v15, "app":Lcom/android/server/am/ProcessRecord;
    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " processName = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v14, v34

    .end local v34    # "processName":Ljava/lang/String;
    .local v14, "processName":Ljava/lang/String;
    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " activityShortComponentName = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v13, p3

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " parentShortComponentName = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v12, p5

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " parentProcess = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v11, p6

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " annotation = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v10, p8

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " mTracesFile = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v9, p0

    iget-object v2, v9, Lcom/mediatek/server/anr/AnrManagerService;->mTracesFile:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 630
    iget-object v1, v9, Lcom/mediatek/server/anr/AnrManagerService;->mService:Lcom/android/server/am/ActivityManagerService;

    const-string v2, "anr"

    .line 632
    move-object/from16 v8, v44

    .end local v44    # "anrDumpRecord":Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;
    .local v8, "anrDumpRecord":Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;
    if-eqz v8, :cond_2de

    iget-object v0, v8, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mCpuInfo:Ljava/lang/String;

    goto :goto_2e0

    :cond_2de
    const-string v0, ""

    :goto_2e0
    iget-object v7, v9, Lcom/mediatek/server/anr/AnrManagerService;->mTracesFile:Ljava/io/File;

    new-instance v6, Ljava/lang/Float;

    iget v3, v9, Lcom/mediatek/server/anr/AnrManagerService;->loadingProgress:F

    invoke-direct {v6, v3}, Ljava/lang/Float;-><init>(F)V

    iget-object v5, v9, Lcom/mediatek/server/anr/AnrManagerService;->incrementalMetrics:Landroid/os/incremental/IncrementalMetrics;

    .line 630
    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object v3, v15

    move-object v4, v14

    move-object/from16 v18, v5

    move-object/from16 v5, p3

    move-object/from16 v19, v6

    move-object/from16 v6, p5

    move-object/from16 v20, v7

    move-object/from16 v7, p6

    move-object/from16 v45, v8

    .end local v8    # "anrDumpRecord":Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;
    .local v45, "anrDumpRecord":Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;
    move-object/from16 v8, p8

    move-object v9, v0

    move-object/from16 v10, v20

    move-object/from16 v11, v16

    move-object/from16 v12, v19

    move-object/from16 v13, v18

    move-object/from16 v46, v14

    .end local v14    # "processName":Ljava/lang/String;
    .local v46, "processName":Ljava/lang/String;
    move-object/from16 v14, p13

    move-object/from16 v47, v15

    .end local v15    # "app":Lcom/android/server/am/ProcessRecord;
    .local v47, "app":Lcom/android/server/am/ProcessRecord;
    move-object/from16 v15, v17

    invoke-virtual/range {v1 .. v15}, Lcom/android/server/am/ActivityManagerService;->addErrorToDropBox(Ljava/lang/String;Lcom/android/server/am/ProcessRecord;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/am/ProcessRecord;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Landroid/app/ApplicationErrorReport$CrashInfo;Ljava/lang/Float;Landroid/os/incremental/IncrementalMetrics;Ljava/util/UUID;Lcom/android/server/am/ActivityManagerService$VolatileDropboxEntryStates;)V

    .line 635
    const-string v0, "AnrManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " controller = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v2, v32

    .end local v32    # "controller":Landroid/app/IActivityController;
    .local v2, "controller":Landroid/app/IActivityController;
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 636
    const/4 v1, 0x6

    if-eqz v2, :cond_3de

    .line 640
    nop

    .line 641
    move-object/from16 v3, v45

    .end local v45    # "anrDumpRecord":Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;
    .local v3, "anrDumpRecord":Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;
    if-eqz v3, :cond_349

    :try_start_337
    iget-object v0, v3, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mInfo:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_33d
    .catch Landroid/os/RemoteException; {:try_start_337 .. :try_end_33d} :catch_33e

    goto :goto_34b

    .line 658
    :catch_33e
    move-exception v0

    move-object/from16 v7, p0

    move/from16 v4, v43

    move-object/from16 v5, v46

    move-object/from16 v10, v47

    goto/16 :goto_3cc

    .line 642
    :cond_349
    :try_start_349
    const-string v0, ""
    :try_end_34b
    .catch Landroid/os/RemoteException; {:try_start_349 .. :try_end_34b} :catch_3c3

    .line 640
    :goto_34b
    move/from16 v4, v43

    move-object/from16 v5, v46

    .end local v43    # "pid":I
    .end local v46    # "processName":Ljava/lang/String;
    .local v4, "pid":I
    .local v5, "processName":Ljava/lang/String;
    :try_start_34f
    invoke-interface {v2, v5, v4, v0}, Landroid/app/IActivityController;->appNotResponding(Ljava/lang/String;ILjava/lang/String;)I

    move-result v0

    move v6, v0

    .line 643
    .local v6, "res":I
    const-string v0, "AnrManager"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, " res = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_36c
    .catch Landroid/os/RemoteException; {:try_start_34f .. :try_end_36c} :catch_3bd

    .line 644
    if-eqz v6, :cond_3b8

    .line 645
    if-gez v6, :cond_399

    move-object/from16 v7, p0

    :try_start_372
    iget v0, v7, Lcom/mediatek/server/anr/AnrManagerService;->mAmsPid:I

    if-eq v4, v0, :cond_39b

    .line 646
    iget-object v8, v7, Lcom/mediatek/server/anr/AnrManagerService;->mService:Lcom/android/server/am/ActivityManagerService;

    monitor-enter v8
    :try_end_379
    .catch Landroid/os/RemoteException; {:try_start_372 .. :try_end_379} :catch_397

    .line 647
    :try_start_379
    iget-object v0, v7, Lcom/mediatek/server/anr/AnrManagerService;->mKill:Ljava/lang/reflect/Method;

    const-string v9, "anr"

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static/range {v31 .. v31}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    filled-new-array {v9, v10, v11}, [Ljava/lang/Object;

    move-result-object v9
    :try_end_389
    .catchall {:try_start_379 .. :try_end_389} :catchall_390

    move-object/from16 v10, v47

    .end local v47    # "app":Lcom/android/server/am/ProcessRecord;
    .local v10, "app":Lcom/android/server/am/ProcessRecord;
    :try_start_38b
    invoke-virtual {v0, v10, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 648
    monitor-exit v8

    goto :goto_3b2

    .end local v10    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v47    # "app":Lcom/android/server/am/ProcessRecord;
    :catchall_390
    move-exception v0

    move-object/from16 v10, v47

    .end local v47    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v10    # "app":Lcom/android/server/am/ProcessRecord;
    :goto_393
    monitor-exit v8
    :try_end_394
    .catchall {:try_start_38b .. :try_end_394} :catchall_395

    .end local v2    # "controller":Landroid/app/IActivityController;
    .end local v3    # "anrDumpRecord":Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;
    .end local v4    # "pid":I
    .end local v5    # "processName":Ljava/lang/String;
    .end local v10    # "app":Lcom/android/server/am/ProcessRecord;
    .end local v29    # "packageManagerInternal":Landroid/content/pm/PackageManagerInternal;
    .end local v30    # "parentPid":I
    .end local v35    # "userid":I
    .end local v36    # "uid":I
    .end local v41    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .end local p0    # "this":Lcom/mediatek/server/anr/AnrManagerService;
    .end local p1    # "service":Lcom/android/server/am/ActivityManagerService;
    .end local p2    # "processESR":Lcom/android/server/am/ProcessErrorStateRecord;
    .end local p3    # "activityShortComponentName":Ljava/lang/String;
    .end local p4    # "apInfo":Landroid/content/pm/ApplicationInfo;
    .end local p5    # "parentShortComponentName":Ljava/lang/String;
    .end local p6    # "parentProcess":Lcom/android/server/am/ProcessRecord;
    .end local p7    # "aboveSystem":Z
    .end local p8    # "annotation":Ljava/lang/String;
    .end local p9    # "isSilentANR":Z
    .end local p10    # "anrTime":J
    .end local p12    # "onlyDumpSelf":Z
    .end local p13    # "errorId":Ljava/util/UUID;
    .end local p14    # "criticalEventLog":Ljava/lang/String;
    .end local p15    # "auxiliaryTaskExecutor":Ljava/util/concurrent/ExecutorService;
    .end local p16    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .end local p17    # "memoryHeaders":Ljava/lang/String;
    .end local p18    # "updateCpuStatsNowFirstCall":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    .end local p19    # "isContinuousAnr":Z
    .end local p20    # "firstPidFilePromise":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/io/File;>;"
    :try_start_394
    throw v0

    .restart local v2    # "controller":Landroid/app/IActivityController;
    .restart local v3    # "anrDumpRecord":Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;
    .restart local v4    # "pid":I
    .restart local v5    # "processName":Ljava/lang/String;
    .restart local v10    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v29    # "packageManagerInternal":Landroid/content/pm/PackageManagerInternal;
    .restart local v30    # "parentPid":I
    .restart local v35    # "userid":I
    .restart local v36    # "uid":I
    .restart local v41    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .restart local p0    # "this":Lcom/mediatek/server/anr/AnrManagerService;
    .restart local p1    # "service":Lcom/android/server/am/ActivityManagerService;
    .restart local p2    # "processESR":Lcom/android/server/am/ProcessErrorStateRecord;
    .restart local p3    # "activityShortComponentName":Ljava/lang/String;
    .restart local p4    # "apInfo":Landroid/content/pm/ApplicationInfo;
    .restart local p5    # "parentShortComponentName":Ljava/lang/String;
    .restart local p6    # "parentProcess":Lcom/android/server/am/ProcessRecord;
    .restart local p7    # "aboveSystem":Z
    .restart local p8    # "annotation":Ljava/lang/String;
    .restart local p9    # "isSilentANR":Z
    .restart local p10    # "anrTime":J
    .restart local p12    # "onlyDumpSelf":Z
    .restart local p13    # "errorId":Ljava/util/UUID;
    .restart local p14    # "criticalEventLog":Ljava/lang/String;
    .restart local p15    # "auxiliaryTaskExecutor":Ljava/util/concurrent/ExecutorService;
    .restart local p16    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .restart local p17    # "memoryHeaders":Ljava/lang/String;
    .restart local p18    # "updateCpuStatsNowFirstCall":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    .restart local p19    # "isContinuousAnr":Z
    .restart local p20    # "firstPidFilePromise":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/io/File;>;"
    :catchall_395
    move-exception v0

    goto :goto_393

    .line 658
    .end local v6    # "res":I
    .end local v10    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v47    # "app":Lcom/android/server/am/ProcessRecord;
    :catch_397
    move-exception v0

    goto :goto_3c0

    .line 645
    .restart local v6    # "res":I
    :cond_399
    move-object/from16 v7, p0

    :cond_39b
    move-object/from16 v10, v47

    .line 650
    .end local v47    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v10    # "app":Lcom/android/server/am/ProcessRecord;
    iget-object v8, v7, Lcom/mediatek/server/anr/AnrManagerService;->mService:Lcom/android/server/am/ActivityManagerService;

    monitor-enter v8
    :try_end_3a0
    .catch Landroid/os/RemoteException; {:try_start_394 .. :try_end_3a0} :catch_3b6

    .line 651
    :try_start_3a0
    iget-object v0, v7, Lcom/mediatek/server/anr/AnrManagerService;->mScheduleServiceTimeoutLocked:Ljava/lang/reflect/Method;

    iget-object v9, v7, Lcom/mediatek/server/anr/AnrManagerService;->mActiveServicesField:Ljava/lang/reflect/Field;

    iget-object v11, v7, Lcom/mediatek/server/anr/AnrManagerService;->mService:Lcom/android/server/am/ActivityManagerService;

    .line 652
    invoke-virtual {v9, v11}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v11

    .line 651
    invoke-virtual {v0, v9, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 654
    monitor-exit v8

    .line 656
    :goto_3b2
    return v31

    .line 654
    :catchall_3b3
    move-exception v0

    monitor-exit v8
    :try_end_3b5
    .catchall {:try_start_3a0 .. :try_end_3b5} :catchall_3b3

    .end local v2    # "controller":Landroid/app/IActivityController;
    .end local v3    # "anrDumpRecord":Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;
    .end local v4    # "pid":I
    .end local v5    # "processName":Ljava/lang/String;
    .end local v10    # "app":Lcom/android/server/am/ProcessRecord;
    .end local v29    # "packageManagerInternal":Landroid/content/pm/PackageManagerInternal;
    .end local v30    # "parentPid":I
    .end local v35    # "userid":I
    .end local v36    # "uid":I
    .end local v41    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .end local p0    # "this":Lcom/mediatek/server/anr/AnrManagerService;
    .end local p1    # "service":Lcom/android/server/am/ActivityManagerService;
    .end local p2    # "processESR":Lcom/android/server/am/ProcessErrorStateRecord;
    .end local p3    # "activityShortComponentName":Ljava/lang/String;
    .end local p4    # "apInfo":Landroid/content/pm/ApplicationInfo;
    .end local p5    # "parentShortComponentName":Ljava/lang/String;
    .end local p6    # "parentProcess":Lcom/android/server/am/ProcessRecord;
    .end local p7    # "aboveSystem":Z
    .end local p8    # "annotation":Ljava/lang/String;
    .end local p9    # "isSilentANR":Z
    .end local p10    # "anrTime":J
    .end local p12    # "onlyDumpSelf":Z
    .end local p13    # "errorId":Ljava/util/UUID;
    .end local p14    # "criticalEventLog":Ljava/lang/String;
    .end local p15    # "auxiliaryTaskExecutor":Ljava/util/concurrent/ExecutorService;
    .end local p16    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .end local p17    # "memoryHeaders":Ljava/lang/String;
    .end local p18    # "updateCpuStatsNowFirstCall":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    .end local p19    # "isContinuousAnr":Z
    .end local p20    # "firstPidFilePromise":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/io/File;>;"
    :try_start_3b5
    throw v0
    :try_end_3b6
    .catch Landroid/os/RemoteException; {:try_start_3b5 .. :try_end_3b6} :catch_3b6

    .line 658
    .end local v6    # "res":I
    .restart local v2    # "controller":Landroid/app/IActivityController;
    .restart local v3    # "anrDumpRecord":Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;
    .restart local v4    # "pid":I
    .restart local v5    # "processName":Ljava/lang/String;
    .restart local v10    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v29    # "packageManagerInternal":Landroid/content/pm/PackageManagerInternal;
    .restart local v30    # "parentPid":I
    .restart local v35    # "userid":I
    .restart local v36    # "uid":I
    .restart local v41    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .restart local p0    # "this":Lcom/mediatek/server/anr/AnrManagerService;
    .restart local p1    # "service":Lcom/android/server/am/ActivityManagerService;
    .restart local p2    # "processESR":Lcom/android/server/am/ProcessErrorStateRecord;
    .restart local p3    # "activityShortComponentName":Ljava/lang/String;
    .restart local p4    # "apInfo":Landroid/content/pm/ApplicationInfo;
    .restart local p5    # "parentShortComponentName":Ljava/lang/String;
    .restart local p6    # "parentProcess":Lcom/android/server/am/ProcessRecord;
    .restart local p7    # "aboveSystem":Z
    .restart local p8    # "annotation":Ljava/lang/String;
    .restart local p9    # "isSilentANR":Z
    .restart local p10    # "anrTime":J
    .restart local p12    # "onlyDumpSelf":Z
    .restart local p13    # "errorId":Ljava/util/UUID;
    .restart local p14    # "criticalEventLog":Ljava/lang/String;
    .restart local p15    # "auxiliaryTaskExecutor":Ljava/util/concurrent/ExecutorService;
    .restart local p16    # "latencyTracker":Lcom/android/internal/os/anr/AnrLatencyTracker;
    .restart local p17    # "memoryHeaders":Ljava/lang/String;
    .restart local p18    # "updateCpuStatsNowFirstCall":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    .restart local p19    # "isContinuousAnr":Z
    .restart local p20    # "firstPidFilePromise":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<Ljava/io/File;>;"
    :catch_3b6
    move-exception v0

    goto :goto_3cc

    .line 644
    .end local v10    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v6    # "res":I
    .restart local v47    # "app":Lcom/android/server/am/ProcessRecord;
    :cond_3b8
    move-object/from16 v7, p0

    move-object/from16 v10, v47

    .line 661
    .end local v6    # "res":I
    .end local v47    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v10    # "app":Lcom/android/server/am/ProcessRecord;
    goto :goto_3e8

    .line 658
    .end local v10    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v47    # "app":Lcom/android/server/am/ProcessRecord;
    :catch_3bd
    move-exception v0

    move-object/from16 v7, p0

    :goto_3c0
    move-object/from16 v10, v47

    .end local v47    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v10    # "app":Lcom/android/server/am/ProcessRecord;
    goto :goto_3cc

    .end local v4    # "pid":I
    .end local v5    # "processName":Ljava/lang/String;
    .end local v10    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v43    # "pid":I
    .restart local v46    # "processName":Ljava/lang/String;
    .restart local v47    # "app":Lcom/android/server/am/ProcessRecord;
    :catch_3c3
    move-exception v0

    move-object/from16 v7, p0

    move/from16 v4, v43

    move-object/from16 v5, v46

    move-object/from16 v10, v47

    .line 659
    .end local v43    # "pid":I
    .end local v46    # "processName":Ljava/lang/String;
    .end local v47    # "app":Lcom/android/server/am/ProcessRecord;
    .local v0, "e":Landroid/os/RemoteException;
    .restart local v4    # "pid":I
    .restart local v5    # "processName":Ljava/lang/String;
    .restart local v10    # "app":Lcom/android/server/am/ProcessRecord;
    :goto_3cc
    iget-object v6, v7, Lcom/mediatek/server/anr/AnrManagerService;->mControllerField:Ljava/lang/reflect/Field;

    iget-object v8, v7, Lcom/mediatek/server/anr/AnrManagerService;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v8, v8, Lcom/android/server/am/ActivityManagerService;->mActivityTaskManager:Lcom/android/server/wm/ActivityTaskManagerService;

    const/4 v9, 0x0

    invoke-virtual {v6, v8, v9}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 660
    invoke-static {}, Lcom/android/server/Watchdog;->getInstance()Lcom/android/server/Watchdog;

    move-result-object v6

    invoke-virtual {v6, v9}, Lcom/android/server/Watchdog;->setActivityController(Landroid/app/IActivityController;)V

    goto :goto_3e8

    .line 636
    .end local v0    # "e":Landroid/os/RemoteException;
    .end local v3    # "anrDumpRecord":Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;
    .end local v4    # "pid":I
    .end local v5    # "processName":Ljava/lang/String;
    .end local v10    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v43    # "pid":I
    .restart local v45    # "anrDumpRecord":Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;
    .restart local v46    # "processName":Ljava/lang/String;
    .restart local v47    # "app":Lcom/android/server/am/ProcessRecord;
    :cond_3de
    move-object/from16 v7, p0

    move/from16 v4, v43

    move-object/from16 v3, v45

    move-object/from16 v5, v46

    move-object/from16 v10, v47

    .line 664
    .end local v43    # "pid":I
    .end local v45    # "anrDumpRecord":Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;
    .end local v46    # "processName":Ljava/lang/String;
    .end local v47    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local v3    # "anrDumpRecord":Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;
    .restart local v4    # "pid":I
    .restart local v5    # "processName":Ljava/lang/String;
    .restart local v10    # "app":Lcom/android/server/am/ProcessRecord;
    :goto_3e8
    iget-object v6, v7, Lcom/mediatek/server/anr/AnrManagerService;->mService:Lcom/android/server/am/ActivityManagerService;

    monitor-enter v6

    .line 667
    :try_start_3eb
    iget-object v0, v7, Lcom/mediatek/server/anr/AnrManagerService;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mBatteryStatsService:Lcom/android/server/am/BatteryStatsService;
    :try_end_3ef
    .catchall {:try_start_3eb .. :try_end_3ef} :catchall_4d1

    if-eqz v0, :cond_417

    .line 668
    :try_start_3f1
    iget-object v0, v7, Lcom/mediatek/server/anr/AnrManagerService;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mBatteryStatsService:Lcom/android/server/am/BatteryStatsService;
    :try_end_3f5
    .catchall {:try_start_3f1 .. :try_end_3f5} :catchall_408

    move/from16 v8, v36

    .end local v36    # "uid":I
    .local v8, "uid":I
    :try_start_3f7
    invoke-virtual {v0, v5, v8}, Lcom/android/server/am/BatteryStatsService;->noteProcessAnr(Ljava/lang/String;I)V
    :try_end_3fa
    .catchall {:try_start_3f7 .. :try_end_3fa} :catchall_3fb

    goto :goto_419

    .line 698
    :catchall_3fb
    move-exception v0

    move-object/from16 v11, p2

    move-object/from16 v12, p3

    move/from16 v14, p7

    move/from16 v15, p19

    move-object/from16 v32, v2

    goto/16 :goto_4de

    .end local v8    # "uid":I
    .restart local v36    # "uid":I
    :catchall_408
    move-exception v0

    move/from16 v8, v36

    move-object/from16 v11, p2

    move-object/from16 v12, p3

    move/from16 v14, p7

    move/from16 v15, p19

    move-object/from16 v32, v2

    .end local v36    # "uid":I
    .restart local v8    # "uid":I
    goto/16 :goto_4de

    .line 667
    .end local v8    # "uid":I
    .restart local v36    # "uid":I
    :cond_417
    move/from16 v8, v36

    .line 671
    .end local v36    # "uid":I
    .restart local v8    # "uid":I
    :goto_419
    :try_start_419
    iget-object v0, v7, Lcom/mediatek/server/anr/AnrManagerService;->mNoteProcessANR:Ljava/lang/reflect/Method;

    iget-object v9, v7, Lcom/mediatek/server/anr/AnrManagerService;->mBatteryStatsServiceField:Ljava/lang/reflect/Field;

    iget-object v11, v7, Lcom/mediatek/server/anr/AnrManagerService;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v9, v11}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iget-object v11, v7, Lcom/mediatek/server/anr/AnrManagerService;->mUidField:Ljava/lang/reflect/Field;

    .line 672
    invoke-virtual {v11, v10}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array {v5, v11}, [Ljava/lang/Object;

    move-result-object v11

    .line 671
    invoke-virtual {v0, v9, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_43a
    .catchall {:try_start_419 .. :try_end_43a} :catchall_4c5

    .line 674
    if-eqz p9, :cond_457

    :try_start_43c
    invoke-virtual {v10}, Lcom/android/server/am/ProcessRecord;->isDebugging()Z

    move-result v0

    if-nez v0, :cond_457

    .line 675
    iget-object v0, v7, Lcom/mediatek/server/anr/AnrManagerService;->mKill:Ljava/lang/reflect/Method;

    const-string v9, "bg anr"

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static/range {v31 .. v31}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    filled-new-array {v9, v1, v11}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v10, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 676
    monitor-exit v6
    :try_end_456
    .catchall {:try_start_43c .. :try_end_456} :catchall_3fb

    return v31

    .line 681
    :cond_457
    :try_start_457
    iget-object v0, v7, Lcom/mediatek/server/anr/AnrManagerService;->mMakeAppNotRespondingLocked:Ljava/lang/reflect/Method;
    :try_end_459
    .catchall {:try_start_457 .. :try_end_459} :catchall_4c5

    .line 685
    move-object/from16 v1, p8

    if-eqz v1, :cond_471

    :try_start_45d
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "ANR "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9
    :try_end_470
    .catchall {:try_start_45d .. :try_end_470} :catchall_3fb

    goto :goto_473

    :cond_471
    :try_start_471
    const-string v9, "ANR"
    :try_end_473
    .catchall {:try_start_471 .. :try_end_473} :catchall_4c5

    .line 686
    :goto_473
    if-eqz v3, :cond_47c

    .line 687
    :try_start_475
    iget-object v11, v3, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpRecord;->mInfo:Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11
    :try_end_47b
    .catchall {:try_start_475 .. :try_end_47b} :catchall_3fb

    goto :goto_47e

    :cond_47c
    :try_start_47c
    const-string v11, ""
    :try_end_47e
    .catchall {:try_start_47c .. :try_end_47e} :catchall_4c5

    :goto_47e
    move-object/from16 v12, p3

    :try_start_480
    filled-new-array {v12, v9, v11}, [Ljava/lang/Object;

    move-result-object v9
    :try_end_484
    .catchall {:try_start_480 .. :try_end_484} :catchall_4c1

    .line 681
    move-object/from16 v11, p2

    :try_start_486
    invoke-virtual {v0, v11, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 690
    iget-object v0, v7, Lcom/mediatek/server/anr/AnrManagerService;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mUiHandler:Landroid/os/Handler;

    if-eqz v0, :cond_4b7

    .line 691
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    .line 692
    .local v0, "msg":Landroid/os/Message;
    const/4 v9, 0x2

    iput v9, v0, Landroid/os/Message;->what:I

    .line 693
    new-instance v9, Lcom/android/server/am/AppNotRespondingDialog$Data;

    iget-object v13, v7, Lcom/mediatek/server/anr/AnrManagerService;->aInfo:Landroid/content/pm/ApplicationInfo;
    :try_end_49a
    .catchall {:try_start_486 .. :try_end_49a} :catchall_4bf

    move/from16 v14, p7

    move/from16 v15, p19

    :try_start_49e
    invoke-direct {v9, v10, v13, v14, v15}, Lcom/android/server/am/AppNotRespondingDialog$Data;-><init>(Lcom/android/server/am/ProcessRecord;Landroid/content/pm/ApplicationInfo;ZZ)V

    iput-object v9, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 695
    iget-object v9, v7, Lcom/mediatek/server/anr/AnrManagerService;->mUiHandlerField:Ljava/lang/reflect/Field;

    iget-object v13, v7, Lcom/mediatek/server/anr/AnrManagerService;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v9, v13}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/os/Handler;
    :try_end_4ad
    .catchall {:try_start_49e .. :try_end_4ad} :catchall_4b5

    .line 696
    .local v9, "mUiHandler":Landroid/os/Handler;
    move-object/from16 v32, v2

    .end local v2    # "controller":Landroid/app/IActivityController;
    .restart local v32    # "controller":Landroid/app/IActivityController;
    :try_start_4af
    iget-wide v1, v7, Lcom/mediatek/server/anr/AnrManagerService;->anrDialogDelayMs:J

    invoke-virtual {v9, v0, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_4bd

    .line 698
    .end local v0    # "msg":Landroid/os/Message;
    .end local v9    # "mUiHandler":Landroid/os/Handler;
    .end local v32    # "controller":Landroid/app/IActivityController;
    .restart local v2    # "controller":Landroid/app/IActivityController;
    :catchall_4b5
    move-exception v0

    goto :goto_4ce

    .line 690
    :cond_4b7
    move/from16 v14, p7

    move/from16 v15, p19

    move-object/from16 v32, v2

    .line 698
    .end local v2    # "controller":Landroid/app/IActivityController;
    .restart local v32    # "controller":Landroid/app/IActivityController;
    :goto_4bd
    monitor-exit v6

    .line 699
    return v31

    .line 698
    .end local v32    # "controller":Landroid/app/IActivityController;
    .restart local v2    # "controller":Landroid/app/IActivityController;
    :catchall_4bf
    move-exception v0

    goto :goto_4ca

    :catchall_4c1
    move-exception v0

    move-object/from16 v11, p2

    goto :goto_4ca

    :catchall_4c5
    move-exception v0

    move-object/from16 v11, p2

    move-object/from16 v12, p3

    :goto_4ca
    move/from16 v14, p7

    move/from16 v15, p19

    :goto_4ce
    move-object/from16 v32, v2

    .end local v2    # "controller":Landroid/app/IActivityController;
    .restart local v32    # "controller":Landroid/app/IActivityController;
    goto :goto_4de

    .end local v8    # "uid":I
    .end local v32    # "controller":Landroid/app/IActivityController;
    .restart local v2    # "controller":Landroid/app/IActivityController;
    .restart local v36    # "uid":I
    :catchall_4d1
    move-exception v0

    move-object/from16 v11, p2

    move-object/from16 v12, p3

    move/from16 v14, p7

    move/from16 v15, p19

    move-object/from16 v32, v2

    move/from16 v8, v36

    .end local v2    # "controller":Landroid/app/IActivityController;
    .end local v36    # "uid":I
    .restart local v8    # "uid":I
    .restart local v32    # "controller":Landroid/app/IActivityController;
    :goto_4de
    monitor-exit v6
    :try_end_4df
    .catchall {:try_start_4af .. :try_end_4df} :catchall_4e0

    throw v0

    :catchall_4e0
    move-exception v0

    goto :goto_4de
.end method

.method public startAnrManagerService(I)V
    .registers 8
    .param p1, "pid"    # I

    .line 442
    const-string v0, "startAnrManagerService"

    const-string v1, "AnrManager"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 443
    iput p1, p0, Lcom/mediatek/server/anr/AnrManagerService;->mAmsPid:I

    .line 444
    new-instance v0, Landroid/os/HandlerThread;

    const-string v2, "AnrMonitorThread"

    invoke-direct {v0, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 445
    .local v0, "handlerThread":Landroid/os/HandlerThread;
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 446
    new-instance v2, Lcom/mediatek/server/anr/AnrManagerService$AnrMonitorHandler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, p0, v3}, Lcom/mediatek/server/anr/AnrManagerService$AnrMonitorHandler;-><init>(Lcom/mediatek/server/anr/AnrManagerService;Landroid/os/Looper;)V

    iput-object v2, p0, Lcom/mediatek/server/anr/AnrManagerService;->mAnrHandler:Lcom/mediatek/server/anr/AnrManagerService$AnrMonitorHandler;

    .line 447
    new-instance v2, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;

    invoke-direct {v2, p0}, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;-><init>(Lcom/mediatek/server/anr/AnrManagerService;)V

    iput-object v2, p0, Lcom/mediatek/server/anr/AnrManagerService;->mAnrDumpManager:Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;

    .line 448
    sget-object v2, Lcom/mediatek/server/anr/AnrManagerService;->mAnrProcessStats:Lcom/android/internal/os/ProcessCpuTracker;

    invoke-virtual {v2}, Lcom/android/internal/os/ProcessCpuTracker;->init()V

    .line 451
    const-string v2, "dalvik.vm.stack-trace-file"

    const/4 v3, 0x0

    invoke-static {v2, v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/mediatek/server/anr/AnrManagerService;->prepareStackTraceFile(Ljava/lang/String;)V

    .line 453
    new-instance v4, Ljava/io/File;

    invoke-static {v2, v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v2, v4

    .line 455
    .local v2, "traceFile":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    .line 456
    .local v3, "traceDir":Ljava/io/File;
    if-eqz v3, :cond_64

    invoke-static {v3}, Landroid/os/SELinux;->restoreconRecursive(Ljava/io/File;)Z

    move-result v4

    if-nez v4, :cond_64

    .line 457
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "startAnrManagerService SELinux.restoreconRecursive fail dir = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 459
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 457
    invoke-static {v1, v4}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 461
    :cond_64
    const-string v1, "ro.vendor.have_aee_feature"

    invoke-static {v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "1"

    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_78

    .line 462
    invoke-static {}, Lcom/mediatek/aee/ExceptionLog;->getInstance()Lcom/mediatek/aee/ExceptionLog;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/server/anr/AnrManagerService;->exceptionLog:Lcom/mediatek/aee/ExceptionLog;

    .line 469
    :cond_78
    iget-object v1, p0, Lcom/mediatek/server/anr/AnrManagerService;->mKill:Ljava/lang/reflect/Method;

    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 470
    iget-object v1, p0, Lcom/mediatek/server/anr/AnrManagerService;->mUpdateCpuStatsNow:Ljava/lang/reflect/Method;

    invoke-virtual {v1, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 471
    iget-object v1, p0, Lcom/mediatek/server/anr/AnrManagerService;->mNoteProcessANR:Ljava/lang/reflect/Method;

    invoke-virtual {v1, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 472
    iget-object v1, p0, Lcom/mediatek/server/anr/AnrManagerService;->mScheduleServiceTimeoutLocked:Ljava/lang/reflect/Method;

    invoke-virtual {v1, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 473
    iget-object v1, p0, Lcom/mediatek/server/anr/AnrManagerService;->mMakeAppNotRespondingLocked:Ljava/lang/reflect/Method;

    invoke-virtual {v1, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 474
    return-void
.end method

.method public stringToFile(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .param p1, "filename"    # Ljava/lang/String;
    .param p2, "string"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1704
    new-instance v0, Ljava/io/FileWriter;

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1}, Ljava/io/FileWriter;-><init>(Ljava/lang/String;Z)V

    .line 1706
    .local v0, "out":Ljava/io/FileWriter;
    :try_start_6
    invoke-virtual {v0, p2}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_e

    .line 1708
    invoke-virtual {v0}, Ljava/io/FileWriter;->close()V

    .line 1709
    nop

    .line 1710
    return-void

    .line 1708
    :catchall_e
    move-exception v1

    invoke-virtual {v0}, Ljava/io/FileWriter;->close()V

    .line 1709
    throw v1
.end method

.method public updateProcessStats()V
    .registers 8

    .line 1618
    sget-object v0, Lcom/mediatek/server/anr/AnrManagerService;->mAnrProcessStats:Lcom/android/internal/os/ProcessCpuTracker;

    monitor-enter v0

    .line 1619
    :try_start_3
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 1620
    .local v1, "now":J
    iget-object v3, p0, Lcom/mediatek/server/anr/AnrManagerService;->mLastCpuUpdateTime:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    sub-long v3, v1, v3

    const-wide/16 v5, 0x9c4

    cmp-long v3, v3, v5

    if-lez v3, :cond_1f

    .line 1621
    iget-object v3, p0, Lcom/mediatek/server/anr/AnrManagerService;->mLastCpuUpdateTime:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    .line 1622
    sget-object v3, Lcom/mediatek/server/anr/AnrManagerService;->mAnrProcessStats:Lcom/android/internal/os/ProcessCpuTracker;

    invoke-virtual {v3}, Lcom/android/internal/os/ProcessCpuTracker;->update()V

    .line 1624
    .end local v1    # "now":J
    :cond_1f
    monitor-exit v0

    .line 1625
    return-void

    .line 1624
    :catchall_21
    move-exception v1

    monitor-exit v0
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_21

    throw v1
.end method

.method public writeEvent(I)V
    .registers 4
    .param p1, "event"    # I

    .line 1518
    packed-switch p1, :pswitch_data_c

    goto :goto_b

    .line 1520
    :pswitch_4
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mediatek/server/anr/AnrManagerService;->mEventBootCompleted:J

    .line 1521
    nop

    .line 1525
    :goto_b
    return-void

    :pswitch_data_c
    .packed-switch 0x2329
        :pswitch_4
    .end packed-switch
.end method
