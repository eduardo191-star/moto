.class Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver$1;
.super Landroid/database/ContentObserver;
.source "BrightnessObserver.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;


# direct methods
.method constructor <init>(Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;Landroid/os/Handler;)V
    .registers 3

    .line 68
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver$1;->this$0:Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 5

    .line 71
    invoke-static {}, Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onChange: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver$1;->this$0:Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;

    invoke-static {p0}, Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;->-$$Nest$monBrightnessChanged(Lcom/motorola/server/enterprise/customization/brightness/controllers/BrightnessObserver;)V

    return-void
.end method
