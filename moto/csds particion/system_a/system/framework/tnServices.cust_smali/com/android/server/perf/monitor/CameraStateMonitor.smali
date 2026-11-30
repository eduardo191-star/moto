.class public Lcom/android/server/perf/monitor/CameraStateMonitor;
.super Lcom/android/server/perf/monitor/Monitor;
.source "CameraStateMonitor.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/server/perf/monitor/Monitor<",
        "Lcom/android/server/perf/monitor/CameraStateListener;",
        ">;"
    }
.end annotation


# static fields
.field private static mInstance:Lcom/android/server/perf/monitor/CameraStateMonitor;


# direct methods
.method public static synthetic $r8$lambda$zqUAeB8N6awyvaSMNMZao-rp7Eo(Lcom/android/server/perf/monitor/CameraStateMonitor;Ljava/lang/String;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/server/perf/monitor/CameraStateMonitor;->lambda$updateCameraState$1(Ljava/lang/String;I)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Lcom/android/server/perf/monitor/Monitor;-><init>()V

    .line 10
    return-void
.end method

.method public static cameraStateToString(I)Ljava/lang/String;
    .registers 2
    .param p0, "cameraState"    # I

    .line 20
    packed-switch p0, :pswitch_data_12

    .line 25
    const-string v0, "CAMERA_STATE_UNKNOWN"

    goto :goto_11

    .line 24
    :pswitch_6
    const-string v0, "CAMERA_STATE_CLOSED"

    goto :goto_11

    .line 23
    :pswitch_9
    const-string v0, "CAMERA_STATE_IDLE"

    goto :goto_11

    .line 22
    :pswitch_c
    const-string v0, "CAMERA_STATE_ACTIVE"

    goto :goto_11

    .line 21
    :pswitch_f
    const-string v0, "CAMERA_STATE_OPEN"

    .line 20
    :goto_11
    return-object v0

    :pswitch_data_12
    .packed-switch 0x0
        :pswitch_f
        :pswitch_c
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

.method public static getInstance()Lcom/android/server/perf/monitor/CameraStateMonitor;
    .registers 1

    .line 13
    sget-object v0, Lcom/android/server/perf/monitor/CameraStateMonitor;->mInstance:Lcom/android/server/perf/monitor/CameraStateMonitor;

    if-nez v0, :cond_b

    .line 14
    new-instance v0, Lcom/android/server/perf/monitor/CameraStateMonitor;

    invoke-direct {v0}, Lcom/android/server/perf/monitor/CameraStateMonitor;-><init>()V

    sput-object v0, Lcom/android/server/perf/monitor/CameraStateMonitor;->mInstance:Lcom/android/server/perf/monitor/CameraStateMonitor;

    .line 16
    :cond_b
    sget-object v0, Lcom/android/server/perf/monitor/CameraStateMonitor;->mInstance:Lcom/android/server/perf/monitor/CameraStateMonitor;

    return-object v0
.end method

.method static synthetic lambda$updateCameraState$0(Ljava/lang/String;ILcom/android/server/perf/monitor/CameraStateListener;)V
    .registers 3
    .param p0, "clientName"    # Ljava/lang/String;
    .param p1, "state"    # I
    .param p2, "l"    # Lcom/android/server/perf/monitor/CameraStateListener;

    .line 29
    invoke-interface {p2, p0, p1}, Lcom/android/server/perf/monitor/CameraStateListener;->onCameraStateChanged(Ljava/lang/String;I)V

    return-void
.end method

.method private synthetic lambda$updateCameraState$1(Ljava/lang/String;I)V
    .registers 5
    .param p1, "clientName"    # Ljava/lang/String;
    .param p2, "state"    # I

    .line 29
    iget-object v0, p0, Lcom/android/server/perf/monitor/CameraStateMonitor;->mListeners:Ljava/util/Set;

    new-instance v1, Lcom/android/server/perf/monitor/CameraStateMonitor$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1, p2}, Lcom/android/server/perf/monitor/CameraStateMonitor$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;I)V

    invoke-interface {v0, v1}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method


# virtual methods
.method public updateCameraState(Ljava/lang/String;I)V
    .registers 5
    .param p1, "clientName"    # Ljava/lang/String;
    .param p2, "state"    # I

    .line 29
    iget-object v0, p0, Lcom/android/server/perf/monitor/CameraStateMonitor;->mBgHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/perf/monitor/CameraStateMonitor$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/perf/monitor/CameraStateMonitor$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/perf/monitor/CameraStateMonitor;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 30
    return-void
.end method
