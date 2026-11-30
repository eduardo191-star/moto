.class Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$1;
.super Landroid/content/BroadcastReceiver;
.source "PermissionMonitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;)V
    .registers 2

    .line 196
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7

    .line 199
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->-$$Nest$fgetmUseBroadcastReceiveHelper(Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;)Z

    move-result p1

    if-nez p1, :cond_c6

    .line 203
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 205
    const-string v0, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, -0x1

    const-string v3, "android.intent.extra.UID"

    if-eqz v0, :cond_2c

    .line 206
    invoke-virtual {p2, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 207
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-eqz p2, :cond_26

    .line 209
    invoke-virtual {p2}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object v1

    .line 210
    :cond_26
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;

    invoke-virtual {p0, v1, p1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->onPackageAdded(Ljava/lang/String;I)V

    return-void

    .line 211
    :cond_2c
    const-string v0, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_48

    .line 212
    invoke-virtual {p2, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 213
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-eqz p2, :cond_42

    .line 215
    invoke-virtual {p2}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object v1

    .line 216
    :cond_42
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;

    invoke-virtual {p0, v1, p1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->onPackageRemoved(Ljava/lang/String;I)V

    return-void

    .line 217
    :cond_48
    const-string v0, "android.intent.action.EXTERNAL_APPLICATIONS_AVAILABLE"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5c

    .line 218
    const-string p1, "android.intent.extra.changed_package_list"

    .line 219
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 220
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->onExternalApplicationsAvailable([Ljava/lang/String;)V

    return-void

    .line 221
    :cond_5c
    const-string v0, "android.intent.action.USER_ADDED"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, " broadcast without EXTRA_USER"

    const-string v2, "android.intent.extra.USER"

    const-string v3, "PermissionMonitor"

    if-eqz v0, :cond_8b

    .line 222
    invoke-virtual {p2, v2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p2

    check-cast p2, Landroid/os/UserHandle;

    if-nez p2, :cond_85

    .line 225
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 228
    :cond_85
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;

    invoke-static {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->-$$Nest$monUserAdded(Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;Landroid/os/UserHandle;)V

    return-void

    .line 229
    :cond_8b
    const-string v0, "android.intent.action.USER_REMOVED"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b4

    .line 230
    invoke-virtual {p2, v2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p2

    check-cast p2, Landroid/os/UserHandle;

    if-nez p2, :cond_ae

    .line 233
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 236
    :cond_ae
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$1;->this$0:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;

    invoke-virtual {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->onUserRemoved(Landroid/os/UserHandle;)V

    return-void

    .line 238
    :cond_b4
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "received unexpected intent: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 200
    :cond_c6
    const-string p0, "This should only be called if UseBroadcastReceiveHelper is false"

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method
