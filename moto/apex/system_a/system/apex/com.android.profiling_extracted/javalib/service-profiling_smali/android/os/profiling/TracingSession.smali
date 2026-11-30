.class public final Landroid/os/profiling/TracingSession;
.super Ljava/lang/Object;
.source "TracingSession.java"


# instance fields
.field private mActiveRedaction:Ljava/lang/Process;

.field private mActiveTrace:Ljava/lang/Process;

.field private final mAppFilePath:Ljava/lang/String;

.field private mDestinationFileName:Ljava/lang/String;

.field private mFileName:Ljava/lang/String;

.field private mKey:Ljava/lang/String;

.field private final mKeyLeastSigBits:J

.field private final mKeyMostSigBits:J

.field private mMaxProfilingTimeAllowedMs:I

.field private final mPackageName:Ljava/lang/String;

.field private final mParams:Landroid/os/Bundle;

.field private mProcessResultRunnable:Ljava/lang/Runnable;

.field private mProfilingStartTimeMs:J

.field private final mProfilingType:I

.field private mRedactedFileName:Ljava/lang/String;

.field private mRedactionStartTimeMs:J

.field private mRetryCount:I

.field private mState:Landroid/os/profiling/TracingSession$TracingState;

.field private final mTag:Ljava/lang/String;

.field private final mUid:I


# direct methods
.method public constructor <init>(ILandroid/os/Bundle;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;JJ)V
    .registers 12

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 58
    iput-object v0, p0, Landroid/os/profiling/TracingSession;->mKey:Ljava/lang/String;

    .line 60
    iput-object v0, p0, Landroid/os/profiling/TracingSession;->mDestinationFileName:Ljava/lang/String;

    .line 61
    iput-object v0, p0, Landroid/os/profiling/TracingSession;->mRedactedFileName:Ljava/lang/String;

    const/4 v0, 0x0

    .line 64
    iput v0, p0, Landroid/os/profiling/TracingSession;->mRetryCount:I

    .line 66
    iput v0, p0, Landroid/os/profiling/TracingSession;->mMaxProfilingTimeAllowedMs:I

    .line 70
    iput p1, p0, Landroid/os/profiling/TracingSession;->mProfilingType:I

    .line 71
    iput-object p2, p0, Landroid/os/profiling/TracingSession;->mParams:Landroid/os/Bundle;

    .line 72
    iput-object p3, p0, Landroid/os/profiling/TracingSession;->mAppFilePath:Ljava/lang/String;

    .line 73
    iput p4, p0, Landroid/os/profiling/TracingSession;->mUid:I

    .line 74
    iput-object p5, p0, Landroid/os/profiling/TracingSession;->mPackageName:Ljava/lang/String;

    .line 75
    iput-object p6, p0, Landroid/os/profiling/TracingSession;->mTag:Ljava/lang/String;

    .line 76
    iput-wide p7, p0, Landroid/os/profiling/TracingSession;->mKeyMostSigBits:J

    .line 77
    iput-wide p9, p0, Landroid/os/profiling/TracingSession;->mKeyLeastSigBits:J

    .line 78
    sget-object p1, Landroid/os/profiling/TracingSession$TracingState;->NOT_STARTED:Landroid/os/profiling/TracingSession$TracingState;

    iput-object p1, p0, Landroid/os/profiling/TracingSession;->mState:Landroid/os/profiling/TracingSession$TracingState;

    return-void
.end method


# virtual methods
.method public getActiveRedaction()Ljava/lang/Process;
    .registers 1

    .line 157
    iget-object p0, p0, Landroid/os/profiling/TracingSession;->mActiveRedaction:Ljava/lang/Process;

    return-object p0
.end method

.method public getActiveTrace()Ljava/lang/Process;
    .registers 1

    .line 153
    iget-object p0, p0, Landroid/os/profiling/TracingSession;->mActiveTrace:Ljava/lang/Process;

    return-object p0
.end method

.method public getAppFilePath()Ljava/lang/String;
    .registers 1

    .line 169
    iget-object p0, p0, Landroid/os/profiling/TracingSession;->mAppFilePath:Ljava/lang/String;

    return-object p0
.end method

