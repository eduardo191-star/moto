.class Lsun/nio/fs/LinuxDosFileAttributeView;
.super Lsun/nio/fs/UnixFileAttributeViews$Basic;
.source "LinuxDosFileAttributeView.java"

# interfaces
.implements Ljava/nio/file/attribute/DosFileAttributeView;


# static fields
.field private static final blacklist ARCHIVE_NAME:Ljava/lang/String; = "archive"

.field private static final blacklist DOS_XATTR_ARCHIVE:I = 0x20

.field private static final blacklist DOS_XATTR_HIDDEN:I = 0x2

.field private static final blacklist DOS_XATTR_NAME:Ljava/lang/String; = "user.DOSATTRIB"

.field private static final blacklist DOS_XATTR_NAME_AS_BYTES:[B

.field private static final blacklist DOS_XATTR_READONLY:I = 0x1

.field private static final blacklist DOS_XATTR_SYSTEM:I = 0x4

.field private static final blacklist HIDDEN_NAME:Ljava/lang/String; = "hidden"

.field private static final blacklist READONLY_NAME:Ljava/lang/String; = "readonly"

.field private static final blacklist SYSTEM_NAME:Ljava/lang/String; = "system"

.field private static final blacklist dosAttributeNames:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist unsafe:Ljdk/internal/misc/Unsafe;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 5

    .line 46
    invoke-static {}, Ljdk/internal/misc/Unsafe;->getUnsafe()Ljdk/internal/misc/Unsafe;

    move-result-object v0

    sput-object v0, Lsun/nio/fs/LinuxDosFileAttributeView;->unsafe:Ljdk/internal/misc/Unsafe;

    .line 54
    const-string v0, "user.DOSATTRIB"

    invoke-static {v0}, Lsun/nio/fs/Util;->toBytes(Ljava/lang/String;)[B

    move-result-object v0

    sput-object v0, Lsun/nio/fs/LinuxDosFileAttributeView;->DOS_XATTR_NAME_AS_BYTES:[B

    .line 62
    sget-object v0, Lsun/nio/fs/AbstractBasicFileAttributeView;->basicAttributeNames:Ljava/util/Set;

    const-string v1, "system"

    const-string v2, "hidden"

    const-string v3, "readonly"

    const-string v4, "archive"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 63
    invoke-static {v0, v1}, Lsun/nio/fs/Util;->newSet(Ljava/util/Set;[Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lsun/nio/fs/LinuxDosFileAttributeView;->dosAttributeNames:Ljava/util/Set;

    .line 62
    return-void
.end method

.method constructor blacklist <init>(Lsun/nio/fs/UnixPath;Z)V
    .registers 3
    .param p1, "file"    # Lsun/nio/fs/UnixPath;
    .param p2, "followLinks"    # Z

    .line 66
    invoke-direct {p0, p1, p2}, Lsun/nio/fs/UnixFileAttributeViews$Basic;-><init>(Lsun/nio/fs/UnixPath;Z)V

    .line 67
    return-void
.end method

.method private blacklist getDosAttribute(I)I
    .registers 15
    .param p1, "fd"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation

    .line 213
    const/16 v1, 0x18

    .line 215
    .local v1, "size":I
    const/16 v0, 0x18

    invoke-static {v0}, Lsun/nio/fs/NativeBuffers;->getNativeBuffer(I)Lsun/nio/fs/NativeBuffer;

    move-result-object v2

    .line 217
    .local v2, "buffer":Lsun/nio/fs/NativeBuffer;
    :try_start_8
    sget-object v3, Lsun/nio/fs/LinuxDosFileAttributeView;->DOS_XATTR_NAME_AS_BYTES:[B

    .line 218
    invoke-virtual {v2}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v4

    invoke-static {p1, v3, v4, v5, v0}, Lsun/nio/fs/LinuxNativeDispatcher;->fgetxattr(I[BJI)I

    move-result v0

    .line 220
    .local v0, "len":I
    if-lez v0, :cond_64

    .line 222
    sget-object v3, Lsun/nio/fs/LinuxDosFileAttributeView;->unsafe:Ljdk/internal/misc/Unsafe;

    invoke-virtual {v2}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v4

    int-to-long v6, v0

    add-long/2addr v4, v6

    const-wide/16 v6, 0x1

    sub-long/2addr v4, v6

    invoke-virtual {v3, v4, v5}, Ljdk/internal/misc/Unsafe;->getByte(J)B

    move-result v3

    if-nez v3, :cond_29

    .line 223
    add-int/lit8 v0, v0, -0x1

    move v3, v0

    goto :goto_2a

    .line 222
    :cond_29
    move v3, v0

    .line 226
    .end local v0    # "len":I
    .local v3, "len":I
    :goto_2a
    new-array v0, v3, [B

    move-object v8, v0

    .line 227
    .local v8, "buf":[B
    sget-object v4, Lsun/nio/fs/LinuxDosFileAttributeView;->unsafe:Ljdk/internal/misc/Unsafe;

    invoke-virtual {v2}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v6

    sget v0, Ljdk/internal/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    int-to-long v9, v0

    int-to-long v11, v3

    const/4 v5, 0x0

    invoke-virtual/range {v4 .. v12}, Ljdk/internal/misc/Unsafe;->copyMemory(Ljava/lang/Object;JLjava/lang/Object;JJ)V

    .line 229
    invoke-static {v8}, Lsun/nio/fs/Util;->toString([B)Ljava/lang/String;

    move-result-object v0

    move-object v4, v0

    .line 232
    .local v4, "value":Ljava/lang/String;
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v5, 0x3

    if-lt v0, v5, :cond_63

    const-string v0, "0x"

    invoke-virtual {v4, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0
    :try_end_4d
    .catch Lsun/nio/fs/UnixException; {:try_start_8 .. :try_end_4d} :catch_60
    .catchall {:try_start_8 .. :try_end_4d} :catchall_5e

    if-eqz v0, :cond_63

    .line 234
    const/4 v0, 0x2

    :try_start_50
    invoke-virtual {v4, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const/16 v5, 0x10

    invoke-static {v0, v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v0
    :try_end_5a
    .catch Ljava/lang/NumberFormatException; {:try_start_50 .. :try_end_5a} :catch_62
    .catch Lsun/nio/fs/UnixException; {:try_start_50 .. :try_end_5a} :catch_60
    .catchall {:try_start_50 .. :try_end_5a} :catchall_5e

    .line 247
    invoke-virtual {v2}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 234
    return v0

    .line 247
    .end local v3    # "len":I
    .end local v4    # "value":Ljava/lang/String;
    .end local v8    # "buf":[B
    :catchall_5e
    move-exception v0

    goto :goto_7d

    .line 241
    :catch_60
    move-exception v0

    goto :goto_6c

    .line 235
    .restart local v3    # "len":I
    .restart local v4    # "value":Ljava/lang/String;
    .restart local v8    # "buf":[B
    :catch_62
    move-exception v0

    .line 240
    .end local v4    # "value":Ljava/lang/String;
    .end local v8    # "buf":[B
    :cond_63
    move v0, v3

    .end local v3    # "len":I
    .restart local v0    # "len":I
    :cond_64
    :try_start_64
    new-instance v3, Lsun/nio/fs/UnixException;

    const-string v4, "Value of user.DOSATTRIB attribute is invalid"

    invoke-direct {v3, v4}, Lsun/nio/fs/UnixException;-><init>(Ljava/lang/String;)V

    .end local v1    # "size":I
    .end local v2    # "buffer":Lsun/nio/fs/NativeBuffer;
    .end local p0    # "this":Lsun/nio/fs/LinuxDosFileAttributeView;
    .end local p1    # "fd":I
    throw v3
    :try_end_6c
    .catch Lsun/nio/fs/UnixException; {:try_start_64 .. :try_end_6c} :catch_60
    .catchall {:try_start_64 .. :try_end_6c} :catchall_5e

    .line 241
    .end local v0    # "len":I
    .restart local v1    # "size":I
    .restart local v2    # "buffer":Lsun/nio/fs/NativeBuffer;
    .restart local p0    # "this":Lsun/nio/fs/LinuxDosFileAttributeView;
    .restart local p1    # "fd":I
    :goto_6c
    nop

    .line 243
    .local v0, "x":Lsun/nio/fs/UnixException;
    :try_start_6d
    invoke-virtual {v0}, Lsun/nio/fs/UnixException;->errno()I

    move-result v3

    sget v4, Lsun/nio/fs/UnixConstants;->ENODATA:I
    :try_end_73
    .catchall {:try_start_6d .. :try_end_73} :catchall_5e

    if-ne v3, v4, :cond_7b

    .line 244
    nop

    .line 247
    invoke-virtual {v2}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 244
    const/4 v3, 0x0

    return v3

    .line 245
    :cond_7b
    nop

    .end local v1    # "size":I
    .end local v2    # "buffer":Lsun/nio/fs/NativeBuffer;
    .end local p0    # "this":Lsun/nio/fs/LinuxDosFileAttributeView;
    .end local p1    # "fd":I
    :try_start_7c
    throw v0
    :try_end_7d
    .catchall {:try_start_7c .. :try_end_7d} :catchall_5e

    .line 247
    .end local v0    # "x":Lsun/nio/fs/UnixException;
    .restart local v1    # "size":I
    .restart local v2    # "buffer":Lsun/nio/fs/NativeBuffer;
    .restart local p0    # "this":Lsun/nio/fs/LinuxDosFileAttributeView;
    .restart local p1    # "fd":I
    :goto_7d
    invoke-virtual {v2}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 248
    throw v0
.end method

.method private blacklist updateDosAttribute(IZ)V
    .registers 12
    .param p1, "flag"    # I
    .param p2, "enable"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 255
    iget-object v0, p0, Lsun/nio/fs/UnixFileAttributeViews$Basic;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v0}, Lsun/nio/fs/UnixPath;->checkWrite()V

    .line 257
    const/4 v0, -0x1

    .line 259
    .local v0, "fd":I
    :try_start_6
    iget-object v1, p0, Lsun/nio/fs/UnixFileAttributeViews$Basic;->file:Lsun/nio/fs/UnixPath;

    iget-boolean v2, p0, Lsun/nio/fs/UnixFileAttributeViews$Basic;->followLinks:Z

    invoke-virtual {v1, v2}, Lsun/nio/fs/UnixPath;->openForAttributeAccess(Z)I

    move-result v1

    move v0, v1

    .line 260
    invoke-direct {p0, v0}, Lsun/nio/fs/LinuxDosFileAttributeView;->getDosAttribute(I)I

    move-result v1

    .line 261
    .local v1, "oldValue":I
    move v2, v1

    .line 262
    .local v2, "newValue":I
    if-eqz p2, :cond_18

    .line 263
    or-int/2addr v2, p1

    goto :goto_1a

    .line 265
    :cond_18
    not-int v3, p1

    and-int/2addr v2, v3

    .line 267
    :goto_1a
    if-eq v2, v1, :cond_53

    .line 268
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "0x"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lsun/nio/fs/Util;->toBytes(Ljava/lang/String;)[B

    move-result-object v3

    .line 269
    .local v3, "value":[B
    invoke-static {v3}, Lsun/nio/fs/NativeBuffers;->asNativeBuffer([B)Lsun/nio/fs/NativeBuffer;

    move-result-object v4
    :try_end_39
    .catch Lsun/nio/fs/UnixException; {:try_start_6 .. :try_end_39} :catch_4b
    .catchall {:try_start_6 .. :try_end_39} :catchall_49

    .line 271
    .local v4, "buffer":Lsun/nio/fs/NativeBuffer;
    :try_start_39
    sget-object v5, Lsun/nio/fs/LinuxDosFileAttributeView;->DOS_XATTR_NAME_AS_BYTES:[B

    .line 272
    invoke-virtual {v4}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v6

    array-length v8, v3

    add-int/lit8 v8, v8, 0x1

    .line 271
    invoke-static {v0, v5, v6, v7, v8}, Lsun/nio/fs/LinuxNativeDispatcher;->fsetxattr(I[BJI)V
    :try_end_45
    .catchall {:try_start_39 .. :try_end_45} :catchall_4d

    .line 274
    :try_start_45
    invoke-virtual {v4}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 275
    goto :goto_53

    .line 280
    .end local v1    # "oldValue":I
    .end local v2    # "newValue":I
    .end local v3    # "value":[B
    .end local v4    # "buffer":Lsun/nio/fs/NativeBuffer;
    :catchall_49
    move-exception v1

    goto :goto_5f

    .line 277
    :catch_4b
    move-exception v1

    goto :goto_57

    .line 274
    .restart local v1    # "oldValue":I
    .restart local v2    # "newValue":I
    .restart local v3    # "value":[B
    .restart local v4    # "buffer":Lsun/nio/fs/NativeBuffer;
    :catchall_4d
    move-exception v5

    invoke-virtual {v4}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 275
    nop

    .end local v0    # "fd":I
    .end local p0    # "this":Lsun/nio/fs/LinuxDosFileAttributeView;
    .end local p1    # "flag":I
    .end local p2    # "enable":Z
    throw v5
    :try_end_53
    .catch Lsun/nio/fs/UnixException; {:try_start_45 .. :try_end_53} :catch_4b
    .catchall {:try_start_45 .. :try_end_53} :catchall_49

    .line 280
    .end local v1    # "oldValue":I
    .end local v2    # "newValue":I
    .end local v3    # "value":[B
    .end local v4    # "buffer":Lsun/nio/fs/NativeBuffer;
    .restart local v0    # "fd":I
    .restart local p0    # "this":Lsun/nio/fs/LinuxDosFileAttributeView;
    .restart local p1    # "flag":I
    .restart local p2    # "enable":Z
    :cond_53
    :goto_53
    invoke-static {v0}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V

    .line 281
    goto :goto_5e

    .line 277
    :goto_57
    nop

    .line 278
    .local v1, "x":Lsun/nio/fs/UnixException;
    :try_start_58
    iget-object v2, p0, Lsun/nio/fs/UnixFileAttributeViews$Basic;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v1, v2}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V
    :try_end_5d
    .catchall {:try_start_58 .. :try_end_5d} :catchall_49

    .end local v1    # "x":Lsun/nio/fs/UnixException;
    goto :goto_53

    .line 282
    :goto_5e
    return-void

    .line 280
    :goto_5f
    invoke-static {v0}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V

    .line 281
    throw v1
.end method


# virtual methods
.method public whitelist test-api name()Ljava/lang/String;
    .registers 2

    .line 71
    const-string v0, "dos"

    return-object v0
.end method

.method public bridge synthetic whitelist test-api readAttributes()Ljava/nio/file/attribute/BasicFileAttributes;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    invoke-virtual {p0}, Lsun/nio/fs/LinuxDosFileAttributeView;->readAttributes()Ljava/nio/file/attribute/DosFileAttributes;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api readAttributes()Ljava/nio/file/attribute/DosFileAttributes;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 118
    iget-object v0, p0, Lsun/nio/fs/UnixFileAttributeViews$Basic;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v0}, Lsun/nio/fs/UnixPath;->checkRead()V

    .line 120
    const/4 v0, -0x1

    .line 122
    .local v0, "fd":I
    :try_start_6
    iget-object v1, p0, Lsun/nio/fs/UnixFileAttributeViews$Basic;->file:Lsun/nio/fs/UnixPath;

    iget-boolean v2, p0, Lsun/nio/fs/UnixFileAttributeViews$Basic;->followLinks:Z

    invoke-virtual {v1, v2}, Lsun/nio/fs/UnixPath;->openForAttributeAccess(Z)I

    move-result v1

    move v0, v1

    .line 123
    invoke-static {v0}, Lsun/nio/fs/UnixFileAttributes;->get(I)Lsun/nio/fs/UnixFileAttributes;

    move-result-object v1

    .line 124
    .local v1, "attrs":Lsun/nio/fs/UnixFileAttributes;
    invoke-direct {p0, v0}, Lsun/nio/fs/LinuxDosFileAttributeView;->getDosAttribute(I)I

    move-result v2

    .line 126
    .local v2, "dosAttribute":I
    new-instance v3, Lsun/nio/fs/LinuxDosFileAttributeView$1;

    invoke-direct {v3, p0, v1, v2}, Lsun/nio/fs/LinuxDosFileAttributeView$1;-><init>(Lsun/nio/fs/LinuxDosFileAttributeView;Lsun/nio/fs/UnixFileAttributes;I)V
    :try_end_1c
    .catch Lsun/nio/fs/UnixException; {:try_start_6 .. :try_end_1c} :catch_22
    .catchall {:try_start_6 .. :try_end_1c} :catchall_20

    .line 185
    invoke-static {v0}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V

    .line 126
    return-object v3

    .line 185
    .end local v1    # "attrs":Lsun/nio/fs/UnixFileAttributes;
    .end local v2    # "dosAttribute":I
    :catchall_20
    move-exception v1

    goto :goto_2f

    .line 181
    :catch_22
    move-exception v1

    nop

    .line 182
    .local v1, "x":Lsun/nio/fs/UnixException;
    :try_start_24
    iget-object v2, p0, Lsun/nio/fs/UnixFileAttributeViews$Basic;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v1, v2}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V
    :try_end_29
    .catchall {:try_start_24 .. :try_end_29} :catchall_20

    .line 183
    nop

    .line 185
    invoke-static {v0}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V

    .line 183
    const/4 v2, 0x0

    return-object v2

    .line 185
    .end local v1    # "x":Lsun/nio/fs/UnixException;
    :goto_2f
    invoke-static {v0}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V

    .line 186
    throw v1
.end method

.method public blacklist readAttributes([Ljava/lang/String;)Ljava/util/Map;
    .registers 6
    .param p1, "attributes"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 101
    sget-object v0, Lsun/nio/fs/LinuxDosFileAttributeView;->dosAttributeNames:Ljava/util/Set;

    .line 102
    invoke-static {v0, p1}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->create(Ljava/util/Set;[Ljava/lang/String;)Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;

    move-result-object v0

    .line 103
    .local v0, "builder":Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;
    invoke-virtual {p0}, Lsun/nio/fs/LinuxDosFileAttributeView;->readAttributes()Ljava/nio/file/attribute/DosFileAttributes;

    move-result-object v1

    .line 104
    .local v1, "attrs":Ljava/nio/file/attribute/DosFileAttributes;
    invoke-virtual {p0, v1, v0}, Lsun/nio/fs/AbstractBasicFileAttributeView;->addRequestedBasicAttributes(Ljava/nio/file/attribute/BasicFileAttributes;Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;)V

    .line 105
    const-string v2, "readonly"

    invoke-virtual {v0, v2}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->match(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_20

    .line 106
    invoke-interface {v1}, Ljava/nio/file/attribute/DosFileAttributes;->isReadOnly()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->add(Ljava/lang/String;Ljava/lang/Object;)V

    .line 107
    :cond_20
    const-string v2, "archive"

    invoke-virtual {v0, v2}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->match(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_33

    .line 108
    invoke-interface {v1}, Ljava/nio/file/attribute/DosFileAttributes;->isArchive()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->add(Ljava/lang/String;Ljava/lang/Object;)V

    .line 109
    :cond_33
    const-string v2, "system"

    invoke-virtual {v0, v2}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->match(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_46

    .line 110
    invoke-interface {v1}, Ljava/nio/file/attribute/DosFileAttributes;->isSystem()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->add(Ljava/lang/String;Ljava/lang/Object;)V

    .line 111
    :cond_46
    const-string v2, "hidden"

    invoke-virtual {v0, v2}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->match(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_59

    .line 112
    invoke-interface {v1}, Ljava/nio/file/attribute/DosFileAttributes;->isHidden()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->add(Ljava/lang/String;Ljava/lang/Object;)V

    .line 113
    :cond_59
    invoke-virtual {v0}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->unmodifiableMap()Ljava/util/Map;

    move-result-object v2

    return-object v2
.end method

.method public whitelist test-api setArchive(Z)V
    .registers 3
    .param p1, "value"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 201
    const/16 v0, 0x20

    invoke-direct {p0, v0, p1}, Lsun/nio/fs/LinuxDosFileAttributeView;->updateDosAttribute(IZ)V

    .line 202
    return-void
.end method

.method public blacklist setAttribute(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4
    .param p1, "attribute"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 78
    const-string v0, "readonly"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 79
    move-object v0, p2

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-virtual {p0, v0}, Lsun/nio/fs/LinuxDosFileAttributeView;->setReadOnly(Z)V

    .line 80
    return-void

    .line 82
    :cond_13
    const-string v0, "archive"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_26

    .line 83
    move-object v0, p2

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-virtual {p0, v0}, Lsun/nio/fs/LinuxDosFileAttributeView;->setArchive(Z)V

    .line 84
    return-void

    .line 86
    :cond_26
    const-string v0, "system"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_39

    .line 87
    move-object v0, p2

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-virtual {p0, v0}, Lsun/nio/fs/LinuxDosFileAttributeView;->setSystem(Z)V

    .line 88
    return-void

    .line 90
    :cond_39
    const-string v0, "hidden"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4c

    .line 91
    move-object v0, p2

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-virtual {p0, v0}, Lsun/nio/fs/LinuxDosFileAttributeView;->setHidden(Z)V

    .line 92
    return-void

    .line 94
    :cond_4c
    invoke-super {p0, p1, p2}, Lsun/nio/fs/AbstractBasicFileAttributeView;->setAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    .line 95
    return-void
.end method

.method public whitelist test-api setHidden(Z)V
    .registers 3
    .param p1, "value"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 196
    const/4 v0, 0x2

    invoke-direct {p0, v0, p1}, Lsun/nio/fs/LinuxDosFileAttributeView;->updateDosAttribute(IZ)V

    .line 197
    return-void
.end method

.method public whitelist test-api setReadOnly(Z)V
    .registers 3
    .param p1, "value"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 191
    const/4 v0, 0x1

    invoke-direct {p0, v0, p1}, Lsun/nio/fs/LinuxDosFileAttributeView;->updateDosAttribute(IZ)V

    .line 192
    return-void
.end method

.method public whitelist test-api setSystem(Z)V
    .registers 3
    .param p1, "value"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 206
    const/4 v0, 0x4

    invoke-direct {p0, v0, p1}, Lsun/nio/fs/LinuxDosFileAttributeView;->updateDosAttribute(IZ)V

    .line 207
    return-void
.end method
