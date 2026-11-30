.class Lsun/nio/fs/UnixDirectoryStream$UnixDirectoryIterator;
.super Ljava/lang/Object;
.source "UnixDirectoryStream.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lsun/nio/fs/UnixDirectoryStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "UnixDirectoryIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Ljava/nio/file/Path;",
        ">;"
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z


# instance fields
.field private blacklist atEof:Z

.field private blacklist nextEntry:Ljava/nio/file/Path;

.field final synthetic blacklist this$0:Lsun/nio/fs/UnixDirectoryStream;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 144
    return-void
.end method

.method constructor blacklist <init>(Lsun/nio/fs/UnixDirectoryStream;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 151
    iput-object p1, p0, Lsun/nio/fs/UnixDirectoryStream$UnixDirectoryIterator;->this$0:Lsun/nio/fs/UnixDirectoryStream;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 152
    const/4 p1, 0x0

    iput-boolean p1, p0, Lsun/nio/fs/UnixDirectoryStream$UnixDirectoryIterator;->atEof:Z

    .line 153
    return-void
.end method

.method private blacklist isSelfOrParent([B)Z
    .registers 7
    .param p1, "nameAsBytes"    # [B

    .line 157
    const/4 v0, 0x0

    aget-byte v1, p1, v0

    const/16 v2, 0x2e

    if-ne v1, v2, :cond_14

    .line 158
    array-length v1, p1

    const/4 v3, 0x1

    if-eq v1, v3, :cond_13

    array-length v1, p1

    const/4 v4, 0x2

    if-ne v1, v4, :cond_14

    aget-byte v1, p1, v3

    if-ne v1, v2, :cond_14

    .line 160
    :cond_13
    return v3

    .line 163
    :cond_14
    return v0
.end method

.method private blacklist readNextEntry()Ljava/nio/file/Path;
    .registers 5

    .line 168
    nop

    .line 171
    :goto_1
    const/4 v0, 0x0

    .line 174
    .local v0, "nameAsBytes":[B
    iget-object v1, p0, Lsun/nio/fs/UnixDirectoryStream$UnixDirectoryIterator;->this$0:Lsun/nio/fs/UnixDirectoryStream;

    invoke-virtual {v1}, Lsun/nio/fs/UnixDirectoryStream;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 176
    :try_start_b
    iget-object v1, p0, Lsun/nio/fs/UnixDirectoryStream$UnixDirectoryIterator;->this$0:Lsun/nio/fs/UnixDirectoryStream;

    invoke-virtual {v1}, Lsun/nio/fs/UnixDirectoryStream;->isOpen()Z

    move-result v1

    if-eqz v1, :cond_23

    .line 177
    iget-object v1, p0, Lsun/nio/fs/UnixDirectoryStream$UnixDirectoryIterator;->this$0:Lsun/nio/fs/UnixDirectoryStream;

    invoke-static {v1}, Lsun/nio/fs/UnixDirectoryStream;->-$$Nest$fgetdp(Lsun/nio/fs/UnixDirectoryStream;)J

    move-result-wide v1

    invoke-static {v1, v2}, Lsun/nio/fs/UnixNativeDispatcher;->readdir(J)[B

    move-result-object v1
    :try_end_1d
    .catch Lsun/nio/fs/UnixException; {:try_start_b .. :try_end_1d} :catch_21
    .catchall {:try_start_b .. :try_end_1d} :catchall_1f

    move-object v0, v1

    goto :goto_23

    .line 183
    :catchall_1f
    move-exception v1

    goto :goto_76

    .line 179
    :catch_21
    move-exception v1

    goto :goto_65

    .line 183
    :cond_23
    :goto_23
    iget-object v1, p0, Lsun/nio/fs/UnixDirectoryStream$UnixDirectoryIterator;->this$0:Lsun/nio/fs/UnixDirectoryStream;

    invoke-virtual {v1}, Lsun/nio/fs/UnixDirectoryStream;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 184
    nop

    .line 187
    if-nez v0, :cond_34

    .line 188
    const/4 v1, 0x1

    iput-boolean v1, p0, Lsun/nio/fs/UnixDirectoryStream$UnixDirectoryIterator;->atEof:Z

    .line 189
    const/4 v1, 0x0

    return-object v1

    .line 193
    :cond_34
    invoke-direct {p0, v0}, Lsun/nio/fs/UnixDirectoryStream$UnixDirectoryIterator;->isSelfOrParent([B)Z

    move-result v1

    if-nez v1, :cond_64

    .line 194
    iget-object v1, p0, Lsun/nio/fs/UnixDirectoryStream$UnixDirectoryIterator;->this$0:Lsun/nio/fs/UnixDirectoryStream;

    invoke-static {v1}, Lsun/nio/fs/UnixDirectoryStream;->-$$Nest$fgetdir(Lsun/nio/fs/UnixDirectoryStream;)Lsun/nio/fs/UnixPath;

    move-result-object v1

    invoke-virtual {v1, v0}, Lsun/nio/fs/UnixPath;->resolve([B)Lsun/nio/fs/UnixPath;

    move-result-object v1

    .line 198
    .local v1, "entry":Ljava/nio/file/Path;
    :try_start_44
    iget-object v2, p0, Lsun/nio/fs/UnixDirectoryStream$UnixDirectoryIterator;->this$0:Lsun/nio/fs/UnixDirectoryStream;

    invoke-static {v2}, Lsun/nio/fs/UnixDirectoryStream;->-$$Nest$fgetfilter(Lsun/nio/fs/UnixDirectoryStream;)Ljava/nio/file/DirectoryStream$Filter;

    move-result-object v2

    if-eqz v2, :cond_58

    iget-object v2, p0, Lsun/nio/fs/UnixDirectoryStream$UnixDirectoryIterator;->this$0:Lsun/nio/fs/UnixDirectoryStream;

    invoke-static {v2}, Lsun/nio/fs/UnixDirectoryStream;->-$$Nest$fgetfilter(Lsun/nio/fs/UnixDirectoryStream;)Ljava/nio/file/DirectoryStream$Filter;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/nio/file/DirectoryStream$Filter;->accept(Ljava/lang/Object;)Z

    move-result v2
    :try_end_56
    .catch Ljava/io/IOException; {:try_start_44 .. :try_end_56} :catch_5a

    if-eqz v2, :cond_59

    :cond_58
    goto :goto_5c

    .line 202
    :cond_59
    goto :goto_64

    .line 200
    :catch_5a
    move-exception v2

    goto :goto_5d

    .line 199
    :goto_5c
    return-object v1

    .line 200
    :goto_5d
    nop

    .line 201
    .local v2, "ioe":Ljava/io/IOException;
    new-instance v3, Ljava/nio/file/DirectoryIteratorException;

    invoke-direct {v3, v2}, Ljava/nio/file/DirectoryIteratorException;-><init>(Ljava/io/IOException;)V

    throw v3

    .line 204
    .end local v0    # "nameAsBytes":[B
    .end local v1    # "entry":Ljava/nio/file/Path;
    .end local v2    # "ioe":Ljava/io/IOException;
    :cond_64
    :goto_64
    goto :goto_1

    .line 179
    .restart local v0    # "nameAsBytes":[B
    :goto_65
    nop

    .line 180
    .local v1, "x":Lsun/nio/fs/UnixException;
    :try_start_66
    iget-object v2, p0, Lsun/nio/fs/UnixDirectoryStream$UnixDirectoryIterator;->this$0:Lsun/nio/fs/UnixDirectoryStream;

    invoke-static {v2}, Lsun/nio/fs/UnixDirectoryStream;->-$$Nest$fgetdir(Lsun/nio/fs/UnixDirectoryStream;)Lsun/nio/fs/UnixPath;

    move-result-object v2

    invoke-virtual {v1, v2}, Lsun/nio/fs/UnixException;->asIOException(Lsun/nio/fs/UnixPath;)Ljava/io/IOException;

    move-result-object v2

    .line 181
    .restart local v2    # "ioe":Ljava/io/IOException;
    new-instance v3, Ljava/nio/file/DirectoryIteratorException;

    invoke-direct {v3, v2}, Ljava/nio/file/DirectoryIteratorException;-><init>(Ljava/io/IOException;)V

    .end local v0    # "nameAsBytes":[B
    .end local p0    # "this":Lsun/nio/fs/UnixDirectoryStream$UnixDirectoryIterator;
    throw v3
    :try_end_76
    .catchall {:try_start_66 .. :try_end_76} :catchall_1f

    .line 183
    .end local v1    # "x":Lsun/nio/fs/UnixException;
    .end local v2    # "ioe":Ljava/io/IOException;
    .restart local v0    # "nameAsBytes":[B
    .restart local p0    # "this":Lsun/nio/fs/UnixDirectoryStream$UnixDirectoryIterator;
    :goto_76
    iget-object v2, p0, Lsun/nio/fs/UnixDirectoryStream$UnixDirectoryIterator;->this$0:Lsun/nio/fs/UnixDirectoryStream;

    invoke-virtual {v2}, Lsun/nio/fs/UnixDirectoryStream;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 184
    throw v1
.end method


# virtual methods
.method public declared-synchronized whitelist test-api hasNext()Z
    .registers 2

    monitor-enter p0

    .line 209
    :try_start_1
    iget-object v0, p0, Lsun/nio/fs/UnixDirectoryStream$UnixDirectoryIterator;->nextEntry:Ljava/nio/file/Path;

    if-nez v0, :cond_12

    iget-boolean v0, p0, Lsun/nio/fs/UnixDirectoryStream$UnixDirectoryIterator;->atEof:Z

    if-nez v0, :cond_12

    .line 210
    invoke-direct {p0}, Lsun/nio/fs/UnixDirectoryStream$UnixDirectoryIterator;->readNextEntry()Ljava/nio/file/Path;

    move-result-object v0

    iput-object v0, p0, Lsun/nio/fs/UnixDirectoryStream$UnixDirectoryIterator;->nextEntry:Ljava/nio/file/Path;

    goto :goto_12

    .line 208
    .end local p0    # "this":Lsun/nio/fs/UnixDirectoryStream$UnixDirectoryIterator;
    :catchall_10
    move-exception v0

    goto :goto_1b

    .line 211
    :cond_12
    :goto_12
    iget-object v0, p0, Lsun/nio/fs/UnixDirectoryStream$UnixDirectoryIterator;->nextEntry:Ljava/nio/file/Path;
    :try_end_14
    .catchall {:try_start_1 .. :try_end_14} :catchall_10

    if-eqz v0, :cond_18

    const/4 v0, 0x1

    goto :goto_19

    :cond_18
    const/4 v0, 0x0

    :goto_19
    monitor-exit p0

    return v0

    .line 208
    :goto_1b
    :try_start_1b
    monitor-exit p0
    :try_end_1c
    .catchall {:try_start_1b .. :try_end_1c} :catchall_10

    throw v0
.end method

.method public bridge synthetic whitelist test-api next()Ljava/lang/Object;
    .registers 2

    .line 144
    invoke-virtual {p0}, Lsun/nio/fs/UnixDirectoryStream$UnixDirectoryIterator;->next()Ljava/nio/file/Path;

    move-result-object v0

    return-object v0
.end method

.method public declared-synchronized blacklist next()Ljava/nio/file/Path;
    .registers 3

    monitor-enter p0

    .line 217
    :try_start_1
    iget-object v0, p0, Lsun/nio/fs/UnixDirectoryStream$UnixDirectoryIterator;->nextEntry:Ljava/nio/file/Path;

    if-nez v0, :cond_10

    iget-boolean v0, p0, Lsun/nio/fs/UnixDirectoryStream$UnixDirectoryIterator;->atEof:Z

    if-nez v0, :cond_10

    .line 218
    invoke-direct {p0}, Lsun/nio/fs/UnixDirectoryStream$UnixDirectoryIterator;->readNextEntry()Ljava/nio/file/Path;

    move-result-object v0

    .local v0, "result":Ljava/nio/file/Path;
    goto :goto_15

    .line 216
    .end local v0    # "result":Ljava/nio/file/Path;
    .end local p0    # "this":Lsun/nio/fs/UnixDirectoryStream$UnixDirectoryIterator;
    :catchall_e
    move-exception v0

    goto :goto_1f

    .line 220
    :cond_10
    iget-object v0, p0, Lsun/nio/fs/UnixDirectoryStream$UnixDirectoryIterator;->nextEntry:Ljava/nio/file/Path;

    .line 221
    .restart local v0    # "result":Ljava/nio/file/Path;
    const/4 v1, 0x0

    iput-object v1, p0, Lsun/nio/fs/UnixDirectoryStream$UnixDirectoryIterator;->nextEntry:Ljava/nio/file/Path;
    :try_end_15
    .catchall {:try_start_1 .. :try_end_15} :catchall_e

    .line 223
    :goto_15
    if-eqz v0, :cond_19

    .line 225
    monitor-exit p0

    return-object v0

    .line 224
    .restart local p0    # "this":Lsun/nio/fs/UnixDirectoryStream$UnixDirectoryIterator;
    :cond_19
    :try_start_19
    new-instance v1, Ljava/util/NoSuchElementException;

    invoke-direct {v1}, Ljava/util/NoSuchElementException;-><init>()V

    throw v1

    .line 216
    .end local v0    # "result":Ljava/nio/file/Path;
    .end local p0    # "this":Lsun/nio/fs/UnixDirectoryStream$UnixDirectoryIterator;
    :goto_1f
    monitor-exit p0
    :try_end_20
    .catchall {:try_start_19 .. :try_end_20} :catchall_e

    throw v0
.end method

.method public whitelist test-api remove()V
    .registers 2

    .line 230
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
