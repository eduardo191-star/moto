.class Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$1;
.super Landroid/content/BroadcastReceiver;
.source "CarrierPrivilegeAuthenticator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->registerSimConfigChangedReceiver()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;)V
    .registers 2

    .line 116
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 119
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    const-string v0, "android.telephony.action.MULTI_SIM_CONFIG_CHANGED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_29

    .line 124
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Unknown intent received, action: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 121
    :cond_29
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;->-$$Nest$msimConfigChanged(Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;)V

    return-void
.end method
