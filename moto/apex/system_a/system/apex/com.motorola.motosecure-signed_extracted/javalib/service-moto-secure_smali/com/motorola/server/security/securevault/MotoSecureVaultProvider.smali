.class public Lcom/motorola/server/security/securevault/MotoSecureVaultProvider;
.super Landroid/content/ContentProvider;
.source "MotoSecureVaultProvider.java"


# static fields
.field public static final AUTHORITY:Ljava/lang/String; = "com.motorola.server.security.securevault.provider"

.field public static final BASE_URI_PATH:Ljava/lang/String; = "content://com.motorola.server.security.securevault.provider/"

.field public static final CUSTOM_ICON_DIR:Ljava/lang/String; = "/data/system/media/"

.field public static final CUSTOM_ICON_FILE_NAME:Ljava/lang/String; = "customicon.png"

.field public static final CUSTOM_ICON_KEY:Ljava/lang/String; = "customicon"

.field public static final CUSTOM_ICON_URI_KEY:Ljava/lang/String; = "content://com.motorola.server.security.securevault.provider/customicon?"

.field private static final LOG_TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 37
    const-class v0, Lcom/motorola/server/security/securevault/MotoSecureVaultProvider;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/security/securevault/MotoSecureVaultProvider;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .registers 8

    .line 88
    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object p0

    const-class p2, Lcom/motorola/internal/security/MotoSecurityManager;

    invoke-virtual {p0, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/motorola/internal/security/MotoSecurityManager;

    const/4 p2, 0x0

    if-nez p0, :cond_17

    .line 91
    sget-object p0, Lcom/motorola/server/security/securevault/MotoSecureVaultProvider;->LOG_TAG:Ljava/lang/String;

    const-string p1, "MotoSecurityManager is null"

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object p2

    .line 95
    :cond_17
    const-string v0, "field_package_to_move"

    invoke-virtual {p3, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 96
    const-string v1, "field_package_user"

    invoke-virtual {p3, v1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    const/4 v1, 0x0

    if-eqz p3, :cond_31

    .line 100
    instance-of v2, p3, Landroid/os/UserHandle;

    if-eqz v2, :cond_31

    .line 101
    check-cast p3, Landroid/os/UserHandle;

    .line 102
    invoke-virtual {p3}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p3

    goto :goto_32

    :cond_31
    move p3, v1

    .line 105
    :goto_32
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    const v3, -0x600cd613

    if-eq v2, v3, :cond_3c

    goto :goto_55

    :cond_3c
    const-string v2, "method_can_move_app_to_vault"

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_55

    if-nez p3, :cond_4a

    .line 109
    invoke-virtual {p0, v0}, Lcom/motorola/internal/security/MotoSecurityManager;->canAppBeInstalled(Ljava/lang/String;)Z

    move-result v1

    .line 111
    :cond_4a
    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    .line 112
    const-string p1, "field_can_move_package"

    invoke-virtual {p0, p1, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    return-object p0

    .line 115
    :cond_55
    :goto_55
    sget-object p0, Lcom/motorola/server/security/securevault/MotoSecureVaultProvider;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Method not recognized"

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object p2
.end method

.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 4

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .registers 2

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .registers 3

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public onCreate()Z
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public openFile(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 74
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p0

    .line 75
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p2

    const v0, -0x5e3d5896

    if-eq p2, v0, :cond_e

    goto :goto_37

    :cond_e
    const-string p2, "customicon"

    invoke-virtual {p0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_37

    .line 77
    invoke-virtual {p1}, Landroid/net/Uri;->getQuery()Ljava/lang/String;

    move-result-object p0

    .line 78
    new-instance p1, Ljava/io/File;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "/data/system/media/"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/high16 p0, 0x10000000

    .line 79
    invoke-static {p1, p0}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object p0

    return-object p0

    :cond_37
    :goto_37
    const/4 p0, 0x0

    return-object p0
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .registers 6

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 5

    .line 0
    const/4 p0, 0x0

    return p0
.end method
