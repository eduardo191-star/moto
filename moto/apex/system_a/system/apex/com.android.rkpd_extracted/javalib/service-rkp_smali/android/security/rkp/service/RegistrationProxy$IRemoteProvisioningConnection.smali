.class Landroid/security/rkp/service/RegistrationProxy$IRemoteProvisioningConnection;
.super Ljava/lang/Object;
.source "RegistrationProxy.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/security/rkp/service/RegistrationProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "IRemoteProvisioningConnection"
.end annotation


# instance fields
.field mLatch:Ljava/util/concurrent/CountDownLatch;

.field mRemoteException:Landroid/os/RemoteException;

.field mRemoteProvisioningService:Lcom/android/rkpdapp/IRemoteProvisioning;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 11
    .param p1, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Landroid/security/rkp/service/RegistrationProxy$IRemoteProvisioningConnection;->mLatch:Ljava/util/concurrent/CountDownLatch;

    .line 78
    const-class v0, Lcom/android/rkpdapp/IRemoteProvisioning;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 79
    .local v0, "serviceName":Ljava/lang/String;
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 82
    .local v2, "intent":Landroid/content/Intent;
    const-wide/32 v3, 0x100000

    invoke-static {v3, v4}, Landroid/content/pm/PackageManager$ResolveInfoFlags;->of(J)Landroid/content/pm/PackageManager$ResolveInfoFlags;

    move-result-object v3

    .line 83
    .local v3, "flags":Landroid/content/pm/PackageManager$ResolveInfoFlags;
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    invoke-virtual {v4, v2, v3}, Landroid/content/pm/PackageManager;->queryIntentServices(Landroid/content/Intent;Landroid/content/pm/PackageManager$ResolveInfoFlags;)Ljava/util/List;

    move-result-object v4

    .line 85
    .local v4, "resolveInfos":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    if-eqz v4, :cond_97

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    if-eqz v5, :cond_97

    .line 89
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    if-gt v5, v1, :cond_5b

    .line 98
    const/4 v5, 0x0

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/ResolveInfo;

    iget-object v5, v5, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    .line 99
    .local v5, "serviceInfo":Landroid/content/pm/ServiceInfo;
    new-instance v6, Landroid/content/ComponentName;

    iget-object v7, v5, Landroid/content/pm/ServiceInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v7, v7, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iget-object v8, v5, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-direct {v6, v7, v8}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v6}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 101
    sget-object v6, Landroid/os/UserHandle;->SYSTEM:Landroid/os/UserHandle;

    invoke-virtual {p1, v2, p0, v1, v6}, Landroid/content/Context;->bindServiceAsUser(Landroid/content/Intent;Landroid/content/ServiceConnection;ILandroid/os/UserHandle;)Z

    move-result v1

    if-eqz v1, :cond_53

    .line 105
    return-void

    .line 103
    :cond_53
    new-instance v1, Landroid/os/RemoteException;

    const-string v6, "Failed to bind to IRemoteProvisioning service"

    invoke-direct {v1, v6}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 90
    .end local v5    # "serviceInfo":Landroid/content/pm/ServiceInfo;
    :cond_5b
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Multiple system packages found hosting "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ": "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 92
    invoke-interface {v4}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v6

    new-instance v7, Landroid/security/rkp/service/RegistrationProxy$IRemoteProvisioningConnection$$ExternalSyntheticLambda0;

    invoke-direct {v7}, Landroid/security/rkp/service/RegistrationProxy$IRemoteProvisioningConnection$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v6, v7}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v6

    .line 94
    const-string v7, ", "

    invoke-static {v7}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v7

    .line 93
    invoke-interface {v6, v7}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 86
    :cond_97
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "No system services were found hosting "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method static synthetic lambda$new$0(Landroid/content/pm/ResolveInfo;)Ljava/lang/String;
    .registers 2
    .param p0, "r"    # Landroid/content/pm/ResolveInfo;

    .line 93
    iget-object v0, p0, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v0, v0, Landroid/content/pm/ServiceInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public onBindingDied(Landroid/content/ComponentName;)V
    .registers 5
    .param p1, "name"    # Landroid/content/ComponentName;

    .line 152
    const-string v0, "RegistrationProxy"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onBindingDied: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    monitor-enter p0

    .line 154
    :try_start_1d
    new-instance v0, Landroid/os/RemoteException;

    const-string v1, "rkpd service binding died"

    invoke-direct {v0, v1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Landroid/security/rkp/service/RegistrationProxy$IRemoteProvisioningConnection;->mRemoteException:Landroid/os/RemoteException;

    .line 155
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/security/rkp/service/RegistrationProxy$IRemoteProvisioningConnection;->mRemoteProvisioningService:Lcom/android/rkpdapp/IRemoteProvisioning;

    .line 156
    monitor-exit p0

    .line 157
    return-void

    .line 156
    :catchall_2b
    move-exception v0

    monitor-exit p0
    :try_end_2d
    .catchall {:try_start_1d .. :try_end_2d} :catchall_2b

    throw v0
.end method

.method public onNullBinding(Landroid/content/ComponentName;)V
    .registers 4
    .param p1, "name"    # Landroid/content/ComponentName;

    .line 136
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onNullBinding: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RegistrationProxy"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    new-instance v0, Landroid/os/RemoteException;

    const-string v1, "Received null binding from rkpd service."

    invoke-direct {v0, v1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Landroid/security/rkp/service/RegistrationProxy$IRemoteProvisioningConnection;->mRemoteException:Landroid/os/RemoteException;

    .line 138
    iget-object v0, p0, Landroid/security/rkp/service/RegistrationProxy$IRemoteProvisioningConnection;->mLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 139
    return-void
.end method

.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .registers 6
    .param p1, "name"    # Landroid/content/ComponentName;
    .param p2, "binder"    # Landroid/os/IBinder;

    .line 126
    const-string v0, "RegistrationProxy"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onServiceConnected: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    monitor-enter p0

    .line 128
    const/4 v0, 0x0

    :try_start_1e
    iput-object v0, p0, Landroid/security/rkp/service/RegistrationProxy$IRemoteProvisioningConnection;->mRemoteException:Landroid/os/RemoteException;

    .line 129
    invoke-static {p2}, Lcom/android/rkpdapp/IRemoteProvisioning$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/rkpdapp/IRemoteProvisioning;

    move-result-object v0

    iput-object v0, p0, Landroid/security/rkp/service/RegistrationProxy$IRemoteProvisioningConnection;->mRemoteProvisioningService:Lcom/android/rkpdapp/IRemoteProvisioning;

    .line 130
    monitor-exit p0
    :try_end_27
    .catchall {:try_start_1e .. :try_end_27} :catchall_2d

    .line 131
    iget-object v0, p0, Landroid/security/rkp/service/RegistrationProxy$IRemoteProvisioningConnection;->mLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 132
    return-void

    .line 130
    :catchall_2d
    move-exception v0

    :try_start_2e
    monitor-exit p0
    :try_end_2f
    .catchall {:try_start_2e .. :try_end_2f} :catchall_2d

    throw v0
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .registers 5
    .param p1, "name"    # Landroid/content/ComponentName;

    .line 143
    const-string v0, "RegistrationProxy"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onServiceDisconnected: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    monitor-enter p0

    .line 145
    :try_start_1d
    new-instance v0, Landroid/os/RemoteException;

    const-string v1, "rkpd service disconnected"

    invoke-direct {v0, v1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Landroid/security/rkp/service/RegistrationProxy$IRemoteProvisioningConnection;->mRemoteException:Landroid/os/RemoteException;

    .line 146
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/security/rkp/service/RegistrationProxy$IRemoteProvisioningConnection;->mRemoteProvisioningService:Lcom/android/rkpdapp/IRemoteProvisioning;

    .line 147
    monitor-exit p0

    .line 148
    return-void

    .line 147
    :catchall_2b
    move-exception v0

    monitor-exit p0
    :try_end_2d
    .catchall {:try_start_1d .. :try_end_2d} :catchall_2b

    throw v0
.end method

.method public waitForRemoteProvisioningService(Ljava/time/Duration;)Lcom/android/rkpdapp/IRemoteProvisioning;
    .registers 6
    .param p1, "bindTimeout"    # Ljava/time/Duration;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;,
            Ljava/util/concurrent/TimeoutException;
        }
    .end annotation

    .line 110
    :try_start_0
    iget-object v0, p0, Landroid/security/rkp/service/RegistrationProxy$IRemoteProvisioningConnection;->mLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p1}, Ljava/time/Duration;->toMillis()J

    move-result-wide v1

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 115
    goto :goto_1f

    .line 111
    :cond_f
    new-instance v0, Ljava/util/concurrent/TimeoutException;

    const-string v1, "Timed out waiting on service connection to rkpd"

    invoke-direct {v0, v1}, Ljava/util/concurrent/TimeoutException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/security/rkp/service/RegistrationProxy$IRemoteProvisioningConnection;
    .end local p1    # "bindTimeout":Ljava/time/Duration;
    throw v0
    :try_end_17
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_17} :catch_17

    .line 113
    .restart local p0    # "this":Landroid/security/rkp/service/RegistrationProxy$IRemoteProvisioningConnection;
    .restart local p1    # "bindTimeout":Ljava/time/Duration;
    :catch_17
    move-exception v0

    .line 114
    .local v0, "e":Ljava/lang/InterruptedException;
    const-string v1, "RegistrationProxy"

    const-string v2, "Wait for binder was interrupted"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 116
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :goto_1f
    monitor-enter p0

    .line 117
    :try_start_20
    iget-object v0, p0, Landroid/security/rkp/service/RegistrationProxy$IRemoteProvisioningConnection;->mRemoteException:Landroid/os/RemoteException;

    if-nez v0, :cond_28

    .line 120
    iget-object v0, p0, Landroid/security/rkp/service/RegistrationProxy$IRemoteProvisioningConnection;->mRemoteProvisioningService:Lcom/android/rkpdapp/IRemoteProvisioning;

    monitor-exit p0

    return-object v0

    .line 118
    :cond_28
    iget-object v0, p0, Landroid/security/rkp/service/RegistrationProxy$IRemoteProvisioningConnection;->mRemoteException:Landroid/os/RemoteException;

    .end local p0    # "this":Landroid/security/rkp/service/RegistrationProxy$IRemoteProvisioningConnection;
    .end local p1    # "bindTimeout":Ljava/time/Duration;
    throw v0

    .line 121
    .restart local p0    # "this":Landroid/security/rkp/service/RegistrationProxy$IRemoteProvisioningConnection;
    .restart local p1    # "bindTimeout":Ljava/time/Duration;
    :catchall_2b
    move-exception v0

    monitor-exit p0
    :try_end_2d
    .catchall {:try_start_20 .. :try_end_2d} :catchall_2b

    throw v0
.end method
