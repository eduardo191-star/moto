.class Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService$DeathRecipient;
.super Ljava/lang/Object;
.source "NPSFastSwitchService.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DeathRecipient"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService$DeathRecipient-IA;)V
    .registers 2

    invoke-direct {p0}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService$DeathRecipient;-><init>()V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 1

    .line 91
    invoke-static {}, Lcom/mediatek/networkpolicyservice/utils/NPSFastSwitchService;->-$$Nest$smresetFastSwitchService()V

    .line 92
    return-void
.end method
