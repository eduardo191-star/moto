.class public Lcom/android/server/appsearch/AppSearchModule$Lifecycle;
.super Lcom/android/server/SystemService;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field mAppOpenEventIndexerManagerService:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;

.field private mAppSearchManagerService:Lcom/android/server/appsearch/AppSearchManagerService;

.field mAppsIndexerManagerService:Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;

.field mContactsIndexerManagerService:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method createAppOpenEventIndexerManagerService(Landroid/content/Context;Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerConfig;)Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;
    .registers 3

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    new-instance p0, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;

    .line 8
    .line 9
    invoke-direct {p0, p1, p2}, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;-><init>(Landroid/content/Context;Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerConfig;)V

    .line 10
    .line 11
    .line 12
    return-object p0
.end method

.method createAppSearchManagerService(Landroid/content/Context;Lcom/android/server/appsearch/AppSearchModule$Lifecycle;)Lcom/android/server/appsearch/AppSearchManagerService;
    .registers 3

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    new-instance p0, Lcom/android/server/appsearch/AppSearchManagerService;

    .line 8
    .line 9
    invoke-direct {p0, p1, p2}, Lcom/android/server/appsearch/AppSearchManagerService;-><init>(Landroid/content/Context;Lcom/android/server/appsearch/AppSearchModule$Lifecycle;)V

    .line 10
    .line 11
    .line 12
    return-object p0
.end method

.method createAppsIndexerManagerService(Landroid/content/Context;Lcom/android/server/appsearch/appsindexer/AppsIndexerConfig;)Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;
    .registers 3

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    new-instance p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;

    .line 8
    .line 9
    invoke-direct {p0, p1, p2}, Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;-><init>(Landroid/content/Context;Lcom/android/server/appsearch/appsindexer/AppsIndexerConfig;)V

    .line 10
    .line 11
    .line 12
    return-object p0
.end method

.method createContactsIndexerManagerService(Landroid/content/Context;Lcom/android/server/appsearch/contactsindexer/ContactsIndexerConfig;)Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;
    .registers 3

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    new-instance p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;

    .line 8
    .line 9
    invoke-direct {p0, p1, p2}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;-><init>(Landroid/content/Context;Lcom/android/server/appsearch/contactsindexer/ContactsIndexerConfig;)V

    .line 10
    .line 11
    .line 12
    return-object p0
.end method

