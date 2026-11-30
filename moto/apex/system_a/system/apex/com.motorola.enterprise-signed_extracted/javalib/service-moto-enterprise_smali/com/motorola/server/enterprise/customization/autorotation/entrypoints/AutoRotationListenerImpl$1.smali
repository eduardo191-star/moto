.class Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl$1;
.super Landroid/database/ContentObserver;
.source "AutoRotationListenerImpl.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;

.field final synthetic val$screenRotation:Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;


# direct methods
.method constructor <init>(Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;Landroid/os/Handler;Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;)V
    .registers 4

    .line 41
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl$1;->this$0:Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;

    iput-object p3, p0, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl$1;->val$screenRotation:Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 5

    .line 44
    invoke-static {}, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;->-$$Nest$sfgetIS_DEBUG()Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 45
    invoke-static {}, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;->-$$Nest$sfgetLOG_TAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ContentObserver, onChange: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 48
    :cond_1e
    new-instance p1, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/OnChangeAutoRotateControl;

    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl$1;->this$0:Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;

    invoke-static {v0}, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;->-$$Nest$fgetmDataDAO(Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl$1;->val$screenRotation:Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;

    invoke-direct {p1, v0, p0}, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/OnChangeAutoRotateControl;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;)V

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/customization/autorotation/domain/usecases/OnChangeAutoRotateControl;->execute()V

    return-void
.end method
