.class Lcom/mediatek/internal/telephony/phb/MtkIccProvider$1;
.super Landroid/content/BroadcastReceiver;
.source "MtkIccProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/phb/MtkIccProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/phb/MtkIccProvider;


# direct methods
.method constructor blacklist <init>(Lcom/mediatek/internal/telephony/phb/MtkIccProvider;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/internal/telephony/phb/MtkIccProvider;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1034
    iput-object p1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider$1;->this$0:Lcom/mediatek/internal/telephony/phb/MtkIccProvider;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 1037
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 1038
    .local v0, "action":Ljava/lang/String;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider$1;->this$0:Lcom/mediatek/internal/telephony/phb/MtkIccProvider;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onReceive: action="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->-$$Nest$mlog(Lcom/mediatek/internal/telephony/phb/MtkIccProvider;Ljava/lang/String;)V

    .line 1039
    const-string v1, "mediatek.intent.action.PHB_STATE_CHANGED"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_72

    .line 1040
    const-string v1, "ready"

    const/4 v2, 0x0

    invoke-virtual {p2, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    .line 1041
    .local v1, "bPhbReady":Z
    const-string v2, "subscription"

    const/4 v3, -0x1

    invoke-virtual {p2, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 1042
    .local v2, "subId":I
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider$1;->this$0:Lcom/mediatek/internal/telephony/phb/MtkIccProvider;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "subId: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", bPhbReady: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->-$$Nest$mlog(Lcom/mediatek/internal/telephony/phb/MtkIccProvider;Ljava/lang/String;)V

    .line 1043
    if-eqz v1, :cond_72

    if-lez v2, :cond_72

    .line 1044
    iget-object v3, p0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider$1;->this$0:Lcom/mediatek/internal/telephony/phb/MtkIccProvider;

    new-instance v4, Lcom/mediatek/internal/telephony/phb/MtkIccProvider$PhbReadyRunnable;

    iget-object v5, p0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider$1;->this$0:Lcom/mediatek/internal/telephony/phb/MtkIccProvider;

    invoke-direct {v4, v5, v2}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider$PhbReadyRunnable;-><init>(Lcom/mediatek/internal/telephony/phb/MtkIccProvider;I)V

    invoke-static {v3, v4}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->-$$Nest$fputmPhbReadyRunnable(Lcom/mediatek/internal/telephony/phb/MtkIccProvider;Ljava/lang/Runnable;)V

    .line 1045
    new-instance v3, Ljava/lang/Thread;

    iget-object v4, p0, Lcom/mediatek/internal/telephony/phb/MtkIccProvider$1;->this$0:Lcom/mediatek/internal/telephony/phb/MtkIccProvider;

    invoke-static {v4}, Lcom/mediatek/internal/telephony/phb/MtkIccProvider;->-$$Nest$fgetmPhbReadyRunnable(Lcom/mediatek/internal/telephony/phb/MtkIccProvider;)Ljava/lang/Runnable;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1046
    .local v3, "loadFDN":Ljava/lang/Thread;
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 1049
    .end local v1    # "bPhbReady":Z
    .end local v2    # "subId":I
    .end local v3    # "loadFDN":Ljava/lang/Thread;
    :cond_72
    return-void
.end method
