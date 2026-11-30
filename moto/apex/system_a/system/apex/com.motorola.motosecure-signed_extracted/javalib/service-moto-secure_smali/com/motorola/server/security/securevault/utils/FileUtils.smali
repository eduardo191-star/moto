.class public abstract Lcom/motorola/server/security/securevault/utils/FileUtils;
.super Ljava/lang/Object;
.source "FileUtils.java"


# direct methods
.method public static deleteFile(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 62
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_e

    .line 64
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :cond_e
    return-void
.end method

.method public static saveFile(Ljava/io/InputStream;Ljava/lang/String;Ljava/lang/String;)V
    .registers 9

    .line 19
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 20
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez p1, :cond_16

    .line 21
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 22
    invoke-virtual {v0, v2, v1}, Ljava/io/File;->setReadable(ZZ)Z

    .line 23
    invoke-virtual {v0, v2, v1}, Ljava/io/File;->setExecutable(ZZ)Z

    .line 26
    :cond_16
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, v0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 31
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_27

    .line 32
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result p2

    if-eqz p2, :cond_2f

    .line 34
    :cond_27
    invoke-virtual {p1}, Ljava/io/File;->createNewFile()Z

    move-result p2

    if-eqz p2, :cond_2f

    move p2, v2

    goto :goto_30

    :cond_2f
    move p2, v1

    .line 37
    :goto_30
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    const v3, 0x186a0

    .line 39
    new-array v3, v3, [B

    .line 40
    :goto_3a
    invoke-virtual {p0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_45

    .line 41
    invoke-virtual {v0, v3, v1, v4}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_3a

    .line 43
    :cond_45
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->flush()V

    .line 44
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    if-eqz p2, :cond_5a

    .line 47
    invoke-virtual {p1, v2, v1}, Ljava/io/File;->setReadable(ZZ)Z

    move-result p2

    if-eqz p2, :cond_5a

    .line 50
    invoke-virtual {p1, v2, v2}, Ljava/io/File;->setWritable(ZZ)Z

    move-result p2

    if-eqz p2, :cond_5a

    goto :goto_5d

    .line 56
    :cond_5a
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 58
    :goto_5d
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    return-void
.end method
