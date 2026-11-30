.class Lcom/android/server/bluetooth/BluetoothManagerService$3;
.super Landroid/content/BroadcastReceiver;
.source "BluetoothManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/bluetooth/BluetoothManagerService;-><init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/bluetooth/flags/FeatureFlags;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/bluetooth/BluetoothManagerService;


# direct methods
.method constructor <init>(Lcom/android/server/bluetooth/BluetoothManagerService;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 801
    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$3;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7

    .line 804
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const v1, 0x392cb822

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v1, :cond_1f

    const v1, 0x5b136983

    if-eq v0, v1, :cond_15

    goto :goto_29

    :cond_15
    const-string v0, "android.os.action.USER_RESTRICTIONS_CHANGED"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_29

    move p1, v3

    goto :goto_2a

    :cond_1f
    const-string v0, "android.intent.action.USER_SWITCHED"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_29

    move p1, v2

    goto :goto_2a

    :cond_29
    :goto_29
    const/4 p1, -0x1

    :goto_2a
    if-eqz p1, :cond_42

    if-eq p1, v3, :cond_38

    .line 814
    invoke-static {}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Unknown broadcast received in BluetoothManagerService receiver registered across all users"

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4d

    .line 811
    :cond_38
    iget-object p1, p0, Lcom/android/server/bluetooth/BluetoothManagerService$3;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-virtual {p0}, Landroid/content/BroadcastReceiver;->getSendingUser()Landroid/os/UserHandle;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->onUserRestrictionsChanged(Landroid/os/UserHandle;)V

    goto :goto_4d

    .line 806
    :cond_42
    const-string p1, "android.intent.extra.user_handle"

    .line 807
    invoke-virtual {p2, p1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 808
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothManagerService$3;->this$0:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-static {p0, p1}, Lcom/android/server/bluetooth/BluetoothManagerService;->-$$Nest$mpropagateForegroundUserId(Lcom/android/server/bluetooth/BluetoothManagerService;I)V

    :goto_4d
    return-void
.end method
