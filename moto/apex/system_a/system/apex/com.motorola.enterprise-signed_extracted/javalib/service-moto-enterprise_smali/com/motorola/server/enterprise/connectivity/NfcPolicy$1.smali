.class Lcom/motorola/server/enterprise/connectivity/NfcPolicy$1;
.super Landroid/content/BroadcastReceiver;
.source "NfcPolicy.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/enterprise/connectivity/NfcPolicy;


# direct methods
.method constructor <init>(Lcom/motorola/server/enterprise/connectivity/NfcPolicy;)V
    .registers 2

    .line 104
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/NfcPolicy$1;->this$0:Lcom/motorola/server/enterprise/connectivity/NfcPolicy;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6

    if-nez p2, :cond_3

    return-void

    .line 111
    :cond_3
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 113
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/NfcPolicy$1;->this$0:Lcom/motorola/server/enterprise/connectivity/NfcPolicy;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Action -> "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/motorola/server/enterprise/connectivity/NfcPolicy;->-$$Nest$mslogd(Lcom/motorola/server/enterprise/connectivity/NfcPolicy;Ljava/lang/String;)V

    .line 115
    iget-object p1, p0, Lcom/motorola/server/enterprise/connectivity/NfcPolicy$1;->this$0:Lcom/motorola/server/enterprise/connectivity/NfcPolicy;

    const-string v0, "android.nfc.extra.ADAPTER_STATE"

    const/4 v1, 0x1

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/NfcPolicy$1;->this$0:Lcom/motorola/server/enterprise/connectivity/NfcPolicy;

    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/NfcPolicy;->-$$Nest$fgetmMotoDevicePolicyDataDAO(Lcom/motorola/server/enterprise/connectivity/NfcPolicy;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    move-result-object p0

    .line 116
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 115
    invoke-static {p1, p2, p0}, Lcom/motorola/server/enterprise/connectivity/NfcPolicy;->-$$Nest$mhandleNfcStateChanged(Lcom/motorola/server/enterprise/connectivity/NfcPolicy;ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method
