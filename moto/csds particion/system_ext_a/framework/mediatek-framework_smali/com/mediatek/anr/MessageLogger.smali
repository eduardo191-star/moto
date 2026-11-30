.class public Lcom/mediatek/anr/MessageLogger;
.super Ljava/lang/Object;
.source "MessageLogger.java"

# interfaces
.implements Landroid/util/Printer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/anr/MessageLogger$CircularMessageInfoArray;,
        Lcom/mediatek/anr/MessageLogger$MessageInfo;
    }
.end annotation


# static fields
.field static final blacklist LONGER_TIME:I = 0xc8

.field static final blacklist LONGER_TIME_MESSAGE_COUNT:I = 0x14

.field static final blacklist MESSAGE_COUNT:I = 0x14

.field private static final blacklist MESSAGE_DUMP_SIZE_MAX:I = 0x14

.field private static final blacklist TAG:Ljava/lang/String; = "MessageLogger"

.field public static blacklist mEnableLooperLog:Z

.field private static blacklist sGetCurrentTimeMicro:Ljava/lang/reflect/Method;


# instance fields
.field private blacklist MSL_Warn:Ljava/lang/String;

.field private blacklist mGetMessageQueue:Ljava/lang/reflect/Method;

.field private blacklist mLastRecord:Ljava/lang/String;

.field private blacklist mLastRecordDateTime:J

.field private blacklist mLastRecordKernelTime:J

.field private blacklist mLongTimeMessageHistory:Lcom/mediatek/anr/MessageLogger$CircularMessageInfoArray;

.field private blacklist mMessageField:Ljava/lang/reflect/Field;

.field private blacklist mMessageHistory:Lcom/mediatek/anr/MessageLogger$CircularMessageInfoArray;

.field private blacklist mMessageQueueField:Ljava/lang/reflect/Field;

.field private blacklist mMsgCnt:J

.field private blacklist mName:Ljava/lang/String;

.field private blacklist mNonSleepLastRecordKernelTime:J

.field private blacklist mProcessId:J

.field private blacklist mState:I

.field private blacklist messageInfo:Ljava/lang/StringBuilder;

.field public blacklist nonSleepWallStart:J

.field public blacklist nonSleepWallTime:J

.field private blacklist sInstNotCreated:Ljava/lang/String;

.field public blacklist wallStart:J

