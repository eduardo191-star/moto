.class Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection;
.super Ljava/lang/Object;
.source "WifiServiceImpl.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiServiceImpl;


# direct methods
.method public static synthetic $r8$lambda$79vw8Tf_d1fJ_qANHT3PbHxlpz8(Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection;->lambda$onBindingDied$3()V

    return-void
.end method

.method public static synthetic $r8$lambda$Ah9vhB2_sQucy6m9lvP4eR1fbEQ(Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection;->lambda$onServiceDisconnected$2()V

    return-void
.end method

.method public static synthetic $r8$lambda$Bld40xJMl3Jem9IBwDhDocZ_a6I(Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection;->lambda$onServiceConnected$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$K2zoxC_6Qd871FRHE5bVNP03AL8(Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection;->lambda$onNullBinding$4()V

    return-void
.end method

.method public static synthetic $r8$lambda$dvoRNEXuKFM9n3KZKMi-DFoZyy8(Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection;->lambda$onServiceConnected$1()V

    return-void
.end method

.method private constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;)V
    .registers 2

    .line 443
    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;Lcom/android/server/wifi/WifiServiceImpl-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection;-><init>(Lcom/android/server/wifi/WifiServiceImpl;)V

    return-void
.end method

.method private synthetic lambda$onBindingDied$3()V
    .registers 2

    .line 466
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    const/4 v0, 0x3

    invoke-static {p0, v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$munbindScorerService(Lcom/android/server/wifi/WifiServiceImpl;I)V

    return-void
.end method

.method private synthetic lambda$onNullBinding$4()V
    .registers 2

    .line 473
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    const/4 v0, 0x4

    invoke-static {p0, v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$munbindScorerService(Lcom/android/server/wifi/WifiServiceImpl;I)V

    return-void
.end method

.method private synthetic lambda$onServiceConnected$0()V
    .registers 2

    .line 448
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    const/4 v0, 0x4

    invoke-static {p0, v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$munbindScorerService(Lcom/android/server/wifi/WifiServiceImpl;I)V

    return-void
.end method

.method private synthetic lambda$onServiceConnected$1()V
    .registers 2

    .line 452
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fputmLastScorerBindingState(Lcom/android/server/wifi/WifiServiceImpl;I)V

    return-void
.end method

.method private synthetic lambda$onServiceDisconnected$2()V
    .registers 2

    .line 459
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    const/4 v0, 0x2

    invoke-static {p0, v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$munbindScorerService(Lcom/android/server/wifi/WifiServiceImpl;I)V

    return-void
.end method


# virtual methods
.method public onBindingDied(Landroid/content/ComponentName;)V
    .registers 4

    .line 465
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ScorerServiceConnection.onBindingDied("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "WifiService"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 466
    iget-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiThreadRunner;

    move-result-object p1

    new-instance v0, Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection;)V

    const-string p0, "ScorerServiceConnection#onBindingDied"

    invoke-virtual {p1, v0, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void
.end method

.method public onNullBinding(Landroid/content/ComponentName;)V
    .registers 4

    .line 472
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Wifi scorer service "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " - onNullBinding"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "WifiService"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 473
    iget-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiThreadRunner;

    move-result-object p1

    new-instance v0, Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection;)V

    const-string p0, "ScorerServiceConnection#onNullBinding"

    invoke-virtual {p1, v0, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void
.end method

.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 5

    .line 446
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ScorerServiceConnection.onServiceConnected("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "WifiService"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 451
    iget-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    .line 447
    const-string v0, "ScorerServiceConnection#onServiceConnected"

    if-nez p2, :cond_33

    .line 448
    invoke-static {p1}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiThreadRunner;

    move-result-object p1

    new-instance p2, Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection;)V

    invoke-virtual {p1, p2, v0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void

    .line 451
    :cond_33
    invoke-static {p1}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiThreadRunner;

    move-result-object p1

    new-instance p2, Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection;)V

    invoke-virtual {p1, p2, v0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 4

    .line 458
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ScorerServiceConnection.onServiceDisconnected("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "WifiService"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 459
    iget-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiThreadRunner;

    move-result-object p1

    new-instance v0, Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/wifi/WifiServiceImpl$ScorerServiceConnection;)V

    const-string p0, "ScorerServiceConnection#onServiceDisconnected"

    invoke-virtual {p1, v0, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void
.end method
