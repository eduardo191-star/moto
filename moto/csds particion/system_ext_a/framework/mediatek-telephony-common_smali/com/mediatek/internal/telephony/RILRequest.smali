.class Lcom/mediatek/internal/telephony/RILRequest;
.super Ljava/lang/Object;
.source "SmsRIL.java"


# static fields
.field private static final blacklist MAX_POOL_SIZE:I = 0x4

.field private static blacklist sNextSerial:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static blacklist sPool:Lcom/mediatek/internal/telephony/RILRequest;

.field private static blacklist sPoolSize:I

.field private static blacklist sPoolSync:Ljava/lang/Object;

.field private static blacklist sRandom:Ljava/util/Random;


# instance fields
.field blacklist mClientId:Ljava/lang/String;

.field blacklist mNext:Lcom/mediatek/internal/telephony/RILRequest;

.field blacklist mRequest:I

.field blacklist mResult:Landroid/os/Message;

.field blacklist mSerial:I

.field blacklist mStartTimeMs:J

.field blacklist mWakeLockType:I

.field blacklist mWorkSource:Landroid/os/WorkSource;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 71
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    sput-object v0, Lcom/mediatek/internal/telephony/RILRequest;->sRandom:Ljava/util/Random;

    .line 72
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lcom/mediatek/internal/telephony/RILRequest;->sNextSerial:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 73
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mediatek/internal/telephony/RILRequest;->sPoolSync:Ljava/lang/Object;

    .line 74
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/internal/telephony/RILRequest;->sPool:Lcom/mediatek/internal/telephony/RILRequest;

    .line 75
    sput v1, Lcom/mediatek/internal/telephony/RILRequest;->sPoolSize:I

    return-void
.end method

