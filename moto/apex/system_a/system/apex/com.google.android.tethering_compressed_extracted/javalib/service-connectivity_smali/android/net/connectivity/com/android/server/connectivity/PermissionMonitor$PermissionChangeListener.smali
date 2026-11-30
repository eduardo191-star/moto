.class Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$PermissionChangeListener;
.super Ljava/lang/Object;
.source "PermissionMonitor.java"

# interfaces
.implements Landroid/content/pm/PackageManager$OnPermissionsChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PermissionChangeListener"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;


# direct methods
.method private constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;)V
    .registers 2

    .line 1746
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$PermissionChangeListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$PermissionChangeListener;-><init>(Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;)V

    return-void
.end method


# virtual methods
.method public onPermissionsChanged(I)V
    .registers 11

    .line 1749
    const-string v0, " microseconds."

    const-string v1, "setLocalNetworkPermissions in onPermissionsChanged took "

    const-string v2, "PermissionMonitor"

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    .line 1751
    :try_start_c
    iget-object v7, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$PermissionChangeListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;

    const/4 v8, 0x0

    invoke-virtual {v7, p1, v8}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->setLocalNetworkPermissions(ILjava/lang/String;)V
    :try_end_12
    .catchall {:try_start_c .. :try_end_12} :catchall_47

    .line 1753
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v7

    sub-long/2addr v7, v3

    .line 1754
    div-long/2addr v7, v5

    long-to-int p1, v7

    .line 1756
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1764
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$PermissionChangeListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->-$$Nest$fgetmDeps(Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;)Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;->isLnpDeveloperOptInEnabled()Z

    move-result v0

    if-eqz v0, :cond_46

    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastB()Z

    move-result v0

    if-eqz v0, :cond_46

    .line 1765
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$PermissionChangeListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->-$$Nest$fgetmDeps(Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;)Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;->logPermissionChangeListenerLatency(I)V

    :cond_46
    return-void

    :catchall_47
    move-exception p1

    .line 1753
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v7

    sub-long/2addr v7, v3

    .line 1754
    div-long/2addr v7, v5

    long-to-int v3, v7

    .line 1756
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1764
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$PermissionChangeListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->-$$Nest$fgetmDeps(Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;)Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;->isLnpDeveloperOptInEnabled()Z

    move-result v0

    if-eqz v0, :cond_7c

    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastB()Z

    move-result v0

    if-eqz v0, :cond_7c

    .line 1765
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$PermissionChangeListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;->-$$Nest$fgetmDeps(Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor;)Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;

    move-result-object p0

    invoke-virtual {p0, v3}, Landroid/net/connectivity/com/android/server/connectivity/PermissionMonitor$Dependencies;->logPermissionChangeListenerLatency(I)V

    .line 1767
    :cond_7c
    throw p1
.end method
