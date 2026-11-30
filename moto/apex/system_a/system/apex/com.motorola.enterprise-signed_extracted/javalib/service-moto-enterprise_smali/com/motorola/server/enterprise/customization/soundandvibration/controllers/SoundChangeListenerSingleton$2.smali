.class Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton$2;
.super Landroid/content/BroadcastReceiver;
.source "SoundChangeListenerSingleton.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;


# direct methods
.method constructor <init>(Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;)V
    .registers 2

    .line 123
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton$2;->this$0:Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    .line 126
    sget-object p1, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Broadcast onReceive, action: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.media.VOLUME_CHANGED_ACTION"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3e

    .line 128
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.media.STREAM_DEVICES_CHANGED_ACTION"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3e

    .line 129
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "android.media.action.SPEAKERPHONE_STATE_CHANGED"

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_43

    .line 130
    :cond_3e
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton$2;->this$0:Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;

    invoke-static {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->-$$Nest$monVolumeStreamsChanged(Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;)V

    :cond_43
    return-void
.end method
