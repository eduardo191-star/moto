.class Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton$1;
.super Landroid/database/ContentObserver;
.source "SoundChangeListenerSingleton.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;


# direct methods
.method constructor <init>(Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;Landroid/os/Handler;)V
    .registers 3

    .line 104
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton$1;->this$0:Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(ZLandroid/net/Uri;)V
    .registers 6

    .line 107
    sget-object v0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onChange: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, " triggered for uri: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 108
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton$1;->this$0:Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;

    invoke-static {p0, p2}, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;->-$$Nest$monSettingsChanged(Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/SoundChangeListenerSingleton;Landroid/net/Uri;)V

    return-void
.end method
