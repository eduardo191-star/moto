.class public Landroid/net/connectivity/com/android/server/net/PersistentInt;
.super Ljava/lang/Object;
.source "PersistentInt.java"


# instance fields
.field private final mFile:Landroid/util/AtomicFile;

.field private final mPath:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/util/SystemConfigFileCommitEventLogger;)V
    .registers 5

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/PersistentInt;->mPath:Ljava/lang/String;

    .line 53
    new-instance v0, Landroid/util/AtomicFile;

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1, p2}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;Landroid/util/SystemConfigFileCommitEventLogger;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/PersistentInt;->mFile:Landroid/util/AtomicFile;

    .line 54
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/net/PersistentInt;->checkReadWrite()V

    return-void
.end method

.method private checkReadWrite()V
    .registers 2

    .line 60
    :try_start_0
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/net/PersistentInt;->get()I

    move-result v0
    :try_end_4
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_4} :catch_5

    goto :goto_6

    :catch_5
    const/4 v0, 0x0

    .line 67
    :goto_6
    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/net/PersistentInt;->set(I)V

    .line 68
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/net/PersistentInt;->get()I

    return-void
.end method


# virtual methods
.method public get()I
    .registers 3

    .line 79
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/PersistentInt;->mFile:Landroid/util/AtomicFile;

    invoke-virtual {p0}, Landroid/util/AtomicFile;->openRead()Ljava/io/FileInputStream;

    move-result-object p0

    .line 80
    :try_start_6
    new-instance v0, Ljava/io/DataInputStream;

    invoke-direct {v0, p0}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_b
    .catchall {:try_start_6 .. :try_end_b} :catchall_18

    .line 81
    :try_start_b
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v1
    :try_end_f
    .catchall {:try_start_b .. :try_end_f} :catchall_1a

    .line 82
    :try_start_f
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V
    :try_end_12
    .catchall {:try_start_f .. :try_end_12} :catchall_18

    if-eqz p0, :cond_17

    invoke-virtual {p0}, Ljava/io/FileInputStream;->close()V

    :cond_17
    return v1

    :catchall_18
    move-exception v0

    goto :goto_24

    :catchall_1a
    move-exception v1

    .line 79
    :try_start_1b
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V
    :try_end_1e
    .catchall {:try_start_1b .. :try_end_1e} :catchall_1f

    goto :goto_23

    :catchall_1f
    move-exception v0

    :try_start_20
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_23
    throw v1
    :try_end_24
    .catchall {:try_start_20 .. :try_end_24} :catchall_18

    :goto_24
    if-eqz p0, :cond_2e

    :try_start_26
    invoke-virtual {p0}, Ljava/io/FileInputStream;->close()V
    :try_end_29
    .catchall {:try_start_26 .. :try_end_29} :catchall_2a

    goto :goto_2e

    :catchall_2a
    move-exception p0

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2e
    :goto_2e
    throw v0
.end method

.method public set(I)V
    .registers 4

    const/4 v0, 0x0

    .line 93
    :try_start_1
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/PersistentInt;->mFile:Landroid/util/AtomicFile;

    invoke-virtual {v1}, Landroid/util/AtomicFile;->startWrite()Ljava/io/FileOutputStream;

    move-result-object v0

    .line 94
    new-instance v1, Ljava/io/DataOutputStream;

    invoke-direct {v1, v0}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 95
    invoke-virtual {v1, p1}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 96
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/net/PersistentInt;->mFile:Landroid/util/AtomicFile;

    invoke-virtual {p1, v0}, Landroid/util/AtomicFile;->finishWrite(Ljava/io/FileOutputStream;)V
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_14} :catch_15

    return-void

    :catch_15
    move-exception p1

    if-eqz v0, :cond_1d

    .line 99
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/PersistentInt;->mFile:Landroid/util/AtomicFile;

    invoke-virtual {p0, v0}, Landroid/util/AtomicFile;->failWrite(Ljava/io/FileOutputStream;)V

    .line 101
    :cond_1d
    throw p1
.end method
