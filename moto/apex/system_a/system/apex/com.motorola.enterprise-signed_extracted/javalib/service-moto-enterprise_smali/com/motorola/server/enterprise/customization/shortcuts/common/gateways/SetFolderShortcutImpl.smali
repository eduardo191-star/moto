.class public Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;
.super Ljava/lang/Object;
.source "SetFolderShortcutImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetFolderShortcut;


# instance fields
.field private final mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

.field private final mPackageManager:Landroid/content/pm/PackageManager;

.field private final mShortcutUtils:Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Landroid/content/pm/PackageManager;)V
    .registers 5

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    .line 40
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 41
    iput-object p3, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 42
    new-instance p3, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;

    invoke-direct {p3, p1, p2}, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;)V

    iput-object p3, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->mShortcutUtils:Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;

    return-void
.end method

.method private deleteShortcutsIfAlreadyExists([Landroid/os/Bundle;)V
    .registers 8

    .line 164
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 169
    :cond_7
    :try_start_7
    array-length v0, p1

    const/4 v1, 0x0

    :goto_9
    if-ge v1, v0, :cond_49

    aget-object v2, p1, v1

    .line 170
    const-string v3, "package_name"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 171
    const-string v4, "selected_context"

    invoke-virtual {v2, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 172
    iget-object v4, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->mShortcutUtils:Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;

    invoke-virtual {v4, v3, v2}, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;->getLaunchIntent(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v3

    if-eqz v3, :cond_3f

    .line 175
    iget-object v4, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->mShortcutUtils:Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;

    invoke-virtual {v4, v2}, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;->getLaunchProfileId(I)I

    move-result v2

    .line 176
    invoke-virtual {v3}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 177
    invoke-virtual {v3}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v3

    .line 178
    iget-object v5, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v5, v4, v3, v2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->deleteAppShortcut(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_3c} :catch_3d

    goto :goto_3f

    :catch_3d
    move-exception p0

    goto :goto_42

    :cond_3f
    :goto_3f
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 183
    :goto_42
    sget-object p1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v0, "deleteShortcutsIfAlreadyExists exception: "

    invoke-static {p1, v0, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_49
    return-void
.end method

.method private getInvalidCell()I
    .registers 2

    .line 188
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 192
    :cond_8
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getInvalidCell()I

    move-result p0

    return p0
.end method

.method private hasMotoDevicePolicyAdapterService()Z
    .registers 1

    .line 212
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result p0

    return p0
.end method

.method private isAppInstalled(Ljava/lang/String;I)Z
    .registers 6

    .line 201
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    const/4 v2, 0x0

    .line 203
    :try_start_5
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->mPackageManager:Landroid/content/pm/PackageManager;

    invoke-virtual {p0, p1, v2, p2}, Landroid/content/pm/PackageManager;->getApplicationInfoAsUser(Ljava/lang/String;II)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    iget-boolean p0, p0, Landroid/content/pm/ApplicationInfo;->enabled:Z
    :try_end_d
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_5 .. :try_end_d} :catch_16
    .catchall {:try_start_5 .. :try_end_d} :catchall_11

    .line 207
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :catchall_11
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 208
    throw p0

    .line 207
    :catch_16
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v2
.end method

.method private isFolderParamsValid([Landroid/os/Bundle;Z)Z
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 90
    const-string v2, "cellY"

    const-string v3, "cellX"

    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v4

    const/4 v6, 0x1

    .line 92
    :try_start_d
    iget-object v7, v0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v7}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getGridSize()Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;

    move-result-object v7

    invoke-virtual {v7}, Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;->getColumns()I

    move-result v7

    sub-int/2addr v7, v6

    .line 93
    iget-object v8, v0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v8}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getGridSize()Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;

    move-result-object v8

    invoke-virtual {v8}, Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;->getRows()I

    move-result v8

    sub-int/2addr v8, v6

    .line 95
    sget-object v9, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Screen: xMax = "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, " - yMax = "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    array-length v9, v1

    const/4 v11, 0x0

    :goto_43
    if-ge v11, v9, :cond_fe

    aget-object v12, v1, v11

    .line 98
    const-string v13, "title"

    invoke-virtual {v12, v13}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 99
    invoke-virtual/range {p0 .. p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->getDefaultCell()I

    move-result v14

    invoke-virtual {v12, v3, v14}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v14

    .line 100
    invoke-virtual/range {p0 .. p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->getDefaultCell()I

    move-result v15

    invoke-virtual {v12, v2, v15}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v15

    .line 101
    const-string v6, "screen"

    invoke-virtual/range {p0 .. p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->getDefaultScreen()I

    move-result v10

    invoke-virtual {v12, v6, v10}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v6

    .line 102
    const-string v10, "bundle_of_items"

    invoke-static {v12, v10}, Lcom/motorola/server/enterprise/utils/BundleUtils;->getBundleArrayFromBundle(Landroid/os/Bundle;Ljava/lang/String;)[Landroid/os/Bundle;

    move-result-object v10

    .line 104
    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_83

    .line 105
    const-string v1, "There is an empty title"

    invoke-direct {v0, v1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->logIfDebuggable(Ljava/lang/String;)V
    :try_end_78
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_78} :catch_80
    .catchall {:try_start_d .. :try_end_78} :catchall_7d

    .line 138
    :goto_78
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 v0, 0x0

    return v0

    :catchall_7d
    move-exception v0

    goto/16 :goto_10c

    :catch_80
    move-exception v0

    goto/16 :goto_103

    .line 109
    :cond_83
    :try_start_83
    invoke-virtual {v12, v3}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v13

    const/16 v16, 0x1

    xor-int/lit8 v13, v13, 0x1

    .line 110
    invoke-virtual {v12, v2}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v12

    xor-int/lit8 v12, v12, 0x1

    xor-int/2addr v12, v13

    if-eqz v12, :cond_9c

    .line 111
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "There is a position X or Y missing"

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_78

    :cond_9c
    if-ltz v14, :cond_e8

    if-le v14, v7, :cond_a1

    goto :goto_e8

    :cond_a1
    if-ltz v15, :cond_d3

    if-le v15, v8, :cond_a6

    goto :goto_d3

    :cond_a6
    if-ltz v6, :cond_ab

    const/4 v12, 0x1

    if-le v6, v12, :cond_c2

    :cond_ab
    if-nez p2, :cond_c2

    .line 126
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "There is an invalid screen value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->logIfDebuggable(Ljava/lang/String;)V

    goto :goto_78

    .line 130
    :cond_c2
    invoke-direct {v0, v10}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->isItemsValid([Landroid/os/Bundle;)Z

    move-result v6

    if-nez v6, :cond_ce

    .line 131
    const-string v1, "There are invalid items"

    invoke-direct {v0, v1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->logIfDebuggable(Ljava/lang/String;)V

    goto :goto_78

    :cond_ce
    add-int/lit8 v11, v11, 0x1

    const/4 v6, 0x1

    goto/16 :goto_43

    .line 121
    :cond_d3
    :goto_d3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "There is an invalid position Y value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->logIfDebuggable(Ljava/lang/String;)V

    goto :goto_78

    .line 116
    :cond_e8
    :goto_e8
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "There is an invalid position X value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->logIfDebuggable(Ljava/lang/String;)V
    :try_end_fc
    .catch Ljava/lang/Exception; {:try_start_83 .. :try_end_fc} :catch_80
    .catchall {:try_start_83 .. :try_end_fc} :catchall_7d

    goto/16 :goto_78

    .line 138
    :cond_fe
    :goto_fe
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    const/4 v1, 0x1

    goto :goto_10b

    .line 136
    :goto_103
    :try_start_103
    sget-object v1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "isFolderParamsValid exception: "

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_10a
    .catchall {:try_start_103 .. :try_end_10a} :catchall_7d

    goto :goto_fe

    :goto_10b
    return v1

    .line 138
    :goto_10c
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 139
    throw v0
.end method

.method private isItemsValid([Landroid/os/Bundle;)Z
    .registers 9

    const/4 v0, 0x0

    .line 147
    :try_start_1
    array-length v1, p1

    move v2, v0

    move v3, v2

    :goto_4
    const/4 v4, 0x2

    if-ge v2, v1, :cond_37

    aget-object v5, p1, v2

    .line 148
    const-string v6, "selected_context"

    invoke-virtual {v5, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v5

    .line 149
    iget-object v6, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v6}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isCope()Z

    move-result v6

    if-eqz v6, :cond_32

    if-ltz v5, :cond_1b

    if-le v5, v4, :cond_32

    .line 151
    :cond_1b
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "There is a invalid context value: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->logIfDebuggable(Ljava/lang/String;)V
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_2f} :catch_30

    return v0

    :catch_30
    move-exception p0

    goto :goto_3b

    :cond_32
    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_37
    if-lt v3, v4, :cond_3a

    const/4 v0, 0x1

    :cond_3a
    return v0

    .line 157
    :goto_3b
    sget-object p1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "isItemsValid exception: "

    invoke-static {p1, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method private logIfDebuggable(Ljava/lang/String;)V
    .registers 2

    .line 196
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_9

    .line 197
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method


# virtual methods
.method public createFolder(Ljava/lang/String;III[Landroid/os/Bundle;Z)V
    .registers 16

    .line 74
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Create folder - title: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    invoke-virtual {p0, p5}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->parseBundleOfItemsToString([Landroid/os/Bundle;)Ljava/lang/String;

    move-result-object v7

    .line 77
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 79
    :try_start_1e
    invoke-direct {p0, p5}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->deleteShortcutsIfAlreadyExists([Landroid/os/Bundle;)V

    .line 80
    iget-object v2, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-object v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move v8, p6

    invoke-virtual/range {v2 .. v8}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->createFolder(Ljava/lang/String;IIILjava/lang/String;Z)V
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_2b} :catch_31
    .catchall {:try_start_1e .. :try_end_2b} :catchall_2f

    .line 85
    :goto_2b
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_3a

    :catchall_2f
    move-exception p0

    goto :goto_3b

    :catch_31
    move-exception p0

    .line 83
    :try_start_32
    sget-object p1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string p2, "createFolder exception: "

    invoke-static {p1, p2, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_39
    .catchall {:try_start_32 .. :try_end_39} :catchall_2f

    goto :goto_2b

    :goto_3a
    return-void

    .line 85
    :goto_3b
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 86
    throw p0
.end method

.method public execute([Landroid/os/Bundle;Z)Z
    .registers 13

    .line 47
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 51
    :cond_8
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->isFolderParamsValid([Landroid/os/Bundle;Z)Z

    move-result p2

    if-nez p2, :cond_14

    .line 52
    const-string p1, "!isFolderParamsValid"

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->logIfDebuggable(Ljava/lang/String;)V

    return v1

    .line 56
    :cond_14
    array-length p2, p1

    :goto_15
    if-ge v1, p2, :cond_65

    aget-object v0, p1, v1

    .line 57
    const-string v2, "title"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 58
    const-string v2, "cellX"

    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->getInvalidCell()I

    move-result v3

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    .line 59
    const-string v2, "cellY"

    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->getInvalidCell()I

    move-result v3

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v6

    .line 60
    const-string v2, "screen"

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->getDefaultScreen()I

    move-result v3

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v7

    .line 61
    const-string v2, "bundle_of_items"

    invoke-static {v0, v2}, Lcom/motorola/server/enterprise/utils/BundleUtils;->getBundleArrayFromBundle(Landroid/os/Bundle;Ljava/lang/String;)[Landroid/os/Bundle;

    move-result-object v8

    .line 63
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->getInvalidCell()I

    move-result v0

    if-eq v5, v0, :cond_55

    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->getInvalidCell()I

    move-result v0

    if-eq v6, v0, :cond_55

    const/4 v9, 0x1

    move-object v3, p0

    .line 64
    invoke-virtual/range {v3 .. v9}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->createFolder(Ljava/lang/String;III[Landroid/os/Bundle;Z)V

    goto :goto_62

    .line 66
    :cond_55
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->getDefaultCell()I

    move-result v5

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->getDefaultCell()I

    move-result v6

    const/4 v9, 0x0

    move-object v3, p0

    invoke-virtual/range {v3 .. v9}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->createFolder(Ljava/lang/String;III[Landroid/os/Bundle;Z)V

    :goto_62
    add-int/lit8 v1, v1, 0x1

    goto :goto_15

    :cond_65
    const/4 p0, 0x1

    return p0
.end method

.method public getDefaultCell()I
    .registers 2

    .line 241
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 245
    :cond_8
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getDefaultCell()I

    move-result p0

    return p0
.end method

.method public getDefaultScreen()I
    .registers 2

    .line 250
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 254
    :cond_8
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getDefaultScreen()I

    move-result p0

    return p0
.end method

.method public parseBundleOfItemsToString([Landroid/os/Bundle;)Ljava/lang/String;
    .registers 10

    .line 217
    const-string v0, "package_name"

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 219
    :try_start_7
    array-length v2, p1

    const/4 v3, 0x0

    :goto_9
    if-ge v3, v2, :cond_69

    aget-object v4, p1, v3

    .line 220
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 221
    invoke-virtual {v4, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 222
    const-string v7, "selected_context"

    invoke-virtual {v4, v7}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 223
    iget-object v7, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->mShortcutUtils:Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;

    invoke-virtual {v7, v4}, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;->getLaunchProfileId(I)I

    move-result v4

    .line 225
    invoke-direct {p0, v6, v4}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->isAppInstalled(Ljava/lang/String;I)Z

    move-result v7

    if-eqz v7, :cond_36

    .line 226
    invoke-virtual {v5, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 227
    const-string v6, "profileId"

    invoke-virtual {v5, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 228
    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_52

    :catch_34
    move-exception p1

    goto :goto_55

    .line 230
    :cond_36
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Package not found: "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "user: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->logIfDebuggable(Ljava/lang/String;)V
    :try_end_52
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_52} :catch_34

    :goto_52
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    .line 234
    :goto_55
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "parseBundleOfItemsToString exception: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;->logIfDebuggable(Ljava/lang/String;)V

    .line 236
    :cond_69
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
