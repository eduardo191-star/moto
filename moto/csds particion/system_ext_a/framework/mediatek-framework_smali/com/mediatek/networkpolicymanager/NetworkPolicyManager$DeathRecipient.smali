.class Lcom/mediatek/networkpolicymanager/NetworkPolicyManager$DeathRecipient;
.super Ljava/lang/Object;
.source "NetworkPolicyManager.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DeathRecipient"
.end annotation


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 280
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/mediatek/networkpolicymanager/NetworkPolicyManager$DeathRecipient-IA;)V
    .registers 2

    invoke-direct {p0}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager$DeathRecipient;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist binderDied()V
    .registers 1

    .line 283
    invoke-static {}, Lcom/mediatek/networkpolicymanager/NetworkPolicyManager;->-$$Nest$smresetNPService()V

    .line 284
    return-void
.end method