.method constructor blacklist <init>()V
    .registers 1

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static blacklist obtain(ILandroid/os/Message;)Lcom/mediatek/internal/telephony/RILRequest;
    .registers 6
    .param p0, "request"    # I
    .param p1, "result"    # Landroid/os/Message;

    .line 88
    const/4 v0, 0x0

    .line 89
    .local v0, "rr":Lcom/mediatek/internal/telephony/RILRequest;
    sget-object v1, Lcom/mediatek/internal/telephony/RILRequest;->sPoolSync:Ljava/lang/Object;

    monitor-enter v1

    .line 90
    :try_start_4
    sget-object v2, Lcom/mediatek/internal/telephony/RILRequest;->sPool:Lcom/mediatek/internal/telephony/RILRequest;

    const/4 v3, 0x0

    if-eqz v2, :cond_18

    .line 91
    sget-object v2, Lcom/mediatek/internal/telephony/RILRequest;->sPool:Lcom/mediatek/internal/telephony/RILRequest;

    move-object v0, v2

    .line 92
    iget-object v2, v0, Lcom/mediatek/internal/telephony/RILRequest;->mNext:Lcom/mediatek/internal/telephony/RILRequest;

    sput-object v2, Lcom/mediatek/internal/telephony/RILRequest;->sPool:Lcom/mediatek/internal/telephony/RILRequest;

    .line 93
    iput-object v3, v0, Lcom/mediatek/internal/telephony/RILRequest;->mNext:Lcom/mediatek/internal/telephony/RILRequest;

    .line 94
    sget v2, Lcom/mediatek/internal/telephony/RILRequest;->sPoolSize:I

    add-int/lit8 v2, v2, -0x1

    sput v2, Lcom/mediatek/internal/telephony/RILRequest;->sPoolSize:I

    .line 96
    :cond_18
    monitor-exit v1
    :try_end_19
    .catchall {:try_start_4 .. :try_end_19} :catchall_4a

    .line 98
    if-nez v0, :cond_21

    .line 99
    new-instance v1, Lcom/mediatek/internal/telephony/RILRequest;

    invoke-direct {v1}, Lcom/mediatek/internal/telephony/RILRequest;-><init>()V

    move-object v0, v1

    .line 102
    :cond_21
    sget-object v1, Lcom/mediatek/internal/telephony/RILRequest;->sNextSerial:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v1

    iput v1, v0, Lcom/mediatek/internal/telephony/RILRequest;->mSerial:I

    .line 103
    iput p0, v0, Lcom/mediatek/internal/telephony/RILRequest;->mRequest:I

    .line 104
    iput-object p1, v0, Lcom/mediatek/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    .line 105
    const/4 v1, -0x1

    iput v1, v0, Lcom/mediatek/internal/telephony/RILRequest;->mWakeLockType:I

    .line 106
    iput-object v3, v0, Lcom/mediatek/internal/telephony/RILRequest;->mWorkSource:Landroid/os/WorkSource;

    .line 107
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/mediatek/internal/telephony/RILRequest;->mStartTimeMs:J

    .line 109
    if-eqz p1, :cond_49

    invoke-virtual {p1}, Landroid/os/Message;->getTarget()Landroid/os/Handler;

    move-result-object v1

    if-eqz v1, :cond_41

    goto :goto_49

    .line 110
    :cond_41
    new-instance v1, Ljava/lang/NullPointerException;

    const-string v2, "Message target must not be null"

    invoke-direct {v1, v2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 113
    :cond_49
    :goto_49
    return-object v0

    .line 96
    :catchall_4a
    move-exception v2

    :try_start_4b
    monitor-exit v1
    :try_end_4c
    .catchall {:try_start_4b .. :try_end_4c} :catchall_4a

    throw v2
.end method

.method static blacklist obtain(ILandroid/os/Message;Landroid/os/WorkSource;)Lcom/mediatek/internal/telephony/RILRequest;
    .registers 7
    .param p0, "request"    # I
    .param p1, "result"    # Landroid/os/Message;
    .param p2, "workSource"    # Landroid/os/WorkSource;

    .line 117
    const/4 v0, 0x0

    .line 118
    .local v0, "rr":Lcom/mediatek/internal/telephony/RILRequest;
    invoke-static {p0, p1}, Lcom/mediatek/internal/telephony/RILRequest;->obtain(ILandroid/os/Message;)Lcom/mediatek/internal/telephony/RILRequest;

    move-result-object v0

    .line 119
    if-eqz p2, :cond_2f

    .line 120
    iput-object p2, v0, Lcom/mediatek/internal/telephony/RILRequest;->mWorkSource:Landroid/os/WorkSource;

    .line 121
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {p2, v2}, Landroid/os/WorkSource;->get(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ":"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p2, v2}, Landroid/os/WorkSource;->getName(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mediatek/internal/telephony/RILRequest;->mClientId:Ljava/lang/String;

    .line 123
    :cond_2f
    return-object v0
.end method

.method static blacklist resetSerial()V
    .registers 2

    .line 138
    sget-object v0, Lcom/mediatek/internal/telephony/RILRequest;->sNextSerial:Ljava/util/concurrent/atomic/AtomicInteger;

    sget-object v1, Lcom/mediatek/internal/telephony/RILRequest;->sRandom:Ljava/util/Random;

    invoke-virtual {v1}, Ljava/util/Random;->nextInt()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 139
    return-void
.end method


# virtual methods
.method blacklist onError(ILjava/lang/Object;)V
    .registers 5
    .param p1, "error"    # I
    .param p2, "ret"    # Ljava/lang/Object;

    .line 155
    invoke-static {p1}, Lcom/android/internal/telephony/CommandException;->fromRilErrno(I)Lcom/android/internal/telephony/CommandException;

    move-result-object v0

    .line 156
    .local v0, "ex":Lcom/android/internal/telephony/CommandException;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    if-eqz v1, :cond_12

    .line 157
    iget-object v1, p0, Lcom/mediatek/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-static {v1, p2, v0}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 158
    iget-object v1, p0, Lcom/mediatek/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    .line 160
    :cond_12
    return-void
.end method

.method blacklist release()V
    .registers 4

    .line 127
    sget-object v0, Lcom/mediatek/internal/telephony/RILRequest;->sPoolSync:Ljava/lang/Object;

    monitor-enter v0

    .line 128
    :try_start_3
    sget v1, Lcom/mediatek/internal/telephony/RILRequest;->sPoolSize:I

    const/4 v2, 0x4

    if-ge v1, v2, :cond_17

    .line 129
    sget-object v1, Lcom/mediatek/internal/telephony/RILRequest;->sPool:Lcom/mediatek/internal/telephony/RILRequest;

    iput-object v1, p0, Lcom/mediatek/internal/telephony/RILRequest;->mNext:Lcom/mediatek/internal/telephony/RILRequest;

    .line 130
    sput-object p0, Lcom/mediatek/internal/telephony/RILRequest;->sPool:Lcom/mediatek/internal/telephony/RILRequest;

    .line 131
    sget v1, Lcom/mediatek/internal/telephony/RILRequest;->sPoolSize:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/mediatek/internal/telephony/RILRequest;->sPoolSize:I

    .line 132
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/internal/telephony/RILRequest;->mResult:Landroid/os/Message;

    .line 134
    :cond_17
    monitor-exit v0

    .line 135
    return-void

    .line 134
    :catchall_19
    move-exception v1

    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_19

    throw v1
.end method

.method blacklist serialString()Ljava/lang/String;
    .registers 8

    .line 142
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 143
    .local v0, "sb":Ljava/lang/StringBuilder;
    iget v1, p0, Lcom/mediatek/internal/telephony/RILRequest;->mSerial:I

    int-to-long v1, v1

    const-wide/32 v3, -0x80000000

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x2710

    rem-long/2addr v1, v3

    .line 144
    .local v1, "adjustedSerial":J
    invoke-static {v1, v2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v3

    .line 145
    .local v3, "sn":Ljava/lang/String;
    const/16 v4, 0x5b

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 146
    const/4 v4, 0x0

    .local v4, "i":I
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    .local v5, "s":I
    :goto_1f
    rsub-int/lit8 v6, v5, 0x4

    if-ge v4, v6, :cond_2b

    .line 147
    const/16 v6, 0x30

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 146
    add-int/lit8 v4, v4, 0x1

    goto :goto_1f

    .line 149
    .end local v4    # "i":I
    .end local v5    # "s":I
    :cond_2b
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 150
    const/16 v4, 0x5d

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 151
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    return-object v4
.end method
