.class public final Lcom/mediatek/boostfwk/utils/Util;
.super Ljava/lang/Object;
.source "Util.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "SBE-Util"

.field private static final blacklist sGameLibs:[Ljava/lang/String;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 63
    const-string v0, "libGame.so"

    const-string v1, "libhegame.so"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/boostfwk/utils/Util;->sGameLibs:[Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist IsFullScreen(Landroid/view/WindowManager$LayoutParams;)Z
    .registers 3
    .param p0, "attrs"    # Landroid/view/WindowManager$LayoutParams;

    .line 116
    if-eqz p0, :cond_b

    iget v0, p0, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/16 v1, 0x400

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_b

    .line 119
    const/4 v0, 0x1

    return v0

    .line 121
    :cond_b
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist getRefreshRate()F
    .registers 2

    .line 130
    invoke-static {}, Landroid/hardware/display/DisplayManagerGlobal;->getInstance()Landroid/hardware/display/DisplayManagerGlobal;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/hardware/display/DisplayManagerGlobal;->getDisplayInfo(I)Landroid/view/DisplayInfo;

    move-result-object v0

    .line 132
    .local v0, "di":Landroid/view/DisplayInfo;
    invoke-virtual {v0}, Landroid/view/DisplayInfo;->getMode()Landroid/view/Display$Mode;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v1

    return v1
.end method

.method public static blacklist isEmptyStr(Ljava/lang/CharSequence;)Z
    .registers 2
    .param p0, "str"    # Ljava/lang/CharSequence;

    .line 145
    if-eqz p0, :cond_b

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_b

    :cond_9
    const/4 v0, 0x0

    goto :goto_c

    :cond_b
    :goto_b
    const/4 v0, 0x1

    :goto_c
    return v0
.end method

.method public static blacklist isGameApp(Ljava/lang/String;)Z
    .registers 11
    .param p0, "pkgName"    # Ljava/lang/String;

    .line 67
    invoke-static {}, Landroid/app/AppGlobals;->getPackageManager()Landroid/content/pm/IPackageManager;

    move-result-object v0

    .line 69
    .local v0, "pm":Landroid/content/pm/IPackageManager;
    nop

    .line 70
    const/4 v1, 0x0

    :try_start_6
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v2

    .line 69
    const-wide/16 v3, 0x0

    invoke-interface {v0, p0, v3, v4, v2}, Landroid/content/pm/IPackageManager;->getApplicationInfo(Ljava/lang/String;JI)Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    .line 71
    .local v2, "appInfo":Landroid/content/pm/ApplicationInfo;
    const/4 v3, 0x1

    if-nez v2, :cond_14

    .line 73
    return v3

    .line 76
    :cond_14
    if-eqz v2, :cond_1e

    iget v4, v2, Landroid/content/pm/ApplicationInfo;->flags:I

    const/high16 v5, 0x2000000

    and-int/2addr v4, v5

    if-ne v4, v5, :cond_1e

    .line 78
    return v3

    .line 80
    :cond_1e
    sget-object v4, Lcom/mediatek/boostfwk/utils/Util;->sGameLibs:[Ljava/lang/String;

    array-length v5, v4

    move v6, v1

    :goto_22
    if-ge v6, v5, :cond_37

    aget-object v7, v4, v6

    .line 81
    .local v7, "gameLibName":Ljava/lang/String;
    new-instance v8, Ljava/io/File;

    iget-object v9, v2, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    invoke-direct {v8, v9, v7}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 82
    .local v8, "file":Ljava/io/File;
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v9
    :try_end_31
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_31} :catch_38

    if-eqz v9, :cond_34

    .line 83
    return v3

    .line 80
    .end local v7    # "gameLibName":Ljava/lang/String;
    .end local v8    # "file":Ljava/io/File;
    :cond_34
    add-int/lit8 v6, v6, 0x1

    goto :goto_22

    .line 89
    .end local v2    # "appInfo":Landroid/content/pm/ApplicationInfo;
    :cond_37
    goto :goto_51

    .line 87
    :catch_38
    move-exception v2

    .line 88
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isGameApp exception :"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "SBE-Util"

    invoke-static {v4, v3}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLoge(Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_51
    return v1
.end method

.method public static blacklist isMainThread()Z
    .registers 2

    .line 136
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    if-ne v0, v1, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method public static blacklist isSystemApp(Ljava/lang/String;)Z
    .registers 6
    .param p0, "pkgName"    # Ljava/lang/String;

    .line 95
    invoke-static {}, Landroid/app/AppGlobals;->getPackageManager()Landroid/content/pm/IPackageManager;

    move-result-object v0

    .line 97
    .local v0, "pm":Landroid/content/pm/IPackageManager;
    nop

    .line 98
    const/4 v1, 0x0

    :try_start_6
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v2

    .line 97
    const-wide/16 v3, 0x0

    invoke-interface {v0, p0, v3, v4, v2}, Landroid/content/pm/IPackageManager;->getApplicationInfo(Ljava/lang/String;JI)Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    .line 99
    .local v2, "appInfo":Landroid/content/pm/ApplicationInfo;
    if-nez v2, :cond_13

    .line 100
    return v1

    .line 103
    :cond_13
    if-eqz v2, :cond_22

    iget v3, v2, Landroid/content/pm/ApplicationInfo;->flags:I

    const/4 v4, 0x1

    and-int/2addr v3, v4

    if-nez v3, :cond_21

    iget v3, v2, Landroid/content/pm/ApplicationInfo;->flags:I
    :try_end_1d
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_1d} :catch_23

    and-int/lit16 v3, v3, 0x80

    if-eqz v3, :cond_22

    .line 106
    :cond_21
    return v4

    .line 110
    .end local v2    # "appInfo":Landroid/content/pm/ApplicationInfo;
    :cond_22
    goto :goto_3c

    .line 108
    :catch_23
    move-exception v2

    .line 109
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isSystemApp exception :"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "SBE-Util"

    invoke-static {v4, v3}, Lcom/mediatek/boostfwk/utils/LogUtil;->mLoge(Ljava/lang/String;Ljava/lang/String;)V

    .line 111
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_3c
    return v1
.end method
