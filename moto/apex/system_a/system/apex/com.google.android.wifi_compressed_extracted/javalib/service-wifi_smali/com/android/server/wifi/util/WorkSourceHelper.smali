.class public Lcom/android/server/wifi/util/WorkSourceHelper;
.super Ljava/lang/Object;
.source "WorkSourceHelper.java"


# instance fields
.field private final mActivityManager:Landroid/app/ActivityManager;

.field private final mPackageManager:Landroid/content/pm/PackageManager;

.field private final mResources:Landroid/content/res/Resources;

.field private final mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

.field private final mWorkSource:Landroid/os/WorkSource;


# direct methods
.method public static synthetic $r8$lambda$9IR5TSc0wq5sp0whBd1WBRLneqA(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 2

    .line 177
    invoke-static {p0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method public constructor <init>(Landroid/os/WorkSource;Lcom/android/server/wifi/util/WifiPermissionsUtil;Landroid/app/ActivityManager;Landroid/content/pm/PackageManager;Landroid/content/res/Resources;)V
    .registers 6

    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 122
    iput-object p1, p0, Lcom/android/server/wifi/util/WorkSourceHelper;->mWorkSource:Landroid/os/WorkSource;

    .line 123
    iput-object p2, p0, Lcom/android/server/wifi/util/WorkSourceHelper;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 124
    iput-object p3, p0, Lcom/android/server/wifi/util/WorkSourceHelper;->mActivityManager:Landroid/app/ActivityManager;

    .line 125
    iput-object p4, p0, Lcom/android/server/wifi/util/WorkSourceHelper;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 126
    iput-object p5, p0, Lcom/android/server/wifi/util/WorkSourceHelper;->mResources:Landroid/content/res/Resources;

    return-void
.end method

.method private isForegroundApp(Ljava/lang/String;)Z
    .registers 5

    .line 174
    iget-object v0, p0, Lcom/android/server/wifi/util/WorkSourceHelper;->mResources:Landroid/content/res/Resources;

    const v1, 0x7f010011

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1c

    .line 176
    invoke-static {v0}, Ljava/util/Arrays;->stream([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v2, Lcom/android/server/wifi/util/WorkSourceHelper$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1}, Lcom/android/server/wifi/util/WorkSourceHelper$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v0

    if-eqz v0, :cond_1c

    return v1

    :cond_1c
    const/4 v0, 0x0

    .line 181
    :try_start_1d
    iget-object p0, p0, Lcom/android/server/wifi/util/WorkSourceHelper;->mActivityManager:Landroid/app/ActivityManager;

    invoke-virtual {p0, p1}, Landroid/app/ActivityManager;->getPackageImportance(Ljava/lang/String;)I

    move-result p0
    :try_end_23
    .catch Ljava/lang/SecurityException; {:try_start_1d .. :try_end_23} :catch_29

    const/16 p1, 0x64

    if-gt p0, p1, :cond_28

    return v1

    :cond_28
    return v0

    :catch_29
    move-exception p0

    .line 184
    const-string p1, "WorkSourceHelper"

    const-string v1, "Failed to check the app state"

    invoke-static {p1, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method private isForegroundService(Ljava/lang/String;)Z
    .registers 4

    const/4 v0, 0x0

    .line 194
    :try_start_1
    iget-object p0, p0, Lcom/android/server/wifi/util/WorkSourceHelper;->mActivityManager:Landroid/app/ActivityManager;

    invoke-virtual {p0, p1}, Landroid/app/ActivityManager;->getPackageImportance(Ljava/lang/String;)I

    move-result p0
    :try_end_7
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_7} :catch_12

    const/16 p1, 0x64

    if-ge p1, p0, :cond_11

    const/16 p1, 0x7d

    if-gt p0, p1, :cond_11

    const/4 p0, 0x1

    return p0

    :cond_11
    return v0

    :catch_12
    move-exception p0

    .line 198
    const-string p1, "WorkSourceHelper"

    const-string v1, "Failed to check the app state"

    invoke-static {p1, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method private isPrivileged(I)Z
    .registers 3

    .line 142
    iget-object v0, p0, Lcom/android/server/wifi/util/WorkSourceHelper;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSettingsPermission(I)Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/android/server/wifi/util/WorkSourceHelper;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 143
    invoke-virtual {v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSetupWizardPermission(I)Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/android/server/wifi/util/WorkSourceHelper;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 144
    invoke-virtual {v0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkStackPermission(I)Z

    move-result v0

    if-nez v0, :cond_23

    iget-object p0, p0, Lcom/android/server/wifi/util/WorkSourceHelper;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 145
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkMainlineNetworkStackPermission(I)Z

    move-result p0

    if-eqz p0, :cond_21

    goto :goto_23

    :cond_21
    const/4 p0, 0x0

    return p0

    :cond_23
    :goto_23
    const/4 p0, 0x1

    return p0
.end method

.method private isSystem(Ljava/lang/String;I)Z
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 157
    :cond_4
    :try_start_4
    iget-object p0, p0, Lcom/android/server/wifi/util/WorkSourceHelper;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 158
    invoke-static {p2}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v1

    .line 157
    invoke-virtual {p0, p1, v0, v1}, Landroid/content/pm/PackageManager;->getApplicationInfoAsUser(Ljava/lang/String;ILandroid/os/UserHandle;)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    .line 159
    iget p0, p0, Landroid/content/pm/ApplicationInfo;->flags:I
    :try_end_10
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_4 .. :try_end_10} :catch_17

    and-int/lit16 p0, p0, 0x81

    if-eqz p0, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    return v0

    :catch_17
    move-exception p0

    .line 161
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to retrieve app info for packageName="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " uid="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "WorkSourceHelper"

    invoke-static {p2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method


# virtual methods
.method public getRequestorWsPriority()I
    .registers 7

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    .line 92
    :goto_3
    iget-object v3, p0, Lcom/android/server/wifi/util/WorkSourceHelper;->mWorkSource:Landroid/os/WorkSource;

    invoke-virtual {v3}, Landroid/os/WorkSource;->size()I

    move-result v3

    if-ge v1, v3, :cond_44

    .line 93
    iget-object v3, p0, Lcom/android/server/wifi/util/WorkSourceHelper;->mWorkSource:Landroid/os/WorkSource;

    invoke-virtual {v3, v1}, Landroid/os/WorkSource;->getPackageName(I)Ljava/lang/String;

    move-result-object v3

    .line 94
    iget-object v4, p0, Lcom/android/server/wifi/util/WorkSourceHelper;->mWorkSource:Landroid/os/WorkSource;

    invoke-virtual {v4, v1}, Landroid/os/WorkSource;->getUid(I)I

    move-result v4

    const/16 v5, 0x3f2

    if-ne v4, v5, :cond_1d

    move v3, v0

    goto :goto_3e

    .line 98
    :cond_1d
    invoke-direct {p0, v4}, Lcom/android/server/wifi/util/WorkSourceHelper;->isPrivileged(I)Z

    move-result v5

    if-eqz v5, :cond_25

    const/4 v3, 0x5

    goto :goto_3e

    .line 100
    :cond_25
    invoke-direct {p0, v3, v4}, Lcom/android/server/wifi/util/WorkSourceHelper;->isSystem(Ljava/lang/String;I)Z

    move-result v4

    if-eqz v4, :cond_2d

    const/4 v3, 0x4

    goto :goto_3e

    .line 102
    :cond_2d
    invoke-direct {p0, v3}, Lcom/android/server/wifi/util/WorkSourceHelper;->isForegroundApp(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_35

    const/4 v3, 0x3

    goto :goto_3e

    .line 104
    :cond_35
    invoke-direct {p0, v3}, Lcom/android/server/wifi/util/WorkSourceHelper;->isForegroundService(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3d

    const/4 v3, 0x2

    goto :goto_3e

    :cond_3d
    const/4 v3, 0x1

    :goto_3e
    if-le v3, v2, :cond_41

    move v2, v3

    :cond_41
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_44
    return v2
.end method

.method public getWorkSource()Landroid/os/WorkSource;
    .registers 1

    .line 130
    iget-object p0, p0, Lcom/android/server/wifi/util/WorkSourceHelper;->mWorkSource:Landroid/os/WorkSource;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 1

    .line 135
    iget-object p0, p0, Lcom/android/server/wifi/util/WorkSourceHelper;->mWorkSource:Landroid/os/WorkSource;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
