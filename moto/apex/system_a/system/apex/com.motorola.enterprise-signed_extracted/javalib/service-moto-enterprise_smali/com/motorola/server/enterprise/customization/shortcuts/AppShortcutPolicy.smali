.class public Lcom/motorola/server/enterprise/customization/shortcuts/AppShortcutPolicy;
.super Ljava/lang/Object;
.source "AppShortcutPolicy.java"


# instance fields
.field private final mSetAppShortcut:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetAppShortcut;

.field private final mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Lcom/motorola/server/enterprise/a11n/Authorizer;)V
    .registers 4

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/shortcuts/AppShortcutPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    .line 31
    new-instance p2, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;

    invoke-direct {p2, p1, p3}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetAppShortcutImpl;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;)V

    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/shortcuts/AppShortcutPolicy;->mSetAppShortcut:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetAppShortcut;

    return-void
.end method

.method private bundleArrayShortcutToString([Landroid/os/Bundle;)Ljava/lang/String;
    .registers 15

    .line 52
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 54
    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_8
    if-ge v3, v1, :cond_7f

    aget-object v4, p1, v3

    .line 55
    const-string v5, "package_name"

    invoke-virtual {v4, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 56
    iget-object v6, p0, Lcom/motorola/server/enterprise/customization/shortcuts/AppShortcutPolicy;->mSetAppShortcut:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetAppShortcut;

    invoke-interface {v6}, Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetAppShortcut;->getDefaultCell()I

    move-result v6

    const-string v7, "cellX"

    invoke-virtual {v4, v7, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v6

    .line 57
    iget-object v7, p0, Lcom/motorola/server/enterprise/customization/shortcuts/AppShortcutPolicy;->mSetAppShortcut:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetAppShortcut;

    invoke-interface {v7}, Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetAppShortcut;->getDefaultCell()I

    move-result v7

    const-string v8, "cellY"

    invoke-virtual {v4, v8, v7}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v7

    .line 58
    iget-object v8, p0, Lcom/motorola/server/enterprise/customization/shortcuts/AppShortcutPolicy;->mSetAppShortcut:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetAppShortcut;

    invoke-interface {v8}, Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetAppShortcut;->getDefaultScreen()I

    move-result v8

    const-string v9, "screen"

    invoke-virtual {v4, v9, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v8

    .line 59
    const-string v9, "selected_context"

    invoke-virtual {v4, v9, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v9

    .line 61
    const-string v10, "hot_seat"

    invoke-virtual {v4, v10, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v10

    .line 62
    iget-object v11, p0, Lcom/motorola/server/enterprise/customization/shortcuts/AppShortcutPolicy;->mSetAppShortcut:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetAppShortcut;

    .line 63
    invoke-interface {v11}, Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetAppShortcut;->getDefaultHotSeatIndex()I

    move-result v11

    .line 62
    const-string v12, "hot_seat_position"

    invoke-virtual {v4, v12, v11}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    .line 65
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ","

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 66
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 67
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ";"

    .line 68
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    .line 71
    :cond_7f
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private logIfDebuggable(Ljava/lang/String;)V
    .registers 2

    .line 74
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_9

    .line 75
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method


# virtual methods
.method public setShortcuts([Landroid/os/Bundle;)Z
    .registers 5

    .line 36
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/shortcuts/AppShortcutPolicy;->bundleArrayShortcutToString([Landroid/os/Bundle;)Ljava/lang/String;

    move-result-object v0

    .line 37
    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/shortcuts/AppShortcutPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-object v1, v1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAppsShortcuts:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1f

    .line 38
    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/shortcuts/AppShortcutPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-object v1, v1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAppsShortcuts:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 39
    const-string p1, "AppShortcut new value is equals to old one"

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/shortcuts/AppShortcutPolicy;->logIfDebuggable(Ljava/lang/String;)V

    return v2

    .line 43
    :cond_1f
    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/shortcuts/AppShortcutPolicy;->mSetAppShortcut:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetAppShortcut;

    invoke-interface {v1, p1, v2}, Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetAppShortcut;->execute([Landroid/os/Bundle;Z)Z

    move-result p1

    if-eqz p1, :cond_2b

    .line 45
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/AppShortcutPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iput-object v0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mAppsShortcuts:Ljava/lang/String;

    :cond_2b
    return p1
.end method
