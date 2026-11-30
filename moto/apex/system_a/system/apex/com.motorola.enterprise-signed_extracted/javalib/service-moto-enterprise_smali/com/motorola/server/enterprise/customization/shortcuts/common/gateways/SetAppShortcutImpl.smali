.class public Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;
.super Ljava/lang/Object;
.source "SetAppShortcutImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetAppShortcut;


# instance fields
.field private final mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

.field private final mShortcutUtils:Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;)V
    .registers 4

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    .line 35
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 36
    new-instance v0, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;

    invoke-direct {v0, p1, p2}, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->mShortcutUtils:Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;

    return-void
.end method

.method private createShortcut(Ljava/lang/String;IIIZIZ)V
    .registers 16

    .line 80
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->hasMotoDevicePolicyAdapterService()Z

    move-result v3

    if-nez v3, :cond_7

    return-void

    .line 85
    :cond_7
    :try_start_7
    iget-object v3, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->mShortcutUtils:Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;

    invoke-virtual {v3, p1, p6}, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;->getLaunchIntent(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v3

    if-eqz v3, :cond_26

    .line 87
    iget-object v4, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->mShortcutUtils:Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;

    invoke-virtual {v4, p6}, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;->getLaunchProfileId(I)I

    move-result v7

    .line 88
    invoke-direct {p0, v3, v7}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->deleteShortcutIfAlreadyExists(Landroid/content/Intent;I)V

    .line 89
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p7

    invoke-virtual/range {v0 .. v7}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->createAppShortcut(Ljava/lang/String;IIIZZI)V

    goto :goto_42

    :catch_24
    move-exception v0

    goto :goto_3b

    .line 92
    :cond_26
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "AppShortcut: No app with this package name installed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->logIfDebuggable(Ljava/lang/String;)V
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_3a} :catch_24

    goto :goto_42

    .line 96
    :goto_3b
    sget-object v1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "AppShortcut exception: "

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_42
    return-void
.end method

.method private createShortcutsWithoutPosition(Ljava/util/List;)V
    .registers 12

    .line 175
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_36

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Bundle;

    .line 176
    const-string v1, "package_name"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 177
    const-string v1, "screen"

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->getDefaultScreen()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v6

    .line 178
    const-string v1, "selected_context"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v8

    .line 180
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->getDefaultCell()I

    move-result v4

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->getDefaultCell()I

    move-result v5

    const/4 v7, 0x0

    const/4 v9, 0x0

    move-object v2, p0

    invoke-direct/range {v2 .. v9}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->createShortcut(Ljava/lang/String;IIIZIZ)V

    goto :goto_4

    :cond_36
    return-void
.end method

