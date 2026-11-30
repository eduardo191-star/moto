.class public Lcom/android/server/art/ArtManagedInstallFileHelper$Injector;
.super Ljava/lang/Object;
.source "ArtManagedInstallFileHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/ArtManagedInstallFileHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Injector"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 290
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public exists(Ljava/lang/String;)Z
    .registers 3

    const/4 p0, 0x0

    .line 300
    new-array v0, p0, [Ljava/lang/String;

    invoke-static {p1, v0}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p1

    new-array p0, p0, [Ljava/nio/file/LinkOption;

    invoke-static {p1, p0}, Ljava/nio/file/Files;->exists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result p0

    return p0
.end method

.method public getVerifiedSigningInfo(Ljava/lang/String;I)Landroid/content/pm/SigningInfo;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/pm/SigningInfoException;
        }
    .end annotation

    .line 296
    invoke-static {p1, p2}, Landroid/content/pm/PackageManager;->getVerifiedSigningInfo(Ljava/lang/String;I)Landroid/content/pm/SigningInfo;

    move-result-object p0

    return-object p0
.end method

.method public isFile(Ljava/io/File;)Z
    .registers 2

    .line 313
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p0

    return p0
.end method

.method public listFiles(Ljava/io/File;)[Ljava/io/File;
    .registers 2

    .line 309
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method public needFixupForB460251001()Z
    .registers 2

    .line 305
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x24

    if-gt p0, v0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method