.field public blacklist wallTime:J


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 60
    const/4 v0, 0x0

    sput-boolean v0, Lcom/mediatek/anr/MessageLogger;->mEnableLooperLog:Z

    .line 83
    const-string v0, "currentTimeMicro"

    invoke-static {v0}, Lcom/mediatek/anr/MessageLogger;->getSystemClockMethod(Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lcom/mediatek/anr/MessageLogger;->sGetCurrentTimeMicro:Ljava/lang/reflect/Method;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 4

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/anr/MessageLogger;->mLastRecord:Ljava/lang/String;

    .line 70
    const/4 v1, 0x0

    iput v1, p0, Lcom/mediatek/anr/MessageLogger;->mState:I

    .line 71
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/mediatek/anr/MessageLogger;->mMsgCnt:J

    .line 72
    iput-object v0, p0, Lcom/mediatek/anr/MessageLogger;->mName:Ljava/lang/String;

    .line 74
    const-string v0, "MSL Waraning:"

    iput-object v0, p0, Lcom/mediatek/anr/MessageLogger;->MSL_Warn:Ljava/lang/String;

    .line 75
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/mediatek/anr/MessageLogger;->MSL_Warn:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "!!! MessageLoggerInstance might not be created !!!\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/anr/MessageLogger;->sInstNotCreated:Ljava/lang/String;

    .line 84
    const-string v0, "getQueue"

    invoke-direct {p0, v0}, Lcom/mediatek/anr/MessageLogger;->getLooperMethod(Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/anr/MessageLogger;->mGetMessageQueue:Ljava/lang/reflect/Method;

    .line 86
    const-string v0, "mMessages"

    invoke-direct {p0, v0}, Lcom/mediatek/anr/MessageLogger;->getMessageQueueField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/anr/MessageLogger;->mMessageQueueField:Ljava/lang/reflect/Field;

    .line 87
    const-string v0, "next"

    invoke-direct {p0, v0}, Lcom/mediatek/anr/MessageLogger;->getMessageField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/anr/MessageLogger;->mMessageField:Ljava/lang/reflect/Field;

    .line 130
    invoke-direct {p0}, Lcom/mediatek/anr/MessageLogger;->init()V

    .line 131
    return-void
.end method

.method public constructor blacklist <init>(Z)V
    .registers 5
    .param p1, "mValue"    # Z

    .line 133
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/anr/MessageLogger;->mLastRecord:Ljava/lang/String;

    .line 70
    const/4 v1, 0x0

    iput v1, p0, Lcom/mediatek/anr/MessageLogger;->mState:I

    .line 71
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/mediatek/anr/MessageLogger;->mMsgCnt:J

    .line 72
    iput-object v0, p0, Lcom/mediatek/anr/MessageLogger;->mName:Ljava/lang/String;

    .line 74
    const-string v0, "MSL Waraning:"

    iput-object v0, p0, Lcom/mediatek/anr/MessageLogger;->MSL_Warn:Ljava/lang/String;

    .line 75
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/mediatek/anr/MessageLogger;->MSL_Warn:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "!!! MessageLoggerInstance might not be created !!!\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/anr/MessageLogger;->sInstNotCreated:Ljava/lang/String;

    .line 84
    const-string v0, "getQueue"

    invoke-direct {p0, v0}, Lcom/mediatek/anr/MessageLogger;->getLooperMethod(Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/anr/MessageLogger;->mGetMessageQueue:Ljava/lang/reflect/Method;

    .line 86
    const-string v0, "mMessages"

    invoke-direct {p0, v0}, Lcom/mediatek/anr/MessageLogger;->getMessageQueueField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/anr/MessageLogger;->mMessageQueueField:Ljava/lang/reflect/Field;

    .line 87
    const-string v0, "next"

    invoke-direct {p0, v0}, Lcom/mediatek/anr/MessageLogger;->getMessageField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/anr/MessageLogger;->mMessageField:Ljava/lang/reflect/Field;

    .line 134
    sput-boolean p1, Lcom/mediatek/anr/MessageLogger;->mEnableLooperLog:Z

    .line 135
    invoke-direct {p0}, Lcom/mediatek/anr/MessageLogger;->init()V

    .line 136
    return-void
.end method

.method public constructor blacklist <init>(ZLjava/lang/String;)V
    .registers 6
    .param p1, "mValue"    # Z
    .param p2, "Name"    # Ljava/lang/String;

    .line 138
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/anr/MessageLogger;->mLastRecord:Ljava/lang/String;

    .line 70
    const/4 v1, 0x0

    iput v1, p0, Lcom/mediatek/anr/MessageLogger;->mState:I

    .line 71
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/mediatek/anr/MessageLogger;->mMsgCnt:J

    .line 72
    iput-object v0, p0, Lcom/mediatek/anr/MessageLogger;->mName:Ljava/lang/String;

    .line 74
    const-string v0, "MSL Waraning:"

    iput-object v0, p0, Lcom/mediatek/anr/MessageLogger;->MSL_Warn:Ljava/lang/String;

    .line 75
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/mediatek/anr/MessageLogger;->MSL_Warn:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "!!! MessageLoggerInstance might not be created !!!\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/anr/MessageLogger;->sInstNotCreated:Ljava/lang/String;

    .line 84
    const-string v0, "getQueue"

    invoke-direct {p0, v0}, Lcom/mediatek/anr/MessageLogger;->getLooperMethod(Ljava/lang/String;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/anr/MessageLogger;->mGetMessageQueue:Ljava/lang/reflect/Method;

    .line 86
    const-string v0, "mMessages"

    invoke-direct {p0, v0}, Lcom/mediatek/anr/MessageLogger;->getMessageQueueField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/anr/MessageLogger;->mMessageQueueField:Ljava/lang/reflect/Field;

    .line 87
    const-string v0, "next"

    invoke-direct {p0, v0}, Lcom/mediatek/anr/MessageLogger;->getMessageField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/anr/MessageLogger;->mMessageField:Ljava/lang/reflect/Field;

    .line 139
    iput-object p2, p0, Lcom/mediatek/anr/MessageLogger;->mName:Ljava/lang/String;

    .line 140
    sput-boolean p1, Lcom/mediatek/anr/MessageLogger;->mEnableLooperLog:Z

    .line 141
    invoke-direct {p0}, Lcom/mediatek/anr/MessageLogger;->init()V

    .line 142
    return-void
.end method

.method private blacklist getLooperMethod(Ljava/lang/String;)Ljava/lang/reflect/Method;
    .registers 4
    .param p1, "func"    # Ljava/lang/String;

    .line 100
    :try_start_0
    const-string v0, "android.os.Looper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 101
    .local v0, "looper":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_d} :catch_e

    return-object v1

    .line 102
    .end local v0    # "looper":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :catch_e
    move-exception v0

    .line 103
    .local v0, "e":Ljava/lang/Exception;
    const/4 v1, 0x0

    return-object v1
.end method

.method private blacklist getMessageField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    .registers 5
    .param p1, "var"    # Ljava/lang/String;

    .line 120
    :try_start_0
    const-string v0, "android.os.Message"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 121
    .local v0, "message":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 122
    .local v1, "field":Ljava/lang/reflect/Field;
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_e} :catch_f

    .line 123
    return-object v1

    .line 124
    .end local v0    # "message":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v1    # "field":Ljava/lang/reflect/Field;
    :catch_f
    move-exception v0

    .line 125
    .local v0, "e":Ljava/lang/Exception;
    const/4 v1, 0x0

    return-object v1
.end method

.method private blacklist getMessageQueueField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    .registers 5
    .param p1, "var"    # Ljava/lang/String;

    .line 109
    :try_start_0
    const-string v0, "android.os.MessageQueue"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 110
    .local v0, "messageQueue":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 111
    .local v1, "field":Ljava/lang/reflect/Field;
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_e} :catch_f

    .line 112
    return-object v1

    .line 113
    .end local v0    # "messageQueue":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v1    # "field":Ljava/lang/reflect/Field;
    :catch_f
    move-exception v0

    .line 114
    .local v0, "e":Ljava/lang/Exception;
    const/4 v1, 0x0

    return-object v1
.end method

.method private static blacklist getSystemClockMethod(Ljava/lang/String;)Ljava/lang/reflect/Method;
    .registers 3
    .param p0, "func"    # Ljava/lang/String;

    .line 91
    :try_start_0
    const-string v0, "android.os.SystemClock"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 92
    .local v0, "systemClock":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p0, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_d} :catch_e

    return-object v1

    .line 93
    .end local v0    # "systemClock":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :catch_e
    move-exception v0

    .line 94
    .local v0, "e":Ljava/lang/Exception;
    const/4 v1, 0x0

    return-object v1
