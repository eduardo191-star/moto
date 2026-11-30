.class Lcom/android/server/wifi/MboOceController$1;
.super Landroid/telephony/PhoneStateListener;
.source "MboOceController.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/MboOceController;


# direct methods
.method public static synthetic $r8$lambda$SOUbpjkas2t1y9z1KwWq5ben-cg(Lcom/android/server/wifi/MboOceController$1;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/MboOceController$1;->lambda$onDataConnectionStateChanged$0(I)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/MboOceController;)V
    .registers 2

    .line 106
    iput-object p1, p0, Lcom/android/server/wifi/MboOceController$1;->this$0:Lcom/android/server/wifi/MboOceController;

    invoke-direct {p0}, Landroid/telephony/PhoneStateListener;-><init>()V

    return-void
.end method

.method private synthetic lambda$onDataConnectionStateChanged$0(I)V
    .registers 5

    .line 111
    iget-object v0, p0, Lcom/android/server/wifi/MboOceController$1;->this$0:Lcom/android/server/wifi/MboOceController;

    invoke-static {v0}, Lcom/android/server/wifi/MboOceController;->-$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/MboOceController;)Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v0

    .line 112
    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManagerNullable()Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v0

    if-nez v0, :cond_d

    return-void

    .line 116
    :cond_d
    iget-object v1, p0, Lcom/android/server/wifi/MboOceController$1;->this$0:Lcom/android/server/wifi/MboOceController;

    invoke-static {v1}, Lcom/android/server/wifi/MboOceController;->-$$Nest$fgetmEnabled(Lcom/android/server/wifi/MboOceController;)Z

    move-result v1

    const-string v2, "MboOceController"

    if-nez v1, :cond_1d

    .line 117
    const-string p0, "onDataConnectionStateChanged called when MBO is disabled!!"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1d
    const/4 v1, 0x2

    if-ne p1, v1, :cond_22

    const/4 p1, 0x1

    goto :goto_25

    :cond_22
    if-nez p1, :cond_42

    const/4 p1, 0x0

    .line 129
    :goto_25
    iget-object p0, p0, Lcom/android/server/wifi/MboOceController$1;->this$0:Lcom/android/server/wifi/MboOceController;

    invoke-static {p0}, Lcom/android/server/wifi/MboOceController;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/MboOceController;)Z

    move-result p0

    if-eqz p0, :cond_3e

    .line 130
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "Cell Data: "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    :cond_3e
    invoke-interface {v0, p1}, Lcom/android/server/wifi/ClientMode;->setMboCellularDataStatus(Z)V

    return-void

    .line 126
    :cond_42
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "onDataConnectionStateChanged unexpected State: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public onDataConnectionStateChanged(II)V
    .registers 4

    .line 108
    iget-object p2, p0, Lcom/android/server/wifi/MboOceController$1;->this$0:Lcom/android/server/wifi/MboOceController;

    invoke-static {p2}, Lcom/android/server/wifi/MboOceController;->-$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/MboOceController;)Lcom/android/server/wifi/WifiThreadRunner;

    move-result-object p2

    new-instance v0, Lcom/android/server/wifi/MboOceController$1$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wifi/MboOceController$1$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/MboOceController$1;I)V

    const-string p0, "MboOceController#onDataConnectionStateChanged"

    invoke-virtual {p2, v0, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void
.end method
