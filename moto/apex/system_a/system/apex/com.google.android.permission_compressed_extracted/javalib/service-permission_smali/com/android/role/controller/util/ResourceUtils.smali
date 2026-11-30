.class public abstract Lcom/android/role/controller/util/ResourceUtils;
.super Ljava/lang/Object;
.source "ResourceUtils.java"


# static fields
.field public static RESOURCE_PACKAGE_NAME_PERMISSION_CONTROLLER:Ljava/lang/String; = "com.android.permissioncontroller"


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method private static getPermissionControllerContext(Landroid/content/Context;)Landroid/content/Context;
    .registers 3

    .line 45
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-static {}, Lcom/android/permission/jarjar/android/permission/flags/Flags;->systemServerRoleControllerEnabled()Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_24

    .line 50
    :cond_d
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/pm/PackageManager;->getPermissionControllerPackageName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 52
    :try_start_16
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object p0
    :try_end_1a
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_16 .. :try_end_1a} :catch_1b

    return-object p0

    :catch_1b
    move-exception p0

    .line 54
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Cannot create PermissionController context"

    invoke-direct {v0, v1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :cond_24
    :goto_24
    return-object p0
.end method

.method public static getPermissionControllerResources(Landroid/content/Context;)Landroid/content/res/Resources;
    .registers 1

    .line 40
    invoke-static {p0}, Lcom/android/role/controller/util/ResourceUtils;->getPermissionControllerContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    return-object p0
.end method