.end method

.method private blacklist init()V
    .registers 3

    .line 145
    new-instance v0, Lcom/mediatek/anr/MessageLogger$CircularMessageInfoArray;

    const/16 v1, 0x14

    invoke-direct {v0, p0, v1}, Lcom/mediatek/anr/MessageLogger$CircularMessageInfoArray;-><init>(Lcom/mediatek/anr/MessageLogger;I)V

    iput-object v0, p0, Lcom/mediatek/anr/MessageLogger;->mMessageHistory:Lcom/mediatek/anr/MessageLogger$CircularMessageInfoArray;

    .line 146
    new-instance v0, Lcom/mediatek/anr/MessageLogger$CircularMessageInfoArray;

    invoke-direct {v0, p0, v1}, Lcom/mediatek/anr/MessageLogger$CircularMessageInfoArray;-><init>(Lcom/mediatek/anr/MessageLogger;I)V

    iput-object v0, p0, Lcom/mediatek/anr/MessageLogger;->mLongTimeMessageHistory:Lcom/mediatek/anr/MessageLogger$CircularMessageInfoArray;

    .line 148
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x5000

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    iput-object v0, p0, Lcom/mediatek/anr/MessageLogger;->messageInfo:Ljava/lang/StringBuilder;

    .line 149
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/mediatek/anr/MessageLogger;->mProcessId:J

    .line 150
    return-void
.end method

.method private blacklist log(Ljava/lang/String;)V
    .registers 4
    .param p1, "info"    # Ljava/lang/String;

    .line 210
    iget-object v0, p0, Lcom/mediatek/anr/MessageLogger;->messageInfo:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 212
    return-void
.end method


