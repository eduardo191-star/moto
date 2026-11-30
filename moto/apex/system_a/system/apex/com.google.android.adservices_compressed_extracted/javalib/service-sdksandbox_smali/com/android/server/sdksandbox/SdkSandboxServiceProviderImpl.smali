.class Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;
.super Ljava/lang/Object;
.source "SdkSandboxServiceProviderImpl.java"

# interfaces
.implements Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;
    }
.end annotation


# instance fields
.field private final mActivityManagerLocal:Lcom/android/server/am/ActivityManagerLocal;

.field private final mAppSdkSandboxConnections:Landroid/util/ArrayMap;

.field private final mContext:Landroid/content/Context;

.field private final mLock:Ljava/lang/Object;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->mLock:Ljava/lang/Object;

    .line 60
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->mAppSdkSandboxConnections:Landroid/util/ArrayMap;

    .line 65
    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->mContext:Landroid/content/Context;

    .line 66
    const-class p1, Lcom/android/server/am/ActivityManagerLocal;

    invoke-static {p1}, Lcom/android/server/LocalManagerRegistry;->getManager(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/am/ActivityManagerLocal;

    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->mActivityManagerLocal:Lcom/android/server/am/ActivityManagerLocal;

    return-void
.end method

.method private getProcessName(Lcom/android/server/sdksandbox/CallingInfo;)Ljava/lang/String;
    .registers 4

    .line 348
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/CallingInfo;->getUid()I

    move-result v0

    invoke-static {v0}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v0

    .line 349
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 350
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/CallingInfo;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v0}, Landroid/content/pm/PackageManager;->getApplicationInfoAsUser(Ljava/lang/String;ILandroid/os/UserHandle;)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->processName:Ljava/lang/String;

    return-object p0
.end method

.method private getSdkSandboxConnectionLocked(Lcom/android/server/sdksandbox/CallingInfo;)Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;
    .registers 2

    .line 343
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->mAppSdkSandboxConnections:Landroid/util/ArrayMap;

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;

    return-object p0
.end method

