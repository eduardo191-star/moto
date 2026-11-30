.class final Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo$NotifyCpuAvailabilityChangeRunnable;
.super Ljava/lang/Object;
.source "CpuMonitorService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "NotifyCpuAvailabilityChangeRunnable"
.end annotation


# instance fields
.field private mCpuAvailabilityInfo:Lcom/android/server/cpu/CpuAvailabilityInfo;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private final mLock:Ljava/lang/Object;

.field final synthetic this$0:Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;


# direct methods
.method private constructor <init>(Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 477
    iput-object p1, p0, Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo$NotifyCpuAvailabilityChangeRunnable;->this$0:Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 478
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo$NotifyCpuAvailabilityChangeRunnable;->mLock:Ljava/lang/Object;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo$NotifyCpuAvailabilityChangeRunnable-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo$NotifyCpuAvailabilityChangeRunnable;-><init>(Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;)V

    return-void
.end method


# virtual methods
.method public prepare(Lcom/android/server/cpu/CpuAvailabilityInfo;)V
    .registers 4
    .param p1, "cpuAvailabilityInfo"    # Lcom/android/server/cpu/CpuAvailabilityInfo;

    .line 483
    iget-object v0, p0, Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo$NotifyCpuAvailabilityChangeRunnable;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 484
    :try_start_3
    iput-object p1, p0, Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo$NotifyCpuAvailabilityChangeRunnable;->mCpuAvailabilityInfo:Lcom/android/server/cpu/CpuAvailabilityInfo;

    .line 485
    monitor-exit v0

    .line 486
    return-void

    .line 485
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public run()V
    .registers 4

    .line 490
    iget-object v0, p0, Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo$NotifyCpuAvailabilityChangeRunnable;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 491
    :try_start_3
    iget-object v1, p0, Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo$NotifyCpuAvailabilityChangeRunnable;->this$0:Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;

    iget-object v1, v1, Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo;->callback:Lcom/android/server/cpu/CpuMonitorInternal$CpuAvailabilityCallback;

    iget-object v2, p0, Lcom/android/server/cpu/CpuMonitorService$CpuAvailabilityCallbackInfo$NotifyCpuAvailabilityChangeRunnable;->mCpuAvailabilityInfo:Lcom/android/server/cpu/CpuAvailabilityInfo;

    invoke-interface {v1, v2}, Lcom/android/server/cpu/CpuMonitorInternal$CpuAvailabilityCallback;->onAvailabilityChanged(Lcom/android/server/cpu/CpuAvailabilityInfo;)V

    .line 492
    monitor-exit v0

    .line 493
    return-void

    .line 492
    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw v1
.end method
