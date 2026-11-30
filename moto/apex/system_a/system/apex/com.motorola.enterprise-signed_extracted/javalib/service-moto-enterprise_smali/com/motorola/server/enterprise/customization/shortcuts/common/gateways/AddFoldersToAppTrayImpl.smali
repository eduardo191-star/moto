.class public Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/AddFoldersToAppTrayImpl;
.super Ljava/lang/Object;
.source "AddFoldersToAppTrayImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/customization/shortcuts/common/domain/interfaces/AddFoldersToAppTray;


# static fields
.field public static final LOG_TAG:Ljava/lang/String; = "AddFoldersToAppTrayImpl"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/AddFoldersToAppTrayImpl;->mContext:Landroid/content/Context;

    .line 40
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/AddFoldersToAppTrayImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    return-void
.end method

.method private addFolderToAppTray(Landroid/os/Bundle;)V
    .registers 5

    .line 72
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/AddFoldersToAppTrayImpl;->hasMotoDevicePolicyAdapterService()Z

    move-result v0

    if-eqz v0, :cond_29

    .line 77
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 79
    :try_start_a
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/AddFoldersToAppTrayImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0, p1}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->addFolderToAppTray(Landroid/os/Bundle;)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_f} :catch_15
    .catchall {:try_start_a .. :try_end_f} :catchall_13

    .line 85
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_13
    move-exception p0

    goto :goto_25

    :catch_15
    move-exception p0

    .line 82
    :try_start_16
    sget-object p1, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/AddFoldersToAppTrayImpl;->LOG_TAG:Ljava/lang/String;

    const-string v2, "Add Folder to App Tray exception: "

    invoke-static {p1, v2, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 83
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Failed to Add Forlders to App Tray"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_25
    .catchall {:try_start_16 .. :try_end_25} :catchall_13

    .line 85
    :goto_25
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 86
    throw p0

    .line 73
    :cond_29
    sget-object p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/AddFoldersToAppTrayImpl;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Missing MotoDevicePolicyAdapterService"

    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private getComponent(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 94
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/AddFoldersToAppTrayImpl;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 95
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 96
    const-string v1, "android.intent.category.LAUNCHER"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 97
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 100
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3

    const/4 v1, 0x0

    .line 102
    :try_start_1b
    invoke-virtual {p0, v0, v1}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p0
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_1f} :catch_41
    .catchall {:try_start_1b .. :try_end_1f} :catchall_3f

    .line 107
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    if-eqz p0, :cond_3e

    .line 110
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3e

    .line 111
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/pm/ResolveInfo;

    .line 112
    iget-object p0, p0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object p0, p0, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    .line 113
    new-instance v0, Landroid/content/ComponentName;

    invoke-direct {v0, p1, p0}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    invoke-virtual {v0}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3e
    return-object v2

    :catchall_3f
    move-exception p0

    goto :goto_60

    :catch_41
    move-exception p0

    .line 104
    :try_start_42
    sget-object v0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/AddFoldersToAppTrayImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed to get ComponentName for package "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 105
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Failed to get ComponentName"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_60
    .catchall {:try_start_42 .. :try_end_60} :catchall_3f

    .line 107
    :goto_60
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 108
    throw p0
.end method

.method private hasMotoDevicePolicyAdapterService()Z
    .registers 1

    .line 90
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/AddFoldersToAppTrayImpl;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;->hasMotoDevicePolicyAdapterService()Z

    move-result p0

    return p0
.end method


# virtual methods
.method public execute([Landroid/os/Bundle;)V
    .registers 13

    .line 45
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-ge v2, v0, :cond_68

    aget-object v3, p1, v2

    .line 46
    new-instance v4, Landroid/os/Bundle;

    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    .line 47
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    .line 48
    const-string v6, "folder_name"

    invoke-virtual {v3, v6}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 49
    invoke-virtual {v4, v6, v7}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    const-string v6, "bundle_of_items"

    invoke-static {v3, v6}, Lcom/motorola/server/enterprise/utils/BundleUtils;->getBundleArrayFromBundle(Landroid/os/Bundle;Ljava/lang/String;)[Landroid/os/Bundle;

    move-result-object v3

    .line 52
    array-length v6, v3

    move v7, v1

    :goto_22
    if-ge v7, v6, :cond_59

    aget-object v8, v3, v7

    .line 53
    const-string v9, "package_name"

    invoke-virtual {v8, v9}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {p0, v8}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/AddFoldersToAppTrayImpl;->getComponent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 54
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_56

    .line 56
    :try_start_36
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    .line 57
    const-string v10, "component"

    invoke-virtual {v9, v10, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 58
    const-string v8, "userid"

    invoke-virtual {v9, v8, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 59
    const-string v8, "preloaded"

    const/4 v10, 0x1

    invoke-virtual {v9, v8, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 60
    invoke-virtual {v5, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_4e
    .catch Lorg/json/JSONException; {:try_start_36 .. :try_end_4e} :catch_4f

    goto :goto_56

    :catch_4f
    move-exception p0

    .line 62
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :cond_56
    :goto_56
    add-int/lit8 v7, v7, 0x1

    goto :goto_22

    .line 66
    :cond_59
    const-string v3, "folder_apps"

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v3, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    invoke-direct {p0, v4}, Lcom/motorola/server/enterprise/customization/shortcuts/common/gateways/AddFoldersToAppTrayImpl;->addFolderToAppTray(Landroid/os/Bundle;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_68
    return-void
.end method
