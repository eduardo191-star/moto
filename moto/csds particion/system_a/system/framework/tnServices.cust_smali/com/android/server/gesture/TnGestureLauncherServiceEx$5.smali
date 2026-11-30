.class Lcom/android/server/gesture/TnGestureLauncherServiceEx$5;
.super Landroid/hardware/camera2/CameraManager$AvailabilityCallback;
.source "TnGestureLauncherServiceEx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/gesture/TnGestureLauncherServiceEx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;


# direct methods
.method constructor <init>(Lcom/android/server/gesture/TnGestureLauncherServiceEx;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/gesture/TnGestureLauncherServiceEx;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 754
    iput-object p1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$5;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraManager$AvailabilityCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onCameraAvailable(Ljava/lang/String;)V
    .registers 4
    .param p1, "cameraId"    # Ljava/lang/String;

    .line 757
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$5;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fputmCameraOn(Lcom/android/server/gesture/TnGestureLauncherServiceEx;Z)V

    .line 758
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$5;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    iget-object v0, v0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->cameraStatusMap:Ljava/util/HashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 759
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCameraavailable cameraId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " cameraStatusMap:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$5;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    iget-object v1, v1, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->cameraStatusMap:Ljava/util/HashMap;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TnGestureLauncherServiceEx"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 761
    return-void
.end method

.method public onCameraUnavailable(Ljava/lang/String;)V
    .registers 4
    .param p1, "cameraId"    # Ljava/lang/String;

    .line 765
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$5;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->-$$Nest$fputmCameraOn(Lcom/android/server/gesture/TnGestureLauncherServiceEx;Z)V

    .line 766
    iget-object v0, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$5;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    iget-object v0, v0, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->cameraStatusMap:Ljava/util/HashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 767
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCameraUnavailable cameraId :"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " cameraStatusMap:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/gesture/TnGestureLauncherServiceEx$5;->this$0:Lcom/android/server/gesture/TnGestureLauncherServiceEx;

    iget-object v1, v1, Lcom/android/server/gesture/TnGestureLauncherServiceEx;->cameraStatusMap:Ljava/util/HashMap;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TnGestureLauncherServiceEx"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 769
    return-void
.end method
