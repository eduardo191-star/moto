.class Lcom/android/server/wifi/DppManager$2;
.super Ljava/lang/Object;
.source "DppManager.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/DppManager;

.field final synthetic val$dppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;


# direct methods
.method public static synthetic $r8$lambda$OAXbnORla7kQ8jzGL-KxVSWk_J8(Lcom/android/server/wifi/DppManager$2;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/DppManager$2;->lambda$binderDied$0()V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/DppManager;Lcom/android/server/wifi/DppManager$DppRequestInfo;)V
    .registers 3

    .line 1092
    iput-object p1, p0, Lcom/android/server/wifi/DppManager$2;->this$0:Lcom/android/server/wifi/DppManager;

    iput-object p2, p0, Lcom/android/server/wifi/DppManager$2;->val$dppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private synthetic lambda$binderDied$0()V
    .registers 4

    .line 1103
    iget-object v0, p0, Lcom/android/server/wifi/DppManager$2;->this$0:Lcom/android/server/wifi/DppManager;

    invoke-static {v0}, Lcom/android/server/wifi/DppManager;->-$$Nest$fgetmDppRequestInfo(Lcom/android/server/wifi/DppManager;)Lcom/android/server/wifi/DppManager$DppRequestInfo;

    move-result-object v0

    const-string v1, "DppManager"

    if-nez v0, :cond_10

    .line 1104
    const-string p0, "binderDied event without a request information object"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1107
    :cond_10
    iget-object v0, p0, Lcom/android/server/wifi/DppManager$2;->this$0:Lcom/android/server/wifi/DppManager;

    invoke-static {v0}, Lcom/android/server/wifi/DppManager;->-$$Nest$fgetmDppRequestInfo(Lcom/android/server/wifi/DppManager;)Lcom/android/server/wifi/DppManager$DppRequestInfo;

    move-result-object v0

    const/4 v2, 0x0

    iput-boolean v2, v0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->isGeneratingSelfConfiguration:Z

    .line 1109
    iget-object v0, p0, Lcom/android/server/wifi/DppManager$2;->this$0:Lcom/android/server/wifi/DppManager;

    invoke-static {v0}, Lcom/android/server/wifi/DppManager;->-$$Nest$fgetmDppRequestInfo(Lcom/android/server/wifi/DppManager;)Lcom/android/server/wifi/DppManager$DppRequestInfo;

    move-result-object v0

    iget v0, v0, Lcom/android/server/wifi/DppManager$DppRequestInfo;->authRole:I

    if-nez v0, :cond_3a

    .line 1110
    iget-object v0, p0, Lcom/android/server/wifi/DppManager$2;->this$0:Lcom/android/server/wifi/DppManager;

    invoke-static {v0}, Lcom/android/server/wifi/DppManager;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/DppManager;)Lcom/android/server/wifi/WifiNative;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/wifi/DppManager$2;->this$0:Lcom/android/server/wifi/DppManager;

    invoke-static {v2}, Lcom/android/server/wifi/DppManager;->-$$Nest$fgetmClientIfaceName(Lcom/android/server/wifi/DppManager;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/WifiNative;->stopDppInitiator(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3a

    .line 1111
    const-string v0, "Failed to stop DPP Initiator"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1114
    :cond_3a
    iget-object p0, p0, Lcom/android/server/wifi/DppManager$2;->this$0:Lcom/android/server/wifi/DppManager;

    invoke-static {p0}, Lcom/android/server/wifi/DppManager;->-$$Nest$mcleanupDppResources(Lcom/android/server/wifi/DppManager;)V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 4

    .line 1095
    iget-object v0, p0, Lcom/android/server/wifi/DppManager$2;->val$dppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    if-nez v0, :cond_5

    return-void

    .line 1099
    :cond_5
    iget-object v0, p0, Lcom/android/server/wifi/DppManager$2;->this$0:Lcom/android/server/wifi/DppManager;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "binderDied: uid="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/DppManager$2;->val$dppRequestInfo:Lcom/android/server/wifi/DppManager$DppRequestInfo;

    iget v2, v2, Lcom/android/server/wifi/DppManager$DppRequestInfo;->uid:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/wifi/DppManager;->-$$Nest$mlogd(Lcom/android/server/wifi/DppManager;Ljava/lang/String;)V

    .line 1101
    iget-object v0, p0, Lcom/android/server/wifi/DppManager$2;->this$0:Lcom/android/server/wifi/DppManager;

    invoke-static {v0}, Lcom/android/server/wifi/DppManager;->-$$Nest$fgetmHandler(Lcom/android/server/wifi/DppManager;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/DppManager$2$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/DppManager$2$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/DppManager$2;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
