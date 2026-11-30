.class public Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/DeleteLauncherItemsImpl;
.super Ljava/lang/Object;
.source "DeleteLauncherItemsImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/DeleteLauncherItems;


# static fields
.field public static final LOG_TAG:Ljava/lang/String; = "DeleteLauncherItemsImpl"


# instance fields
.field private final mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

.field private final mShortcutUtils:Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;)V
    .registers 4

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;

    invoke-direct {v0, p1, p2}, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/DeleteLauncherItemsImpl;->mShortcutUtils:Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;

    .line 37
    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/DeleteLauncherItemsImpl;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    .line 38
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/DeleteLauncherItemsImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    return-void
.end method

.method private deleteShortcut(Ljava/lang/String;I)V
    .registers 4

    .line 66
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/DeleteLauncherItemsImpl;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 71
    :cond_7
    :try_start_7
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/DeleteLauncherItemsImpl;->mShortcutUtils:Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;

    invoke-virtual {v0, p1, p2}, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;->getLaunchIntent(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_2d

    .line 73
    iget-object p1, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/DeleteLauncherItemsImpl;->mShortcutUtils:Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;

    invoke-virtual {p1, p2}, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;->getLaunchProfileId(I)I

    move-result p1

    .line 74
    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p2

    .line 75
    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v0

    .line 76
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/DeleteLauncherItemsImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0, p2, v0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->deleteAppShortcut(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_40

    :catch_2b
    move-exception p0

    goto :goto_39

    .line 79
    :cond_2d
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/DeleteLauncherItemsImpl;->mShortcutUtils:Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;

    invoke-virtual {v0, p2}, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;->getLaunchProfileId(I)I

    move-result p2

    .line 80
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/DeleteLauncherItemsImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0, p1, p2}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->deleteBookmarkShortcut(Ljava/lang/String;I)V
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_38} :catch_2b

    goto :goto_40

    .line 83
    :goto_39
    sget-object p1, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/DeleteLauncherItemsImpl;->LOG_TAG:Ljava/lang/String;

    const-string p2, "deleteShortcut exception: "

    invoke-static {p1, p2, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_40
    return-void
.end method

.method private deleteWidget(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 5

    .line 88
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/DeleteLauncherItemsImpl;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 93
    :cond_7
    :try_start_7
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/DeleteLauncherItemsImpl;->mShortcutUtils:Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;

    invoke-virtual {v0, p3}, Lcom/motorola/server/enterprise/customization/shortcuts/ShortcutUtils;->getLaunchProfileId(I)I

    move-result p3

    .line 94
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/DeleteLauncherItemsImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0, p1, p2, p3}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->deleteWidget(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_12} :catch_13

    goto :goto_1b

    :catch_13
    move-exception p0

    .line 96
    sget-object p1, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/DeleteLauncherItemsImpl;->LOG_TAG:Ljava/lang/String;

    const-string p2, "deleteWidget exception: "

    invoke-static {p1, p2, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1b
    return-void
.end method

.method private hasMotoDevicePolicyAdapterService()Z
    .registers 1

    .line 141
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/DeleteLauncherItemsImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result p0

    return p0
.end method

.method private isParamsValid([Landroid/os/Bundle;)Z
    .registers 9

    .line 101
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/DeleteLauncherItemsImpl;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 106
    :cond_8
    :try_start_8
    array-length v0, p1

    move v2, v1

    :goto_a
    if-ge v2, v0, :cond_76

    aget-object v3, p1, v2

    .line 107
    const-string v4, "package_name"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 108
    const-string v5, "selected_context"

    invoke-virtual {v3, v5, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    .line 110
    const-string v6, "delete_type"

    invoke-virtual {v3, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    .line 112
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2e

    .line 113
    const-string p1, "There is a empty package name"

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/DeleteLauncherItemsImpl;->logIfDebuggable(Ljava/lang/String;)V

    return v1

    :catch_2c
    move-exception p0

    goto :goto_6d

    .line 117
    :cond_2e
    iget-object v4, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/DeleteLauncherItemsImpl;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v4}, Lcom/motorola/server/enterprise/a11n/Authorizer;->isCope()Z

    move-result v4

    const/4 v6, 0x2

    if-eqz v4, :cond_50

    if-ltz v5, :cond_3b

    if-le v5, v6, :cond_50

    .line 119
    :cond_3b
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "There is a invalid context value: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/DeleteLauncherItemsImpl;->logIfDebuggable(Ljava/lang/String;)V

    return v1

    :cond_50
    if-ltz v3, :cond_58

    if-le v3, v6, :cond_55

    goto :goto_58

    :cond_55
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 125
    :cond_58
    :goto_58
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "There is a delete type value: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/DeleteLauncherItemsImpl;->logIfDebuggable(Ljava/lang/String;)V
    :try_end_6c
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_6c} :catch_2c

    return v1

    .line 130
    :goto_6d
    sget-object p1, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/DeleteLauncherItemsImpl;->LOG_TAG:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_76
    const/4 p0, 0x1

    return p0
.end method

.method private logIfDebuggable(Ljava/lang/String;)V
    .registers 2

    .line 136
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_9

    .line 137
    sget-object p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/DeleteLauncherItemsImpl;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method


# virtual methods
.method public execute([Landroid/os/Bundle;)Z
    .registers 11

    .line 43
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/DeleteLauncherItemsImpl;->isParamsValid([Landroid/os/Bundle;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 47
    :cond_8
    array-length v0, p1

    move v2, v1

    :goto_a
    const/4 v3, 0x1

    if-ge v2, v0, :cond_3d

    aget-object v4, p1, v2

    .line 48
    const-string v5, "package_name"

    invoke-virtual {v4, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 49
    const-string v6, "class_name"

    invoke-virtual {v4, v6}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 50
    const-string v7, "selected_context"

    invoke-virtual {v4, v7, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v7

    .line 51
    const-string v8, "delete_type"

    invoke-virtual {v4, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    if-ne v4, v3, :cond_2d

    .line 54
    invoke-direct {p0, v5, v7}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/DeleteLauncherItemsImpl;->deleteShortcut(Ljava/lang/String;I)V

    goto :goto_3a

    :cond_2d
    const/4 v3, 0x2

    if-ne v4, v3, :cond_34

    .line 56
    invoke-direct {p0, v5, v6, v7}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/DeleteLauncherItemsImpl;->deleteWidget(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_3a

    .line 58
    :cond_34
    invoke-direct {p0, v5, v7}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/DeleteLauncherItemsImpl;->deleteShortcut(Ljava/lang/String;I)V

    .line 59
    invoke-direct {p0, v5, v6, v7}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/DeleteLauncherItemsImpl;->deleteWidget(Ljava/lang/String;Ljava/lang/String;I)V

    :goto_3a
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_3d
    return v3
.end method
