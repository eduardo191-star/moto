.class Lsun/nio/fs/MimeTypesFileTypeDetector;
.super Lsun/nio/fs/AbstractFileTypeDetector;
.source "MimeTypesFileTypeDetector.java"


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 47
    invoke-direct {p0}, Lsun/nio/fs/AbstractFileTypeDetector;-><init>()V

    return-void
.end method


# virtual methods
.method protected blacklist implProbeContentType(Ljava/nio/file/Path;)Ljava/lang/String;
    .registers 6
    .param p1, "path"    # Ljava/nio/file/Path;

    .line 69
    invoke-interface {p1}, Ljava/nio/file/Path;->getFileName()Ljava/nio/file/Path;

    move-result-object v0

    .line 70
    .local v0, "fn":Ljava/nio/file/Path;
    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 71
    return-object v1

    .line 73
    :cond_8
    invoke-interface {v0}, Ljava/nio/file/Path;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lsun/nio/fs/AbstractFileTypeDetector;->getExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 74
    .local v2, "ext":Ljava/lang/String;
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_17

    .line 75
    return-object v1

    .line 87
    :cond_17
    invoke-static {}, Llibcore/content/type/MimeMap;->getDefault()Llibcore/content/type/MimeMap;

    move-result-object v1

    invoke-virtual {v1, v2}, Llibcore/content/type/MimeMap;->guessMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 89
    .local v1, "mimeType":Ljava/lang/String;
    if-nez v1, :cond_25

    .line 90
    invoke-virtual {p0, v2}, Lsun/nio/fs/AbstractFileTypeDetector;->getExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 91
    :cond_25
    if-nez v1, :cond_2d

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_17

    .line 93
    :cond_2d
    return-object v1
.end method
