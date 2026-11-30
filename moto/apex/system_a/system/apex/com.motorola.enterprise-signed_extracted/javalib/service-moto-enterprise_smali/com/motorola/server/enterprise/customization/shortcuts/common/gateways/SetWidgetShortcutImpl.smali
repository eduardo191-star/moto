.class public Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;
.super Ljava/lang/Object;
.source "SetWidgetShortcutImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetWidgetShortcut;


# instance fields
.field private final mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

.field private final mShortcutUtils:Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;)V
    .registers 4

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    .line 34
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    .line 35
    new-instance v0, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;

    invoke-direct {v0, p1, p2}, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->mShortcutUtils:Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;

    return-void
.end method

.method private createWidget(Ljava/lang/String;Ljava/lang/String;IIIIII)V
    .registers 17

    move-object v0, p0

    move-object v1, p1

    .line 65
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->hasMotoDevicePolicyAdapterService()Z

    move-result v2

    if-nez v2, :cond_9

    return-void

    .line 70
    :cond_9
    :try_start_9
    iget-object v2, v0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->mShortcutUtils:Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;

    move/from16 v3, p8

    invoke-virtual {v2, p1, v3}, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;->getLaunchIntent(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v2

    if-eqz v2, :cond_22

    .line 72
    iget-object v0, v0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    move v7, p7

    invoke-virtual/range {v0 .. v7}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->createWidget(Ljava/lang/String;Ljava/lang/String;IIIII)V

    goto :goto_3e

    :catch_20
    move-exception v0

    goto :goto_37

    .line 75
    :cond_22
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CreateWidget: No app with this package name installed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->logIfDebuggable(Ljava/lang/String;)V
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_36} :catch_20

    goto :goto_3e

    .line 79
    :goto_37
    sget-object v1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v2, "CreateWidget exception: "

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_3e
    return-void
.end method

.method private hasMotoDevicePolicyAdapterService()Z
    .registers 1

    .line 154
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result p0

    return p0
.end method