.method dumpAppOpenEventIndexerForUser(Landroid/os/UserHandle;Ljava/io/PrintWriter;)V
    .registers 3

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchModule$Lifecycle;->mAppOpenEventIndexerManagerService:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;

    .line 2
    .line 3
    if-eqz p0, :cond_8

    .line 4
    .line 5
    invoke-virtual {p0, p1, p2}, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;->dumpAppOpenEventIndexerForUser(Landroid/os/UserHandle;Ljava/io/PrintWriter;)V

    .line 6
    .line 7
    .line 8
    return-void

    .line 9
    :cond_8
    const-string p0, "No dumpsys for AppOpenEventIndexer as it is disabled"

    .line 10
    .line 11
    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method dumpAppsIndexerForUser(Landroid/os/UserHandle;Ljava/io/PrintWriter;)V
    .registers 3

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchModule$Lifecycle;->mAppsIndexerManagerService:Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;

    .line 2
    .line 3
    if-eqz p0, :cond_8

    .line 4
    .line 5
    invoke-virtual {p0, p1, p2}, Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;->dumpAppsIndexerForUser(Landroid/os/UserHandle;Ljava/io/PrintWriter;)V

    .line 6
    .line 7
    .line 8
    return-void

    .line 9
    :cond_8
    const-string p0, "No dumpsys for AppsIndexer as it is disabled"

    .line 10
    .line 11
    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method dumpContactsIndexerForUser(Landroid/os/UserHandle;Ljava/io/PrintWriter;Z)V
    .registers 4

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchModule$Lifecycle;->mContactsIndexerManagerService:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;

    .line 2
    .line 3
    if-eqz p0, :cond_8

    .line 4
    .line 5
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;->dumpContactsIndexerForUser(Landroid/os/UserHandle;Ljava/io/PrintWriter;Z)V

    .line 6
    .line 7
    .line 8
    return-void

    .line 9
    :cond_8
    const-string p0, "No dumpsys for ContactsIndexer as it is disabled."

    .line 10
    .line 11
    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method public onBootPhase(I)V
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchModule$Lifecycle;->mAppSearchManagerService:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/AppSearchManagerService;->onBootPhase(I)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public onStart()V
    .registers 7

    .line 1
    const-string v0, "AppSearchModule"

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-virtual {p0, v1, p0}, Lcom/android/server/appsearch/AppSearchModule$Lifecycle;->createAppSearchManagerService(Landroid/content/Context;Lcom/android/server/appsearch/AppSearchModule$Lifecycle;)Lcom/android/server/appsearch/AppSearchManagerService;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    iput-object v1, p0, Lcom/android/server/appsearch/AppSearchModule$Lifecycle;->mAppSearchManagerService:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 12
    .line 13
    :try_start_c
    invoke-virtual {v1}, Lcom/android/server/appsearch/AppSearchManagerService;->onStart()V
    :try_end_f
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_f} :catch_77

    .line 14
    .line 15
    .line 16
    new-instance v1, Lcom/android/server/appsearch/contactsindexer/FrameworkContactsIndexerConfig;

    .line 17
    .line 18
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 19
    .line 20
    .line 21
    const-string v2, "contacts_indexer_enabled"

    .line 22
    .line 23
    const-string v3, "appsearch"

    .line 24
    .line 25
    const/4 v4, 0x1

    .line 26
    invoke-static {v3, v2, v4}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 27
    .line 28
    .line 29
    move-result v2

    .line 30
    const/4 v5, 0x0

    .line 31
    if-eqz v2, :cond_37

    .line 32
    .line 33
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    invoke-virtual {p0, v2, v1}, Lcom/android/server/appsearch/AppSearchModule$Lifecycle;->createContactsIndexerManagerService(Landroid/content/Context;Lcom/android/server/appsearch/contactsindexer/ContactsIndexerConfig;)Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    iput-object v1, p0, Lcom/android/server/appsearch/AppSearchModule$Lifecycle;->mContactsIndexerManagerService:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;

    .line 42
    .line 43
    :try_start_2a
    invoke-virtual {v1}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;->onStart()V
    :try_end_2d
    .catchall {:try_start_2a .. :try_end_2d} :catchall_2e

    .line 44
    .line 45
    .line 46
    goto :goto_40

    .line 47
    :catchall_2e
    move-exception v1

    .line 48
    const-string v2, "Failed to start ContactsIndexer service"

    .line 49
    .line 50
    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 51
    .line 52
    .line 53
    iput-object v5, p0, Lcom/android/server/appsearch/AppSearchModule$Lifecycle;->mContactsIndexerManagerService:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;

    .line 54
    .line 55
    goto :goto_40

    .line 56
    :cond_37
    sget-boolean v1, Landroid/app/appsearch/util/LogUtil;->INFO:Z

    .line 57
    .line 58
    if-eqz v1, :cond_40

    .line 59
    .line 60
    const-string v1, "ContactsIndexer service is disabled."

    .line 61
    .line 62
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    .line 64
    .line 65
    :cond_40
    :goto_40
    new-instance v1, Lcom/android/server/appsearch/appsindexer/FrameworkAppsIndexerConfig;

    .line 66
    .line 67
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 68
    .line 69
    .line 70
    const-string v2, "apps_indexer_enabled"

    .line 71
    .line 72
    invoke-static {v3, v2, v4}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 73
    .line 74
    .line 75
    move-result v2

    .line 76
    if-eqz v2, :cond_64

    .line 77
    .line 78
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    .line 79
    .line 80
    .line 81
    move-result-object v2

    .line 82
    invoke-virtual {p0, v2, v1}, Lcom/android/server/appsearch/AppSearchModule$Lifecycle;->createAppsIndexerManagerService(Landroid/content/Context;Lcom/android/server/appsearch/appsindexer/AppsIndexerConfig;)Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;

    .line 83
    .line 84
    .line 85
    move-result-object v1

    .line 86
    iput-object v1, p0, Lcom/android/server/appsearch/AppSearchModule$Lifecycle;->mAppsIndexerManagerService:Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;

    .line 87
    .line 88
    :try_start_57
    invoke-virtual {v1}, Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;->onStart()V
    :try_end_5a
    .catchall {:try_start_57 .. :try_end_5a} :catchall_5b

    .line 89
    .line 90
    .line 91
    goto :goto_6d

    .line 92
    :catchall_5b
    move-exception v1

    .line 93
    const-string v2, "Failed to start AppsIndexer service"

    .line 94
    .line 95
    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 96
    .line 97
    .line 98
    iput-object v5, p0, Lcom/android/server/appsearch/AppSearchModule$Lifecycle;->mAppsIndexerManagerService:Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;

    .line 99
    .line 100
    goto :goto_6d

    .line 101
    :cond_64
    sget-boolean p0, Landroid/app/appsearch/util/LogUtil;->INFO:Z

    .line 102
    .line 103
    if-eqz p0, :cond_6d

    .line 104
    .line 105
    const-string p0, "AppsIndexer service is disabled."

    .line 106
    .line 107
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 108
    .line 109
    .line 110
    :cond_6d
    :goto_6d
    sget-boolean p0, Landroid/app/appsearch/util/LogUtil;->INFO:Z

    .line 111
    .line 112
    if-eqz p0, :cond_76

    .line 113
    .line 114
    const-string p0, "AppOpenEventIndexer service is disabled."

    .line 115
    .line 116
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    .line 118
    .line 119
    :cond_76
    return-void

    .line 120
    :catch_77
    move-exception p0

    .line 121
    const-string v1, "Failed to start AppSearch service"

    .line 122
    .line 123
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 124
    .line 125
    .line 126
    invoke-static {p0}, Landroid/app/appsearch/util/ExceptionUtil;->handleException(Ljava/lang/Exception;)V

    .line 127
    .line 128
    .line 129
    return-void