.method public getConfigBytes()[B
    .registers 3

    .line 82
    iget v0, p0, Landroid/os/profiling/TracingSession;->mProfilingType:I

    iget-object v1, p0, Landroid/os/profiling/TracingSession;->mParams:Landroid/os/Bundle;

    iget-object p0, p0, Landroid/os/profiling/TracingSession;->mPackageName:Ljava/lang/String;

    invoke-static {v0, v1, p0}, Landroid/os/profiling/Configs;->generateConfigForRequest(ILandroid/os/Bundle;Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method public getDestinationFileName(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 216
    iget-object v0, p0, Landroid/os/profiling/TracingSession;->mFileName:Ljava/lang/String;

    if-nez v0, :cond_6

    const/4 p0, 0x0

    return-object p0

    .line 219
    :cond_6
    iget-object v0, p0, Landroid/os/profiling/TracingSession;->mDestinationFileName:Ljava/lang/String;

    if-nez v0, :cond_2b

    .line 220
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Landroid/os/profiling/TracingSession;->mAppFilePath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 221
    invoke-virtual {p0}, Landroid/os/profiling/TracingSession;->getRedactedFileName()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_20

    iget-object p1, p0, Landroid/os/profiling/TracingSession;->mFileName:Ljava/lang/String;

    goto :goto_22

    :cond_20
    iget-object p1, p0, Landroid/os/profiling/TracingSession;->mRedactedFileName:Ljava/lang/String;

    :goto_22
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Landroid/os/profiling/TracingSession;->mDestinationFileName:Ljava/lang/String;

    .line 223
    :cond_2b
    iget-object p0, p0, Landroid/os/profiling/TracingSession;->mDestinationFileName:Ljava/lang/String;

    return-object p0
.end method

.method public getFileName()Ljava/lang/String;
    .registers 1

    .line 195
    iget-object p0, p0, Landroid/os/profiling/TracingSession;->mFileName:Ljava/lang/String;

    return-object p0
.end method

.method public getKey()Ljava/lang/String;
    .registers 6

    .line 103
    iget-object v0, p0, Landroid/os/profiling/TracingSession;->mKey:Ljava/lang/String;

    if-nez v0, :cond_13

    .line 104
    new-instance v0, Ljava/util/UUID;

    iget-wide v1, p0, Landroid/os/profiling/TracingSession;->mKeyMostSigBits:J

    iget-wide v3, p0, Landroid/os/profiling/TracingSession;->mKeyLeastSigBits:J

    invoke-direct {v0, v1, v2, v3, v4}, Ljava/util/UUID;-><init>(JJ)V

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/os/profiling/TracingSession;->mKey:Ljava/lang/String;

    .line 106
    :cond_13
    iget-object p0, p0, Landroid/os/profiling/TracingSession;->mKey:Ljava/lang/String;

    return-object p0
.end method

.method public getKeyLeastSigBits()J
    .registers 3

    .line 189
    iget-wide v0, p0, Landroid/os/profiling/TracingSession;->mKeyLeastSigBits:J

    return-wide v0
.end method

.method public getKeyMostSigBits()J
    .registers 3

    .line 185
    iget-wide v0, p0, Landroid/os/profiling/TracingSession;->mKeyMostSigBits:J

    return-wide v0
.end method

.method public getMaxProfilingTimeAllowedMs()I
    .registers 3

    .line 94
    iget v0, p0, Landroid/os/profiling/TracingSession;->mMaxProfilingTimeAllowedMs:I

    if-eqz v0, :cond_5

    return v0

    .line 97
    :cond_5
    iget v0, p0, Landroid/os/profiling/TracingSession;->mProfilingType:I

    iget-object v1, p0, Landroid/os/profiling/TracingSession;->mParams:Landroid/os/Bundle;

    .line 98
    invoke-static {v0, v1}, Landroid/os/profiling/Configs;->getMaxProfilingTimeAllowedMs(ILandroid/os/Bundle;)I

    move-result v0

    iput v0, p0, Landroid/os/profiling/TracingSession;->mMaxProfilingTimeAllowedMs:I

    return v0
.end method

.method public getPackageName()Ljava/lang/String;
    .registers 1

    .line 177
    iget-object p0, p0, Landroid/os/profiling/TracingSession;->mPackageName:Ljava/lang/String;

    return-object p0
.end method

.method public getPostProcessingScheduleDelayMs()I
    .registers 2

    .line 86
    iget v0, p0, Landroid/os/profiling/TracingSession;->mProfilingType:I

    iget-object p0, p0, Landroid/os/profiling/TracingSession;->mParams:Landroid/os/Bundle;

    invoke-static {v0, p0}, Landroid/os/profiling/Configs;->getInitialProfilingTimeMs(ILandroid/os/Bundle;)I

    move-result p0

    return p0
.end method

.method public getProcessResultRunnable()Ljava/lang/Runnable;
    .registers 1

    .line 161
    iget-object p0, p0, Landroid/os/profiling/TracingSession;->mProcessResultRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method public getProfilingStartTimeMs()J
    .registers 3

    .line 207
    iget-wide v0, p0, Landroid/os/profiling/TracingSession;->mProfilingStartTimeMs:J

    return-wide v0
.end method

.method public getProfilingType()I
    .registers 1

    .line 165
    iget p0, p0, Landroid/os/profiling/TracingSession;->mProfilingType:I

    return p0
.end method

.method public getRedactedFileName()Ljava/lang/String;
    .registers 1

    .line 199
    iget-object p0, p0, Landroid/os/profiling/TracingSession;->mRedactedFileName:Ljava/lang/String;

    return-object p0
.end method

.method public getRedactionStartTimeMs()J
    .registers 3

    .line 203
    iget-wide v0, p0, Landroid/os/profiling/TracingSession;->mRedactionStartTimeMs:J

    return-wide v0
.end method

.method public getRetryCount()I
    .registers 1

    .line 231
    iget p0, p0, Landroid/os/profiling/TracingSession;->mRetryCount:I

    return p0
.end method

.method public getState()Landroid/os/profiling/TracingSession$TracingState;
    .registers 1

    .line 227
    iget-object p0, p0, Landroid/os/profiling/TracingSession;->mState:Landroid/os/profiling/TracingSession$TracingState;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .registers 1

    .line 181
    iget-object p0, p0, Landroid/os/profiling/TracingSession;->mTag:Ljava/lang/String;

    return-object p0
.end method

.method public getUid()I
    .registers 1

    .line 173
    iget p0, p0, Landroid/os/profiling/TracingSession;->mUid:I

    return p0
.end method

.method public incrementRetryCount()V
    .registers 2

    .line 145
    iget v0, p0, Landroid/os/profiling/TracingSession;->mRetryCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/os/profiling/TracingSession;->mRetryCount:I

    return-void
.end method

.method public setActiveRedaction(Ljava/lang/Process;)V
    .registers 2

    .line 114
    iput-object p1, p0, Landroid/os/profiling/TracingSession;->mActiveRedaction:Ljava/lang/Process;

    return-void
.end method

.method public setActiveTrace(Ljava/lang/Process;)V
    .registers 2

    .line 110
    iput-object p1, p0, Landroid/os/profiling/TracingSession;->mActiveTrace:Ljava/lang/Process;

    return-void
.end method

.method public setFileName(Ljava/lang/String;)V
    .registers 2

    .line 124
    iput-object p1, p0, Landroid/os/profiling/TracingSession;->mFileName:Ljava/lang/String;

    return-void
.end method

.method public setProcessResultRunnable(Ljava/lang/Runnable;)V
    .registers 2

    .line 118
    iput-object p1, p0, Landroid/os/profiling/TracingSession;->mProcessResultRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method public setProfilingStartTimeMs(J)V
    .registers 3

    .line 149
    iput-wide p1, p0, Landroid/os/profiling/TracingSession;->mProfilingStartTimeMs:J

    return-void
.end method

.method public setRedactedFileName(Ljava/lang/String;)V
    .registers 2

    .line 128
    iput-object p1, p0, Landroid/os/profiling/TracingSession;->mRedactedFileName:Ljava/lang/String;

    return-void
.end method

.method public setRedactionStartTimeMs(J)V
    .registers 3

    .line 132
    iput-wide p1, p0, Landroid/os/profiling/TracingSession;->mRedactionStartTimeMs:J

    return-void
.end method

.method public setState(Landroid/os/profiling/TracingSession$TracingState;)V
    .registers 2

    .line 140
    iput-object p1, p0, Landroid/os/profiling/TracingSession;->mState:Landroid/os/profiling/TracingSession$TracingState;

    return-void
.end method
