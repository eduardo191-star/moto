.class public Lcom/motorola/server/pm/AppSettingsInternal;
.super Ljava/lang/Object;
.source "AppSettingsInternal.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;,
        Lcom/motorola/server/pm/AppSettingsInternal$Entity;
    }
.end annotation


# static fields
.field private static final DEBUG:Z

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mAmInternal:Landroid/app/ActivityManagerInternal;

.field private mAppSettings:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;>;"
        }
    .end annotation
.end field

.field private mMyPersistence:Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;

.field private mRetainSettingKeys:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetmAppSettings(Lcom/motorola/server/pm/AppSettingsInternal;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mAppSettings:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetDEBUG()Z
    .registers 1

    .line 0
    sget-boolean v0, Lcom/motorola/server/pm/AppSettingsInternal;->DEBUG:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/motorola/server/pm/AppSettingsInternal;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 32
    const-class v0, Lcom/motorola/server/pm/AppSettingsInternal;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/pm/AppSettingsInternal;->TAG:Ljava/lang/String;

    .line 33
    sget-boolean v0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    sput-boolean v0, Lcom/motorola/server/pm/AppSettingsInternal;->DEBUG:Z

    return-void
.end method

.method public constructor <init>(Landroid/app/ActivityManagerInternal;)V
    .registers 4
    .param p1, "amInternal"    # Landroid/app/ActivityManagerInternal;

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    new-instance v0, Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;-><init>(Lcom/motorola/server/pm/AppSettingsInternal;Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence-IA;)V

    iput-object v0, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mMyPersistence:Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;

    .line 46
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mRetainSettingKeys:Ljava/util/List;

    .line 49
    iput-object p1, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mAmInternal:Landroid/app/ActivityManagerInternal;

    .line 50
    return-void
.end method

.method private removePackage(ILjava/lang/String;Z)V
    .registers 6
    .param p1, "userId"    # I
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "uninstall"    # Z

    .line 94
    const/4 v0, -0x1

    if-ne p1, v0, :cond_22

    .line 95
    iget-object v0, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mAppSettings:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 96
    .local v1, "user":I
    invoke-direct {p0, v1, p2, p3}, Lcom/motorola/server/pm/AppSettingsInternal;->removePackage2(ILjava/lang/String;Z)V

    .line 97
    .end local v1    # "user":I
    goto :goto_d

    :cond_21
    goto :goto_25

    .line 99
    :cond_22
    invoke-direct {p0, p1, p2, p3}, Lcom/motorola/server/pm/AppSettingsInternal;->removePackage2(ILjava/lang/String;Z)V

    .line 101
    :goto_25
    return-void
.end method

.method private removePackage2(ILjava/lang/String;Z)V
    .registers 11
    .param p1, "userId"    # I
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "uninstall"    # Z

    .line 104
    iget-object v0, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mAppSettings:Ljava/util/Map;

    monitor-enter v0

    .line 105
    :try_start_3
    iget-object v1, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mAppSettings:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    .line 106
    .local v1, "appSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    if-eqz v1, :cond_53

    .line 108
    if-nez p3, :cond_50

    .line 109
    invoke-interface {v1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    .line 110
    .local v2, "packageSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    if-eqz v2, :cond_4f

    .line 111
    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_23
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_46

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 112
    .local v4, "key":Ljava/lang/String;
    iget-object v5, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mRetainSettingKeys:Ljava/util/List;

    monitor-enter v5
    :try_end_32
    .catchall {:try_start_3 .. :try_end_32} :catchall_42

    .line 113
    :try_start_32
    invoke-direct {p0, v4}, Lcom/motorola/server/pm/AppSettingsInternal;->shouldRetainSetting(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3c

    monitor-exit v5

    goto :goto_23

    .line 114
    :catchall_3a
    move-exception v3

    goto :goto_44

    :cond_3c
    monitor-exit v5
    :try_end_3d
    .catchall {:try_start_32 .. :try_end_3d} :catchall_3a

    .line 115
    :try_start_3d
    invoke-interface {v2, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_40
    .catchall {:try_start_3d .. :try_end_40} :catchall_42

    .line 116
    nop

    .end local v4    # "key":Ljava/lang/String;
    goto :goto_23

    .line 126
    .end local v1    # "appSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    .end local v2    # "packageSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :catchall_42
    move-exception v1

    goto :goto_5a

    .line 114
    .restart local v1    # "appSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    .restart local v2    # "packageSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v4    # "key":Ljava/lang/String;
    :goto_44
    :try_start_44
    monitor-exit v5
    :try_end_45
    .catchall {:try_start_44 .. :try_end_45} :catchall_3a

    .end local p0    # "this":Lcom/motorola/server/pm/AppSettingsInternal;
    .end local p1    # "userId":I
    .end local p2    # "packageName":Ljava/lang/String;
    .end local p3    # "uninstall":Z
    :try_start_45
    throw v3

    .line 117
    .end local v4    # "key":Ljava/lang/String;
    .restart local p0    # "this":Lcom/motorola/server/pm/AppSettingsInternal;
    .restart local p1    # "userId":I
    .restart local p2    # "packageName":Ljava/lang/String;
    .restart local p3    # "uninstall":Z
    :cond_46
    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4f

    .line 118
    invoke-interface {v1, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    .end local v2    # "packageSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :cond_4f
    goto :goto_53

    .line 122
    :cond_50
    invoke-interface {v1, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    .end local v1    # "appSettings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    :cond_53
    :goto_53
    monitor-exit v0
    :try_end_54
    .catchall {:try_start_45 .. :try_end_54} :catchall_42

    .line 127
    iget-object v0, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mMyPersistence:Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;

    invoke-virtual {v0, p1}, Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;->writeSettingsForUserAsync(I)V

    .line 128
    return-void

    .line 126
    :goto_5a
    :try_start_5a
    monitor-exit v0
    :try_end_5b
    .catchall {:try_start_5a .. :try_end_5b} :catchall_42

    throw v1
.end method

.method private shouldRetainSetting(Ljava/lang/String;)Z
    .registers 3
    .param p1, "key"    # Ljava/lang/String;

    .line 423
    iget-object v0, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mRetainSettingKeys:Ljava/util/List;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mRetainSettingKeys:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method


# virtual methods
.method public delete(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "key"    # Ljava/lang/String;

    .line 219
    iget-object v0, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mAmInternal:Landroid/app/ActivityManagerInternal;

    invoke-virtual {v0}, Landroid/app/ActivityManagerInternal;->getCurrentUserId()I

    move-result v0

    invoke-virtual {p0, p1, p2, v0}, Lcom/motorola/server/pm/AppSettingsInternal;->deleteForUser(Ljava/lang/String;Ljava/lang/String;I)V

    .line 220
    return-void
.end method

.method public deleteForUser(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 7
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "key"    # Ljava/lang/String;
    .param p3, "userId"    # I

    .line 226
    sget-boolean v0, Lcom/motorola/server/pm/AppSettingsInternal;->DEBUG:Z

    if-eqz v0, :cond_2a

    .line 227
    sget-object v0, Lcom/motorola/server/pm/AppSettingsInternal;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deleteForUser: packageName = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", key = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", userId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    :cond_2a
    iget-object v0, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mAppSettings:Ljava/util/Map;

    monitor-enter v0

    .line 231
    :try_start_2d
    iget-object v1, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mAppSettings:Ljava/util/Map;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    .line 232
    .local v1, "appSettingsForUser":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    if-eqz v1, :cond_49

    .line 233
    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    .line 234
    .local v2, "appSettingsForPackage":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    if-eqz v2, :cond_49

    .line 235
    invoke-interface {v2, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_49

    .line 238
    .end local v1    # "appSettingsForUser":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    .end local v2    # "appSettingsForPackage":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :catchall_47
    move-exception v1

    goto :goto_50

    :cond_49
    :goto_49
    monitor-exit v0
    :try_end_4a
    .catchall {:try_start_2d .. :try_end_4a} :catchall_47

    .line 239
    iget-object v0, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mMyPersistence:Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;

    invoke-virtual {v0, p3}, Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;->writeSettingsForUserAsync(I)V

    .line 240
    return-void

    .line 238
    :goto_50
    :try_start_50
    monitor-exit v0
    :try_end_51
    .catchall {:try_start_50 .. :try_end_51} :catchall_47

    throw v1
.end method

.method public deleteForUser(Ljava/lang/String;Ljava/util/List;I)V
    .registers 9
    .param p1, "key"    # Ljava/lang/String;
    .param p2    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/motorola/server/pm/AppSettingsInternal$Entity;",
            ">;I)V"
        }
    .end annotation

    .line 243
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Lcom/motorola/server/pm/AppSettingsInternal$Entity;>;"
    sget-boolean v0, Lcom/motorola/server/pm/AppSettingsInternal;->DEBUG:Z

    if-eqz v0, :cond_2a

    .line 244
    sget-object v0, Lcom/motorola/server/pm/AppSettingsInternal;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "deleteForUser: list = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", key = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", userId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 247
    :cond_2a
    iget-object v0, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mAppSettings:Ljava/util/Map;

    monitor-enter v0

    .line 248
    :try_start_2d
    iget-object v1, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mAppSettings:Ljava/util/Map;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    .line 249
    .local v1, "appSettingsForUser":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    if-eqz v1, :cond_5c

    .line 250
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/motorola/server/pm/AppSettingsInternal$Entity;

    .line 251
    .local v3, "entity":Lcom/motorola/server/pm/AppSettingsInternal$Entity;
    iget-object v4, v3, Lcom/motorola/server/pm/AppSettingsInternal$Entity;->pkgName:Ljava/lang/String;

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    .line 252
    .local v4, "appSettingsForPackage":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    if-eqz v4, :cond_5b

    .line 253
    invoke-interface {v4, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5b

    .line 257
    .end local v1    # "appSettingsForUser":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    .end local v3    # "entity":Lcom/motorola/server/pm/AppSettingsInternal$Entity;
    .end local v4    # "appSettingsForPackage":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :catchall_59
    move-exception v1

    goto :goto_63

    .line 255
    .restart local v1    # "appSettingsForUser":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    :cond_5b
    :goto_5b
    goto :goto_3f

    .line 257
    .end local v1    # "appSettingsForUser":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    :cond_5c
    monitor-exit v0
    :try_end_5d
    .catchall {:try_start_2d .. :try_end_5d} :catchall_59

    .line 258
    iget-object v0, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mMyPersistence:Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;

    invoke-virtual {v0, p3}, Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;->writeSettingsForUserAsync(I)V

    .line 259
    return-void

    .line 257
    :goto_63
    :try_start_63
    monitor-exit v0
    :try_end_64
    .catchall {:try_start_63 .. :try_end_64} :catchall_59

    throw v1
.end method

.method public get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "key"    # Ljava/lang/String;

    .line 134
    iget-object v0, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mAmInternal:Landroid/app/ActivityManagerInternal;

    invoke-virtual {v0}, Landroid/app/ActivityManagerInternal;->getCurrentUserId()I

    move-result v0

    invoke-virtual {p0, p1, p2, v0}, Lcom/motorola/server/pm/AppSettingsInternal;->getForUser(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCurrentUserId()I
    .registers 2

    .line 299
    iget-object v0, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mAmInternal:Landroid/app/ActivityManagerInternal;

    invoke-virtual {v0}, Landroid/app/ActivityManagerInternal;->getCurrentUserId()I

    move-result v0

    return v0
.end method

.method public getEntitiesForUser(Ljava/lang/String;)Ljava/util/List;
    .registers 3
    .param p1, "key"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/motorola/server/pm/AppSettingsInternal$Entity;",
            ">;"
        }
    .end annotation

    .line 295
    iget-object v0, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mAmInternal:Landroid/app/ActivityManagerInternal;

    invoke-virtual {v0}, Landroid/app/ActivityManagerInternal;->getCurrentUserId()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/motorola/server/pm/AppSettingsInternal;->getEntitiesForUser(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getEntitiesForUser(Ljava/lang/String;I)Ljava/util/List;
    .registers 12
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List<",
            "Lcom/motorola/server/pm/AppSettingsInternal$Entity;",
            ">;"
        }
    .end annotation

    .line 306
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 308
    .local v0, "entities":Ljava/util/List;, "Ljava/util/List<Lcom/motorola/server/pm/AppSettingsInternal$Entity;>;"
    iget-object v1, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mAppSettings:Ljava/util/Map;

    monitor-enter v1

    .line 309
    :try_start_8
    iget-object v2, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mAppSettings:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    .line 310
    .local v2, "appSettingsForUser":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    if-eqz v2, :cond_4e

    .line 312
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 313
    .local v4, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 314
    .local v5, "packageName":Ljava/lang/String;
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map;

    .line 315
    .local v6, "settings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v6, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4d

    .line 316
    new-instance v7, Lcom/motorola/server/pm/AppSettingsInternal$Entity;

    invoke-interface {v6, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-direct {v7, v5, v8}, Lcom/motorola/server/pm/AppSettingsInternal$Entity;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4d

    .line 320
    .end local v2    # "appSettingsForUser":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    .end local v4    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    .end local v5    # "packageName":Ljava/lang/String;
    .end local v6    # "settings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :catchall_4b
    move-exception v2

    goto :goto_50

    .line 318
    .restart local v2    # "appSettingsForUser":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    :cond_4d
    :goto_4d
    goto :goto_1e

    .line 320
    .end local v2    # "appSettingsForUser":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    :cond_4e
    monitor-exit v1

    .line 322
    return-object v0

    .line 320
    :goto_50
    monitor-exit v1
    :try_end_51
    .catchall {:try_start_8 .. :try_end_51} :catchall_4b

    throw v2
.end method

.method public getForUser(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    .registers 8
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "key"    # Ljava/lang/String;
    .param p3, "userId"    # I

    .line 141
    iget-object v0, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mAppSettings:Ljava/util/Map;

    monitor-enter v0

    .line 142
    :try_start_3
    iget-object v1, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mAppSettings:Ljava/util/Map;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    .line 143
    .local v1, "appSettingsForUser":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    if-eqz v1, :cond_23

    .line 144
    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    .line 145
    .local v2, "appSettingsForPackage":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    if-eqz v2, :cond_23

    .line 146
    invoke-interface {v2, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    monitor-exit v0

    return-object v3

    .line 149
    .end local v1    # "appSettingsForUser":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    .end local v2    # "appSettingsForPackage":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :catchall_21
    move-exception v1

    goto :goto_26

    :cond_23
    monitor-exit v0

    .line 150
    const/4 v0, 0x0

    return-object v0

    .line 149
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_21

    throw v1
.end method

.method public getPackages(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .registers 4
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 265
    iget-object v0, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mAmInternal:Landroid/app/ActivityManagerInternal;

    invoke-virtual {v0}, Landroid/app/ActivityManagerInternal;->getCurrentUserId()I

    move-result v0

    invoke-virtual {p0, p1, p2, v0}, Lcom/motorola/server/pm/AppSettingsInternal;->getPackagesForUser(Ljava/lang/String;Ljava/lang/String;I)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getPackagesForUser(Ljava/lang/String;Ljava/lang/String;I)Ljava/util/List;
    .registers 12
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;
    .param p3, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 272
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 274
    .local v0, "packages":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    iget-object v1, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mAppSettings:Ljava/util/Map;

    monitor-enter v1

    .line 275
    :try_start_8
    iget-object v2, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mAppSettings:Ljava/util/Map;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    .line 276
    .local v2, "appSettingsForUser":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    if-eqz v2, :cond_49

    .line 278
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_49

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 279
    .local v4, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 280
    .local v5, "packageName":Ljava/lang/String;
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map;

    .line 281
    .local v6, "settings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    if-eqz v6, :cond_48

    invoke-interface {v6, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {p2, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_48

    .line 282
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_48

    .line 286
    .end local v2    # "appSettingsForUser":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    .end local v4    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    .end local v5    # "packageName":Ljava/lang/String;
    .end local v6    # "settings":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    :catchall_46
    move-exception v2

    goto :goto_4b

    .line 284
    .restart local v2    # "appSettingsForUser":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    :cond_48
    :goto_48
    goto :goto_1e

    .line 286
    .end local v2    # "appSettingsForUser":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    :cond_49
    monitor-exit v1

    .line 288
    return-object v0

    .line 286
    :goto_4b
    monitor-exit v1
    :try_end_4c
    .catchall {:try_start_8 .. :try_end_4c} :catchall_46

    throw v2
.end method

.method public loadAll([I)V
    .registers 5
    .param p1, "userIds"    # [I

    .line 56
    sget-boolean v0, Lcom/motorola/server/pm/AppSettingsInternal;->DEBUG:Z

    if-eqz v0, :cond_1e

    sget-object v0, Lcom/motorola/server/pm/AppSettingsInternal;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "loadAll: userIds = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    :cond_1e
    iget-object v0, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mMyPersistence:Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;

    invoke-virtual {v0, p1}, Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;->readSettingsForUserSync([I)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mAppSettings:Ljava/util/Map;

    .line 58
    return-void
.end method

.method public onPackageDataRemoved(ILjava/lang/String;)V
    .registers 6
    .param p1, "userId"    # I
    .param p2, "packageName"    # Ljava/lang/String;

    .line 87
    sget-boolean v0, Lcom/motorola/server/pm/AppSettingsInternal;->DEBUG:Z

    if-eqz v0, :cond_22

    .line 88
    sget-object v0, Lcom/motorola/server/pm/AppSettingsInternal;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onPackageDataRemoved: userId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", packageName = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    :cond_22
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/motorola/server/pm/AppSettingsInternal;->removePackage(ILjava/lang/String;Z)V

    .line 91
    return-void
.end method

.method public onPackageRemoved(ILjava/lang/String;)V
    .registers 6
    .param p1, "userId"    # I
    .param p2, "packageName"    # Ljava/lang/String;

    .line 77
    sget-boolean v0, Lcom/motorola/server/pm/AppSettingsInternal;->DEBUG:Z

    if-eqz v0, :cond_22

    .line 78
    sget-object v0, Lcom/motorola/server/pm/AppSettingsInternal;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onPackageRemoved: userId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", packageName = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    :cond_22
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Lcom/motorola/server/pm/AppSettingsInternal;->removePackage(ILjava/lang/String;Z)V

    .line 81
    return-void
.end method

.method public onUserRemoved(I)V
    .registers 5
    .param p1, "userId"    # I

    .line 64
    sget-boolean v0, Lcom/motorola/server/pm/AppSettingsInternal;->DEBUG:Z

    if-eqz v0, :cond_1a

    .line 65
    sget-object v0, Lcom/motorola/server/pm/AppSettingsInternal;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onUserRemoved: userId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    :cond_1a
    iget-object v0, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mAppSettings:Ljava/util/Map;

    monitor-enter v0

    .line 68
    :try_start_1d
    iget-object v1, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mAppSettings:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_1d .. :try_end_27} :catchall_2d

    .line 70
    iget-object v0, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mMyPersistence:Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;

    invoke-static {v0, p1}, Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;->-$$Nest$monUserRemoved(Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;I)V

    .line 71
    return-void

    .line 69
    :catchall_2d
    move-exception v1

    :try_start_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_2e .. :try_end_2f} :catchall_2d

    throw v1
.end method

.method public retainSettingKeys(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 412
    .local p1, "keys":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    if-nez p1, :cond_3

    return-void

    .line 413
    :cond_3
    iget-object v0, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mRetainSettingKeys:Ljava/util/List;

    monitor-enter v0

    .line 414
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_7
    :try_start_7
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_26

    .line 415
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 416
    .local v2, "key":Ljava/lang/String;
    iget-object v3, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mRetainSettingKeys:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1c

    goto :goto_21

    .line 417
    :cond_1c
    iget-object v3, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mRetainSettingKeys:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 414
    .end local v2    # "key":Ljava/lang/String;
    :goto_21
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 419
    .end local v1    # "i":I
    :catchall_24
    move-exception v1

    goto :goto_29

    .line 414
    .restart local v1    # "i":I
    :cond_26
    nop

    .line 419
    .end local v1    # "i":I
    monitor-exit v0

    .line 420
    return-void

    .line 419
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_7 .. :try_end_2a} :catchall_24

    throw v1
.end method

.method public set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "key"    # Ljava/lang/String;
    .param p3, "value"    # Ljava/lang/String;

    .line 157
    iget-object v0, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mAmInternal:Landroid/app/ActivityManagerInternal;

    invoke-virtual {v0}, Landroid/app/ActivityManagerInternal;->getCurrentUserId()I

    move-result v0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/motorola/server/pm/AppSettingsInternal;->setForUser(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 158
    return-void
.end method

.method public set(Ljava/lang/String;Ljava/util/List;)V
    .registers 4
    .param p1, "key"    # Ljava/lang/String;
    .param p2    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/motorola/server/pm/AppSettingsInternal$Entity;",
            ">;)V"
        }
    .end annotation

    .line 186
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Lcom/motorola/server/pm/AppSettingsInternal$Entity;>;"
    iget-object v0, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mAmInternal:Landroid/app/ActivityManagerInternal;

    invoke-virtual {v0}, Landroid/app/ActivityManagerInternal;->getCurrentUserId()I

    move-result v0

    invoke-virtual {p0, p1, p2, v0}, Lcom/motorola/server/pm/AppSettingsInternal;->setForUser(Ljava/lang/String;Ljava/util/List;I)V

    .line 187
    return-void
.end method

.method public setForUser(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 9
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "key"    # Ljava/lang/String;
    .param p3, "value"    # Ljava/lang/String;
    .param p4, "userId"    # I

    .line 164
    sget-boolean v0, Lcom/motorola/server/pm/AppSettingsInternal;->DEBUG:Z

    if-eqz v0, :cond_32

    .line 165
    sget-object v0, Lcom/motorola/server/pm/AppSettingsInternal;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setForUser: packageName = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", key = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", value = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", userId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    :cond_32
    iget-object v0, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mAppSettings:Ljava/util/Map;

    monitor-enter v0

    .line 169
    :try_start_35
    iget-object v1, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mAppSettings:Ljava/util/Map;

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_52

    .line 170
    iget-object v1, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mAppSettings:Ljava/util/Map;

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_52

    .line 178
    :catchall_50
    move-exception v1

    goto :goto_7d

    .line 172
    :cond_52
    :goto_52
    iget-object v1, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mAppSettings:Ljava/util/Map;

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    .line 173
    .local v1, "appSettingsForUser":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6c

    .line 174
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    invoke-interface {v1, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 176
    :cond_6c
    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    .line 177
    .local v2, "appSettingsForPackage":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v2, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 178
    nop

    .end local v1    # "appSettingsForUser":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    .end local v2    # "appSettingsForPackage":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    monitor-exit v0
    :try_end_77
    .catchall {:try_start_35 .. :try_end_77} :catchall_50

    .line 179
    iget-object v0, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mMyPersistence:Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;

    invoke-virtual {v0, p4}, Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;->writeSettingsForUserAsync(I)V

    .line 180
    return-void

    .line 178
    :goto_7d
    :try_start_7d
    monitor-exit v0
    :try_end_7e
    .catchall {:try_start_7d .. :try_end_7e} :catchall_50

    throw v1
.end method

.method public setForUser(Ljava/lang/String;Ljava/util/List;I)V
    .registers 11
    .param p1, "key"    # Ljava/lang/String;
    .param p2    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/motorola/server/pm/AppSettingsInternal$Entity;",
            ">;I)V"
        }
    .end annotation

    .line 193
    .local p2, "list":Ljava/util/List;, "Ljava/util/List<Lcom/motorola/server/pm/AppSettingsInternal$Entity;>;"
    sget-boolean v0, Lcom/motorola/server/pm/AppSettingsInternal;->DEBUG:Z

    if-eqz v0, :cond_2a

    .line 194
    sget-object v0, Lcom/motorola/server/pm/AppSettingsInternal;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setForUser: key = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", list = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", userId = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    :cond_2a
    iget-object v0, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mAppSettings:Ljava/util/Map;

    monitor-enter v0

    .line 198
    :try_start_2d
    iget-object v1, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mAppSettings:Ljava/util/Map;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4a

    .line 199
    iget-object v1, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mAppSettings:Ljava/util/Map;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4a

    .line 211
    :catchall_48
    move-exception v1

    goto :goto_8a

    .line 201
    :cond_4a
    :goto_4a
    iget-object v1, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mAppSettings:Ljava/util/Map;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    .line 202
    .local v1, "appSettingsForUser":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_57
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_82

    .line 203
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/motorola/server/pm/AppSettingsInternal$Entity;

    .line 204
    .local v3, "entity":Lcom/motorola/server/pm/AppSettingsInternal$Entity;
    iget-object v4, v3, Lcom/motorola/server/pm/AppSettingsInternal$Entity;->pkgName:Ljava/lang/String;

    .line 205
    .local v4, "pkgName":Ljava/lang/String;
    invoke-interface {v1, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_73

    .line 206
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    invoke-interface {v1, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 208
    :cond_73
    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map;

    .line 209
    .local v5, "appSettingsForPackage":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v6, v3, Lcom/motorola/server/pm/AppSettingsInternal$Entity;->value:Ljava/lang/String;

    invoke-interface {v5, p1, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 202
    nop

    .end local v3    # "entity":Lcom/motorola/server/pm/AppSettingsInternal$Entity;
    .end local v4    # "pkgName":Ljava/lang/String;
    .end local v5    # "appSettingsForPackage":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    add-int/lit8 v2, v2, 0x1

    goto :goto_57

    :cond_82
    nop

    .line 211
    .end local v1    # "appSettingsForUser":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;>;"
    .end local v2    # "i":I
    monitor-exit v0
    :try_end_84
    .catchall {:try_start_2d .. :try_end_84} :catchall_48

    .line 212
    iget-object v0, p0, Lcom/motorola/server/pm/AppSettingsInternal;->mMyPersistence:Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;

    invoke-virtual {v0, p3}, Lcom/motorola/server/pm/AppSettingsInternal$MyPersistence;->writeSettingsForUserAsync(I)V

    .line 213
    return-void

    .line 211
    :goto_8a
    :try_start_8a
    monitor-exit v0
    :try_end_8b
    .catchall {:try_start_8a .. :try_end_8b} :catchall_48

    throw v1
.end method
