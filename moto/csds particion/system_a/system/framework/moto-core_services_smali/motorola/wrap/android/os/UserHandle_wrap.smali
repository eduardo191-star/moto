.class public Lmotorola/wrap/android/os/UserHandle_wrap;
.super Ljava/lang/Object;
.source "UserHandle_wrap.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation


# static fields
.field public static final USER_SYSTEM:I


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    return-void
.end method

.method public static getAppId(I)I
    .registers 2
    .param p0, "uid"    # I

    .line 30
    invoke-static {p0}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v0

    return v0
.end method

.method public static getIdentifier(Landroid/os/UserHandle;)I
    .registers 2
    .param p0, "userHandle"    # Landroid/os/UserHandle;

    .line 51
    invoke-virtual {p0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v0

    return v0
.end method

.method public static getUserHandle(I)Landroid/os/UserHandle;
    .registers 2
    .param p0, "userId"    # I

    .line 34
    invoke-static {p0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v0

    return-object v0
.end method

.method public static getUserId(I)I
    .registers 2
    .param p0, "uid"    # I

    .line 26
    invoke-static {p0}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v0

    return v0
.end method

.method public static isAppCloneUser(I)Z
    .registers 2
    .param p0, "userId"    # I

    .line 47
    invoke-static {p0}, Landroid/os/UserHandle;->isAppCloneUser(I)Z

    move-result v0

    return v0
.end method

.method public static isSystemOrAppCloneUser(I)Z
    .registers 2
    .param p0, "userId"    # I

    .line 39
    invoke-static {p0}, Landroid/os/UserHandle;->isSystemOrAppCloneUser(I)Z

    move-result v0

    return v0
.end method

.method public static myUserId()I
    .registers 1

    .line 43
    invoke-static {}, Landroid/os/UserHandle;->myUserId()I

    move-result v0

    return v0
.end method
