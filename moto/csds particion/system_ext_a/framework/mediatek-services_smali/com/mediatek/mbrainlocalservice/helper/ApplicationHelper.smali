.class public Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;
.super Ljava/lang/Object;
.source "ApplicationHelper.java"


# static fields
.field private static final RETRY_LIMIT:I = 0x3

.field private static final TAG:Ljava/lang/String; = "ApplicationHelper"

.field private static launcherList:[Ljava/lang/String;

.field private static mInstalledApplication:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/content/pm/ApplicationInfo;",
            ">;"
        }
    .end annotation
.end field

.field private static mPackageManager:Landroid/content/pm/PackageManager;

.field private static retry:I


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 19
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->mInstalledApplication:Ljava/util/List;

    .line 21
    const-string v0, "com.bbk.launcher"

    const-string v1, "launcher"

    const-string v2, "com.android.launcher"

    const-string v3, "com.miui.home"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->launcherList:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getAllUids()Lorg/json/JSONArray;
    .registers 6

    .line 94
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 95
    .local v0, "uidArray":Lorg/json/JSONArray;
    sget-object v1, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->mInstalledApplication:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ApplicationInfo;

    .line 96
    .local v2, "info":Landroid/content/pm/ApplicationInfo;
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 97
    .local v3, "obj":Lorg/json/JSONObject;
    const-string v4, "uid"

    iget v5, v2, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 98
    const-string v4, "packagename"

    iget-object v5, v2, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 99
    iget-object v4, v2, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-static {v4}, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->getVersionNameByPackageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 100
    .local v4, "versionName":Ljava/lang/String;
    if-eqz v4, :cond_37

    .line 101
    const-string v5, "version"

    invoke-virtual {v3, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 103
    :cond_37
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_3a
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_3a} :catch_3d

    .line 104
    nop

    .end local v2    # "info":Landroid/content/pm/ApplicationInfo;
    .end local v3    # "obj":Lorg/json/JSONObject;
    .end local v4    # "versionName":Ljava/lang/String;
    goto :goto_b

    .line 105
    :cond_3c
    return-object v0

    .line 106
    .end local v0    # "uidArray":Lorg/json/JSONArray;
    :catch_3d
    move-exception v0

    .line 107
    .local v0, "e":Lorg/json/JSONException;
    const/4 v1, 0x0

    return-object v1
.end method

.method public static getAppInfoByPackageName(Ljava/lang/String;)Landroid/content/pm/ApplicationInfo;
    .registers 4
    .param p0, "packageName"    # Ljava/lang/String;

    .line 66
    sget-object v0, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->mInstalledApplication:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/ApplicationInfo;

    .line 67
    .local v1, "app":Landroid/content/pm/ApplicationInfo;
    iget-object v2, v1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b

    .line 68
    return-object v1

    .line 70
    .end local v1    # "app":Landroid/content/pm/ApplicationInfo;
    :cond_1b
    goto :goto_6

    .line 71
    :cond_1c
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getAppInfoByUid(I)Ljava/util/List;
    .registers 5
    .param p0, "uid"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Landroid/content/pm/ApplicationInfo;",
            ">;"
        }
    .end annotation

    .line 83
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 84
    .local v0, "appList":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ApplicationInfo;>;"
    sget-object v1, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->mInstalledApplication:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ApplicationInfo;

    .line 85
    .local v2, "app":Landroid/content/pm/ApplicationInfo;
    iget v3, v2, Landroid/content/pm/ApplicationInfo;->uid:I

    if-ne v3, p0, :cond_1e

    .line 86
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 88
    .end local v2    # "app":Landroid/content/pm/ApplicationInfo;
    :cond_1e
    goto :goto_b

    .line 89
    :cond_1f
    return-object v0
.end method

