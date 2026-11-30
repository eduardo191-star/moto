.class public abstract Lcom/android/server/uwb/util/FileUtils;
.super Ljava/lang/Object;
.source "FileUtils.java"


# direct methods
.method public static readFromAtomicFile(Landroid/util/AtomicFile;)[B
    .registers 6

    .line 40
    :try_start_0
    invoke-virtual {p0}, Landroid/util/AtomicFile;->openRead()Ljava/io/FileInputStream;

    move-result-object p0
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_2b

    .line 42
    :try_start_4
    invoke-virtual {p0}, Ljava/io/FileInputStream;->available()I

    move-result v0

    .line 43
    new-array v0, v0, [B

    const/4 v1, 0x0

    move v2, v1

    .line 45
    :cond_c
    :goto_c
    array-length v3, v0

    sub-int/2addr v3, v2

    invoke-virtual {p0, v0, v2, v3}, Ljava/io/FileInputStream;->read([BII)I

    move-result v3
    :try_end_12
    .catchall {:try_start_4 .. :try_end_12} :catchall_29

    if-gtz v3, :cond_18

    .line 58
    invoke-virtual {p0}, Ljava/io/FileInputStream;->close()V

    return-object v0

    :cond_18
    add-int/2addr v2, v3

    .line 50
    :try_start_19
    invoke-virtual {p0}, Ljava/io/FileInputStream;->available()I

    move-result v3

    .line 51
    array-length v4, v0

    sub-int/2addr v4, v2

    if-le v3, v4, :cond_c

    add-int/2addr v3, v2

    .line 52
    new-array v3, v3, [B

    .line 53
    invoke-static {v0, v1, v3, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_27
    .catchall {:try_start_19 .. :try_end_27} :catchall_29

    move-object v0, v3

    goto :goto_c

    :catchall_29
    move-exception v0

    goto :goto_2d

    :catchall_2b
    move-exception v0

    const/4 p0, 0x0

    :goto_2d
    if-eqz p0, :cond_32

    .line 58
    invoke-virtual {p0}, Ljava/io/FileInputStream;->close()V

    .line 59
    :cond_32
    throw v0
.end method

.method public static writeToAtomicFile(Landroid/util/AtomicFile;[B)V
    .registers 3

    .line 69
    :try_start_0
    invoke-virtual {p0}, Landroid/util/AtomicFile;->startWrite()Ljava/io/FileOutputStream;

    move-result-object v0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_4} :catch_d

    .line 70
    :try_start_4
    invoke-virtual {v0, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 71
    invoke-virtual {p0, v0}, Landroid/util/AtomicFile;->finishWrite(Ljava/io/FileOutputStream;)V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_a} :catch_b

    return-void

    :catch_b
    move-exception p1

    goto :goto_f

    :catch_d
    move-exception p1

    const/4 v0, 0x0

    :goto_f
    if-eqz v0, :cond_14

    .line 74
    invoke-virtual {p0, v0}, Landroid/util/AtomicFile;->failWrite(Ljava/io/FileOutputStream;)V

    .line 76
    :cond_14
    throw p1
.end method
