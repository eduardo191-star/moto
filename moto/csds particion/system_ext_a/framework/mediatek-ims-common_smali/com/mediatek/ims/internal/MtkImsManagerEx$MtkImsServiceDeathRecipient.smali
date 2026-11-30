.class Lcom/mediatek/ims/internal/MtkImsManagerEx$MtkImsServiceDeathRecipient;
.super Ljava/lang/Object;
.source "MtkImsManagerEx.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/ims/internal/MtkImsManagerEx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MtkImsServiceDeathRecipient"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/ims/internal/MtkImsManagerEx;


# direct methods
.method private constructor blacklist <init>(Lcom/mediatek/ims/internal/MtkImsManagerEx;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 148
    iput-object p1, p0, Lcom/mediatek/ims/internal/MtkImsManagerEx$MtkImsServiceDeathRecipient;->this$0:Lcom/mediatek/ims/internal/MtkImsManagerEx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/mediatek/ims/internal/MtkImsManagerEx;Lcom/mediatek/ims/internal/MtkImsManagerEx$MtkImsServiceDeathRecipient-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/ims/internal/MtkImsManagerEx$MtkImsServiceDeathRecipient;-><init>(Lcom/mediatek/ims/internal/MtkImsManagerEx;)V

    return-void
.end method


# virtual methods
.method public whitelist binderDied()V
    .registers 3

    .line 151
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManagerEx$MtkImsServiceDeathRecipient;->this$0:Lcom/mediatek/ims/internal/MtkImsManagerEx;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mediatek/ims/internal/MtkImsManagerEx;->-$$Nest$fputmMtkImsService(Lcom/mediatek/ims/internal/MtkImsManagerEx;Lcom/mediatek/ims/internal/IMtkImsService;)V

    .line 152
    return-void
.end method
