.class Lcom/android/server/net/ct/CompatibilityVersion;
.super Ljava/lang/Object;
.source "CompatibilityVersion.java"


# static fields
.field private static sRootDirectory:Ljava/io/File;


# instance fields
.field private final mCompatVersion:Ljava/lang/String;

.field private final mContentUrl:Ljava/lang/String;

.field private final mCurrentLogsDirSymlink:Ljava/io/File;

.field private final mLogListProvider:Lcom/android/server/net/ct/LogListFile$Provider;

.field private final mMetadataUrl:Ljava/lang/String;

.field private final mVersionDirectory:Ljava/io/File;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 40
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/misc/keychain/ct/"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/android/server/net/ct/CompatibilityVersion;->sRootDirectory:Ljava/io/File;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput-object p1, p0, Lcom/android/server/net/ct/CompatibilityVersion;->mCompatVersion:Ljava/lang/String;

    .line 56
    iput-object p2, p0, Lcom/android/server/net/ct/CompatibilityVersion;->mMetadataUrl:Ljava/lang/String;

    .line 57
    iput-object p3, p0, Lcom/android/server/net/ct/CompatibilityVersion;->mContentUrl:Ljava/lang/String;

    .line 58
    new-instance p2, Ljava/io/File;

    sget-object p3, Lcom/android/server/net/ct/CompatibilityVersion;->sRootDirectory:Ljava/io/File;

    invoke-direct {p2, p3, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/android/server/net/ct/CompatibilityVersion;->mVersionDirectory:Ljava/io/File;

    .line 59
    new-instance p1, Ljava/io/File;

    const-string p3, "current"

    invoke-direct {p1, p2, p3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/android/server/net/ct/CompatibilityVersion;->mCurrentLogsDirSymlink:Ljava/io/File;

    .line 61
    new-instance p1, Lcom/android/server/net/ct/LogListFileProviderJson;

    invoke-direct {p1, p2}, Lcom/android/server/net/ct/LogListFileProviderJson;-><init>(Ljava/io/File;)V

    iput-object p1, p0, Lcom/android/server/net/ct/CompatibilityVersion;->mLogListProvider:Lcom/android/server/net/ct/LogListFile$Provider;

    return-void
.end method

.method private deleteOldLogDirectories()V
    .registers 7

    .line 225
    iget-object v0, p0, Lcom/android/server/net/ct/CompatibilityVersion;->mVersionDirectory:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_37

    .line 228
    :cond_9
    iget-object v0, p0, Lcom/android/server/net/ct/CompatibilityVersion;->mCurrentLogsDirSymlink:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0

    .line 229
    iget-object p0, p0, Lcom/android/server/net/ct/CompatibilityVersion;->mVersionDirectory:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_17
    if-ge v2, v1, :cond_37

    aget-object v3, p0, v2

    .line 230
    invoke-virtual {v3}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_34

    .line 231
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "logs-"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_34

    .line 232
    invoke-static {v3}, Lcom/android/server/net/ct/DirectoryUtils;->removeDir(Ljava/io/File;)Z

    :cond_34
    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    :cond_37
    :goto_37
    return-void
.end method

.method static setRootDirectoryForTesting(Ljava/io/File;)V
    .registers 1

    .line 66
    sput-object p0, Lcom/android/server/net/ct/CompatibilityVersion;->sRootDirectory:Ljava/io/File;

    return-void
.end method


# virtual methods
.method delete()V
    .registers 3

    .line 219
    iget-object v0, p0, Lcom/android/server/net/ct/CompatibilityVersion;->mVersionDirectory:Ljava/io/File;

    invoke-static {v0}, Lcom/android/server/net/ct/DirectoryUtils;->removeDir(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_1d

    .line 220
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Could not delete compatibility version directory "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/net/ct/CompatibilityVersion;->mVersionDirectory:Ljava/io/File;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "CompatibilityVersion"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1d
    return-void
.end method

.method getCompatVersion()Ljava/lang/String;
    .registers 1

    .line 187
    iget-object p0, p0, Lcom/android/server/net/ct/CompatibilityVersion;->mCompatVersion:Ljava/lang/String;

    return-object p0
.end method

.method getContentPropertyName()Ljava/lang/String;
    .registers 2

    .line 203
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lcom/android/server/net/ct/CompatibilityVersion;->mCompatVersion:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "_content_download_id"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method getContentUrl()Ljava/lang/String;
    .registers 1

    .line 199
    iget-object p0, p0, Lcom/android/server/net/ct/CompatibilityVersion;->mContentUrl:Ljava/lang/String;

    return-object p0
.end method

.method getMetadataPropertyName()Ljava/lang/String;
    .registers 2

    .line 195
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p0, p0, Lcom/android/server/net/ct/CompatibilityVersion;->mCompatVersion:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "_metadata_download_id"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method getMetadataUrl()Ljava/lang/String;
    .registers 1

    .line 191
    iget-object p0, p0, Lcom/android/server/net/ct/CompatibilityVersion;->mMetadataUrl:Ljava/lang/String;

    return-object p0
.end method

.method install(Ljava/io/InputStream;Lcom/android/server/net/ct/LogListFile;Lcom/android/server/net/ct/LogListUpdateStatus$Builder;)Lcom/android/server/net/ct/LogListUpdateStatus;
    .registers 9

    .line 151
    sget-object v0, Lcom/android/server/net/ct/CompatibilityVersion;->sRootDirectory:Ljava/io/File;

    invoke-static {v0}, Lcom/android/server/net/ct/DirectoryUtils;->makeDir(Ljava/io/File;)V

    .line 152
    iget-object v0, p0, Lcom/android/server/net/ct/CompatibilityVersion;->mVersionDirectory:Ljava/io/File;

    invoke-static {v0}, Lcom/android/server/net/ct/DirectoryUtils;->makeDir(Ljava/io/File;)V

    .line 154
    invoke-virtual {p2}, Lcom/android/server/net/ct/LogListFile;->directory()Ljava/io/File;

    move-result-object p2

    .line 157
    :try_start_e
    invoke-static {p2}, Lcom/android/server/net/ct/DirectoryUtils;->makeDir(Ljava/io/File;)V

    .line 160
    new-instance v0, Ljava/io/File;

    const-string v1, "log_list.json"

    invoke-direct {v0, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 161
    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/nio/file/CopyOption;

    invoke-static {p1, v1, v2}, Ljava/nio/file/Files;->copy(Ljava/io/InputStream;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long p1, v1, v3

    if-eqz p1, :cond_75

    .line 164
    invoke-static {v0}, Lcom/android/server/net/ct/DirectoryUtils;->setWorldReadable(Ljava/io/File;)V

    .line 167
    new-instance p1, Ljava/io/File;

    iget-object v0, p0, Lcom/android/server/net/ct/CompatibilityVersion;->mVersionDirectory:Ljava/io/File;

    const-string v1, "new_symlink"

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_35
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_35} :catch_6a
    .catch Ljava/lang/RuntimeException; {:try_start_e .. :try_end_35} :catch_6a

    .line 169
    :try_start_35
    invoke-virtual {p2}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/system/Os;->symlink(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_40
    .catch Landroid/system/ErrnoException; {:try_start_35 .. :try_end_40} :catch_6c
    .catch Ljava/io/IOException; {:try_start_35 .. :try_end_40} :catch_6a
    .catch Ljava/lang/RuntimeException; {:try_start_35 .. :try_end_40} :catch_6a

    .line 175
    :try_start_40
    iget-object v0, p0, Lcom/android/server/net/ct/CompatibilityVersion;->mCurrentLogsDirSymlink:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    :try_end_49
    .catch Ljava/io/IOException; {:try_start_40 .. :try_end_49} :catch_6a
    .catch Ljava/lang/RuntimeException; {:try_start_40 .. :try_end_49} :catch_6a

    .line 181
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "New logs installed at "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "CompatibilityVersion"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 182
    invoke-direct {p0}, Lcom/android/server/net/ct/CompatibilityVersion;->deleteOldLogDirectories()V

    .line 183
    sget-object p0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->SUCCESS:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    invoke-virtual {p3, p0}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->setState(Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;)Lcom/android/server/net/ct/LogListUpdateStatus$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->build()Lcom/android/server/net/ct/LogListUpdateStatus;

    move-result-object p0

    return-object p0

    :catch_6a
    move-exception p0

    goto :goto_7d

    :catch_6c
    move-exception p0

    .line 171
    :try_start_6d
    new-instance p1, Ljava/io/IOException;

    const-string p3, "Failed to create symlink"

    invoke-direct {p1, p3, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 162
    :cond_75
    new-instance p0, Ljava/io/IOException;

    const-string p1, "The log list appears empty"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_7d
    .catch Ljava/io/IOException; {:try_start_6d .. :try_end_7d} :catch_6a
    .catch Ljava/lang/RuntimeException; {:try_start_6d .. :try_end_7d} :catch_6a

    .line 177
    :goto_7d
    invoke-static {p2}, Lcom/android/server/net/ct/DirectoryUtils;->removeDir(Ljava/io/File;)Z

    .line 178
    throw p0
.end method

.method install(Ljava/io/InputStream;Lcom/android/server/net/ct/LogListUpdateStatus$Builder;)Lcom/android/server/net/ct/LogListUpdateStatus;
    .registers 7

    .line 79
    const-string v0, "CompatibilityVersion"

    invoke-virtual {p1}, Ljava/io/InputStream;->readAllBytes()[B

    move-result-object p1

    .line 83
    :try_start_6
    iget-object v1, p0, Lcom/android/server/net/ct/CompatibilityVersion;->mLogListProvider:Lcom/android/server/net/ct/LogListFile$Provider;

    invoke-interface {v1, p1}, Lcom/android/server/net/ct/LogListFile$Provider;->fromBytes([B)Lcom/android/server/net/ct/LogListFile;

    move-result-object v1
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_c} :catch_52

    .line 89
    invoke-virtual {p0, v1}, Lcom/android/server/net/ct/CompatibilityVersion;->shouldInstall(Lcom/android/server/net/ct/LogListFile;)Z

    move-result v2

    if-nez v2, :cond_40

    .line 90
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Lcom/android/server/net/ct/LogListFile;->directory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " already exists, skipping install."

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    invoke-direct {p0}, Lcom/android/server/net/ct/CompatibilityVersion;->deleteOldLogDirectories()V

    .line 93
    invoke-virtual {v1}, Lcom/android/server/net/ct/LogListFile;->timestamp()J

    move-result-wide p0

    invoke-virtual {p2, p0, p1}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->setLogListTimestamp(J)Lcom/android/server/net/ct/LogListUpdateStatus$Builder;

    move-result-object p0

    sget-object p1, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->VERSION_ALREADY_EXISTS:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    .line 94
    invoke-virtual {p0, p1}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->setState(Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;)Lcom/android/server/net/ct/LogListUpdateStatus$Builder;

    move-result-object p0

    .line 95
    invoke-virtual {p0}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->build()Lcom/android/server/net/ct/LogListUpdateStatus;

    move-result-object p0

    return-object p0

    .line 98
    :cond_40
    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-direct {v0, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 101
    invoke-virtual {v1}, Lcom/android/server/net/ct/LogListFile;->timestamp()J

    move-result-wide v2

    invoke-virtual {p2, v2, v3}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->setLogListTimestamp(J)Lcom/android/server/net/ct/LogListUpdateStatus$Builder;

    move-result-object p1

    .line 98
    invoke-virtual {p0, v0, v1, p1}, Lcom/android/server/net/ct/CompatibilityVersion;->install(Ljava/io/InputStream;Lcom/android/server/net/ct/LogListFile;Lcom/android/server/net/ct/LogListUpdateStatus$Builder;)Lcom/android/server/net/ct/LogListUpdateStatus;

    move-result-object p0

    return-object p0

    :catch_52
    move-exception p0

    .line 85
    const-string p1, "invalid log list format"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 86
    sget-object p0, Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;->LOG_LIST_INVALID:Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;

    invoke-virtual {p2, p0}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->setState(Lcom/android/server/net/ct/CertificateTransparencyLogger$CTLogListUpdateState;)Lcom/android/server/net/ct/LogListUpdateStatus$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/net/ct/LogListUpdateStatus$Builder;->build()Lcom/android/server/net/ct/LogListUpdateStatus;

    move-result-object p0

    return-object p0
.end method

.method shouldInstall(Lcom/android/server/net/ct/LogListFile;)Z
    .registers 8

    .line 105
    invoke-virtual {p1}, Lcom/android/server/net/ct/LogListFile;->directory()Ljava/io/File;

    move-result-object v0

    .line 108
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_c

    return v2

    .line 114
    :cond_c
    invoke-virtual {v0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lcom/android/server/net/ct/CompatibilityVersion;->mCurrentLogsDirSymlink:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v3, "CompatibilityVersion"

    if-nez v1, :cond_36

    .line 115
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " installation failed, reattempt."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    invoke-static {v0}, Lcom/android/server/net/ct/DirectoryUtils;->removeDir(Ljava/io/File;)Z

    return v2

    .line 122
    :cond_36
    :try_start_36
    iget-object p0, p0, Lcom/android/server/net/ct/CompatibilityVersion;->mLogListProvider:Lcom/android/server/net/ct/LogListFile$Provider;

    invoke-virtual {p1}, Lcom/android/server/net/ct/LogListFile;->file()Ljava/io/File;

    move-result-object v1

    invoke-interface {p0, v1}, Lcom/android/server/net/ct/LogListFile$Provider;->fromFile(Ljava/io/File;)Lcom/android/server/net/ct/LogListFile;

    move-result-object p0
    :try_end_40
    .catch Ljava/io/IOException; {:try_start_36 .. :try_end_40} :catch_57

    .line 131
    invoke-virtual {p0}, Lcom/android/server/net/ct/LogListFile;->timestamp()J

    move-result-wide v4

    invoke-virtual {p1}, Lcom/android/server/net/ct/LogListFile;->timestamp()J

    move-result-wide p0

    cmp-long p0, v4, p0

    if-gez p0, :cond_55

    .line 132
    const-string p0, "The new log list has a later timestamp."

    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 133
    invoke-static {v0}, Lcom/android/server/net/ct/DirectoryUtils;->removeDir(Ljava/io/File;)Z

    return v2

    :cond_55
    const/4 p0, 0x0

    return p0

    :catch_57
    move-exception p0

    .line 124
    const-string p1, "The existing log list is not valid"

    invoke-static {v3, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 125
    invoke-static {v0}, Lcom/android/server/net/ct/DirectoryUtils;->removeDir(Ljava/io/File;)Z

    return v2
.end method
