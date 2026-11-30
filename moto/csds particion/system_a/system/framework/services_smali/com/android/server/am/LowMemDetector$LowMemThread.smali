.class final Lcom/android/server/am/LowMemDetector$LowMemThread;
.super Ljava/lang/Thread;
.source "LowMemDetector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/am/LowMemDetector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "LowMemThread"
.end annotation


# instance fields
.field private mIsTracingMemCriticalLow:Z

.field final synthetic this$0:Lcom/android/server/am/LowMemDetector;


# direct methods
.method constructor <init>(Lcom/android/server/am/LowMemDetector;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 96
    iput-object p1, p0, Lcom/android/server/am/LowMemDetector$LowMemThread;->this$0:Lcom/android/server/am/LowMemDetector;

    .line 97
    const-string p1, "LowMemThread"

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    .line 98
    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    .line 104
    nop

    :goto_1
    iget-object v0, p0, Lcom/android/server/am/LowMemDetector$LowMemThread;->this$0:Lcom/android/server/am/LowMemDetector;

    invoke-static {v0}, Lcom/android/server/am/LowMemDetector;->-$$Nest$mwaitForPressure(Lcom/android/server/am/LowMemDetector;)I

    move-result v0

    .line 106
    .local v0, "newPressureState":I
    const/4 v1, 0x3

    const/4 v2, 0x0

    if-ne v0, v1, :cond_d

    const/4 v1, 0x1

    goto :goto_e

    :cond_d
    move v1, v2

    .line 107
    .local v1, "isCriticalLowMemory":Z
    :goto_e
    const-wide/16 v3, 0x40

    if-eqz v1, :cond_1c

    iget-boolean v5, p0, Lcom/android/server/am/LowMemDetector$LowMemThread;->mIsTracingMemCriticalLow:Z

    if-nez v5, :cond_1c

    .line 108
    const-string v5, "criticalLowMemory"

    invoke-static {v3, v4, v5}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    goto :goto_25

    .line 109
    :cond_1c
    if-nez v1, :cond_25

    iget-boolean v5, p0, Lcom/android/server/am/LowMemDetector$LowMemThread;->mIsTracingMemCriticalLow:Z

    if-eqz v5, :cond_25

    .line 110
    invoke-static {v3, v4}, Landroid/os/Trace;->traceEnd(J)V

    .line 112
    :cond_25
    :goto_25
    iput-boolean v1, p0, Lcom/android/server/am/LowMemDetector$LowMemThread;->mIsTracingMemCriticalLow:Z

    .line 113
    const/4 v3, -0x1

    if-ne v0, v3, :cond_31

    .line 115
    iget-object v3, p0, Lcom/android/server/am/LowMemDetector$LowMemThread;->this$0:Lcom/android/server/am/LowMemDetector;

    invoke-static {v3, v2}, Lcom/android/server/am/LowMemDetector;->-$$Nest$fputmAvailable(Lcom/android/server/am/LowMemDetector;Z)V

    .line 116
    nop

    .line 123
    .end local v0    # "newPressureState":I
    .end local v1    # "isCriticalLowMemory":Z
    return-void

    .line 119
    .restart local v0    # "newPressureState":I
    .restart local v1    # "isCriticalLowMemory":Z
    :cond_31
    iget-object v2, p0, Lcom/android/server/am/LowMemDetector$LowMemThread;->this$0:Lcom/android/server/am/LowMemDetector;

    invoke-static {v2}, Lcom/android/server/am/LowMemDetector;->-$$Nest$fgetmPressureStateLock(Lcom/android/server/am/LowMemDetector;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 120
    :try_start_38
    iget-object v3, p0, Lcom/android/server/am/LowMemDetector$LowMemThread;->this$0:Lcom/android/server/am/LowMemDetector;

    invoke-static {v3, v0}, Lcom/android/server/am/LowMemDetector;->-$$Nest$fputmPressureState(Lcom/android/server/am/LowMemDetector;I)V

    .line 121
    monitor-exit v2

    .line 122
    .end local v0    # "newPressureState":I
    .end local v1    # "isCriticalLowMemory":Z
    goto :goto_1

    .line 121
    .restart local v0    # "newPressureState":I
    .restart local v1    # "isCriticalLowMemory":Z
    :catchall_3f
    move-exception v3

    monitor-exit v2
    :try_end_41
    .catchall {:try_start_38 .. :try_end_41} :catchall_3f

    throw v3
.end method
