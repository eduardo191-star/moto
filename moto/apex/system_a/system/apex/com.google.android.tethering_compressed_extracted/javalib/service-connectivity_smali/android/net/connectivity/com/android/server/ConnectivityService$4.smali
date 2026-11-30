.class Landroid/net/connectivity/com/android/server/ConnectivityService$4;
.super Landroid/content/BroadcastReceiver;
.source "ConnectivityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ConnectivityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/ConnectivityService;)V
    .registers 2

    .line 8416
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$4;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 8419
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$4;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmDeps(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;->isAtLeastV()Z

    move-result p1

    if-nez p1, :cond_55

    .line 8423
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$4;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mensureRunningOnConnectivityServiceThread(Landroid/net/connectivity/com/android/server/ConnectivityService;)V

    .line 8424
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    const-string v0, "android.net.conn.RESTRICT_BACKGROUND_CHANGED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3a

    .line 8436
    invoke-static {}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "received unexpected intent: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 8429
    :cond_3a
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$4;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmPolicyManager(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/NetworkPolicyManager;

    move-result-object p1

    const/16 p2, 0x3e8

    .line 8430
    invoke-virtual {p1, p2}, Landroid/net/NetworkPolicyManager;->getRestrictBackgroundStatus(I)I

    move-result p1

    const/4 p2, 0x1

    if-eq p1, p2, :cond_4a

    goto :goto_4b

    :cond_4a
    const/4 p2, 0x0

    .line 8433
    :goto_4b
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$4;->this$0:Landroid/net/connectivity/com/android/server/ConnectivityService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$fgetmBpfNetMaps(Landroid/net/connectivity/com/android/server/ConnectivityService;)Landroid/net/connectivity/com/android/server/BpfNetMaps;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/net/connectivity/com/android/server/BpfNetMaps;->setDataSaverEnabled(Z)V

    return-void

    .line 8420
    :cond_55
    const-string p0, "data saver status should be updated from platform"

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method