.method private getServiceComponentName()Landroid/content/ComponentName;
    .registers 3

    .line 321
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.android.sdksandbox.SdkSandboxService"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 322
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/pm/PackageManager;->getSdkSandboxPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 324
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/16 v1, 0x84

    invoke-virtual {p0, v0, v1}, Landroid/content/pm/PackageManager;->resolveService(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object p0

    const/4 v0, 0x0

    .line 326
    const-string v1, "SdkSandboxManager"

    if-nez p0, :cond_2b

    .line 327
    const-string p0, "Failed to find resolveInfo for sdk sandbox service"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 331
    :cond_2b
    iget-object p0, p0, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    if-nez p0, :cond_35

    .line 333
    const-string p0, "Failed to find serviceInfo for sdk sandbox service"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 337
    :cond_35
    new-instance v0, Landroid/content/ComponentName;

    iget-object v1, p0, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    iget-object p0, p0, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-direct {v0, v1, p0}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private notifyFailedBinding(Landroid/content/ServiceConnection;)V
    .registers 2

    const/4 p0, 0x0

    .line 160
    invoke-interface {p1, p0}, Landroid/content/ServiceConnection;->onNullBinding(Landroid/content/ComponentName;)V

    return-void
.end method


# virtual methods
.method public bindService(Lcom/android/server/sdksandbox/CallingInfo;Landroid/content/ServiceConnection;)V
    .registers 14

    .line 72
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 73
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->getSdkSandboxConnectionLocked(Lcom/android/server/sdksandbox/CallingInfo;)Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;

    move-result-object v0

    if-eqz v0, :cond_31

    .line 74
    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->getStatus()I

    move-result v0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_31

    .line 78
    const-string p0, "SdkSandboxManager"

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "SDK sandbox for "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " is already created"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    monitor-exit v1

    return-void

    :catchall_2d
    move-exception v0

    move-object p0, v0

    goto/16 :goto_11d

    .line 82
    :cond_31
    const-string v0, "SdkSandboxManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Binding sdk sandbox for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    invoke-direct {p0}, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->getServiceComponentName()Landroid/content/ComponentName;

    move-result-object v0

    if-nez v0, :cond_59

    .line 86
    const-string p1, "SdkSandboxManager"

    const-string v0, "Failed to find sdk sandbox service"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 87
    invoke-direct {p0, p2}, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->notifyFailedBinding(Landroid/content/ServiceConnection;)V

    .line 88
    monitor-exit v1

    return-void

    .line 90
    :cond_59
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    invoke-virtual {v2, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v4

    .line 92
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/CallingInfo;->getPackageName()Ljava/lang/String;

    move-result-object v7
    :try_end_66
    .catchall {:try_start_3 .. :try_end_66} :catchall_2d

    .line 95
    :try_start_66
    invoke-virtual {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->toSandboxProcessName(Lcom/android/server/sdksandbox/CallingInfo;)Ljava/lang/String;

    move-result-object v8
    :try_end_6a
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_66 .. :try_end_6a} :catch_fb
    .catchall {:try_start_66 .. :try_end_6a} :catchall_2d

    .line 106
    :try_start_6a
    invoke-static {}, Lcom/android/sdksandbox/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_a5

    .line 107
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->mActivityManagerLocal:Lcom/android/server/am/ActivityManagerLocal;

    .line 110
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/CallingInfo;->getUid()I

    move-result v2

    .line 108
    invoke-interface {v0, v4, v2, v7, v8}, Lcom/android/server/am/ActivityManagerLocal;->startSdkSandboxService(Landroid/content/Intent;ILjava/lang/String;Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v0
    :try_end_7a
    .catch Landroid/os/RemoteException; {:try_start_6a .. :try_end_7a} :catch_a2
    .catchall {:try_start_6a .. :try_end_7a} :catchall_2d

    if-nez v0, :cond_8c

    .line 114
    :try_start_7c
    const-string p1, "SdkSandboxManager"

    const-string v0, "Failed to load sandbox since ActivityManagerService could not resolve sandbox service."

    invoke-static {p1, v0}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    invoke-direct {p0, p2}, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->notifyFailedBinding(Landroid/content/ServiceConnection;)V
    :try_end_86
    .catch Landroid/os/RemoteException; {:try_start_7c .. :try_end_86} :catch_88
    .catchall {:try_start_7c .. :try_end_86} :catchall_2d

    .line 119
    :try_start_86
    monitor-exit v1
    :try_end_87
    .catchall {:try_start_86 .. :try_end_87} :catchall_2d

    return-void

    :catch_88
    move-exception v0

    move-object p1, v0

    move-object v5, p2

    goto :goto_dc

    .line 121
    :cond_8c
    :try_start_8c
    iget-object v3, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->mActivityManagerLocal:Lcom/android/server/am/ActivityManagerLocal;

    .line 125
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/CallingInfo;->getUid()I

    move-result v6

    move-object v9, v8

    move-object v8, v7

    .line 126
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/CallingInfo;->getAppProcessToken()Landroid/os/IBinder;

    move-result-object v7
    :try_end_98
    .catch Landroid/os/RemoteException; {:try_start_8c .. :try_end_98} :catch_a2
    .catchall {:try_start_8c .. :try_end_98} :catchall_2d

    const/4 v10, 0x0

    move-object v5, p2

    .line 122
    :try_start_9a
    invoke-interface/range {v3 .. v10}, Lcom/android/server/am/ActivityManagerLocal;->bindSdkSandboxService(Landroid/content/Intent;Landroid/content/ServiceConnection;ILandroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result p2

    goto :goto_b6

    :catch_9f
    move-exception v0

    :goto_a0
    move-object p1, v0

    goto :goto_dc

    :catch_a2
    move-exception v0

    move-object v5, p2

    goto :goto_a0

    :cond_a5
    move-object v5, p2

    move-object v9, v8

    move-object v8, v7

    .line 132
    iget-object v3, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->mActivityManagerLocal:Lcom/android/server/am/ActivityManagerLocal;

    .line 136
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/CallingInfo;->getUid()I

    move-result v6

    move-object v7, v8

    move-object v8, v9

    const/4 v9, 0x1

    .line 133
    invoke-interface/range {v3 .. v9}, Lcom/android/server/am/ActivityManagerLocal;->bindSdkSandboxService(Landroid/content/Intent;Landroid/content/ServiceConnection;ILjava/lang/String;Ljava/lang/String;I)Z

    move-result p2

    move-object v9, v8

    :goto_b6
    if-nez p2, :cond_c9

    .line 142
    const-string p1, "SdkSandboxManager"

    const-string p2, "Failed to bind SDK sandbox."

    invoke-static {p1, p2}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    iget-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->mContext:Landroid/content/Context;

    invoke-virtual {p1, v5}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 144
    invoke-direct {p0, v5}, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->notifyFailedBinding(Landroid/content/ServiceConnection;)V
    :try_end_c7
    .catch Landroid/os/RemoteException; {:try_start_9a .. :try_end_c7} :catch_9f
    .catchall {:try_start_9a .. :try_end_c7} :catchall_2d

    .line 145
    :try_start_c7
    monitor-exit v1

    return-void

    .line 152
    :cond_c9
    new-instance p2, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;

    invoke-direct {p2, v5, v9}, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;-><init>(Landroid/content/ServiceConnection;Ljava/lang/String;)V

    .line 153
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->mAppSdkSandboxConnections:Landroid/util/ArrayMap;

    invoke-virtual {p0, p1, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 154
    const-string p0, "SdkSandboxManager"

    const-string p1, "Sdk sandbox has been bound"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    monitor-exit v1

    return-void

    .line 148
    :goto_dc
    const-string p2, "SdkSandboxManager"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed to bind SDK sandbox due to: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/app/sdksandbox/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 149
    invoke-direct {p0, v5}, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->notifyFailedBinding(Landroid/content/ServiceConnection;)V

    .line 150
    monitor-exit v1

    goto :goto_11c

    :catch_fb
    move-exception v0

    move-object v5, p2

    move-object p2, v0

    .line 97
    const-string v0, "SdkSandboxManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "bindService failed for: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/server/sdksandbox/CallingInfo;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 98
    invoke-direct {p0, v5}, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->notifyFailedBinding(Landroid/content/ServiceConnection;)V

    .line 99
    monitor-exit v1

    :goto_11c
    return-void

    .line 155
    :goto_11d
    monitor-exit v1
    :try_end_11e
    .catchall {:try_start_c7 .. :try_end_11e} :catchall_2d

    throw p0
.end method

.method public dump(Ljava/io/PrintWriter;)V
    .registers 9

    .line 165
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 166
    :try_start_3
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->mAppSdkSandboxConnections:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    if-nez v1, :cond_13

    .line 167
    const-string p0, "mAppSdkSandboxConnections is empty"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_68

    :catchall_11
    move-exception p0

    goto :goto_6a

    .line 169
    :cond_13
    const-string v1, "mAppSdkSandboxConnections size: "

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 170
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->mAppSdkSandboxConnections:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(I)V

    const/4 v1, 0x0

    .line 171
    :goto_22
    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->mAppSdkSandboxConnections:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    if-ge v1, v2, :cond_68

    .line 172
    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->mAppSdkSandboxConnections:Landroid/util/ArrayMap;

    invoke-virtual {v2, v1}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/sdksandbox/CallingInfo;

    .line 173
    iget-object v3, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->mAppSdkSandboxConnections:Landroid/util/ArrayMap;

    .line 174
    invoke-virtual {v3, v2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;

    .line 175
    const-string v4, "Sdk sandbox for UID: %s, app package: %s, isConnected: %s Status: %d"

    .line 177
    invoke-virtual {v2}, Lcom/android/server/sdksandbox/CallingInfo;->getUid()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 178
    invoke-virtual {v2}, Lcom/android/server/sdksandbox/CallingInfo;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 179
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v3}, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->isConnected()Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    .line 180
    invoke-virtual {v3}, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->getStatus()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v5, v2, v6, v3}, [Ljava/lang/Object;

    move-result-object v2

    .line 175
    invoke-virtual {p1, v4, v2}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 181
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_22

    .line 184
    :cond_68
    :goto_68
    monitor-exit v0

    return-void

    :goto_6a
    monitor-exit v0
    :try_end_6b
    .catchall {:try_start_3 .. :try_end_6b} :catchall_11

    throw p0
.end method

.method public getSandboxStatusForApp(Lcom/android/server/sdksandbox/CallingInfo;)I
    .registers 3

    .line 295
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 296
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->getSdkSandboxConnectionLocked(Lcom/android/server/sdksandbox/CallingInfo;)Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;

    move-result-object p0

    if-nez p0, :cond_e

    const/4 p0, 0x1

    .line 298
    monitor-exit v0

    return p0

    :catchall_c
    move-exception p0

    goto :goto_14

    .line 300
    :cond_e
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->getStatus()I

    move-result p0

    monitor-exit v0

    return p0

    .line 302
    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw p0
.end method

.method public getSdkSandboxServiceForApp(Lcom/android/server/sdksandbox/CallingInfo;)Lcom/android/sdksandbox/ISdkSandboxService;
    .registers 4

    .line 234
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 235
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->getSdkSandboxConnectionLocked(Lcom/android/server/sdksandbox/CallingInfo;)Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;

    move-result-object p0

    if-eqz p0, :cond_18

    .line 236
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->getStatus()I

    move-result p1

    const/4 v1, 0x3

    if-ne p1, v1, :cond_18

    .line 237
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->getSdkSandboxService()Lcom/android/sdksandbox/ISdkSandboxService;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_16
    move-exception p0

    goto :goto_1b

    .line 239
    :cond_18
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    :goto_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_16

    throw p0
.end method

.method public isSandboxBoundForApp(Lcom/android/server/sdksandbox/CallingInfo;)Z
    .registers 3

    .line 282
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 283
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->getSdkSandboxConnectionLocked(Lcom/android/server/sdksandbox/CallingInfo;)Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;

    move-result-object p0

    if-eqz p0, :cond_18

    .line 285
    invoke-static {p0}, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->-$$Nest$fgetmLock(Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_13

    .line 286
    :try_start_e
    iget-boolean p0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->isBound:Z

    monitor-exit p1
    :try_end_11
    .catchall {:try_start_e .. :try_end_11} :catchall_15

    :try_start_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_11 .. :try_end_12} :catchall_13

    return p0

    :catchall_13
    move-exception p0

    goto :goto_1b

    :catchall_15
    move-exception p0

    .line 287
    :try_start_16
    monitor-exit p1
    :try_end_17
    .catchall {:try_start_16 .. :try_end_17} :catchall_15

    :try_start_17
    throw p0

    :cond_18
    const/4 p0, 0x0

    .line 289
    monitor-exit v0

    return p0

    .line 290
    :goto_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_17 .. :try_end_1c} :catchall_13

    throw p0
.end method

.method public onAppDeath(Lcom/android/server/sdksandbox/CallingInfo;)V
    .registers 3

    .line 265
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 266
    :try_start_3
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->mAppSdkSandboxConnections:Landroid/util/ArrayMap;

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 267
    monitor-exit v0

    return-void

    :catchall_a
    move-exception p0

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw p0
.end method

.method public onSandboxDeath(Lcom/android/server/sdksandbox/CallingInfo;)V
    .registers 3

    .line 272
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 273
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->getSdkSandboxConnectionLocked(Lcom/android/server/sdksandbox/CallingInfo;)Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;

    move-result-object p0

    if-eqz p0, :cond_f

    .line 275
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->onSdkSandboxDeath()V

    goto :goto_f

    :catchall_d
    move-exception p0

    goto :goto_11

    .line 277
    :cond_f
    :goto_f
    monitor-exit v0

    return-void

    :goto_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_d

    throw p0
.end method

.method public onServiceConnected(Lcom/android/server/sdksandbox/CallingInfo;Lcom/android/sdksandbox/ISdkSandboxService;)V
    .registers 4

    .line 245
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 246
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->getSdkSandboxConnectionLocked(Lcom/android/server/sdksandbox/CallingInfo;)Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;

    move-result-object p0

    if-eqz p0, :cond_f

    .line 248
    invoke-virtual {p0, p2}, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->onServiceConnected(Lcom/android/sdksandbox/ISdkSandboxService;)V

    goto :goto_f

    :catchall_d
    move-exception p0

    goto :goto_11

    .line 250
    :cond_f
    :goto_f
    monitor-exit v0

    return-void

    :goto_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_d

    throw p0
.end method

.method public onServiceDisconnected(Lcom/android/server/sdksandbox/CallingInfo;)V
    .registers 3

    .line 255
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 256
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->getSdkSandboxConnectionLocked(Lcom/android/server/sdksandbox/CallingInfo;)Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;

    move-result-object p0

    if-eqz p0, :cond_f

    .line 258
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->onServiceDisconnected()V

    goto :goto_f

    :catchall_d
    move-exception p0

    goto :goto_11

    .line 260
    :cond_f
    :goto_f
    monitor-exit v0

    return-void

    :goto_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_d

    throw p0
.end method

.method public stopSandboxService(Lcom/android/server/sdksandbox/CallingInfo;)V
    .registers 6

    .line 210
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 211
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->getSdkSandboxConnectionLocked(Lcom/android/server/sdksandbox/CallingInfo;)Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;

    move-result-object v1

    .line 213
    invoke-static {}, Lcom/android/sdksandbox/build/SdkLevel;->isAtLeastU()Z

    move-result v2

    if-eqz v2, :cond_44

    if-eqz v1, :cond_44

    invoke-virtual {v1}, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->getStatus()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_17

    goto :goto_44

    .line 217
    :cond_17
    invoke-direct {p0}, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->getServiceComponentName()Landroid/content/ComponentName;

    move-result-object v2

    if-nez v2, :cond_28

    .line 219
    const-string p0, "SdkSandboxManager"

    const-string p1, "Failed to find sdk sandbox service"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    monitor-exit v0

    return-void

    :catchall_26
    move-exception p0

    goto :goto_46

    .line 222
    :cond_28
    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3}, Landroid/content/Intent;-><init>()V

    invoke-virtual {v3, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v2

    .line 223
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/CallingInfo;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 224
    invoke-virtual {v1}, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->getSandboxProcessName()Ljava/lang/String;

    move-result-object v1

    .line 226
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->mActivityManagerLocal:Lcom/android/server/am/ActivityManagerLocal;

    .line 227
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/CallingInfo;->getUid()I

    move-result p1

    .line 226
    invoke-interface {p0, v2, p1, v3, v1}, Lcom/android/server/am/ActivityManagerLocal;->stopSdkSandboxService(Landroid/content/Intent;ILjava/lang/String;Ljava/lang/String;)Z

    .line 228
    monitor-exit v0

    return-void

    .line 214
    :cond_44
    :goto_44
    monitor-exit v0

    return-void

    .line 228
    :goto_46
    monitor-exit v0
    :try_end_47
    .catchall {:try_start_3 .. :try_end_47} :catchall_26

    throw p0
.end method

.method public toSandboxProcessName(Lcom/android/server/sdksandbox/CallingInfo;)Ljava/lang/String;
    .registers 3

    .line 309
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->getProcessName(Lcom/android/server/sdksandbox/CallingInfo;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "_sdk_sandbox"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public toSandboxProcessNameForInstrumentation(Lcom/android/server/sdksandbox/CallingInfo;)Ljava/lang/String;
    .registers 3

    .line 316
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->getProcessName(Lcom/android/server/sdksandbox/CallingInfo;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "_sdk_sandbox_instr"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public unbindService(Lcom/android/server/sdksandbox/CallingInfo;)V
    .registers 5

    .line 189
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 190
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->getSdkSandboxConnectionLocked(Lcom/android/server/sdksandbox/CallingInfo;)Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;

    move-result-object v1

    if-nez v1, :cond_d

    .line 193
    monitor-exit v0

    return-void

    :catchall_b
    move-exception p0

    goto :goto_3a

    .line 196
    :cond_d
    iget-boolean v2, v1, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->isBound:Z
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_b

    if-eqz v2, :cond_38

    .line 198
    :try_start_11
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->getServiceConnection()Landroid/content/ServiceConnection;

    move-result-object v2

    invoke-virtual {p0, v2}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_1a} :catch_1a
    .catchall {:try_start_11 .. :try_end_1a} :catchall_b

    .line 202
    :catch_1a
    :try_start_1a
    invoke-virtual {v1}, Lcom/android/server/sdksandbox/SdkSandboxServiceProviderImpl$SdkSandboxConnection;->onUnbind()V

    .line 203
    const-string p0, "SdkSandboxManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Sdk sandbox for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " has been unbound"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    :cond_38
    monitor-exit v0

    return-void

    :goto_3a
    monitor-exit v0
    :try_end_3b
    .catchall {:try_start_1a .. :try_end_3b} :catchall_b

    throw p0
.end method