# virtual methods
.method public blacklist dumpMessageHistory()V
    .registers 15

    .line 275
    monitor-enter p0

    .line 276
    :try_start_1
    const-string v0, ">>> Entering MessageLogger.dump. to Dump MSG HISTORY <<<"

    invoke-direct {p0, v0}, Lcom/mediatek/anr/MessageLogger;->log(Ljava/lang/String;)V

    .line 277
    iget-object v0, p0, Lcom/mediatek/anr/MessageLogger;->mMessageHistory:Lcom/mediatek/anr/MessageLogger$CircularMessageInfoArray;

    if-eqz v0, :cond_221

    iget-object v0, p0, Lcom/mediatek/anr/MessageLogger;->mMessageHistory:Lcom/mediatek/anr/MessageLogger$CircularMessageInfoArray;

    invoke-virtual {v0}, Lcom/mediatek/anr/MessageLogger$CircularMessageInfoArray;->size()I

    move-result v0

    if-nez v0, :cond_14

    goto/16 :goto_221

    .line 289
    :cond_14
    const-string v0, "MSG HISTORY IN MAIN THREAD:"

    invoke-direct {p0, v0}, Lcom/mediatek/anr/MessageLogger;->log(Ljava/lang/String;)V

    .line 290
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Current kernel time : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "ms PID="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/mediatek/anr/MessageLogger;->mProcessId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/anr/MessageLogger;->log(Ljava/lang/String;)V

    .line 291
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd HH:mm:ss.SSS"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 293
    .local v0, "simpleDateFormat":Ljava/text/SimpleDateFormat;
    iget-object v1, p0, Lcom/mediatek/anr/MessageLogger;->mMessageHistory:Lcom/mediatek/anr/MessageLogger$CircularMessageInfoArray;

    invoke-virtual {v1}, Lcom/mediatek/anr/MessageLogger$CircularMessageInfoArray;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    .line 295
    .local v1, "msgIdx":I
    iget v3, p0, Lcom/mediatek/anr/MessageLogger;->mState:I

    const-wide/16 v4, 0x3e8

    if-ne v3, v2, :cond_d6

    .line 296
    new-instance v3, Ljava/util/Date;

    iget-wide v6, p0, Lcom/mediatek/anr/MessageLogger;->mLastRecordDateTime:J

    div-long/2addr v6, v4

    invoke-direct {v3, v6, v7}, Ljava/util/Date;-><init>(J)V

    .line 297
    .local v3, "date":Ljava/util/Date;
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    iget-wide v8, p0, Lcom/mediatek/anr/MessageLogger;->mLastRecordKernelTime:J

    sub-long/2addr v6, v8

    .line 298
    .local v6, "spent":J
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    iget-wide v10, p0, Lcom/mediatek/anr/MessageLogger;->mNonSleepLastRecordKernelTime:J

    sub-long/2addr v8, v10

    .line 299
    .local v8, "nonSleepSpent":J
    iget-object v10, p0, Lcom/mediatek/anr/MessageLogger;->mMessageHistory:Lcom/mediatek/anr/MessageLogger$CircularMessageInfoArray;

    invoke-virtual {v10}, Lcom/mediatek/anr/MessageLogger$CircularMessageInfoArray;->getLast()Lcom/mediatek/anr/MessageLogger$MessageInfo;

    move-result-object v10

    .line 301
    .local v10, "msgInfo":Lcom/mediatek/anr/MessageLogger$MessageInfo;
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Last record : Msg#:"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget-wide v12, v10, Lcom/mediatek/anr/MessageLogger$MessageInfo;->msgIdStart:J

    invoke-virtual {v11, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget-object v12, v10, Lcom/mediatek/anr/MessageLogger$MessageInfo;->startDispatch:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {p0, v11}, Lcom/mediatek/anr/MessageLogger;->log(Ljava/lang/String;)V

    .line 302
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Last record dispatching elapsedTime:"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " ms/upTime:"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " ms"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {p0, v11}, Lcom/mediatek/anr/MessageLogger;->log(Ljava/lang/String;)V

    .line 304
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Last record dispatching time : "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v0, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {p0, v11}, Lcom/mediatek/anr/MessageLogger;->log(Ljava/lang/String;)V

    .line 306
    add-int/lit8 v1, v1, -0x1

    .line 309
    .end local v3    # "date":Ljava/util/Date;
    .end local v6    # "spent":J
    .end local v8    # "nonSleepSpent":J
    .end local v10    # "msgInfo":Lcom/mediatek/anr/MessageLogger$MessageInfo;
    :cond_d6
    :goto_d6
    if-ltz v1, :cond_163

    .line 310
    iget-object v3, p0, Lcom/mediatek/anr/MessageLogger;->mMessageHistory:Lcom/mediatek/anr/MessageLogger$CircularMessageInfoArray;

    invoke-virtual {v3, v1}, Lcom/mediatek/anr/MessageLogger$CircularMessageInfoArray;->get(I)Lcom/mediatek/anr/MessageLogger$MessageInfo;

    move-result-object v3

    .line 311
    .local v3, "info":Lcom/mediatek/anr/MessageLogger$MessageInfo;
    if-nez v3, :cond_e2

    goto/16 :goto_15f

    .line 312
    :cond_e2
    new-instance v6, Ljava/util/Date;

    iget-wide v7, v3, Lcom/mediatek/anr/MessageLogger$MessageInfo;->startTimeElapsed:J

    div-long/2addr v7, v4

    invoke-direct {v6, v7, v8}, Ljava/util/Date;-><init>(J)V

    .line 313
    .local v6, "date":Ljava/util/Date;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Msg#:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-wide v8, v3, Lcom/mediatek/anr/MessageLogger$MessageInfo;->msgIdFinish:J

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, v3, Lcom/mediatek/anr/MessageLogger$MessageInfo;->finishDispatch:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " elapsedTime:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-wide v8, v3, Lcom/mediatek/anr/MessageLogger$MessageInfo;->durationElapsed:J

    div-long/2addr v8, v4

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " ms/upTime:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-wide v8, v3, Lcom/mediatek/anr/MessageLogger$MessageInfo;->durationUp:J

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " ms"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v7}, Lcom/mediatek/anr/MessageLogger;->log(Ljava/lang/String;)V

    .line 315
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Msg#:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-wide v8, v3, Lcom/mediatek/anr/MessageLogger$MessageInfo;->msgIdStart:J

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, v3, Lcom/mediatek/anr/MessageLogger$MessageInfo;->startDispatch:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " from "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 316
    invoke-virtual {v0, v6}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 315
    invoke-direct {p0, v7}, Lcom/mediatek/anr/MessageLogger;->log(Ljava/lang/String;)V

    .line 309
    .end local v3    # "info":Lcom/mediatek/anr/MessageLogger$MessageInfo;
    .end local v6    # "date":Ljava/util/Date;
    :goto_15f
    add-int/lit8 v1, v1, -0x1

    goto/16 :goto_d6

    .line 319
    :cond_163
    const-string v3, "=== Finish Dumping MSG HISTORY==="

    invoke-direct {p0, v3}, Lcom/mediatek/anr/MessageLogger;->log(Ljava/lang/String;)V

    .line 321
    const-string v3, "=== LONGER MSG HISTORY IN MAIN THREAD ==="

    invoke-direct {p0, v3}, Lcom/mediatek/anr/MessageLogger;->log(Ljava/lang/String;)V

    .line 322
    iget-object v3, p0, Lcom/mediatek/anr/MessageLogger;->mLongTimeMessageHistory:Lcom/mediatek/anr/MessageLogger$CircularMessageInfoArray;

    invoke-virtual {v3}, Lcom/mediatek/anr/MessageLogger$CircularMessageInfoArray;->size()I

    move-result v3

    sub-int/2addr v3, v2

    .line 323
    .end local v1    # "msgIdx":I
    .local v3, "msgIdx":I
    :goto_174
    if-ltz v3, :cond_1db

    .line 324
    iget-object v1, p0, Lcom/mediatek/anr/MessageLogger;->mLongTimeMessageHistory:Lcom/mediatek/anr/MessageLogger$CircularMessageInfoArray;

    invoke-virtual {v1, v3}, Lcom/mediatek/anr/MessageLogger$CircularMessageInfoArray;->get(I)Lcom/mediatek/anr/MessageLogger$MessageInfo;

    move-result-object v1

    .line 325
    .local v1, "info":Lcom/mediatek/anr/MessageLogger$MessageInfo;
    if-nez v1, :cond_17f

    goto :goto_1d8

    .line 326
    :cond_17f
    new-instance v2, Ljava/util/Date;

    iget-wide v6, v1, Lcom/mediatek/anr/MessageLogger$MessageInfo;->startTimeElapsed:J

    div-long/2addr v6, v4

    invoke-direct {v2, v6, v7}, Ljava/util/Date;-><init>(J)V

    .line 327
    .local v2, "date":Ljava/util/Date;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Msg#:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-wide v7, v1, Lcom/mediatek/anr/MessageLogger$MessageInfo;->msgIdStart:J

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v1, Lcom/mediatek/anr/MessageLogger$MessageInfo;->startDispatch:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " from "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 328
    invoke-virtual {v0, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " elapsedTime:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-wide v7, v1, Lcom/mediatek/anr/MessageLogger$MessageInfo;->durationElapsed:J

    div-long/2addr v7, v4

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " ms/upTime:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-wide v7, v1, Lcom/mediatek/anr/MessageLogger$MessageInfo;->durationUp:J

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "ms"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 327
    invoke-direct {p0, v6}, Lcom/mediatek/anr/MessageLogger;->log(Ljava/lang/String;)V

    .line 323
    .end local v1    # "info":Lcom/mediatek/anr/MessageLogger$MessageInfo;
    .end local v2    # "date":Ljava/util/Date;
    :goto_1d8
    add-int/lit8 v3, v3, -0x1

    goto :goto_174

    .line 331
    :cond_1db
    const-string v1, "=== Finish Dumping LONGER MSG HISTORY==="

    invoke-direct {p0, v1}, Lcom/mediatek/anr/MessageLogger;->log(Ljava/lang/String;)V
    :try_end_1e0
    .catchall {:try_start_1 .. :try_end_1e0} :catchall_256

    .line 334
    :try_start_1e0
    invoke-virtual {p0}, Lcom/mediatek/anr/MessageLogger;->dumpMessageQueue()V

    .line 335
    invoke-static {}, Lcom/mediatek/anr/AnrManagerNative;->getDefault()Lcom/mediatek/anr/IAnrManager;

    move-result-object v1

    new-instance v2, Ljava/lang/String;

    iget-object v4, p0, Lcom/mediatek/anr/MessageLogger;->messageInfo:Ljava/lang/StringBuilder;

    .line 336
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v4

    .line 335
    invoke-interface {v1, v2, v4}, Lcom/mediatek/anr/IAnrManager;->informMessageDump(Ljava/lang/String;I)V

    .line 337
    iget-object v1, p0, Lcom/mediatek/anr/MessageLogger;->messageInfo:Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mediatek/anr/MessageLogger;->messageInfo:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v2}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;
    :try_end_205
    .catch Landroid/os/RemoteException; {:try_start_1e0 .. :try_end_205} :catch_206
    .catchall {:try_start_1e0 .. :try_end_205} :catchall_256

    .line 340
    goto :goto_21f

    .line 338
    :catch_206
    move-exception v1

    .line 339
    .local v1, "ex":Landroid/os/RemoteException;
    :try_start_207
    const-string v2, "MessageLogger"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "informMessageDump exception "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 341
    .end local v0    # "simpleDateFormat":Ljava/text/SimpleDateFormat;
    .end local v1    # "ex":Landroid/os/RemoteException;
    .end local v3    # "msgIdx":I
    :goto_21f
    monitor-exit p0

    .line 342
    return-void

    .line 278
    :cond_221
    :goto_221
    iget-object v0, p0, Lcom/mediatek/anr/MessageLogger;->sInstNotCreated:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/mediatek/anr/MessageLogger;->log(Ljava/lang/String;)V

    .line 279
    invoke-virtual {p0}, Lcom/mediatek/anr/MessageLogger;->dumpMessageQueue()V
    :try_end_229
    .catchall {:try_start_207 .. :try_end_229} :catchall_256

    .line 281
    :try_start_229
    invoke-static {}, Lcom/mediatek/anr/AnrManagerNative;->getDefault()Lcom/mediatek/anr/IAnrManager;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/anr/MessageLogger;->messageInfo:Ljava/lang/StringBuilder;

    .line 282
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    .line 281
    invoke-interface {v0, v1, v2}, Lcom/mediatek/anr/IAnrManager;->informMessageDump(Ljava/lang/String;I)V
    :try_end_23a
    .catch Landroid/os/RemoteException; {:try_start_229 .. :try_end_23a} :catch_23b
    .catchall {:try_start_229 .. :try_end_23a} :catchall_256

    .line 285
    goto :goto_254

    .line 283
    :catch_23b
    move-exception v0

    .line 284
    .local v0, "ex":Landroid/os/RemoteException;
    :try_start_23c
    const-string v1, "MessageLogger"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "informMessageDump exception "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 286
    .end local v0    # "ex":Landroid/os/RemoteException;
    :goto_254
    monitor-exit p0

    return-void

    .line 341
    :catchall_256
    move-exception v0

    monitor-exit p0
    :try_end_258
    .catchall {:try_start_23c .. :try_end_258} :catchall_256

    throw v0
