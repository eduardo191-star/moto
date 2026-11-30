.class Lcom/android/server/pm/TnPackageManagerServiceEx$5;
.super Landroid/content/BroadcastReceiver;
.source "TnPackageManagerServiceEx.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/pm/TnPackageManagerServiceEx;->startScanMcc()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;


# direct methods
.method constructor <init>(Lcom/android/server/pm/TnPackageManagerServiceEx;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/pm/TnPackageManagerServiceEx;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1025
    iput-object p1, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$5;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 1028
    if-nez p2, :cond_4

    const/4 v0, 0x0

    goto :goto_8

    :cond_4
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 1029
    .local v0, "action":Ljava/lang/String;
    :goto_8
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SIM_STATE_CHANGED received action: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TnPackageManagerServiceEx"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1030
    iget-object v1, p0, Lcom/android/server/pm/TnPackageManagerServiceEx$5;->this$0:Lcom/android/server/pm/TnPackageManagerServiceEx;

    invoke-static {v1, p1, p0}, Lcom/android/server/pm/TnPackageManagerServiceEx;->-$$Nest$mcheckSimState(Lcom/android/server/pm/TnPackageManagerServiceEx;Landroid/content/Context;Landroid/content/BroadcastReceiver;)V

    .line 1031
    return-void
.end method
