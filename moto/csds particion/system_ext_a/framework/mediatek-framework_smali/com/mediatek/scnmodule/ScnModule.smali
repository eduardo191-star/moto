.class public Lcom/mediatek/scnmodule/ScnModule;
.super Ljava/lang/Object;
.source "ScnModule.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "ScnModule"

.field private static final blacklist sGameLibs:[Ljava/lang/String;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 4

    .line 58
    const-string v0, "libUE4.so"

    const-string v1, "libUE5.so"

    const-string v2, "libunity.so"

    const-string v3, "libGame.so"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/scnmodule/ScnModule;->sGameLibs:[Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist hasGameEngine(Ljava/lang/String;Landroid/content/pm/ApplicationInfo;)Z
    .registers 9
    .param p0, "pkgName"    # Ljava/lang/String;
    .param p1, "appInfo"    # Landroid/content/pm/ApplicationInfo;

    .line 117
    sget-object v0, Lcom/mediatek/scnmodule/ScnModule;->sGameLibs:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-ge v3, v1, :cond_41

    aget-object v4, v0, v3

    .line 118
    .local v4, "gameLibName":Ljava/lang/String;
    new-instance v5, Ljava/io/File;

    iget-object v6, p1, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    invoke-direct {v5, v6, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 119
    .local v5, "file":Ljava/io/File;
    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v6

    if-eqz v6, :cond_3e

    .line 120
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[GameDetection] packname: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", lib: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/scnmodule/ScnModule;->log(Ljava/lang/String;)V

    .line 121
    const/4 v0, 0x1

    return v0

    .line 117
    .end local v4    # "gameLibName":Ljava/lang/String;
    .end local v5    # "file":Ljava/io/File;
    :cond_3e
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 124
    :cond_41
    return v2
.end method

.method public static blacklist hasGameFlag(Ljava/lang/String;Landroid/content/pm/ApplicationInfo;)Z
    .registers 5
    .param p0, "pkgName"    # Ljava/lang/String;
    .param p1, "appInfo"    # Landroid/content/pm/ApplicationInfo;

    .line 101
    iget v0, p1, Landroid/content/pm/ApplicationInfo;->flags:I

    const/high16 v1, 0x2000000

    and-int/2addr v0, v1

    const/4 v1, 0x1

    const-string v2, "[GameDetection] packname: "

    if-eqz v0, :cond_25

    .line 102
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", flag: game."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/scnmodule/ScnModule;->log(Ljava/lang/String;)V

    .line 103
    return v1

    .line 104
    :cond_25
    iget v0, p1, Landroid/content/pm/ApplicationInfo;->category:I

    if-nez v0, :cond_44

    .line 105
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", category: game."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/scnmodule/ScnModule;->log(Ljava/lang/String;)V

    .line 106
    return v1

    .line 108
    :cond_44
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist hasSystemFlag(Ljava/lang/String;Landroid/content/pm/ApplicationInfo;)Z
    .registers 4
    .param p0, "pkgName"    # Ljava/lang/String;
    .param p1, "appInfo"    # Landroid/content/pm/ApplicationInfo;

    .line 89
    iget v0, p1, Landroid/content/pm/ApplicationInfo;->flags:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-eqz v0, :cond_7

    .line 90
    return v1

    .line 92
    :cond_7
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist hasVibrate(Ljava/lang/String;Landroid/content/pm/PackageInfo;)Z
    .registers 8
    .param p0, "pkgName"    # Ljava/lang/String;
    .param p1, "packageInfo"    # Landroid/content/pm/PackageInfo;

    .line 133
    const/4 v0, 0x0

    if-eqz p1, :cond_38

    iget-object v1, p1, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    if-eqz v1, :cond_38

    .line 134
    iget-object v1, p1, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    array-length v2, v1

    move v3, v0

    :goto_b
    if-ge v3, v2, :cond_38

    aget-object v4, v1, v3

    .line 135
    .local v4, "permission":Ljava/lang/String;
    const-string v5, "android.permission.VIBRATE"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_35

    .line 136
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[GameDetection] packname: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", permission: android.permission.VIBRATE."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/scnmodule/ScnModule;->log(Ljava/lang/String;)V

    .line 140
    const/4 v0, 0x1

    return v0

    .line 134
    .end local v4    # "permission":Ljava/lang/String;
    :cond_35
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    .line 144
    :cond_38
    return v0
.end method

.method public static blacklist isGameApp(Ljava/lang/String;)Z
    .registers 7
    .param p0, "pkgName"    # Ljava/lang/String;

    .line 189
    invoke-static {}, Landroid/app/AppGlobals;->getPackageManager()Landroid/content/pm/IPackageManager;

    move-result-object v0

    .line 191
    .local v0, "pm":Landroid/content/pm/IPackageManager;
    nop

    .line 192
    const/4 v1, 0x0

    :try_start_6
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v2

    const-wide/16 v3, 0x0

    invoke-interface {v0, p0, v3, v4, v2}, Landroid/content/pm/IPackageManager;->getApplicationInfo(Ljava/lang/String;JI)Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    .line 193
    .local v2, "appInfo":Landroid/content/pm/ApplicationInfo;
    nop

    .line 195
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v3

    .line 194
    const-wide/16 v4, 0x1000

    invoke-interface {v0, p0, v4, v5, v3}, Landroid/content/pm/IPackageManager;->getPackageInfo(Ljava/lang/String;JI)Landroid/content/pm/PackageInfo;

    move-result-object v3

    .line 196
    .local v3, "packageInfo":Landroid/content/pm/PackageInfo;
    if-eqz v2, :cond_4c

    if-eqz v3, :cond_4c

    invoke-static {p0, v2}, Lcom/mediatek/scnmodule/ScnModule;->hasSystemFlag(Ljava/lang/String;Landroid/content/pm/ApplicationInfo;)Z

    move-result v4

    if-eqz v4, :cond_26

    goto :goto_4c

    .line 199
    :cond_26
    invoke-static {p0, v2}, Lcom/mediatek/scnmodule/ScnModule;->hasGameFlag(Ljava/lang/String;Landroid/content/pm/ApplicationInfo;)Z

    move-result v4

    if-eqz v4, :cond_38

    .line 200
    invoke-static {p0, v2}, Lcom/mediatek/scnmodule/ScnModule;->hasGameEngine(Ljava/lang/String;Landroid/content/pm/ApplicationInfo;)Z

    move-result v4

    if-eqz v4, :cond_38

    .line 201
    invoke-static {p0, v3}, Lcom/mediatek/scnmodule/ScnModule;->hasVibrate(Ljava/lang/String;Landroid/content/pm/PackageInfo;)Z

    move-result v4

    if-nez v4, :cond_49

    :cond_38
    nop

    .line 202
    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {p0, v2, v4}, Lcom/mediatek/scnmodule/ScnModule;->isGameAppFileSize(Ljava/lang/String;Landroid/content/pm/ApplicationInfo;I)Z

    move-result v4

    if-eqz v4, :cond_4b

    .line 203
    const/16 v4, 0x14

    invoke-static {p0, v3, v4}, Lcom/mediatek/scnmodule/ScnModule;->isGamePermissionCount(Ljava/lang/String;Landroid/content/pm/PackageInfo;I)Z

    move-result v4
    :try_end_47
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_47} :catch_4d

    if-eqz v4, :cond_4b

    .line 204
    :cond_49
    const/4 v1, 0x1

    return v1

    .line 208
    .end local v2    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .end local v3    # "packageInfo":Landroid/content/pm/PackageInfo;
    :cond_4b
    goto :goto_64

    .line 197
    .restart local v2    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .restart local v3    # "packageInfo":Landroid/content/pm/PackageInfo;
    :cond_4c
    :goto_4c
    return v1

    .line 206
    .end local v2    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .end local v3    # "packageInfo":Landroid/content/pm/PackageInfo;
    :catch_4d
    move-exception v2

    .line 207
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isGameApp exception: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/scnmodule/ScnModule;->loge(Ljava/lang/String;)V

    .line 209
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_64
    return v1
.end method

.method public static blacklist isGameAppFileSize(Ljava/lang/String;Landroid/content/pm/ApplicationInfo;I)Z
    .registers 8
    .param p0, "pkgName"    # Ljava/lang/String;
    .param p1, "appInfo"    # Landroid/content/pm/ApplicationInfo;
    .param p2, "threshold"    # I

    .line 176
    iget-object v0, p1, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    .line 177
    .local v0, "apkFilePath":Ljava/lang/String;
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 178
    .local v1, "apkFile":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    long-to-int v2, v2

    .line 179
    .local v2, "apkFileSize":I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[GameDetection] packname: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", apkSize: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/scnmodule/ScnModule;->log(Ljava/lang/String;)V

    .line 180
    if-le v2, p2, :cond_36

    const/4 v3, 0x1

    return v3

    .line 181
    :cond_36
    const/4 v3, 0x0

    return v3
.end method

.method public static blacklist isGamePermissionCount(Ljava/lang/String;Landroid/content/pm/PackageInfo;I)Z
    .registers 6
    .param p0, "pkgName"    # Ljava/lang/String;
    .param p1, "packageInfo"    # Landroid/content/pm/PackageInfo;
    .param p2, "threshold"    # I

    .line 155
    if-eqz p1, :cond_33

    iget-object v0, p1, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    if-eqz v0, :cond_33

    .line 156
    iget-object v0, p1, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    array-length v0, v0

    .line 157
    .local v0, "permissionCount":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[GameDetection] packname: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", permissionCount: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/scnmodule/ScnModule;->log(Ljava/lang/String;)V

    .line 163
    if-le v0, p2, :cond_33

    const/4 v1, 0x1

    return v1

    .line 165
    .end local v0    # "permissionCount":I
    :cond_33
    const/4 v0, 0x0

    return v0
.end method

.method private static blacklist log(Ljava/lang/String;)V
    .registers 3
    .param p0, "info"    # Ljava/lang/String;

    .line 72
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ScnModule"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    return-void
.end method

.method private static blacklist logd(Ljava/lang/String;)V
    .registers 3
    .param p0, "info"    # Ljava/lang/String;

    .line 76
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ScnModule"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    return-void
.end method

.method private static blacklist loge(Ljava/lang/String;)V
    .registers 3
    .param p0, "info"    # Ljava/lang/String;

    .line 80
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ERR: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ScnModule"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 81
    return-void
.end method

.method public static native blacklist nativeNotifyAppisGame(Ljava/lang/String;Ljava/lang/String;II)I
.end method

.method public static blacklist notifyAppisGame(ILjava/lang/String;Ljava/lang/String;I)Z
    .registers 5
    .param p0, "pid"    # I
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "actName"    # Ljava/lang/String;
    .param p3, "state"    # I

    .line 219
    const/4 v0, 0x0

    .line 220
    .local v0, "isgame":Z
    invoke-static {p1}, Lcom/mediatek/scnmodule/ScnModule;->isGameApp(Ljava/lang/String;)Z

    move-result v0

    .line 221
    if-eqz v0, :cond_a

    .line 222
    invoke-static {p1, p2, p0, p3}, Lcom/mediatek/scnmodule/ScnModule;->nativeNotifyAppisGame(Ljava/lang/String;Ljava/lang/String;II)I

    .line 224
    :cond_a
    return v0
.end method
