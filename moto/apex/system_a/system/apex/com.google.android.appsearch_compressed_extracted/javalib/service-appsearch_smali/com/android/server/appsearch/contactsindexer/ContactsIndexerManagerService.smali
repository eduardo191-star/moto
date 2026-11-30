.class public final Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;
.super Lcom/android/server/SystemService;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field private static final DEFAULT_CONTACTS_PROVIDER_PACKAGE_NAME:Ljava/lang/String; = "com.android.providers.contacts"

.field static final TAG:Ljava/lang/String; = "ContactsIndexerManagerS"


# instance fields
.field private final mContactsIndexerConfig:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerConfig;

.field private final mContactsIndexerForceUpdateConfig:Lcom/android/server/appsearch/indexer/IndexerForceUpdateConfig;

.field private final mContactsIndexersLocked:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/os/UserHandle;",
            "Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;",
            ">;"
        }
    .end annotation
.end field

.field private mContactsProviderPackageName:Ljava/lang/String;

.field private final mContext:Landroid/content/Context;

.field private final mLocalService:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService$LocalService;


# direct methods
.method static bridge synthetic -$$Nest$fgetmContactsIndexersLocked(Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;)Ljava/util/Map;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;->mContactsIndexersLocked:Ljava/util/Map;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContactsProviderPackageName(Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;)Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;->mContactsProviderPackageName:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLocalService(Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;)Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService$LocalService;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;->mLocalService:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService$LocalService;

    .line 2
    .line 3
    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/server/appsearch/contactsindexer/ContactsIndexerConfig;)V
    .registers 4

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 2
    .line 3
    .line 4
    new-instance v0, Landroid/util/ArrayMap;

    .line 5
    .line 6
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;->mContactsIndexersLocked:Ljava/util/Map;

    .line 10
    .line 11
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-object v0, p1

    .line 15
    check-cast v0, Landroid/content/Context;

    .line 16
    .line 17
    iput-object p1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;->mContext:Landroid/content/Context;

    .line 18
    .line 19
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    check-cast p2, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerConfig;

    .line 23
    .line 24
    iput-object p2, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;->mContactsIndexerConfig:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerConfig;

    .line 25
    .line 26
    new-instance p1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService$LocalService;

    .line 27
    .line 28
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 29
    .line 30
    .line 31
    iput-object p0, p1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService$LocalService;->this$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;

    .line 32
    .line 33
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 34
    .line 35
    .line 36
    iput-object p1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;->mLocalService:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService$LocalService;

    .line 37
    .line 38
    new-instance p1, Lcom/android/server/appsearch/contactsindexer/FrameworkContactsIndexerForceUpdateConfig;

    .line 39
    .line 40
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 41
    .line 42
    .line 43
    iput-object p1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;->mContactsIndexerForceUpdateConfig:Lcom/android/server/appsearch/indexer/IndexerForceUpdateConfig;

    .line 44
    .line 45
    return-void
.end method

.method private getContactsProviderPackageName()Ljava/lang/String;
    .registers 5

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;->mContext:Landroid/content/Context;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    const-wide/16 v0, 0x0

    .line 8
    .line 9
    invoke-static {v0, v1}, Landroid/content/pm/PackageManager$ComponentInfoFlags;->of(J)Landroid/content/pm/PackageManager$ComponentInfoFlags;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    const/4 v1, 0x0

    .line 14
    const/4 v2, 0x0

    .line 15
    invoke-virtual {p0, v1, v2, v0}, Landroid/content/pm/PackageManager;->queryContentProviders(Ljava/lang/String;ILandroid/content/pm/PackageManager$ComponentInfoFlags;)Ljava/util/List;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    :goto_12
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    if-ge v2, v0, :cond_2e

    .line 24
    .line 25
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    check-cast v0, Landroid/content/pm/ProviderInfo;

    .line 30
    .line 31
    const-string v1, "com.android.contacts"

    .line 32
    .line 33
    iget-object v3, v0, Landroid/content/pm/ProviderInfo;->authority:Ljava/lang/String;

    .line 34
    .line 35
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 36
    .line 37
    .line 38
    move-result v1

    .line 39
    if-eqz v1, :cond_2b

    .line 40
    .line 41
    iget-object p0, v0, Landroid/content/pm/ProviderInfo;->packageName:Ljava/lang/String;

    .line 42
    .line 43
    return-object p0

    .line 44
    :cond_2b
    add-int/lit8 v2, v2, 0x1

    .line 45
    .line 46
    goto :goto_12

    .line 47
    :cond_2e
    const-string p0, "com.android.providers.contacts"

    .line 48
    .line 49
    return-object p0
