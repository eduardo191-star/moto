.class public Lcom/motorola/server/security/securevault/ApplicationManager;
.super Ljava/lang/Object;
.source "ApplicationManager.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "ApplicationManager"


# instance fields
.field private mUidsWithInternetPermissionGranted:Ljava/util/HashSet;

.field private mVaultContext:Landroid/content/Context;

.field private mVaultPackageManager:Landroid/content/pm/PackageManager;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/ApplicationManager;->mUidsWithInternetPermissionGranted:Ljava/util/HashSet;

    .line 31
    iput-object p1, p0, Lcom/motorola/server/security/securevault/ApplicationManager;->mVaultContext:Landroid/content/Context;

    .line 32
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/security/securevault/ApplicationManager;->mVaultPackageManager:Landroid/content/pm/PackageManager;

    .line 33
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/ApplicationManager;->initUidsWithInternetPermissionGranted()V

    return-void
.end method

.method private initUidsWithInternetPermissionGranted()V
    .registers 7

    .line 38
    const-string v0, "initUidsWithInternetPermissionGranted"

    invoke-direct {p0, v0}, Lcom/motorola/server/security/securevault/ApplicationManager;->slogd(Ljava/lang/String;)V

    .line 39
    iget-object v0, p0, Lcom/motorola/server/security/securevault/ApplicationManager;->mVaultPackageManager:Landroid/content/pm/PackageManager;

    const v1, 0xc0200

    invoke-static {v0, v1}, Lcom/motorola/server/security/securevault/utils/Utils;->getLaunchableActivityInfos(Landroid/content/pm/PackageManager;I)Ljava/util/List;

    move-result-object v0

    .line 44
    iget-object v1, p0, Lcom/motorola/server/security/securevault/ApplicationManager;->mVaultPackageManager:Landroid/content/pm/PackageManager;

    invoke-static {v1}, Lcom/motorola/server/security/securevault/utils/Utils;->getSystemModules(Landroid/content/pm/PackageManager;)Ljava/util/HashMap;

    move-result-object v1

    .line 45
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_18
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_55

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ActivityInfo;

    .line 46
    iget-object v3, p0, Lcom/motorola/server/security/securevault/ApplicationManager;->mUidsWithInternetPermissionGranted:Ljava/util/HashSet;

    monitor-enter v3

    .line 47
    :try_start_27
    iget-object v4, p0, Lcom/motorola/server/security/securevault/ApplicationManager;->mUidsWithInternetPermissionGranted:Ljava/util/HashSet;

    iget-object v5, v2, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v5, v5, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_51

    iget-object v4, p0, Lcom/motorola/server/security/securevault/ApplicationManager;->mVaultPackageManager:Landroid/content/pm/PackageManager;

    iget-object v5, v2, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 48
    invoke-static {v4, v1, v5}, Lcom/motorola/server/security/securevault/utils/Utils;->appIsValidAndHasInternetPermissionGranted(Landroid/content/pm/PackageManager;Ljava/util/HashMap;Landroid/content/pm/ApplicationInfo;)Z

    move-result v4

    if-eqz v4, :cond_51

    .line 50
    iget-object v4, p0, Lcom/motorola/server/security/securevault/ApplicationManager;->mUidsWithInternetPermissionGranted:Ljava/util/HashSet;

    iget-object v2, v2, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v2, v2, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_51

    :catchall_4f
    move-exception p0

    goto :goto_53

    .line 52
    :cond_51
    :goto_51
    monitor-exit v3

    goto :goto_18

    :goto_53
    monitor-exit v3
    :try_end_54
    .catchall {:try_start_27 .. :try_end_54} :catchall_4f

    throw p0

    .line 54
    :cond_55
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/ApplicationManager;->listUidsWithInternetPermissionGranted()V

    return-void
.end method

.method private listUidsWithInternetPermissionGranted()V
    .registers 5

    .line 106
    sget-boolean v0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    if-eqz v0, :cond_4a

    .line 108
    iget-object v0, p0, Lcom/motorola/server/security/securevault/ApplicationManager;->mUidsWithInternetPermissionGranted:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-string v1, "uids: "

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_36

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 109
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_c

    .line 111
    :cond_36
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "listUidsWithInternetPermissionGranted. "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/security/securevault/ApplicationManager;->slogd(Ljava/lang/String;)V

    :cond_4a
    return-void
.end method

.method private slogd(Ljava/lang/String;)V
    .registers 2

    .line 101
    sget-boolean p0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    if-eqz p0, :cond_9

    .line 102
    sget-object p0, Lcom/motorola/server/security/securevault/ApplicationManager;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method

