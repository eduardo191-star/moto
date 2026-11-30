.class Lcom/mediatek/ims/internal/MtkImsManager$MtkImsServiceDeathRecipient;
.super Ljava/lang/Object;
.source "MtkImsManager.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/ims/internal/MtkImsManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MtkImsServiceDeathRecipient"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/ims/internal/MtkImsManager;


# direct methods
.method private constructor blacklist <init>(Lcom/mediatek/ims/internal/MtkImsManager;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 1116
    iput-object p1, p0, Lcom/mediatek/ims/internal/MtkImsManager$MtkImsServiceDeathRecipient;->this$0:Lcom/mediatek/ims/internal/MtkImsManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/mediatek/ims/internal/MtkImsManager;Lcom/mediatek/ims/internal/MtkImsManager$MtkImsServiceDeathRecipient-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/ims/internal/MtkImsManager$MtkImsServiceDeathRecipient;-><init>(Lcom/mediatek/ims/internal/MtkImsManager;)V

    return-void
.end method


# virtual methods
.method public whitelist binderDied()V
    .registers 3

    .line 1119
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager$MtkImsServiceDeathRecipient;->this$0:Lcom/mediatek/ims/internal/MtkImsManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->-$$Nest$fputmMtkImsService(Lcom/mediatek/ims/internal/MtkImsManager;Lcom/mediatek/ims/internal/IMtkImsService;)V

    .line 1120
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager$MtkImsServiceDeathRecipient;->this$0:Lcom/mediatek/ims/internal/MtkImsManager;

    invoke-static {v0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->-$$Nest$fputmMtkUt(Lcom/mediatek/ims/internal/MtkImsManager;Lcom/mediatek/ims/MtkImsUt;)V

    .line 1121
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager$MtkImsServiceDeathRecipient;->this$0:Lcom/mediatek/ims/internal/MtkImsManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->-$$Nest$fputmNotifyOnly(Lcom/mediatek/ims/internal/MtkImsManager;Z)V

    .line 1122
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager$MtkImsServiceDeathRecipient;->this$0:Lcom/mediatek/ims/internal/MtkImsManager;

    const-string v1, "MtkImsService binder died!"

    invoke-static {v0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->-$$Nest$mloge(Lcom/mediatek/ims/internal/MtkImsManager;Ljava/lang/String;)V

    .line 1123
    return-void
.end method
