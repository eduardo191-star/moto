.class Lcom/android/server/audio/TnAudioServiceEx$2;
.super Landroid/os/Handler;
.source "TnAudioServiceEx.java"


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

    .line 72
    iput-object p1, p0, Lcom/android/server/audio/TnAudioServiceEx$2;->this$0:Lcom/android/server/audio/TnAudioServiceEx;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 75
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_30

    goto :goto_2f

    .line 77
    :pswitch_6
    iget-object v0, p0, Lcom/android/server/audio/TnAudioServiceEx$2;->this$0:Lcom/android/server/audio/TnAudioServiceEx;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/server/audio/TnAudioServiceEx;->-$$Nest$fputmIsPSensorNear(Lcom/android/server/audio/TnAudioServiceEx;Z)V

    .line 78
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "is_psensor_near="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/audio/TnAudioServiceEx$2;->this$0:Lcom/android/server/audio/TnAudioServiceEx;

    invoke-static {v1}, Lcom/android/server/audio/TnAudioServiceEx;->-$$Nest$fgetmIsPSensorNear(Lcom/android/server/audio/TnAudioServiceEx;)Z

    move-result v1

    if-eqz v1, :cond_22

    const-string v1, "1"

    goto :goto_24

    :cond_22
    const-string v1, "0"

    :goto_24
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/media/AudioSystem;->setParameters(Ljava/lang/String;)I

    .line 81
    :goto_2f
    return-void

    :pswitch_data_30
    .packed-switch 0x3e9
        :pswitch_6
    .end packed-switch
.end method