.method private isParamsValid([Landroid/os/Bundle;Z)Z
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 84
    const-string v2, "cellY"

    const-string v3, "cellX"

    invoke-direct/range {p0 .. p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->hasMotoDevicePolicyAdapterService()Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_10

    return v5

    :cond_10
    const/4 v4, 0x1

    .line 89
    :try_start_11
    iget-object v6, v0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v6}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getGridSize()Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;

    move-result-object v6

    invoke-virtual {v6}, Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;->getColumns()I

    move-result v6

    sub-int/2addr v6, v4

    .line 90
    iget-object v7, v0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {v7}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getGridSize()Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;

    move-result-object v7

    invoke-virtual {v7}, Lcom/motorola/internal/enterprise/devicepolicyadapter/models/GridSize;->getRows()I

    move-result v7

    sub-int/2addr v7, v4

    .line 92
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

    .line 94
    array-length v8, v1

    move v9, v5

    :goto_47
    if-ge v9, v8, :cond_183

    aget-object v10, v1, v9

    .line 95
    const-string v11, "package_name"

    invoke-virtual {v10, v11}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 96
    invoke-virtual/range {p0 .. p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->getDefaultCell()I

    move-result v12

    invoke-virtual {v10, v3, v12}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v12

    .line 97
    invoke-virtual/range {p0 .. p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->getDefaultCell()I

    move-result v13

    invoke-virtual {v10, v2, v13}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v13

    .line 98
    const-string v14, "spanX"

    invoke-virtual/range {p0 .. p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->getDefaultSpan()I

    move-result v15

    invoke-virtual {v10, v14, v15}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v14

    .line 99
    const-string v15, "spanY"

    invoke-virtual/range {p0 .. p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->getDefaultSpan()I

    move-result v4

    invoke-virtual {v10, v15, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    .line 100
    const-string v15, "screen"

    invoke-virtual/range {p0 .. p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->getDefaultScreen()I

    move-result v5

    invoke-virtual {v10, v15, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    .line 101
    const-string v15, "class_name"

    invoke-virtual {v10, v15}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 102
    const-string v1, "selected_context"

    move/from16 v16, v8

    const/4 v8, 0x0

    invoke-virtual {v10, v1, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 105
    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_9f

    .line 106
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "There is an empty package name"

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v8

    :catch_9c
    move-exception v0

    goto/16 :goto_185

    .line 110
    :cond_9f
    invoke-static {v15}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_ae

    .line 111
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "There is an empty class name"

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return v0

    .line 115
    :cond_ae
    invoke-virtual {v10, v3}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v8

    const/4 v11, 0x1

    xor-int/2addr v8, v11

    .line 116
    invoke-virtual {v10, v2}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v10

    xor-int/2addr v10, v11

    xor-int/2addr v8, v10

    if-eqz v8, :cond_c5

    .line 117
    sget-object v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "There is a position X or Y missing"

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return v0

    :cond_c5
    if-ltz v12, :cond_16d

    if-le v12, v6, :cond_cb

    goto/16 :goto_16d

    :cond_cb
    if-ltz v13, :cond_157

    if-le v13, v7, :cond_d1

    goto/16 :goto_157

    :cond_d1
    const/4 v8, 0x1

    if-lt v14, v8, :cond_141

    sub-int v10, v6, v12

    add-int/2addr v10, v8

    if-le v14, v10, :cond_da

    goto :goto_141

    :cond_da
    if-lt v4, v8, :cond_12b

    sub-int v10, v7, v13

    add-int/2addr v10, v8

    if-le v4, v10, :cond_e2

    goto :goto_12b

    :cond_e2
    if-ltz v5, :cond_e6

    if-le v5, v8, :cond_fe

    :cond_e6
    if-nez p2, :cond_fe

    .line 137
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "There is an invalid screen value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->logIfDebuggable(Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0

    .line 141
    :cond_fe
    iget-object v4, v0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v4}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isCope()Z

    move-result v4

    if-eqz v4, :cond_121

    if-ltz v1, :cond_10b

    const/4 v4, 0x2

    if-le v1, v4, :cond_121

    .line 143
    :cond_10b
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "There is an invalid context value: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->logIfDebuggable(Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0

    :cond_121
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v1, p1

    move/from16 v8, v16

    const/4 v4, 0x1

    const/4 v5, 0x0

    goto/16 :goto_47

    .line 133
    :cond_12b
    :goto_12b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "There is an invalid span Y value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->logIfDebuggable(Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0

    .line 129
    :cond_141
    :goto_141
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "There is an invalid span X value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->logIfDebuggable(Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0

    .line 125
    :cond_157
    :goto_157
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "There is an invalid position Y value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->logIfDebuggable(Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0

    .line 121
    :cond_16d
    :goto_16d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "There is an invalid position X value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->logIfDebuggable(Ljava/lang/String;)V
    :try_end_181
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_181} :catch_9c

    const/4 v0, 0x0

    return v0

    :cond_183
    move v1, v4

    goto :goto_18f

    .line 148
    :goto_185
    sget-object v1, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x1

    :goto_18f
    return v1
.end method

.method private logIfDebuggable(Ljava/lang/String;)V
    .registers 2

    .line 158
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_9

    .line 159
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method


# virtual methods
.method public execute([Landroid/os/Bundle;Z)Z
    .registers 16

    .line 41
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->isParamsValid([Landroid/os/Bundle;Z)Z

    move-result p2

    const/4 v0, 0x0

    if-nez p2, :cond_8

    return v0

    .line 45
    :cond_8
    array-length p2, p1

    move v1, v0

    :goto_a
    if-ge v1, p2, :cond_59

    aget-object v2, p1, v1

    .line 46
    const-string v3, "package_name"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 47
    const-string v3, "cellX"

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->getDefaultCell()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v7

    .line 48
    const-string v3, "cellY"

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->getDefaultCell()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v8

    .line 49
    const-string v3, "spanX"

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->getDefaultSpan()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v9

    .line 50
    const-string v3, "spanY"

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->getDefaultSpan()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v10

    .line 51
    const-string v3, "screen"

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->getDefaultScreen()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v11

    .line 52
    const-string v3, "class_name"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 53
    const-string v3, "selected_context"

    invoke-virtual {v2, v3, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v12

    move-object v4, p0

    .line 56
    invoke-direct/range {v4 .. v12}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->createWidget(Ljava/lang/String;Ljava/lang/String;IIIIII)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_59
    const/4 p0, 0x1

    return p0
.end method

.method public getDefaultCell()I
    .registers 2

    .line 164
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 168
    :cond_8
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getDefaultCell()I

    move-result p0

    return p0
.end method

.method public getDefaultScreen()I
    .registers 2

    .line 182
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 186
    :cond_8
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getDefaultScreen()I

    move-result p0

    return p0
.end method

.method public getDefaultSpan()I
    .registers 2

    .line 173
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x1

    return p0

    .line 177
    :cond_8
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetWidgetShortcutImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->getDefaultSpan()I

    move-result p0

    return p0
.end method
