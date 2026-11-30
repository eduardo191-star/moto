.class public Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;
.super Ljava/lang/Object;
.source "SetBookmarkShortcutImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetBookmarkShortcut;


# instance fields
.field private final mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

.field private final mShortcutUtils:Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;)V
    .registers 4

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    .line 33
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 34
    new-instance v0, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;

    invoke-direct {v0, p1, p2}, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->mShortcutUtils:Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;

    return-void
.end method

.method private createShortcut(Ljava/lang/String;Ljava/lang/String;IIIIZ)V
    .registers 18

    move-object v0, p0

    .line 67
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->hasMotoDevicePolicyAdapterService()Z

    move-result v1

    if-nez v1, :cond_8

    return-void

    .line 72
    :cond_8
    :try_start_8
    iget-object v1, v0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->mShortcutUtils:Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;

    move/from16 v2, p6

    invoke-virtual {v1, v2}, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;->getLaunchProfileId(I)I

    move-result v9

    .line 73
    iget-object v1, v0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-object v3, p1

    invoke-virtual {v1, p1, v9}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->deleteBookmarkShortcut(Ljava/lang/String;I)V

    .line 74
    iget-object v2, v0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    move/from16 v8, p7

    invoke-virtual/range {v2 .. v9}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->createBookmarkShortcut(Ljava/lang/String;Ljava/lang/String;IIIZI)V
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_22} :catch_23

    goto :goto_2b

    :catch_23
    move-exception v0

    .line 77
    sget-object v1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "BookmarkShortcut exception: "

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_2b
    return-void
.end method

.method private createShortcutsWithoutPosition(Ljava/util/List;)V
    .registers 12

    .line 139
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Bundle;

    .line 140
    const-string v1, "url"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 141
    const-string v1, "title"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 142
    const-string v1, "screen"

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->getDefaultScreen()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v7

    .line 143
    const-string v1, "selected_context"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v8

    .line 144
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->getDefaultCell()I

    move-result v5

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->getDefaultCell()I

    move-result v6

    const/4 v9, 0x0

    move-object v2, p0

    invoke-direct/range {v2 .. v9}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->createShortcut(Ljava/lang/String;Ljava/lang/String;IIIIZ)V

    goto :goto_4

    :cond_3b
    return-void
.end method

.method private getInvalidCell()I
    .registers 2

    .line 150
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 154
    :cond_8
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getInvalidCell()I

    move-result p0

    return p0
.end method

.method private hasMotoDevicePolicyAdapterService()Z
    .registers 1

    .line 158
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result p0

    return p0
.end method

