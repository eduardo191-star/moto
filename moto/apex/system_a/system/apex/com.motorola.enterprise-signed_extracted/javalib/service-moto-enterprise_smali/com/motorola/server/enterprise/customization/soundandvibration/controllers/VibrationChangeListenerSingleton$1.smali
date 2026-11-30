.class Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton$1;
.super Landroid/database/ContentObserver;
.source "VibrationChangeListenerSingleton.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;


# direct methods
.method constructor <init>(Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;Landroid/os/Handler;)V
    .registers 3

    .line 53
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton$1;->this$0:Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(ZLandroid/net/Uri;)V
    .registers 6

    .line 56
    invoke-super {p0, p1, p2}, Landroid/database/ContentObserver;->onChange(ZLandroid/net/Uri;)V

    .line 57
    invoke-static {}, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object v0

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

    .line 58
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton$1;->this$0:Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;

    invoke-static {p0}, Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;->-$$Nest$monVibrationChanged(Lcom/motorola/server/enterprise/customization/soundandvibration/controllers/VibrationChangeListenerSingleton;)V

    return-void
.end method