.method public static getPackageInfoByPackageName(Ljava/lang/String;)Landroid/content/pm/PackageInfo;
    .registers 5
    .param p0, "packageName"    # Ljava/lang/String;

    .line 112
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->isPackageManagerInitialized()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_18

    .line 114
    :try_start_7
    sget-object v0, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->mPackageManager:Landroid/content/pm/PackageManager;

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0
    :try_end_e
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_7 .. :try_end_e} :catch_f

    return-object v0

    .line 115
    :catch_f
    move-exception v0

    .line 116
    .local v0, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    const-string v2, "ApplicationHelper"

    const-string v3, "getPackageInfoByPackageName PackageManager.NameNotFoundException"

    invoke-static {v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    return-object v1

    .line 121
    .end local v0    # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    :cond_18
    return-object v1
.end method

.method public static getPackageNameFromUid(I)Ljava/lang/String;
    .registers 2
    .param p0, "uid"    # I

    .line 125
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->isPackageManagerInitialized()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 126
    sget-object v0, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->mPackageManager:Landroid/content/pm/PackageManager;

    invoke-virtual {v0, p0}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 128
    :cond_d
    const-string v0, ""

    return-object v0
.end method

.method public static getUidByPackageName(Ljava/lang/String;)I
    .registers 3
    .param p0, "packageName"    # Ljava/lang/String;

    .line 75
    invoke-static {p0}, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->getAppInfoByPackageName(Ljava/lang/String;)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    .line 76
    .local v0, "app":Landroid/content/pm/ApplicationInfo;
    if-eqz v0, :cond_9

    .line 77
    iget v1, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    return v1

    .line 79
    :cond_9
    const/4 v1, -0x1

    return v1
.end method

.method public static getVersionNameByPackageName(Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .param p0, "packageName"    # Ljava/lang/String;

    .line 132
    invoke-static {p0}, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->getPackageInfoByPackageName(Ljava/lang/String;)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 133
    .local v0, "packageInfo":Landroid/content/pm/PackageInfo;
    if-eqz v0, :cond_9

    .line 134
    iget-object v1, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    return-object v1

    .line 137
    :cond_9
    const/4 v1, 0x0

    return-object v1
.end method

.method public static initPackageManager(Landroid/content/Context;)V
    .registers 3
    .param p0, "context"    # Landroid/content/Context;

    .line 31
    sget-object v0, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->mPackageManager:Landroid/content/pm/PackageManager;

    if-nez v0, :cond_15

    sget v0, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->retry:I

    const/4 v1, 0x3

    if-gt v0, v1, :cond_15

    .line 32
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    sput-object v0, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 33
    sget v0, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->retry:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->retry:I

    .line 35
    :cond_15
    return-void
.end method

.method public static isLauncher(I)Z
    .registers 3
    .param p0, "uid"    # I

    .line 46
    invoke-static {p0}, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->getPackageNameFromUid(I)Ljava/lang/String;

    move-result-object v0

    .line 47
    .local v0, "packageName":Ljava/lang/String;
    if-eqz v0, :cond_11

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_11

    .line 48
    invoke-static {v0}, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->isLauncher(Ljava/lang/String;)Z

    move-result v1

    return v1

    .line 50
    :cond_11
    const/4 v1, 0x0

    return v1
.end method

.method public static isLauncher(Ljava/lang/String;)Z
    .registers 4
    .param p0, "packageName"    # Ljava/lang/String;

    .line 54
    const/4 v0, 0x0

    if-eqz p0, :cond_20

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_20

    .line 57
    :cond_a
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_b
    sget-object v2, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->launcherList:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_1f

    .line 58
    sget-object v2, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->launcherList:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1c

    .line 59
    const/4 v0, 0x1

    return v0

    .line 57
    :cond_1c
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 61
    .end local v1    # "i":I
    :cond_1f
    return v0

    .line 55
    :cond_20
    :goto_20
    return v0
.end method

.method public static isPackageManagerInitialized()Z
    .registers 2

    .line 141
    sget-object v0, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->mPackageManager:Landroid/content/pm/PackageManager;

    if-nez v0, :cond_12

    .line 142
    sget v0, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->retry:I

    const/4 v1, 0x3

    if-gt v0, v1, :cond_10

    .line 143
    const-string v0, "ApplicationHelper"

    const-string v1, "Fail to get PackageManager"

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 145
    :cond_10
    const/4 v0, 0x0

    return v0

    .line 147
    :cond_12
    const/4 v0, 0x1

    return v0
.end method

.method public static updateInstalledApplication()V
    .registers 2

    .line 38
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->isPackageManagerInitialized()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 39
    sget-object v0, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->mPackageManager:Landroid/content/pm/PackageManager;

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getInstalledApplications(I)Ljava/util/List;

    move-result-object v0

    .line 40
    .local v0, "application":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ApplicationInfo;>;"
    sget-object v1, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->mInstalledApplication:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 41
    sget-object v1, Lcom/mediatek/mbrainlocalservice/helper/ApplicationHelper;->mInstalledApplication:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 43
    .end local v0    # "application":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ApplicationInfo;>;"
    :cond_18
    return-void
.end method
