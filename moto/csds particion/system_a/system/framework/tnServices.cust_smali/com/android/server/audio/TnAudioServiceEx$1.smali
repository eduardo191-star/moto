.class Lcom/android/server/audio/TnAudioServiceEx$1;
.super Ljava/lang/Object;
.source "TnAudioServiceEx.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/audio/TnAudioServiceEx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/audio/TnAudioServiceEx;


# direct methods
.method constructor <init>(Lcom/android/server/audio/TnAudioServiceEx;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/audio/TnAudioServiceEx;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 47
    iput-object p1, p0, Lcom/android/server/audio/TnAudioServiceEx$1;->this$0:Lcom/android/server/audio/TnAudioServiceEx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .registers 3
    .param p1, "sensor"    # Landroid/hardware/Sensor;
    .param p2, "accuracy"    # I

    .line 69
    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .registers 12
    .param p1, "event"    # Landroid/hardware/SensorEvent;

    .line 50
    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    .line 51
    .local v0, "distance":F
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ProximitySensor onSensorChanged distance = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "TnAudioServiceEx"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 52
    const/4 v2, 0x0

    cmpl-float v2, v0, v2

    if-nez v2, :cond_23

    const/4 v1, 0x1

    .line 53
    .local v1, "isNear":Z
    :cond_23
    iget-object v2, p0, Lcom/android/server/audio/TnAudioServiceEx$1;->this$0:Lcom/android/server/audio/TnAudioServiceEx;

    invoke-static {v2}, Lcom/android/server/audio/TnAudioServiceEx;->-$$Nest$fgetmIsPSensorNear(Lcom/android/server/audio/TnAudioServiceEx;)Z

    move-result v2

    if-eq v2, v1, :cond_78

    .line 54
    iget-object v2, p0, Lcom/android/server/audio/TnAudioServiceEx$1;->this$0:Lcom/android/server/audio/TnAudioServiceEx;

    invoke-static {v2, v1}, Lcom/android/server/audio/TnAudioServiceEx;->-$$Nest$fputmIsPSensorNear(Lcom/android/server/audio/TnAudioServiceEx;Z)V

    .line 55
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "is_psensor_near="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/audio/TnAudioServiceEx$1;->this$0:Lcom/android/server/audio/TnAudioServiceEx;

    invoke-static {v3}, Lcom/android/server/audio/TnAudioServiceEx;->-$$Nest$fgetmIsPSensorNear(Lcom/android/server/audio/TnAudioServiceEx;)Z

    move-result v3

    if-eqz v3, :cond_46

    const-string v3, "1"

    goto :goto_48

    :cond_46
    const-string v3, "0"

    :goto_48
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/media/AudioSystem;->setParameters(Ljava/lang/String;)I

    .line 56
    iget-object v2, p0, Lcom/android/server/audio/TnAudioServiceEx$1;->this$0:Lcom/android/server/audio/TnAudioServiceEx;

    invoke-static {v2}, Lcom/android/server/audio/TnAudioServiceEx;->-$$Nest$fgetmIsPSensorNear(Lcom/android/server/audio/TnAudioServiceEx;)Z

    move-result v2

    if-eqz v2, :cond_6d

    .line 57
    iget-object v2, p0, Lcom/android/server/audio/TnAudioServiceEx$1;->this$0:Lcom/android/server/audio/TnAudioServiceEx;

    invoke-static {v2}, Lcom/android/server/audio/TnAudioServiceEx;->-$$Nest$fgetmHandler(Lcom/android/server/audio/TnAudioServiceEx;)Landroid/os/Handler;

    move-result-object v3

    const/4 v8, 0x0

    const/16 v9, 0x1388

    const/16 v4, 0x3e9

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v3 .. v9}, Lcom/android/server/audio/TnAudioServiceEx;->-$$Nest$smsendMsg(Landroid/os/Handler;IIIILjava/lang/Object;I)V

    goto :goto_78

    .line 62
    :cond_6d
    iget-object v2, p0, Lcom/android/server/audio/TnAudioServiceEx$1;->this$0:Lcom/android/server/audio/TnAudioServiceEx;

    invoke-static {v2}, Lcom/android/server/audio/TnAudioServiceEx;->-$$Nest$fgetmHandler(Lcom/android/server/audio/TnAudioServiceEx;)Landroid/os/Handler;

    move-result-object v2

    const/16 v3, 0x3e9

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeMessages(I)V

    .line 65
    :cond_78
    :goto_78
    return-void
.end method