.method private deleteShortcutIfAlreadyExists(Landroid/content/Intent;I)V
    .registers 4

    .line 101
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 105
    :cond_7
    invoke-virtual {p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 106
    invoke-virtual {p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object p1

    .line 107
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0, v0, p1, p2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->deleteAppShortcut(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method private getInvalidCell()I
    .registers 2

    .line 186
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 190
    :cond_8
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getInvalidCell()I

    move-result p0

    return p0
.end method

.method private hasMotoDevicePolicyAdapterService()Z
    .registers 1

    .line 194
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result p0

    return p0
.end method

.method private isParamsValid([Landroid/os/Bundle;Z)Z
    .registers 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 111
    const-string v2, "cellY"

    const-string v3, "cellX"

    invoke-direct/range {p0 .. p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->hasMotoDevicePolicyAdapterService()Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_10

    return v5

    :cond_10
    const/4 v4, 0x1

    .line 116
    :try_start_11
    iget-object v6, v0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v6}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getGridSize()Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;

    move-result-object v6

    invoke-virtual {v6}, Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;->getColumns()I

    move-result v6

    sub-int/2addr v6, v4

    .line 117
    iget-object v7, v0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v7}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getGridSize()Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;

    move-result-object v7

    invoke-virtual {v7}, Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;->getRows()I

    move-result v7

    sub-int/2addr v7, v4

    .line 119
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

    .line 121
    array-length v8, v1

    move v9, v5

    :goto_47
    if-ge v9, v8, :cond_146

    aget-object v10, v1, v9

    .line 122
    const-string v11, "package_name"

    invoke-virtual {v10, v11}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 123
    invoke-virtual/range {p0 .. p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->getDefaultCell()I

    move-result v12

    invoke-virtual {v10, v3, v12}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v12

    .line 124
    invoke-virtual/range {p0 .. p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->getDefaultCell()I

    move-result v13

    invoke-virtual {v10, v2, v13}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v13

    .line 125
    const-string v14, "screen"

    invoke-virtual/range {p0 .. p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->getDefaultScreen()I

    move-result v15

    invoke-virtual {v10, v14, v15}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v14

    .line 126
    const-string v15, "selected_context"

    invoke-virtual {v10, v15, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v15

    .line 128
    const-string v4, "hot_seat"

    invoke-virtual {v10, v4, v5}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    .line 129
    const-string v5, "hot_seat_position"

    .line 130
    invoke-virtual/range {p0 .. p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->getDefaultHotSeatIndex()I

    move-result v1

    .line 129
    invoke-virtual {v10, v5, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 132
    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_93

    .line 133
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "There is an empty package name"

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return v0

    :catch_90
    move-exception v0

    goto/16 :goto_148

    :cond_93
    if-nez v4, :cond_ff

    .line 138
    invoke-virtual {v10, v3}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    const/4 v4, 0x1

    xor-int/2addr v1, v4

    .line 139
    invoke-virtual {v10, v2}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v5

    xor-int/2addr v5, v4

    xor-int/2addr v1, v5

    if-eqz v1, :cond_ac

    .line 140
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "There is a position X or Y missing"

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return v0

    :cond_ac
    if-ltz v12, :cond_e9

    if-le v12, v6, :cond_b1

    goto :goto_e9

    :cond_b1
    if-ltz v13, :cond_d3

    if-le v13, v7, :cond_b6

    goto :goto_d3

    :cond_b6
    if-ltz v14, :cond_bb

    const/4 v1, 0x1

    if-le v14, v1, :cond_105

    :cond_bb
    if-nez p2, :cond_105

    .line 152
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "There is an invalid screen value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->logIfDebuggable(Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0

    .line 148
    :cond_d3
    :goto_d3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "There is an invalid position Y value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->logIfDebuggable(Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0

    .line 144
    :cond_e9
    :goto_e9
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "There is an invalid position X value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->logIfDebuggable(Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0

    :cond_ff
    if-ltz v1, :cond_130

    const/4 v4, 0x4

    if-le v1, v4, :cond_105

    goto :goto_130

    .line 162
    :cond_105
    iget-object v1, v0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v1}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isCope()Z

    move-result v1

    if-eqz v1, :cond_128

    if-ltz v15, :cond_112

    const/4 v1, 0x2

    if-le v15, v1, :cond_128

    .line 164
    :cond_112
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "There is an invalid context value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->logIfDebuggable(Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0

    :cond_128
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v1, p1

    const/4 v4, 0x1

    const/4 v5, 0x0

    goto/16 :goto_47

    .line 157
    :cond_130
    :goto_130
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "There is an invalid hot seat index: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->logIfDebuggable(Ljava/lang/String;)V
    :try_end_144
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_144} :catch_90

    const/4 v0, 0x0

    return v0

    :cond_146
    move v1, v4

    goto :goto_152

    .line 169
    :goto_148
    sget-object v1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x1

    :goto_152
    return v1
.end method

.method private logIfDebuggable(Ljava/lang/String;)V
    .registers 2

    .line 198
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_9

    .line 199
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method


# virtual methods
.method public execute([Landroid/os/Bundle;Z)Z
    .registers 16

    .line 42
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->isParamsValid([Landroid/os/Bundle;Z)Z

    move-result p2

    const/4 v0, 0x0

    if-nez p2, :cond_8

    return v0

    .line 46
    :cond_8
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 48
    array-length v1, p1

    move v2, v0

    :goto_f
    if-ge v2, v1, :cond_6f

    aget-object v3, p1, v2

    .line 49
    const-string v4, "package_name"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 50
    const-string v4, "cellX"

    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->getInvalidCell()I

    move-result v5

    invoke-virtual {v3, v4, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v7

    .line 51
    const-string v4, "cellY"

    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->getInvalidCell()I

    move-result v5

    invoke-virtual {v3, v4, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v8

    .line 52
    const-string v4, "screen"

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->getDefaultScreen()I

    move-result v5

    invoke-virtual {v3, v4, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v9

    .line 53
    const-string v4, "selected_context"

    invoke-virtual {v3, v4, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v11

    .line 55
    const-string v4, "hot_seat"

    invoke-virtual {v3, v4, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v10

    .line 56
    const-string v4, "hot_seat_position"

    .line 57
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->getDefaultHotSeatIndex()I

    move-result v5

    .line 56
    invoke-virtual {v3, v4, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    if-eqz v10, :cond_56

    const/4 v12, 0x1

    move-object v5, p0

    move v9, v4

    .line 60
    invoke-direct/range {v5 .. v12}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->createShortcut(Ljava/lang/String;IIIZIZ)V

    goto :goto_6c

    .line 65
    :cond_56
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->getInvalidCell()I

    move-result v4

    if-ne v7, v4, :cond_66

    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->getInvalidCell()I

    move-result v4

    if-ne v8, v4, :cond_66

    .line 66
    invoke-interface {p2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6c

    :cond_66
    const/4 v10, 0x0

    const/4 v12, 0x1

    move-object v5, p0

    .line 68
    invoke-direct/range {v5 .. v12}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->createShortcut(Ljava/lang/String;IIIZIZ)V

    :goto_6c
    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    .line 73
    :cond_6f
    invoke-direct {p0, p2}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->createShortcutsWithoutPosition(Ljava/util/List;)V

    const/4 p0, 0x1

    return p0
.end method

.method public getDefaultCell()I
    .registers 2

    .line 204
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 208
    :cond_8
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getDefaultCell()I

    move-result p0

    return p0
.end method

.method public getDefaultHotSeatIndex()I
    .registers 2

    .line 222
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 226
    :cond_8
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getDefaultHotSeatIndex()I

    move-result p0

    return p0
.end method

.method public getDefaultScreen()I
    .registers 2

    .line 213
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 217
    :cond_8
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getDefaultScreen()I

    move-result p0

    return p0
.end method