.method private tryGetApplicationInfo(Ljava/lang/String;)Landroid/content/pm/ApplicationInfo;
    .registers 3

    .line 93
    :try_start_0
    iget-object p0, p0, Lcom/motorola/server/security/securevault/ApplicationManager;->mVaultPackageManager:Landroid/content/pm/PackageManager;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0
    :try_end_7
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_7} :catch_8

    return-object p0

    :catch_8
    move-exception p0

    .line 95
    sget-object p1, Lcom/motorola/server/security/securevault/ApplicationManager;->LOG_TAG:Ljava/lang/String;

    const-string v0, "application not found"

    invoke-static {p1, v0, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public appAdded(Ljava/lang/String;)Z
    .registers 6

    .line 58
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/ApplicationManager;->tryGetApplicationInfo(Ljava/lang/String;)Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_8

    return v0

    .line 60
    :cond_8
    iget-object v1, p0, Lcom/motorola/server/security/securevault/ApplicationManager;->mVaultPackageManager:Landroid/content/pm/PackageManager;

    invoke-static {v1}, Lcom/motorola/server/security/securevault/utils/Utils;->getSystemModules(Landroid/content/pm/PackageManager;)Ljava/util/HashMap;

    move-result-object v1

    .line 61
    iget-object v2, p0, Lcom/motorola/server/security/securevault/ApplicationManager;->mVaultPackageManager:Landroid/content/pm/PackageManager;

    invoke-static {v2, v1, p1}, Lcom/motorola/server/security/securevault/utils/Utils;->appIsValidAndHasInternetPermissionGranted(Landroid/content/pm/PackageManager;Ljava/util/HashMap;Landroid/content/pm/ApplicationInfo;)Z

    move-result v1

    if-eqz v1, :cond_49

    .line 62
    iget-object v1, p0, Lcom/motorola/server/security/securevault/ApplicationManager;->mUidsWithInternetPermissionGranted:Ljava/util/HashSet;

    monitor-enter v1

    .line 63
    :try_start_19
    iget-object v2, p0, Lcom/motorola/server/security/securevault/ApplicationManager;->mUidsWithInternetPermissionGranted:Ljava/util/HashSet;

    iget v3, p1, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_45

    .line 64
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "appAdded: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/ApplicationManager;->slogd(Ljava/lang/String;)V

    .line 65
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/ApplicationManager;->listUidsWithInternetPermissionGranted()V

    .line 66
    monitor-exit v1

    const/4 p0, 0x1

    return p0

    :catchall_43
    move-exception p0

    goto :goto_47

    .line 68
    :cond_45
    monitor-exit v1

    goto :goto_49

    :goto_47
    monitor-exit v1
    :try_end_48
    .catchall {:try_start_19 .. :try_end_48} :catchall_43

    throw p0

    :cond_49
    :goto_49
    return v0
.end method

.method public appRemoved(I)Z
    .registers 5

    .line 74
    iget-object v0, p0, Lcom/motorola/server/security/securevault/ApplicationManager;->mUidsWithInternetPermissionGranted:Ljava/util/HashSet;

    monitor-enter v0

    .line 75
    :try_start_3
    iget-object v1, p0, Lcom/motorola/server/security/securevault/ApplicationManager;->mUidsWithInternetPermissionGranted:Ljava/util/HashSet;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2b

    .line 76
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "appRemoved: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/ApplicationManager;->slogd(Ljava/lang/String;)V

    .line 77
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/ApplicationManager;->listUidsWithInternetPermissionGranted()V

    .line 78
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    :catchall_29
    move-exception p0

    goto :goto_2e

    .line 80
    :cond_2b
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    :goto_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_3 .. :try_end_2f} :catchall_29

    throw p0
.end method

.method public getUidsWithInternetPermissionGranted()Ljava/util/HashSet;
    .registers 2

    .line 85
    iget-object v0, p0, Lcom/motorola/server/security/securevault/ApplicationManager;->mUidsWithInternetPermissionGranted:Ljava/util/HashSet;

    monitor-enter v0

    .line 86
    :try_start_3
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/ApplicationManager;->listUidsWithInternetPermissionGranted()V

    .line 87
    iget-object p0, p0, Lcom/motorola/server/security/securevault/ApplicationManager;->mUidsWithInternetPermissionGranted:Ljava/util/HashSet;

    monitor-exit v0

    return-object p0

    :catchall_a
    move-exception p0

    .line 88
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw p0
.end method