.method private isParamsValid([Landroid/os/Bundle;Z)Z
    .registers 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 82
    const-string v2, "cellY"

    const-string v3, "cellX"

    invoke-direct/range {p0 .. p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->hasMotoDevicePolicyAdapterService()Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_10

    return v5

    :cond_10
    const/4 v4, 0x1

    .line 87
    :try_start_11
    iget-object v6, v0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v6}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getGridSize()Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;

    move-result-object v6

    invoke-virtual {v6}, Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;->getColumns()I

    move-result v6

    sub-int/2addr v6, v4

    .line 88
    iget-object v7, v0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v7}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getGridSize()Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;

    move-result-object v7

    invoke-virtual {v7}, Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;->getRows()I

    move-result v7

    sub-int/2addr v7, v4

    .line 90
    sget-object v8, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Screen: xMax = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " - yMax = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 92
    array-length v8, v1

    move v9, v5

    :goto_47
    if-ge v9, v8, :cond_11d

    aget-object v10, v1, v9

    .line 93
    const-string v11, "url"

    invoke-virtual {v10, v11}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 94
    const-string v12, "title"

    invoke-virtual {v10, v12}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 95
    invoke-virtual/range {p0 .. p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->getDefaultCell()I

    move-result v13

    invoke-virtual {v10, v3, v13}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v13

    .line 96
    invoke-virtual/range {p0 .. p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->getDefaultCell()I

    move-result v14

    invoke-virtual {v10, v2, v14}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v14

    .line 97
    const-string v15, "screen"

    invoke-virtual/range {p0 .. p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->getDefaultScreen()I

    move-result v4

    invoke-virtual {v10, v15, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    .line 98
    const-string v15, "selected_context"

    invoke-virtual {v10, v15, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v15

    .line 101
    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_86

    .line 102
    const-string v1, "There is an empty url"

    invoke-direct {v0, v1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->logIfDebuggable(Ljava/lang/String;)V

    return v5

    :catch_83
    move-exception v0

    goto/16 :goto_11f

    .line 105
    :cond_86
    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_92

    .line 106
    const-string v1, "There is an empty title"

    invoke-direct {v0, v1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->logIfDebuggable(Ljava/lang/String;)V

    return v5

    .line 109
    :cond_92
    invoke-virtual {v10, v3}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v11

    const/4 v12, 0x1

    xor-int/2addr v11, v12

    .line 110
    invoke-virtual {v10, v2}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v10

    xor-int/2addr v10, v12

    xor-int/2addr v10, v11

    if-eqz v10, :cond_a6

    .line 111
    const-string v1, "There is a position X or Y missing"

    invoke-direct {v0, v1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->logIfDebuggable(Ljava/lang/String;)V

    return v5

    :cond_a6
    if-ltz v13, :cond_108

    if-le v13, v6, :cond_ab

    goto :goto_108

    :cond_ab
    if-ltz v14, :cond_f3

    if-le v14, v7, :cond_b0

    goto :goto_f3

    :cond_b0
    if-ltz v4, :cond_b5

    const/4 v10, 0x1

    if-le v4, v10, :cond_cc

    :cond_b5
    if-nez p2, :cond_cc

    .line 123
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "There is an invalid screen value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->logIfDebuggable(Ljava/lang/String;)V

    return v5

    .line 126
    :cond_cc
    iget-object v4, v0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v4}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isCope()Z

    move-result v4

    if-eqz v4, :cond_ee

    if-ltz v15, :cond_d9

    const/4 v4, 0x2

    if-le v15, v4, :cond_ee

    .line 128
    :cond_d9
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "There is an invalid context value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->logIfDebuggable(Ljava/lang/String;)V

    return v5

    :cond_ee
    add-int/lit8 v9, v9, 0x1

    const/4 v4, 0x1

    goto/16 :goto_47

    .line 119
    :cond_f3
    :goto_f3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "There is an invalid position Y value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->logIfDebuggable(Ljava/lang/String;)V

    return v5

    .line 115
    :cond_108
    :goto_108
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "There is an invalid position X value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->logIfDebuggable(Ljava/lang/String;)V
    :try_end_11c
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11c} :catch_83

    return v5

    :cond_11d
    move v1, v4

    goto :goto_129

    .line 133
    :goto_11f
    sget-object v1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x1

    :goto_129
    return v1
.end method

.method private logIfDebuggable(Ljava/lang/String;)V
    .registers 2

    .line 162
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_9

    .line 163
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method


# virtual methods
.method public execute([Landroid/os/Bundle;Z)Z
    .registers 16

    .line 40
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->isParamsValid([Landroid/os/Bundle;Z)Z

    move-result p2

    const/4 v0, 0x0

    if-nez p2, :cond_8

    return v0

    .line 44
    :cond_8
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 46
    array-length v1, p1

    move v2, v0

    :goto_f
    if-ge v2, v1, :cond_5b

    aget-object v3, p1, v2

    .line 47
    const-string v4, "url"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 48
    const-string v4, "title"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 49
    const-string v4, "cellX"

    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->getInvalidCell()I

    move-result v5

    invoke-virtual {v3, v4, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v8

    .line 50
    const-string v4, "cellY"

    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->getInvalidCell()I

    move-result v5

    invoke-virtual {v3, v4, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v9

    .line 51
    const-string v4, "screen"

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->getDefaultScreen()I

    move-result v5

    invoke-virtual {v3, v4, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v10

    .line 52
    const-string v4, "selected_context"

    invoke-virtual {v3, v4, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v11

    .line 55
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->getInvalidCell()I

    move-result v4

    if-ne v8, v4, :cond_53

    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->getInvalidCell()I

    move-result v4

    if-ne v9, v4, :cond_53

    .line 56
    invoke-interface {p2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_58

    :cond_53
    const/4 v12, 0x1

    move-object v5, p0

    .line 58
    invoke-direct/range {v5 .. v12}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->createShortcut(Ljava/lang/String;Ljava/lang/String;IIIIZ)V

    :goto_58
    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    .line 61
    :cond_5b
    invoke-direct {p0, p2}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->createShortcutsWithoutPosition(Ljava/util/List;)V

    const/4 p0, 0x1

    return p0
.end method

.method public getDefaultCell()I
    .registers 2

    .line 168
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 172
    :cond_8
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getDefaultCell()I

    move-result p0

    return p0
.end method

.method public getDefaultScreen()I
    .registers 2

    .line 177
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 181
    :cond_8
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetBookmarkShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getDefaultScreen()I

    move-result p0

    return p0
.end method
