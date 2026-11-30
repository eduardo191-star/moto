.class public abstract Lcom/android/role/controller/model/VisibilityMixin;
.super Ljava/lang/Object;
.source "VisibilityMixin.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "VisibilityMixin"


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public static isVisible(Ljava/lang/String;ZLandroid/os/UserHandle;Landroid/content/Context;)Z
    .registers 6

    if-eqz p1, :cond_7

    .line 54
    invoke-static {p3}, Lcom/android/role/controller/util/ResourceUtils;->getPermissionControllerResources(Landroid/content/Context;)Landroid/content/res/Resources;

    move-result-object p2

    goto :goto_b

    :cond_7
    invoke-virtual {p3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    :goto_b
    if-eqz p1, :cond_10

    .line 56
    sget-object p1, Lcom/android/role/controller/util/ResourceUtils;->RESOURCE_PACKAGE_NAME_PERMISSION_CONTROLLER:Ljava/lang/String;

    goto :goto_12

    :cond_10
    const-string p1, "android"

    .line 58
    :goto_12
    const-string p3, "bool"

    invoke-virtual {p2, p0, p3, p1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    const/4 p3, 0x1

    if-nez p1, :cond_2f

    .line 60
    sget-object p1, Lcom/android/role/controller/model/VisibilityMixin;->LOG_TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Cannot find resource for visibility: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return p3

    .line 64
    :cond_2f
    :try_start_2f
    invoke-virtual {p2, p1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0
    :try_end_33
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_2f .. :try_end_33} :catch_34

    return p0

    :catch_34
    move-exception p1

    .line 66
    sget-object p2, Lcom/android/role/controller/model/VisibilityMixin;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cannot get resource for visibility: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return p3
.end method
