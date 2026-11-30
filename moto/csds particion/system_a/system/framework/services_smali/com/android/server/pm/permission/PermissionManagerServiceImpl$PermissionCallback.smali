.class Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;
.super Ljava/lang/Object;
.source "PermissionManagerServiceImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/pm/permission/PermissionManagerServiceImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PermissionCallback"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 5300
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onGidsChanged(II)V
    .registers 3
    .param p1, "appId"    # I
    .param p2, "userId"    # I

    .line 5301
    return-void
.end method

.method public onInstallPermissionGranted()V
    .registers 1

    .line 5304
    return-void
.end method

.method public onInstallPermissionRevoked()V
    .registers 1

    .line 5310
    return-void
.end method

.method public onInstallPermissionUpdated()V
    .registers 1

    .line 5313
    return-void
.end method

.method public onPermissionChanged()V
    .registers 1

    .line 5302
    return-void
.end method

.method public onPermissionGranted(II)V
    .registers 3
    .param p1, "uid"    # I
    .param p2, "userId"    # I

    .line 5303
    return-void
.end method

.method public onPermissionRemoved()V
    .registers 1

    .line 5312
    return-void
.end method

.method public onPermissionRevoked(IILjava/lang/String;)V
    .registers 10
    .param p1, "uid"    # I
    .param p2, "userId"    # I
    .param p3, "reason"    # Ljava/lang/String;

    .line 5306
    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/pm/permission/PermissionManagerServiceImpl$PermissionCallback;->onPermissionRevoked(IILjava/lang/String;ZLjava/lang/String;)V

    .line 5307
    return-void
.end method

.method public onPermissionRevoked(IILjava/lang/String;ZLjava/lang/String;)V
    .registers 6
    .param p1, "uid"    # I
    .param p2, "userId"    # I
    .param p3, "reason"    # Ljava/lang/String;
    .param p4, "overrideKill"    # Z
    .param p5, "permissionName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 5309
    return-void
.end method

.method public onPermissionUpdated([IZI)V
    .registers 4
    .param p1, "userIds"    # [I
    .param p2, "sync"    # Z
    .param p3, "appId"    # I

    .line 5311
    return-void
.end method
