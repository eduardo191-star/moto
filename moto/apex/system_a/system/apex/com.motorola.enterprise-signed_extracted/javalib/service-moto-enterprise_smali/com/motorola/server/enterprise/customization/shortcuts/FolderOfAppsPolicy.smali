.class public Lcom/motorola/server/enterprise/customization/shortcuts/FolderOfAppsPolicy;
.super Ljava/lang/Object;
.source "FolderOfAppsPolicy.java"


# static fields
.field public static final LOG_TAG:Ljava/lang/String; = "FolderOfAppsPolicy"


# instance fields
.field private final mPackageManager:Landroid/content/pm/PackageManager;

.field private final mSetFolderShortcut:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetFolderShortcut;

.field private final mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;Lcom/motorola/server/enterprise/a11n/Authorizer;Landroid/content/pm/PackageManager;)V
    .registers 5

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/shortcuts/FolderOfAppsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    .line 33
    iput-object p4, p0, Lcom/motorola/server/enterprise/customization/shortcuts/FolderOfAppsPolicy;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 34
    new-instance p2, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;

    invoke-direct {p2, p1, p3, p4}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/SetFolderShortcutImpl;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Landroid/content/pm/PackageManager;)V

    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/shortcuts/FolderOfAppsPolicy;->mSetFolderShortcut:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetFolderShortcut;

    return-void
.end method

.method private bundleArrayShortcutToString([Landroid/os/Bundle;)Ljava/lang/String;
    .registers 11

    .line 55
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 56
    array-length v1, p1

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_66

    aget-object v3, p1, v2

    .line 57
    const-string v4, "title"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 58
    iget-object v5, p0, Lcom/motorola/server/enterprise/customization/shortcuts/FolderOfAppsPolicy;->mSetFolderShortcut:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetFolderShortcut;

    invoke-interface {v5}, Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetFolderShortcut;->getDefaultCell()I

    move-result v5

    const-string v6, "cellX"

    invoke-virtual {v3, v6, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    .line 59
    iget-object v6, p0, Lcom/motorola/server/enterprise/customization/shortcuts/FolderOfAppsPolicy;->mSetFolderShortcut:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetFolderShortcut;

    invoke-interface {v6}, Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetFolderShortcut;->getDefaultCell()I

    move-result v6

    const-string v7, "cellY"

    invoke-virtual {v3, v7, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v6

    .line 60
    iget-object v7, p0, Lcom/motorola/server/enterprise/customization/shortcuts/FolderOfAppsPolicy;->mSetFolderShortcut:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetFolderShortcut;

    invoke-interface {v7}, Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetFolderShortcut;->getDefaultScreen()I

    move-result v7

    const-string v8, "screen"

    invoke-virtual {v3, v8, v7}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v7

    .line 61
    const-string v8, "bundle_of_items"

    .line 62
    invoke-static {v3, v8}, Lcom/motorola/server/enterprise/utils/BundleUtils;->getBundleArrayFromBundle(Landroid/os/Bundle;Ljava/lang/String;)[Landroid/os/Bundle;

    move-result-object v3

    .line 63
    iget-object v8, p0, Lcom/motorola/server/enterprise/customization/shortcuts/FolderOfAppsPolicy;->mSetFolderShortcut:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetFolderShortcut;

    invoke-interface {v8, v3}, Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetFolderShortcut;->parseBundleOfItemsToString([Landroid/os/Bundle;)Ljava/lang/String;

    move-result-object v3

    .line 65
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ","

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 66
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ";"

    .line 67
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 70
    :cond_66
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private logIfDebuggable(Ljava/lang/String;)V
    .registers 2

    .line 74
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_9

    sget-object p0, Lcom/motorola/server/enterprise/customization/shortcuts/FolderOfAppsPolicy;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method


# virtual methods
.method public setFolders([Landroid/os/Bundle;)Z
    .registers 5

    .line 39
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/shortcuts/FolderOfAppsPolicy;->bundleArrayShortcutToString([Landroid/os/Bundle;)Ljava/lang/String;

    move-result-object v0

    .line 40
    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/shortcuts/FolderOfAppsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-object v1, v1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFolderOfApps:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1f

    .line 41
    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/shortcuts/FolderOfAppsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-object v1, v1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFolderOfApps:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 42
    const-string p1, "FolderOfApps new value is equals to old one"

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/shortcuts/FolderOfAppsPolicy;->logIfDebuggable(Ljava/lang/String;)V

    return v2

    .line 46
    :cond_1f
    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/shortcuts/FolderOfAppsPolicy;->mSetFolderShortcut:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetFolderShortcut;

    invoke-interface {v1, p1, v2}, Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/SetFolderShortcut;->execute([Landroid/os/Bundle;Z)Z

    move-result p1

    if-eqz p1, :cond_2b

    .line 48
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/FolderOfAppsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iput-object v0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mFolderOfApps:Ljava/lang/String;

    :cond_2b
    return p1
.end method
