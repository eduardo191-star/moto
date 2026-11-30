.class Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;
.super Ljava/lang/Object;
.source "SdkSandboxRestrictionManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager$Injector;
    }
.end annotation


# instance fields
.field private final mEffectiveTargetSdkVersions:Landroid/util/ArrayMap;

.field private final mInjector:Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager$Injector;

.field private final mLock:Ljava/lang/Object;

.field private final mSdkDexVerifier:Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 54
    new-instance v0, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager$Injector;

    invoke-direct {v0, p1}, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager$Injector;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, v0}, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;-><init>(Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager$Injector;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager$Injector;)V
    .registers 3

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;->mLock:Ljava/lang/Object;

    .line 50
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;->mEffectiveTargetSdkVersions:Landroid/util/ArrayMap;

    .line 58
    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager$Injector;

    .line 59
    invoke-virtual {p1}, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager$Injector;->getSdkDexVerifier()Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;->mSdkDexVerifier:Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;

    return-void
.end method

.method private getEffectiveTargetSdkVersion(Ljava/lang/String;Lcom/android/server/sdksandbox/helpers/PackageManagerHelper;)I
    .registers 7

    .line 152
    invoke-virtual {p2, p1}, Lcom/android/server/sdksandbox/helpers/PackageManagerHelper;->getSdkSharedLibraryInfo(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 154
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager$Injector;

    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager$Injector;->getCurrentSdkLevel()I

    move-result p0

    const/4 v0, 0x0

    .line 155
    :goto_b
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0x22

    if-ge v0, v1, :cond_2b

    .line 158
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/SharedLibraryInfo;

    const/high16 v3, 0x4400000

    .line 157
    invoke-virtual {p2, v1, v3}, Lcom/android/server/sdksandbox/helpers/PackageManagerHelper;->getApplicationInfoForSharedLibrary(Landroid/content/pm/SharedLibraryInfo;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    .line 162
    iget v1, v1, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    invoke-static {p0, v1}, Ljava/lang/Integer;->min(II)I

    move-result p0

    if-gt p0, v2, :cond_28

    goto :goto_2b

    :cond_28
    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    .line 172
    :cond_2b
    :goto_2b
    invoke-static {p0, v2}, Ljava/lang/Integer;->max(II)I

    move-result p0

    return p0
.end method


# virtual methods
.method public clearEffectiveTargetSdkVersion(I)V
    .registers 3

    .line 130
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 131
    :try_start_3
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;->mEffectiveTargetSdkVersions:Landroid/util/ArrayMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    monitor-exit v0

    return-void

    :catchall_e
    move-exception p0

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw p0
.end method

.method public dump(Ljava/io/PrintWriter;)V
    .registers 7

    .line 136
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 137
    :try_start_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Effective target sdk version for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;->mEffectiveTargetSdkVersions:Landroid/util/ArrayMap;

    .line 139
    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " UIDs:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 137
    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 141
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;->mEffectiveTargetSdkVersions:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 142
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ": "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;->mEffectiveTargetSdkVersions:Landroid/util/ArrayMap;

    invoke-virtual {v3, v2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_2c

    :catchall_5a
    move-exception p0

    goto :goto_5e

    .line 144
    :cond_5c
    monitor-exit v0

    return-void

    :goto_5e
    monitor-exit v0
    :try_end_5f
    .catchall {:try_start_3 .. :try_end_5f} :catchall_5a

    throw p0
.end method

.method public getEffectiveTargetSdkVersion(I)I
    .registers 7

    .line 92
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 93
    :try_start_3
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;->mEffectiveTargetSdkVersions:Landroid/util/ArrayMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_23

    .line 94
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;->mEffectiveTargetSdkVersions:Landroid/util/ArrayMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    monitor-exit v0

    return p0

    :catchall_21
    move-exception p0

    goto :goto_95

    .line 96
    :cond_23
    monitor-exit v0
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_21

    .line 100
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager$Injector;

    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager$Injector;->getCurrentSdkLevel()I

    move-result v0

    const/16 v1, 0x22

    if-gt v0, v1, :cond_43

    .line 101
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 102
    :try_start_31
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;->mEffectiveTargetSdkVersions:Landroid/util/ArrayMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, p1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    monitor-exit v0

    return v1

    :catchall_40
    move-exception p0

    .line 104
    monitor-exit v0
    :try_end_42
    .catchall {:try_start_31 .. :try_end_42} :catchall_40

    throw p0

    .line 107
    :cond_43
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager$Injector;

    invoke-virtual {v0, p1}, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager$Injector;->getPackageManagerHelper(I)Lcom/android/server/sdksandbox/helpers/PackageManagerHelper;

    move-result-object v0

    .line 108
    invoke-virtual {v0, p1}, Lcom/android/server/sdksandbox/helpers/PackageManagerHelper;->getPackageNamesForUid(I)Ljava/util/List;

    move-result-object v2

    .line 111
    iget-object v3, p0, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;->mInjector:Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager$Injector;

    invoke-virtual {v3}, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager$Injector;->getCurrentSdkLevel()I

    move-result v3

    .line 113
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_57
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 115
    invoke-direct {p0, v4, v0}, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;->getEffectiveTargetSdkVersion(Ljava/lang/String;Lcom/android/server/sdksandbox/helpers/PackageManagerHelper;)I

    move-result v4

    if-ne v4, v1, :cond_6a

    goto :goto_70

    .line 121
    :cond_6a
    invoke-static {v3, v4}, Ljava/lang/Integer;->min(II)I

    move-result v3

    goto :goto_57

    :cond_6f
    move v1, v3

    .line 123
    :goto_70
    iget-object v2, p0, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 124
    :try_start_73
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;->mEffectiveTargetSdkVersions:Landroid/util/ArrayMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 125
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;->mEffectiveTargetSdkVersions:Landroid/util/ArrayMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    monitor-exit v2

    return p0

    :catchall_92
    move-exception p0

    .line 126
    monitor-exit v2
    :try_end_94
    .catchall {:try_start_73 .. :try_end_94} :catchall_92

    throw p0

    .line 96
    :goto_95
    :try_start_95
    monitor-exit v0
    :try_end_96
    .catchall {:try_start_95 .. :try_end_96} :catchall_21

    throw p0
.end method

.method public setSdkSandboxSettingsListener(Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;)V
    .registers 2

    .line 86
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxRestrictionManager;->mSdkDexVerifier:Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;

    invoke-virtual {p0, p1}, Lcom/android/server/sdksandbox/verifier/SdkDexVerifier;->setSdkSandboxSettingsListener(Lcom/android/server/sdksandbox/SdkSandboxSettingsListener;)V

    return-void
.end method