.end method

.method private registerReceivers()V
    .registers 5

    .line 1
    new-instance v0, Landroid/content/IntentFilter;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v1, "android.intent.action.PACKAGE_CHANGED"

    .line 7
    .line 8
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    const-string v1, "android.intent.action.PACKAGE_DATA_CLEARED"

    .line 12
    .line 13
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    const-string v1, "package"

    .line 17
    .line 18
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    iget-object v1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;->mContactsProviderPackageName:Ljava/lang/String;

    .line 22
    .line 23
    const/4 v2, 0x0

    .line 24
    invoke-virtual {v0, v1, v2}, Landroid/content/IntentFilter;->addDataSchemeSpecificPart(Ljava/lang/String;I)V

    .line 25
    .line 26
    .line 27
    iget-object v1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;->mContext:Landroid/content/Context;

    .line 28
    .line 29
    new-instance v2, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService$ContactsProviderChangedReceiver;

    .line 30
    .line 31
    invoke-direct {v2, p0}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService$ContactsProviderChangedReceiver;-><init>(Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;)V

    .line 32
    .line 33
    .line 34
    const/4 v3, 0x0

    .line 35
    invoke-virtual {v1, v2, v0, v3, v3}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 36
    .line 37
    .line 38
    sget-boolean v0, Landroid/app/appsearch/util/LogUtil;->DEBUG:Z

    .line 39
    .line 40
    if-eqz v0, :cond_43

    .line 41
    .line 42
    new-instance v0, Ljava/lang/StringBuilder;

    .line 43
    .line 44
    const-string v1, "Registered receiver for CP2 (package: "

    .line 45
    .line 46
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;->mContactsProviderPackageName:Ljava/lang/String;

    .line 50
    .line 51
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    const-string p0, ") data cleared events"

    .line 55
    .line 56
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    .line 58
    .line 59
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    const-string v0, "ContactsIndexerManagerS"

    .line 64
    .line 65
    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    .line 67
    .line 68
    :cond_43
    return-void
.end method