.end method

.method public onUserStopping(Lcom/android/server/SystemService$TargetUser;)V
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchModule$Lifecycle;->mAppSearchManagerService:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/AppSearchManagerService;->onUserStopping(Lcom/android/server/SystemService$TargetUser;)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchModule$Lifecycle;->mContactsIndexerManagerService:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;

    .line 7
    .line 8
    if-eqz v0, :cond_c

    .line 9
    .line 10
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;->onUserStopping(Lcom/android/server/SystemService$TargetUser;)V

    .line 11
    .line 12
    .line 13
    :cond_c
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchModule$Lifecycle;->mAppsIndexerManagerService:Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;

    .line 14
    .line 15
    if-eqz v0, :cond_13

    .line 16
    .line 17
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;->onUserStopping(Lcom/android/server/SystemService$TargetUser;)V

    .line 18
    .line 19
    .line 20
    :cond_13
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchModule$Lifecycle;->mAppOpenEventIndexerManagerService:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;

    .line 21
    .line 22
    if-eqz p0, :cond_1a

    .line 23
    .line 24
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;->onUserStopping(Lcom/android/server/SystemService$TargetUser;)V

    .line 25
    .line 26
    .line 27
    :cond_1a
    return-void
.end method

.method public onUserUnlocking(Lcom/android/server/SystemService$TargetUser;)V
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchModule$Lifecycle;->mAppSearchManagerService:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/AppSearchManagerService;->onUserUnlocking(Lcom/android/server/SystemService$TargetUser;)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchModule$Lifecycle;->mContactsIndexerManagerService:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;

    .line 7
    .line 8
    if-nez v0, :cond_16

    .line 9
    .line 10
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    invoke-virtual {p1}, Lcom/android/server/SystemService$TargetUser;->getUserHandle()Landroid/os/UserHandle;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    const/4 v2, 0x1

    .line 19
    invoke-static {v0, v1, v2}, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;->cancelUpdateJobIfScheduled(Landroid/content/Context;Landroid/os/UserHandle;I)V

    .line 20
    .line 21
    .line 22
    goto :goto_19

    .line 23
    :cond_16
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;->onUserUnlocking(Lcom/android/server/SystemService$TargetUser;)V

    .line 24
    .line 25
    .line 26
    :goto_19
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchModule$Lifecycle;->mAppsIndexerManagerService:Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;

    .line 27
    .line 28
    if-nez v0, :cond_2a

    .line 29
    .line 30
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    invoke-virtual {p1}, Lcom/android/server/SystemService$TargetUser;->getUserHandle()Landroid/os/UserHandle;

    .line 35
    .line 36
    .line 37
    move-result-object v1

    .line 38
    const/4 v2, 0x0

    .line 39
    invoke-static {v0, v1, v2}, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;->cancelUpdateJobIfScheduled(Landroid/content/Context;Landroid/os/UserHandle;I)V

    .line 40
    .line 41
    .line 42
    goto :goto_2d

    .line 43
    :cond_2a
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;->onUserUnlocking(Lcom/android/server/SystemService$TargetUser;)V

    .line 44
    .line 45
    .line 46
    :goto_2d
    iget-object v0, p0, Lcom/android/server/appsearch/AppSearchModule$Lifecycle;->mAppOpenEventIndexerManagerService:Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;

    .line 47
    .line 48
    if-nez v0, :cond_3e

    .line 49
    .line 50
    invoke-virtual {p0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    invoke-virtual {p1}, Lcom/android/server/SystemService$TargetUser;->getUserHandle()Landroid/os/UserHandle;

    .line 55
    .line 56
    .line 57
    move-result-object p1

    .line 58
    const/4 v0, 0x2

    .line 59
    invoke-static {p0, p1, v0}, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;->cancelUpdateJobIfScheduled(Landroid/content/Context;Landroid/os/UserHandle;I)V

    .line 60
    .line 61
    .line 62
    return-void

    .line 63
    :cond_3e
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/appsindexer/AppOpenEventIndexerManagerService;->onUserUnlocking(Lcom/android/server/SystemService$TargetUser;)V

    .line 64
    .line 65
    .line 66
    return-void
.end method