.end method

.method public blacklist dumpMessageQueue()V
    .registers 10

    .line 215
    const/4 v0, 0x0

    .line 216
    .local v0, "looper":Landroid/os/Looper;
    const/4 v1, 0x0

    .line 219
    .local v1, "messageQueue":Landroid/os/MessageQueue;
    const/4 v2, 0x0

    :try_start_3
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    move-object v0, v3

    if-nez v3, :cond_23

    .line 220
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/mediatek/anr/MessageLogger;->MSL_Warn:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "!!! Current MainLooper is Null !!!"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/anr/MessageLogger;->log(Ljava/lang/String;)V

    .line 221
    goto :goto_4e

    .line 222
    :cond_23
    iget-object v3, p0, Lcom/mediatek/anr/MessageLogger;->mGetMessageQueue:Ljava/lang/reflect/Method;

    new-array v4, v2, [Ljava/lang/Object;

    .line 223
    invoke-virtual {v3, v0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/MessageQueue;

    move-object v1, v3

    if-nez v3, :cond_49

    .line 224
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/mediatek/anr/MessageLogger;->MSL_Warn:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "!!! Current MainLooper\'s MsgQueue is Null !!!"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/anr/MessageLogger;->log(Ljava/lang/String;)V

    .line 225
    goto :goto_4e

    .line 227
    :cond_49
    invoke-virtual {p0, v1}, Lcom/mediatek/anr/MessageLogger;->dumpMessageQueueImpl(Landroid/os/MessageQueue;)V
    :try_end_4c
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_4c} :catch_4d

    goto :goto_4e

    .line 229
    :catch_4d
    move-exception v3

    :goto_4e
    nop

    .line 231
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/mediatek/anr/MessageLogger;->MSL_Warn:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "!!! Calling thread from PID:%d\'s TID:%d(%s),Thread\'s type is %s!!!"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 233
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 234
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Thread;->getId()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    .line 235
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v6

    .line 236
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v7

    filled-new-array {v4, v5, v6, v7}, [Ljava/lang/Object;

    move-result-object v4

    .line 231
    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/anr/MessageLogger;->log(Ljava/lang/String;)V

    .line 238
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v3

    .line 239
    .local v3, "stkTrace":[Ljava/lang/StackTraceElement;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/mediatek/anr/MessageLogger;->MSL_Warn:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "!!! get StackTrace: !!!"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v4, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/anr/MessageLogger;->log(Ljava/lang/String;)V

    .line 240
    const/4 v2, 0x0

    .local v2, "index":I
    :goto_be
    array-length v4, v3

    if-ge v2, v4, :cond_100

    .line 241
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/mediatek/anr/MessageLogger;->MSL_Warn:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "File:%s\'s Linenumber:%d, Class:%s, Method:%s"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aget-object v5, v3, v2

    .line 242
    invoke-virtual {v5}, Ljava/lang/StackTraceElement;->getFileName()Ljava/lang/String;

    move-result-object v5

    aget-object v6, v3, v2

    .line 243
    invoke-virtual {v6}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aget-object v7, v3, v2

    .line 244
    invoke-virtual {v7}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v7

    aget-object v8, v3, v2

    .line 245
    invoke-virtual {v8}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v8

    filled-new-array {v5, v6, v7, v8}, [Ljava/lang/Object;

    move-result-object v5

    .line 241
    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mediatek/anr/MessageLogger;->log(Ljava/lang/String;)V

    .line 240
    add-int/lit8 v2, v2, 0x1

    goto :goto_be

    .line 247
    .end local v2    # "index":I
    :cond_100
    return-void
.end method

.method public blacklist dumpMessageQueueImpl(Landroid/os/MessageQueue;)V
    .registers 7
    .param p1, "messageQueue"    # Landroid/os/MessageQueue;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 250
    monitor-enter p1

    .line 251
    const/4 v0, 0x0

    .line 252
    .local v0, "mMessages":Landroid/os/Message;
    :try_start_2
    iget-object v1, p0, Lcom/mediatek/anr/MessageLogger;->mMessageQueueField:Ljava/lang/reflect/Field;

    if-eqz v1, :cond_f

    .line 253
    iget-object v1, p0, Lcom/mediatek/anr/MessageLogger;->mMessageQueueField:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Message;

    move-object v0, v1

    .line 255
    :cond_f
    if-eqz v0, :cond_61

    .line 256
    const-string v1, "Dump first 20 messages in Queue: "

    invoke-direct {p0, v1}, Lcom/mediatek/anr/MessageLogger;->log(Ljava/lang/String;)V

    .line 257
    move-object v1, v0

    .line 258
    .local v1, "message":Landroid/os/Message;
    const/4 v2, 0x0

    .line 259
    .local v2, "count":I
    :goto_18
    if-eqz v1, :cond_4a

    .line 260
    add-int/lit8 v2, v2, 0x1

    .line 261
    const/16 v3, 0x14

    if-gt v2, v3, :cond_40

    .line 262
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Dump Message in Queue ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "): "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/anr/MessageLogger;->log(Ljava/lang/String;)V

    .line 264
    :cond_40
    iget-object v3, p0, Lcom/mediatek/anr/MessageLogger;->mMessageField:Ljava/lang/reflect/Field;

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Message;

    move-object v1, v3

    goto :goto_18

    .line 267
    :cond_4a
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Total Message Count: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/anr/MessageLogger;->log(Ljava/lang/String;)V

    .line 268
    .end local v1    # "message":Landroid/os/Message;
    .end local v2    # "count":I
    goto :goto_66

    .line 269
    :cond_61
    const-string v1, "mMessages is null"

    invoke-direct {p0, v1}, Lcom/mediatek/anr/MessageLogger;->log(Ljava/lang/String;)V

    .line 271
    .end local v0    # "mMessages":Landroid/os/Message;
    :goto_66
    monitor-exit p1

    .line 272
    return-void

    .line 271
    :catchall_68
    move-exception v0

    monitor-exit p1
    :try_end_6a
    .catchall {:try_start_2 .. :try_end_6a} :catchall_68

    throw v0
.end method

.method public whitelist println(Ljava/lang/String;)V
    .registers 8
    .param p1, "s"    # Ljava/lang/String;

    .line 158
    monitor-enter p0

    .line 159
    :try_start_1
    iget v0, p0, Lcom/mediatek/anr/MessageLogger;->mState:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/mediatek/anr/MessageLogger;->mState:I

    .line 160
    iget-wide v2, p0, Lcom/mediatek/anr/MessageLogger;->mMsgCnt:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    iput-wide v2, p0, Lcom/mediatek/anr/MessageLogger;->mMsgCnt:J

    .line 162
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/mediatek/anr/MessageLogger;->mLastRecordKernelTime:J

    .line 163
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/mediatek/anr/MessageLogger;->mNonSleepLastRecordKernelTime:J
    :try_end_1a
    .catchall {:try_start_1 .. :try_end_1a} :catchall_d7

    .line 166
    const/4 v0, 0x0

    :try_start_1b
    sget-object v2, Lcom/mediatek/anr/MessageLogger;->sGetCurrentTimeMicro:Ljava/lang/reflect/Method;

    if-eqz v2, :cond_32

    .line 167
    sget-object v2, Lcom/mediatek/anr/MessageLogger;->sGetCurrentTimeMicro:Ljava/lang/reflect/Method;

    new-array v3, v0, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/mediatek/anr/MessageLogger;->mLastRecordDateTime:J
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_30} :catch_31
    .catchall {:try_start_1b .. :try_end_30} :catchall_d7

    goto :goto_32

    .line 169
    :catch_31
    move-exception v2

    :cond_32
    :goto_32
    nop

    .line 171
    :try_start_33
    iget v2, p0, Lcom/mediatek/anr/MessageLogger;->mState:I

    if-ne v2, v1, :cond_4f

    .line 172
    iget-object v0, p0, Lcom/mediatek/anr/MessageLogger;->mMessageHistory:Lcom/mediatek/anr/MessageLogger$CircularMessageInfoArray;

    invoke-virtual {v0}, Lcom/mediatek/anr/MessageLogger$CircularMessageInfoArray;->add()Lcom/mediatek/anr/MessageLogger$MessageInfo;

    move-result-object v0

    .line 173
    .local v0, "msgInfo":Lcom/mediatek/anr/MessageLogger$MessageInfo;
    invoke-virtual {v0}, Lcom/mediatek/anr/MessageLogger$MessageInfo;->init()V

    .line 174
    iput-object p1, v0, Lcom/mediatek/anr/MessageLogger$MessageInfo;->startDispatch:Ljava/lang/String;

    .line 175
    iget-wide v2, p0, Lcom/mediatek/anr/MessageLogger;->mMsgCnt:J

    iput-wide v2, v0, Lcom/mediatek/anr/MessageLogger$MessageInfo;->msgIdStart:J

    .line 176
    iget-wide v2, p0, Lcom/mediatek/anr/MessageLogger;->mLastRecordDateTime:J

    iput-wide v2, v0, Lcom/mediatek/anr/MessageLogger$MessageInfo;->startTimeElapsed:J

    .line 177
    iget-wide v2, p0, Lcom/mediatek/anr/MessageLogger;->mNonSleepLastRecordKernelTime:J

    iput-wide v2, v0, Lcom/mediatek/anr/MessageLogger$MessageInfo;->startTimeUp:J

    .line 178
    .end local v0    # "msgInfo":Lcom/mediatek/anr/MessageLogger$MessageInfo;
    goto :goto_81

    .line 179
    :cond_4f
    iput v0, p0, Lcom/mediatek/anr/MessageLogger;->mState:I

    .line 181
    iget-object v0, p0, Lcom/mediatek/anr/MessageLogger;->mMessageHistory:Lcom/mediatek/anr/MessageLogger$CircularMessageInfoArray;

    invoke-virtual {v0}, Lcom/mediatek/anr/MessageLogger$CircularMessageInfoArray;->getLast()Lcom/mediatek/anr/MessageLogger$MessageInfo;

    move-result-object v0

    .line 182
    .restart local v0    # "msgInfo":Lcom/mediatek/anr/MessageLogger$MessageInfo;
    iput-object p1, v0, Lcom/mediatek/anr/MessageLogger$MessageInfo;->finishDispatch:Ljava/lang/String;

    .line 183
    iget-wide v2, p0, Lcom/mediatek/anr/MessageLogger;->mMsgCnt:J

    iput-wide v2, v0, Lcom/mediatek/anr/MessageLogger$MessageInfo;->msgIdFinish:J

    .line 184
    iget-wide v2, p0, Lcom/mediatek/anr/MessageLogger;->mLastRecordDateTime:J

    iget-wide v4, v0, Lcom/mediatek/anr/MessageLogger$MessageInfo;->startTimeElapsed:J

    sub-long/2addr v2, v4

    iput-wide v2, v0, Lcom/mediatek/anr/MessageLogger$MessageInfo;->durationElapsed:J

    .line 185
    iget-wide v2, p0, Lcom/mediatek/anr/MessageLogger;->mNonSleepLastRecordKernelTime:J

    iget-wide v4, v0, Lcom/mediatek/anr/MessageLogger$MessageInfo;->startTimeUp:J

    sub-long/2addr v2, v4

    iput-wide v2, v0, Lcom/mediatek/anr/MessageLogger$MessageInfo;->durationUp:J

    .line 186
    iget-wide v2, v0, Lcom/mediatek/anr/MessageLogger$MessageInfo;->durationElapsed:J

    iput-wide v2, p0, Lcom/mediatek/anr/MessageLogger;->wallTime:J

    .line 187
    iget-wide v2, v0, Lcom/mediatek/anr/MessageLogger$MessageInfo;->durationElapsed:J

    const-wide/32 v4, 0x30d40

    cmp-long v2, v2, v4

    if-ltz v2, :cond_81

    .line 188
    iget-object v2, p0, Lcom/mediatek/anr/MessageLogger;->mLongTimeMessageHistory:Lcom/mediatek/anr/MessageLogger$CircularMessageInfoArray;

    invoke-virtual {v2}, Lcom/mediatek/anr/MessageLogger$CircularMessageInfoArray;->add()Lcom/mediatek/anr/MessageLogger$MessageInfo;

    move-result-object v2

    .line 189
    .local v2, "longMsgInfo":Lcom/mediatek/anr/MessageLogger$MessageInfo;
    invoke-virtual {v2, v0}, Lcom/mediatek/anr/MessageLogger$MessageInfo;->copy(Lcom/mediatek/anr/MessageLogger$MessageInfo;)V

    .line 193
    .end local v0    # "msgInfo":Lcom/mediatek/anr/MessageLogger$MessageInfo;
    .end local v2    # "longMsgInfo":Lcom/mediatek/anr/MessageLogger$MessageInfo;
    :cond_81
    :goto_81
    sget-boolean v0, Lcom/mediatek/anr/MessageLogger;->mEnableLooperLog:Z

    if-eqz v0, :cond_d5

    .line 194
    iget v0, p0, Lcom/mediatek/anr/MessageLogger;->mState:I

    if-ne v0, v1, :cond_a8

    .line 195
    const-string v0, "MessageLogger"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Debugging_MessageLogger: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " start"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_d5

    .line 197
    :cond_a8
    const-string v0, "MessageLogger"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Debugging_MessageLogger: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " spent "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lcom/mediatek/anr/MessageLogger;->wallTime:J

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "ms"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 201
    :cond_d5
    :goto_d5
    monitor-exit p0

    .line 202
    return-void

    .line 201
    :catchall_d7
    move-exception v0

    monitor-exit p0
    :try_end_d9
    .catchall {:try_start_33 .. :try_end_d9} :catchall_d7

    throw v0
.end method

.method public blacklist setInitStr(Ljava/lang/String;)V
    .registers 5
    .param p1, "str_tmp"    # Ljava/lang/String;

    .line 205
    iget-object v0, p0, Lcom/mediatek/anr/MessageLogger;->messageInfo:Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mediatek/anr/MessageLogger;->messageInfo:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 206
    iget-object v0, p0, Lcom/mediatek/anr/MessageLogger;->messageInfo:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 207
    return-void
.end method
