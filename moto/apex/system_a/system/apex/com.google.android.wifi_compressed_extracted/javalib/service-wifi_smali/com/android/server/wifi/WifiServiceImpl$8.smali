.class Lcom/android/server/wifi/WifiServiceImpl$8;
.super Landroid/content/BroadcastReceiver;
.source "WifiServiceImpl.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiServiceImpl;


# direct methods
.method public static synthetic $r8$lambda$FG6zvf2n8pfS4rLYDnoojnVwv6U(Lcom/android/server/wifi/WifiServiceImpl$8;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiServiceImpl$8;->lambda$onReceive$1(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$YjdoQarHp_8-XM1Z6nqF5B8IBEM(Lcom/android/server/wifi/WifiServiceImpl$8;Landroid/os/UserHandle;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiServiceImpl$8;->lambda$onReceive$0(Landroid/os/UserHandle;)V

    return-void
.end method

.method public static synthetic $r8$lambda$cM8rwMsismmyzBv-v2MUloos3TY(Lcom/android/server/wifi/WifiServiceImpl$8;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiServiceImpl$8;->lambda$onReceive$2(Z)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;)V
    .registers 2

    .line 1087
    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$8;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method private synthetic lambda$onReceive$0(Landroid/os/UserHandle;)V
    .registers 2

    .line 1100
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$8;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object p0

    .line 1101
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->removeNetworksForUser(I)Ljava/util/Set;

    return-void
.end method

.method private synthetic lambda$onReceive$1(Z)V
    .registers 3

    .line 1111
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$8;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmWifiGlobals(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiGlobals;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiGlobals;->setBluetoothConnected(Z)V

    .line 1113
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$8;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getClientModeManagers()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_17
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_27

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/ClientModeManager;

    .line 1114
    invoke-interface {p1}, Lcom/android/server/wifi/ClientMode;->onBluetoothConnectionStateChanged()V

    goto :goto_17

    :cond_27
    return-void
.end method

.method private synthetic lambda$onReceive$2(Z)V
    .registers 3

    .line 1122
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$8;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmWifiGlobals(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiGlobals;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiGlobals;->setBluetoothEnabled(Z)V

    .line 1124
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$8;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getClientModeManagers()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_17
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_27

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/ClientModeManager;

    .line 1125
    invoke-interface {p1}, Lcom/android/server/wifi/ClientMode;->onBluetoothConnectionStateChanged()V

    goto :goto_17

    :cond_27
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6

    .line 1090
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 1091
    const-string v0, "android.intent.action.USER_REMOVED"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 1092
    const-string p1, "android.intent.extra.USER"

    .line 1093
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/os/UserHandle;

    if-nez p1, :cond_1e

    .line 1095
    const-string p0, "WifiService"

    const-string p1, "User removed broadcast received with no user handle"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1099
    :cond_1e
    iget-object p2, p0, Lcom/android/server/wifi/WifiServiceImpl$8;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p2}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiThreadRunner;

    move-result-object p2

    new-instance v0, Lcom/android/server/wifi/WifiServiceImpl$8$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wifi/WifiServiceImpl$8$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/WifiServiceImpl$8;Landroid/os/UserHandle;)V

    const-string p0, "WifiService#handleUserRemoved"

    invoke-virtual {p2, v0, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void

    .line 1103
    :cond_2f
    const-string v0, "android.bluetooth.adapter.action.CONNECTION_STATE_CHANGED"

    .line 1104
    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_54

    .line 1105
    const-string p1, "android.bluetooth.adapter.extra.CONNECTION_STATE"

    invoke-virtual {p2, p1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    if-eqz p1, :cond_42

    goto :goto_43

    :cond_42
    move v1, v2

    .line 1110
    :goto_43
    iget-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$8;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiThreadRunner;

    move-result-object p1

    new-instance p2, Lcom/android/server/wifi/WifiServiceImpl$8$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0, v1}, Lcom/android/server/wifi/WifiServiceImpl$8$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/WifiServiceImpl$8;Z)V

    const-string p0, "WifiService#handleBluetoothConnectionStateChanged"

    invoke-virtual {p1, p2, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void

    .line 1117
    :cond_54
    const-string v0, "android.bluetooth.adapter.action.STATE_CHANGED"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_79

    .line 1118
    const-string p1, "android.bluetooth.adapter.extra.STATE"

    const/16 v0, 0xa

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    if-eq p1, v0, :cond_67

    goto :goto_68

    :cond_67
    move v1, v2

    .line 1121
    :goto_68
    iget-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$8;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$fgetmWifiThreadRunner(Lcom/android/server/wifi/WifiServiceImpl;)Lcom/android/server/wifi/WifiThreadRunner;

    move-result-object p1

    new-instance p2, Lcom/android/server/wifi/WifiServiceImpl$8$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0, v1}, Lcom/android/server/wifi/WifiServiceImpl$8$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/WifiServiceImpl$8;Z)V

    const-string p0, "WifiService#handleBluetoothStateChanged"

    invoke-virtual {p1, p2, p0}, Lcom/android/server/wifi/WifiThreadRunner;->post(Ljava/lang/Runnable;Ljava/lang/String;)Z

    return-void

    .line 1128
    :cond_79
    const-string p2, "android.os.action.DEVICE_IDLE_MODE_CHANGED"

    .line 1129
    invoke-virtual {p2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_86

    .line 1130
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$8;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl;->-$$Nest$mhandleIdleModeChanged(Lcom/android/server/wifi/WifiServiceImpl;)V

    :cond_86
    return-void
.end method
