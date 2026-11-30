.class Lcom/android/server/vibrator/VibratorManagerService$2;
.super Landroid/hardware/camera2/CameraManager$AvailabilityCallback;
.source "VibratorManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/vibrator/VibratorManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/vibrator/VibratorManagerService;


# direct methods
.method constructor <init>(Lcom/android/server/vibrator/VibratorManagerService;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/vibrator/VibratorManagerService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 308
    iput-object p1, p0, Lcom/android/server/vibrator/VibratorManagerService$2;->this$0:Lcom/android/server/vibrator/VibratorManagerService;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraManager$AvailabilityCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCameraAvailable(Ljava/lang/String;)V
    .registers 4
    .param p1, "cameraId"    # Ljava/lang/String;

    .line 311
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService$2;->this$0:Lcom/android/server/vibrator/VibratorManagerService;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/android/server/vibrator/VibratorManagerService;->-$$Nest$fputmCameraIsAvailable(Lcom/android/server/vibrator/VibratorManagerService;Z)V

    .line 312
    return-void
.end method

.method public onCameraUnavailable(Ljava/lang/String;)V
    .registers 5
    .param p1, "cameraId"    # Ljava/lang/String;

    .line 316
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService$2;->this$0:Lcom/android/server/vibrator/VibratorManagerService;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/server/vibrator/VibratorManagerService;->-$$Nest$fputmCameraIsAvailable(Lcom/android/server/vibrator/VibratorManagerService;Z)V

    .line 317
    iget-object v0, p0, Lcom/android/server/vibrator/VibratorManagerService$2;->this$0:Lcom/android/server/vibrator/VibratorManagerService;

    const/4 v1, -0x1

    iget-object v2, p0, Lcom/android/server/vibrator/VibratorManagerService$2;->this$0:Lcom/android/server/vibrator/VibratorManagerService;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/vibrator/VibratorManagerService;->cancelVibrate(ILandroid/os/IBinder;)V

    .line 318
    return-void
.end method
