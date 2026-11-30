.class public Lcom/motorola/server/enterprise/customization/shortcuts/DeleteLauncherItemsPolicy;
.super Ljava/lang/Object;
.source "DeleteLauncherItemsPolicy.java"


# static fields
.field public static final LOG_TAG:Ljava/lang/String; = "DeleteLauncherItemsPolicy"


# instance fields
.field private final mDeleteLauncherItems:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/DeleteLauncherItems;

.field private final mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/a11n/Authorizer;)V
    .registers 4

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p2

    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/shortcuts/DeleteLauncherItemsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    .line 34
    new-instance p2, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/DeleteLauncherItemsImpl;

    invoke-direct {p2, p1, p3}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/DeleteLauncherItemsImpl;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;)V

    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/shortcuts/DeleteLauncherItemsPolicy;->mDeleteLauncherItems:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/DeleteLauncherItems;

    return-void
.end method

.method private bundleArrayLauncherItemsToString([Landroid/os/Bundle;)Ljava/lang/String;
    .registers 10

    .line 56
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 58
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_8
    if-ge v2, v0, :cond_43

    aget-object v3, p1, v2

    .line 59
    const-string v4, "package_name"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 60
    const-string v5, "class_name"

    invoke-virtual {v3, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 61
    const-string v6, "selected_context"

    invoke-virtual {v3, v6, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v6

    .line 62
    const-string v7, "delete_type"

    invoke-virtual {v3, v7}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    .line 64
    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ","

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ";"

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 68
    :cond_43
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private logIfDebuggable(Ljava/lang/String;)V
    .registers 2

    .line 72
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_9

    .line 73
    sget-object p0, Lcom/motorola/server/enterprise/customization/shortcuts/DeleteLauncherItemsPolicy;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method


# virtual methods
.method public deleteLauncherItems([Landroid/os/Bundle;)Z
    .registers 4

    .line 40
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/shortcuts/DeleteLauncherItemsPolicy;->bundleArrayLauncherItemsToString([Landroid/os/Bundle;)Ljava/lang/String;

    move-result-object v0

    .line 41
    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/shortcuts/DeleteLauncherItemsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-object v1, v1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLauncherItemsToDelete:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1f

    .line 42
    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/shortcuts/DeleteLauncherItemsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-object v1, v1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLauncherItemsToDelete:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 43
    const-string p1, "LauncherItemsToDelete new value is equals to old one"

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/shortcuts/DeleteLauncherItemsPolicy;->logIfDebuggable(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    .line 47
    :cond_1f
    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/shortcuts/DeleteLauncherItemsPolicy;->mDeleteLauncherItems:Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/DeleteLauncherItems;

    invoke-interface {v1, p1}, Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/DeleteLauncherItems;->execute([Landroid/os/Bundle;)Z

    move-result p1

    if-eqz p1, :cond_2b

    .line 49
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/DeleteLauncherItemsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iput-object v0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLauncherItemsToDelete:Ljava/lang/String;

    :cond_2b
    return p1
.end method
