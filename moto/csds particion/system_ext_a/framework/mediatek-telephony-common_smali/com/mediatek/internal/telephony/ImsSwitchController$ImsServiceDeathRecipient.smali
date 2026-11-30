.class Lcom/mediatek/internal/telephony/ImsSwitchController$ImsServiceDeathRecipient;
.super Ljava/lang/Object;
.source "ImsSwitchController.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/ImsSwitchController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ImsServiceDeathRecipient"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/ImsSwitchController;


# direct methods
.method private constructor blacklist <init>(Lcom/mediatek/internal/telephony/ImsSwitchController;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 145
    iput-object p1, p0, Lcom/mediatek/internal/telephony/ImsSwitchController$ImsServiceDeathRecipient;->this$0:Lcom/mediatek/internal/telephony/ImsSwitchController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/mediatek/internal/telephony/ImsSwitchController;Lcom/mediatek/internal/telephony/ImsSwitchController$ImsServiceDeathRecipient-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/ImsSwitchController$ImsServiceDeathRecipient;-><init>(Lcom/mediatek/internal/telephony/ImsSwitchController;)V

    return-void
.end method


# virtual methods
.method public whitelist binderDied()V
    .registers 5

    .line 148
    const-string v0, "ImsSwitchController"

    const-string v1, "ImsService died detected"

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 149
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/mediatek/internal/telephony/ImsSwitchController;->-$$Nest$sfputmMtkImsService(Lcom/mediatek/ims/internal/IMtkImsService;)V

    .line 151
    iget-object v0, p0, Lcom/mediatek/internal/telephony/ImsSwitchController$ImsServiceDeathRecipient;->this$0:Lcom/mediatek/internal/telephony/ImsSwitchController;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/ImsSwitchController$ImsServiceDeathRecipient;->this$0:Lcom/mediatek/internal/telephony/ImsSwitchController;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/ImsSwitchController;->-$$Nest$fgetmBindImsServiceRunnable(Lcom/mediatek/internal/telephony/ImsSwitchController;)Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Lcom/mediatek/internal/telephony/ImsSwitchController;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 152
    return-void
.end method