# virtual methods
.method public dumpContactsIndexerForUser(Landroid/os/UserHandle;Ljava/io/PrintWriter;Z)V
    .registers 5

    .line 1
    const-string p3, "ContactsIndexerUserInstance is not created for "

    .line 2
    .line 3
    :try_start_2
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;->mContactsIndexersLocked:Ljava/util/Map;

    .line 10
    .line 11
    monitor-enter v0
    :try_end_b
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_b} :catch_2e

    .line 12
    :try_start_b
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;->mContactsIndexersLocked:Ljava/util/Map;

    .line 13
    .line 14
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    check-cast p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;

    .line 19
    .line 20
    if-eqz p0, :cond_1b

    .line 21
    .line 22
    invoke-virtual {p0, p2}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->dump(Ljava/io/PrintWriter;)V

    .line 23
    .line 24
    .line 25
    goto :goto_2a

    .line 26
    :catchall_19
    move-exception p0

    .line 27
    goto :goto_2c

    .line 28
    :cond_1b
    new-instance p0, Ljava/lang/StringBuilder;

    .line 29
    .line 30
    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 34
    .line 35
    .line 36
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    :goto_2a
    monitor-exit v0

    .line 44
    return-void

    .line 45
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_b .. :try_end_2d} :catchall_19

    .line 46
    :try_start_2d
    throw p0
    :try_end_2e
    .catch Ljava/lang/RuntimeException; {:try_start_2d .. :try_end_2e} :catch_2e

    .line 47
    :catch_2e
    move-exception p0

    .line 48
    const-string p1, "ContactsIndexerManagerS"

    .line 49
    .line 50
    const-string p2, "ContactsIndexerManagerService.dumpContactsIndexerForUser() failed "

    .line 51
    .line 52
    invoke-static {p1, p2, p0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 53
    .line 54
    .line 55
    return-void
.end method

.method public onStart()V
    .registers 2

    .line 1
    invoke-direct {p0}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;->getContactsProviderPackageName()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iput-object v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;->mContactsProviderPackageName:Ljava/lang/String;

    .line 6
    .line 7
    invoke-direct {p0}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;->registerReceivers()V

    .line 8
    .line 9
    .line 10
    const-class v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService$LocalService;

    .line 11
    .line 12
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;->mLocalService:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService$LocalService;

    .line 13
    .line 14
    invoke-static {v0, p0}, Lcom/android/server/LocalManagerRegistry;->addManager(Ljava/lang/Class;Ljava/lang/Object;)V

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method public onUserStopping(Lcom/android/server/SystemService$TargetUser;)V
    .registers 6

    .line 1
    const-string v0, "Failed to shutdown contacts indexer for "

    .line 2
    .line 3
    :try_start_2
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    invoke-virtual {p1}, Lcom/android/server/SystemService$TargetUser;->getUserHandle()Landroid/os/UserHandle;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    iget-object v1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;->mContactsIndexersLocked:Ljava/util/Map;

    .line 11
    .line 12
    monitor-enter v1
    :try_end_c
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_c} :catch_37

    .line 13
    :try_start_c
    iget-object v2, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;->mContactsIndexersLocked:Ljava/util/Map;

    .line 14
    .line 15
    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    check-cast v2, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;

    .line 20
    .line 21
    if-eqz v2, :cond_33

    .line 22
    .line 23
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;->mContactsIndexersLocked:Ljava/util/Map;

    .line 24
    .line 25
    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1b
    .catchall {:try_start_c .. :try_end_1b} :catchall_1f

    .line 26
    .line 27
    .line 28
    :try_start_1b
    invoke-virtual {v2}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->shutdown()V
    :try_end_1e
    .catch Ljava/lang/InterruptedException; {:try_start_1b .. :try_end_1e} :catch_21
    .catchall {:try_start_1b .. :try_end_1e} :catchall_1f

    .line 29
    .line 30
    .line 31
    goto :goto_33

    .line 32
    :catchall_1f
    move-exception p0

    .line 33
    goto :goto_35

    .line 34
    :catch_21
    move-exception p0

    .line 35
    :try_start_22
    const-string v2, "ContactsIndexerManagerS"

    .line 36
    .line 37
    new-instance v3, Ljava/lang/StringBuilder;

    .line 38
    .line 39
    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 43
    .line 44
    .line 45
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object p1

    .line 49
    invoke-static {v2, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 50
    .line 51
    .line 52
    :cond_33
    :goto_33
    monitor-exit v1

    .line 53
    goto :goto_3f

    .line 54
    :goto_35
    monitor-exit v1
    :try_end_36
    .catchall {:try_start_22 .. :try_end_36} :catchall_1f

    .line 55
    :try_start_36
    throw p0
    :try_end_37
    .catch Ljava/lang/RuntimeException; {:try_start_36 .. :try_end_37} :catch_37

    .line 56
    :catch_37
    move-exception p0

    .line 57
    const-string p1, "ContactsIndexerManagerS"

    .line 58
    .line 59
    const-string v0, "ContactsIndexerManagerService.onUserStopping() failed "

    .line 60
    .line 61
    invoke-static {p1, v0, p0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 62
    .line 63
    .line 64
    :goto_3f
    return-void
.end method

.method public onUserUnlocking(Lcom/android/server/SystemService$TargetUser;)V
    .registers 9

    .line 1
    const-string v0, "Created Contacts Indexer instance for user "

    .line 2
    .line 3
    :try_start_2
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    invoke-virtual {p1}, Lcom/android/server/SystemService$TargetUser;->getUserHandle()Landroid/os/UserHandle;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    iget-object v1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;->mContactsIndexersLocked:Ljava/util/Map;

    .line 11
    .line 12
    monitor-enter v1
    :try_end_c
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_c} :catch_68

    .line 13
    :try_start_c
    iget-object v2, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;->mContactsIndexersLocked:Ljava/util/Map;

    .line 14
    .line 15
    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    check-cast v2, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;

    .line 20
    .line 21
    if-nez v2, :cond_61

    .line 22
    .line 23
    invoke-static {}, Landroid/app/appsearch/AppSearchEnvironmentFactory;->getEnvironmentInstance()Landroid/app/appsearch/AppSearchEnvironment;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    iget-object v3, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;->mContext:Landroid/content/Context;

    .line 28
    .line 29
    invoke-interface {v2, v3, p1}, Landroid/app/appsearch/AppSearchEnvironment;->createContextAsUser(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/content/Context;

    .line 30
    .line 31
    .line 32
    move-result-object v3

    .line 33
    invoke-interface {v2, v3, p1}, Landroid/app/appsearch/AppSearchEnvironment;->getAppSearchDir(Landroid/content/Context;Landroid/os/UserHandle;)Ljava/io/File;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    new-instance v4, Ljava/io/File;

    .line 38
    .line 39
    const-string v5, "contacts"

    .line 40
    .line 41
    invoke-direct {v4, v2, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    iget-object v2, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;->mContactsIndexerConfig:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerConfig;

    .line 45
    .line 46
    iget-object v5, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;->mContactsIndexerForceUpdateConfig:Lcom/android/server/appsearch/indexer/IndexerForceUpdateConfig;

    .line 47
    .line 48
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    invoke-static {}, Landroid/app/appsearch/AppSearchEnvironmentFactory;->getEnvironmentInstance()Landroid/app/appsearch/AppSearchEnvironment;

    .line 58
    .line 59
    .line 60
    move-result-object v6

    .line 61
    invoke-interface {v6}, Landroid/app/appsearch/AppSearchEnvironment;->createSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    .line 62
    .line 63
    .line 64
    move-result-object v6

    .line 65
    invoke-static {v3, v4, v2, v5, v6}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->createInstance(Landroid/content/Context;Ljava/io/File;Lcom/android/server/appsearch/contactsindexer/ContactsIndexerConfig;Lcom/android/server/appsearch/indexer/IndexerForceUpdateConfig;Ljava/util/concurrent/ExecutorService;)Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;

    .line 66
    .line 67
    .line 68
    move-result-object v2

    .line 69
    sget-boolean v3, Landroid/app/appsearch/util/LogUtil;->DEBUG:Z

    .line 70
    .line 71
    if-eqz v3, :cond_5c

    .line 72
    .line 73
    const-string v3, "ContactsIndexerManagerS"

    .line 74
    .line 75
    new-instance v4, Ljava/lang/StringBuilder;

    .line 76
    .line 77
    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 78
    .line 79
    .line 80
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 81
    .line 82
    .line 83
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object v0

    .line 87
    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    .line 89
    .line 90
    goto :goto_5c

    .line 91
    :catchall_5a
    move-exception p0

    .line 92
    goto :goto_66

    .line 93
    :cond_5c
    :goto_5c
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;->mContactsIndexersLocked:Ljava/util/Map;

    .line 94
    .line 95
    invoke-interface {p0, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    :cond_61
    invoke-virtual {v2}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->startAsync()V

    .line 99
    .line 100
    .line 101
    monitor-exit v1

    .line 102
    return-void

    .line 103
    :goto_66
    monitor-exit v1
    :try_end_67
    .catchall {:try_start_c .. :try_end_67} :catchall_5a

    .line 104
    :try_start_67
    throw p0
    :try_end_68
    .catch Ljava/lang/RuntimeException; {:try_start_67 .. :try_end_68} :catch_68

    .line 105
    :catch_68
    move-exception p0

    .line 106
    const-string p1, "ContactsIndexerManagerS"

    .line 107
    .line 108
    const-string v0, "ContactsIndexerManagerService.onUserUnlocking() failed "

    .line 109
    .line 110
    invoke-static {p1, v0, p0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 111
    .line 112
    .line 113
    return-void
.end method
