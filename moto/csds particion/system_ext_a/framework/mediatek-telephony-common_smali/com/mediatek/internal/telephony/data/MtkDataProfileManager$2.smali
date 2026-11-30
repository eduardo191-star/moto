.class Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$2;
.super Landroid/content/BroadcastReceiver;
.source "MtkDataProfileManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 820
    iput-object p1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$2;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 823
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 825
    .local v0, "action":Ljava/lang/String;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$2;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onReceive: action="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->-$$Nest$mlog(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;Ljava/lang/String;)V

    .line 827
    const-string v1, "mediatek.intent.action.PHB_STATE_CHANGED"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4a

    .line 828
    const-string v1, "ready"

    const/4 v2, 0x0

    invoke-virtual {p2, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    .line 830
    .local v1, "bPhbReady":Z
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$2;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "bPhbReady: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->-$$Nest$mlog(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;Ljava/lang/String;)V

    .line 832
    if-eqz v1, :cond_4a

    .line 833
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$2;->this$0:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    invoke-static {v2}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->-$$Nest$monFdnChanged(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)V

    .line 836
    .end local v1    # "bPhbReady":Z
    :cond_4a
    return-void
.end method
