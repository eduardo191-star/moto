.class Lsun/nio/fs/UnixFileAttributeViews$Posix;
.super Lsun/nio/fs/UnixFileAttributeViews$Basic;
.source "UnixFileAttributeViews.java"

# interfaces
.implements Ljava/nio/file/attribute/PosixFileAttributeView;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lsun/nio/fs/UnixFileAttributeViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Posix"
.end annotation


# static fields
.field private static final blacklist GROUP_NAME:Ljava/lang/String; = "group"

.field private static final blacklist OWNER_NAME:Ljava/lang/String; = "owner"

.field private static final blacklist PERMISSIONS_NAME:Ljava/lang/String; = "permissions"

.field static final blacklist posixAttributeNames:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 4

    .line 153
    sget-object v0, Lsun/nio/fs/AbstractBasicFileAttributeView;->basicAttributeNames:Ljava/util/Set;

    const-string v1, "owner"

    const-string v2, "group"

    const-string v3, "permissions"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 154
    invoke-static {v0, v1}, Lsun/nio/fs/Util;->newSet(Ljava/util/Set;[Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lsun/nio/fs/UnixFileAttributeViews$Posix;->posixAttributeNames:Ljava/util/Set;

    .line 153
    return-void
.end method

.method constructor blacklist <init>(Lsun/nio/fs/UnixPath;Z)V
    .registers 3
    .param p1, "file"    # Lsun/nio/fs/UnixPath;
    .param p2, "followLinks"    # Z

    .line 157
    invoke-direct {p0, p1, p2}, Lsun/nio/fs/UnixFileAttributeViews$Basic;-><init>(Lsun/nio/fs/UnixPath;Z)V

    .line 158
    return-void
.end method


# virtual methods
.method final blacklist addRequestedPosixAttributes(Ljava/nio/file/attribute/PosixFileAttributes;Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;)V
    .registers 5
    .param p1, "attrs"    # Ljava/nio/file/attribute/PosixFileAttributes;
    .param p2, "builder"    # Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;

    .line 208
    invoke-virtual {p0, p1, p2}, Lsun/nio/fs/AbstractBasicFileAttributeView;->addRequestedBasicAttributes(Ljava/nio/file/attribute/BasicFileAttributes;Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;)V

    .line 209
    const-string v0, "permissions"

    invoke-virtual {p2, v0}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->match(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 210
    invoke-interface {p1}, Ljava/nio/file/attribute/PosixFileAttributes;->permissions()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->add(Ljava/lang/String;Ljava/lang/Object;)V

    .line 211
    :cond_12
    const-string v0, "owner"

    invoke-virtual {p2, v0}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->match(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_21

    .line 212
    invoke-interface {p1}, Ljava/nio/file/attribute/PosixFileAttributes;->owner()Ljava/nio/file/attribute/UserPrincipal;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->add(Ljava/lang/String;Ljava/lang/Object;)V

    .line 213
    :cond_21
    const-string v0, "group"

    invoke-virtual {p2, v0}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->match(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_30

    .line 214
    invoke-interface {p1}, Ljava/nio/file/attribute/PosixFileAttributes;->group()Ljava/nio/file/attribute/GroupPrincipal;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->add(Ljava/lang/String;Ljava/lang/Object;)V

    .line 215
    :cond_30
    return-void
.end method

.method final blacklist checkReadExtended()V
    .registers 4

    .line 161
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v0

    .line 162
    .local v0, "sm":Ljava/lang/SecurityManager;
    if-eqz v0, :cond_15

    .line 163
    iget-object v1, p0, Lsun/nio/fs/UnixFileAttributeViews$Basic;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v1}, Lsun/nio/fs/UnixPath;->checkRead()V

    .line 164
    new-instance v1, Ljava/lang/RuntimePermission;

    const-string v2, "accessUserInformation"

    invoke-direct {v1, v2}, Ljava/lang/RuntimePermission;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/SecurityManager;->checkPermission(Ljava/security/Permission;)V

    .line 166
    :cond_15
    return-void
.end method

.method final blacklist checkWriteExtended()V
    .registers 4

    .line 169
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v0

    .line 170
    .local v0, "sm":Ljava/lang/SecurityManager;
    if-eqz v0, :cond_15

    .line 171
    iget-object v1, p0, Lsun/nio/fs/UnixFileAttributeViews$Basic;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v1}, Lsun/nio/fs/UnixPath;->checkWrite()V

    .line 172
    new-instance v1, Ljava/lang/RuntimePermission;

    const-string v2, "accessUserInformation"

    invoke-direct {v1, v2}, Ljava/lang/RuntimePermission;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/SecurityManager;->checkPermission(Ljava/security/Permission;)V

    .line 174
    :cond_15
    return-void
.end method

.method public whitelist test-api getOwner()Ljava/nio/file/attribute/UserPrincipal;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 295
    invoke-virtual {p0}, Lsun/nio/fs/UnixFileAttributeViews$Posix;->readAttributes()Lsun/nio/fs/UnixFileAttributes;

    move-result-object v0

    invoke-virtual {v0}, Lsun/nio/fs/UnixFileAttributes;->owner()Ljava/nio/file/attribute/UserPrincipal;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api name()Ljava/lang/String;
    .registers 2

    .line 178
    const-string v0, "posix"

    return-object v0
.end method

.method public bridge synthetic whitelist test-api readAttributes()Ljava/nio/file/attribute/BasicFileAttributes;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 147
    invoke-virtual {p0}, Lsun/nio/fs/UnixFileAttributeViews$Posix;->readAttributes()Lsun/nio/fs/UnixFileAttributes;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic whitelist test-api readAttributes()Ljava/nio/file/attribute/PosixFileAttributes;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 147
    invoke-virtual {p0}, Lsun/nio/fs/UnixFileAttributeViews$Posix;->readAttributes()Lsun/nio/fs/UnixFileAttributes;

    move-result-object v0

    return-object v0
.end method

.method public blacklist readAttributes([Ljava/lang/String;)Ljava/util/Map;
    .registers 5
    .param p1, "requested"    # [Ljava/lang/String;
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

    .line 221
    sget-object v0, Lsun/nio/fs/UnixFileAttributeViews$Posix;->posixAttributeNames:Ljava/util/Set;

    .line 222
    invoke-static {v0, p1}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->create(Ljava/util/Set;[Ljava/lang/String;)Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;

    move-result-object v0

    .line 223
    .local v0, "builder":Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;
    invoke-virtual {p0}, Lsun/nio/fs/UnixFileAttributeViews$Posix;->readAttributes()Lsun/nio/fs/UnixFileAttributes;

    move-result-object v1

    .line 224
    .local v1, "attrs":Ljava/nio/file/attribute/PosixFileAttributes;
    invoke-virtual {p0, v1, v0}, Lsun/nio/fs/UnixFileAttributeViews$Posix;->addRequestedPosixAttributes(Ljava/nio/file/attribute/PosixFileAttributes;Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;)V

    .line 225
    invoke-virtual {v0}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->unmodifiableMap()Ljava/util/Map;

    move-result-object v2

    return-object v2
.end method

.method public blacklist readAttributes()Lsun/nio/fs/UnixFileAttributes;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 230
    invoke-virtual {p0}, Lsun/nio/fs/UnixFileAttributeViews$Posix;->checkReadExtended()V

    .line 232
    :try_start_3
    iget-object v0, p0, Lsun/nio/fs/UnixFileAttributeViews$Basic;->file:Lsun/nio/fs/UnixPath;

    iget-boolean v1, p0, Lsun/nio/fs/UnixFileAttributeViews$Basic;->followLinks:Z

    invoke-static {v0, v1}, Lsun/nio/fs/UnixFileAttributes;->get(Lsun/nio/fs/UnixPath;Z)Lsun/nio/fs/UnixFileAttributes;

    move-result-object v0
    :try_end_b
    .catch Lsun/nio/fs/UnixException; {:try_start_3 .. :try_end_b} :catch_c

    return-object v0

    .line 233
    :catch_c
    move-exception v0

    .line 234
    .local v0, "x":Lsun/nio/fs/UnixException;
    iget-object v1, p0, Lsun/nio/fs/UnixFileAttributeViews$Basic;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v0, v1}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V

    .line 235
    const/4 v1, 0x0

    return-object v1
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

    .line 186
    const-string v0, "permissions"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 187
    move-object v0, p2

    check-cast v0, Ljava/util/Set;

    invoke-virtual {p0, v0}, Lsun/nio/fs/UnixFileAttributeViews$Posix;->setPermissions(Ljava/util/Set;)V

    .line 188
    return-void

    .line 190
    :cond_f
    const-string v0, "owner"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 191
    move-object v0, p2

    check-cast v0, Ljava/nio/file/attribute/UserPrincipal;

    invoke-virtual {p0, v0}, Lsun/nio/fs/UnixFileAttributeViews$Posix;->setOwner(Ljava/nio/file/attribute/UserPrincipal;)V

    .line 192
    return-void

    .line 194
    :cond_1e
    const-string v0, "group"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 195
    move-object v0, p2

    check-cast v0, Ljava/nio/file/attribute/GroupPrincipal;

    invoke-virtual {p0, v0}, Lsun/nio/fs/UnixFileAttributeViews$Posix;->setGroup(Ljava/nio/file/attribute/GroupPrincipal;)V

    .line 196
    return-void

    .line 198
    :cond_2d
    invoke-super {p0, p1, p2}, Lsun/nio/fs/AbstractBasicFileAttributeView;->setAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    .line 199
    return-void
.end method

.method public whitelist test-api setGroup(Ljava/nio/file/attribute/GroupPrincipal;)V
    .registers 4
    .param p1, "group"    # Ljava/nio/file/attribute/GroupPrincipal;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 302
    if-eqz p1, :cond_18

    .line 304
    instance-of v0, p1, Lsun/nio/fs/UnixUserPrincipals$Group;

    if-eqz v0, :cond_12

    .line 306
    move-object v0, p1

    check-cast v0, Lsun/nio/fs/UnixUserPrincipals$Group;

    invoke-virtual {v0}, Lsun/nio/fs/UnixUserPrincipals$User;->gid()I

    move-result v0

    .line 307
    .local v0, "gid":I
    const/4 v1, -0x1

    invoke-virtual {p0, v1, v0}, Lsun/nio/fs/UnixFileAttributeViews$Posix;->setOwners(II)V

    .line 308
    return-void

    .line 305
    .end local v0    # "gid":I
    :cond_12
    new-instance v0, Ljava/nio/file/ProviderMismatchException;

    invoke-direct {v0}, Ljava/nio/file/ProviderMismatchException;-><init>()V

    throw v0

    .line 303
    :cond_18
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "\'owner\' is null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method final blacklist setMode(I)V
    .registers 4
    .param p1, "mode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 241
    invoke-virtual {p0}, Lsun/nio/fs/UnixFileAttributeViews$Posix;->checkWriteExtended()V

    .line 243
    :try_start_3
    iget-boolean v0, p0, Lsun/nio/fs/UnixFileAttributeViews$Basic;->followLinks:Z

    if-eqz v0, :cond_f

    .line 244
    iget-object v0, p0, Lsun/nio/fs/UnixFileAttributeViews$Basic;->file:Lsun/nio/fs/UnixPath;

    invoke-static {v0, p1}, Lsun/nio/fs/UnixNativeDispatcher;->chmod(Lsun/nio/fs/UnixPath;I)V

    goto :goto_1d

    .line 253
    :catch_d
    move-exception v0

    goto :goto_24

    .line 246
    :cond_f
    iget-object v0, p0, Lsun/nio/fs/UnixFileAttributeViews$Basic;->file:Lsun/nio/fs/UnixPath;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lsun/nio/fs/UnixPath;->openForAttributeAccess(Z)I

    move-result v0
    :try_end_16
    .catch Lsun/nio/fs/UnixException; {:try_start_3 .. :try_end_16} :catch_d

    .line 248
    .local v0, "fd":I
    :try_start_16
    invoke-static {v0, p1}, Lsun/nio/fs/UnixNativeDispatcher;->fchmod(II)V
    :try_end_19
    .catchall {:try_start_16 .. :try_end_19} :catchall_1e

    .line 250
    :try_start_19
    invoke-static {v0}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V

    .line 251
    nop

    .line 255
    .end local v0    # "fd":I
    :goto_1d
    goto :goto_2a

    .line 250
    .restart local v0    # "fd":I
    :catchall_1e
    move-exception v1

    invoke-static {v0}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V

    .line 251
    nop

    .end local p0    # "this":Lsun/nio/fs/UnixFileAttributeViews$Posix;
    .end local p1    # "mode":I
    throw v1
    :try_end_24
    .catch Lsun/nio/fs/UnixException; {:try_start_19 .. :try_end_24} :catch_d

    .line 253
    .end local v0    # "fd":I
    .restart local p0    # "this":Lsun/nio/fs/UnixFileAttributeViews$Posix;
    .restart local p1    # "mode":I
    :goto_24
    nop

    .line 254
    .local v0, "x":Lsun/nio/fs/UnixException;
    iget-object v1, p0, Lsun/nio/fs/UnixFileAttributeViews$Basic;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v0, v1}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V

    .line 256
    .end local v0    # "x":Lsun/nio/fs/UnixException;
    :goto_2a
    return-void
.end method

.method public whitelist test-api setOwner(Ljava/nio/file/attribute/UserPrincipal;)V
    .registers 4
    .param p1, "owner"    # Ljava/nio/file/attribute/UserPrincipal;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 283
    if-eqz p1, :cond_24

    .line 285
    instance-of v0, p1, Lsun/nio/fs/UnixUserPrincipals$User;

    if-eqz v0, :cond_1e

    .line 287
    instance-of v0, p1, Lsun/nio/fs/UnixUserPrincipals$Group;

    if-nez v0, :cond_16

    .line 289
    move-object v0, p1

    check-cast v0, Lsun/nio/fs/UnixUserPrincipals$User;

    invoke-virtual {v0}, Lsun/nio/fs/UnixUserPrincipals$User;->uid()I

    move-result v0

    .line 290
    .local v0, "uid":I
    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Lsun/nio/fs/UnixFileAttributeViews$Posix;->setOwners(II)V

    .line 291
    return-void

    .line 288
    .end local v0    # "uid":I
    :cond_16
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\'owner\' parameter can\'t be a group"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 286
    :cond_1e
    new-instance v0, Ljava/nio/file/ProviderMismatchException;

    invoke-direct {v0}, Ljava/nio/file/ProviderMismatchException;-><init>()V

    throw v0

    .line 284
    :cond_24
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "\'owner\' is null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method final blacklist setOwners(II)V
    .registers 5
    .param p1, "uid"    # I
    .param p2, "gid"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 260
    invoke-virtual {p0}, Lsun/nio/fs/UnixFileAttributeViews$Posix;->checkWriteExtended()V

    .line 262
    :try_start_3
    iget-boolean v0, p0, Lsun/nio/fs/UnixFileAttributeViews$Basic;->followLinks:Z

    if-eqz v0, :cond_f

    .line 263
    iget-object v0, p0, Lsun/nio/fs/UnixFileAttributeViews$Basic;->file:Lsun/nio/fs/UnixPath;

    invoke-static {v0, p1, p2}, Lsun/nio/fs/UnixNativeDispatcher;->chown(Lsun/nio/fs/UnixPath;II)V

    goto :goto_14

    .line 267
    :catch_d
    move-exception v0

    goto :goto_15

    .line 265
    :cond_f
    iget-object v0, p0, Lsun/nio/fs/UnixFileAttributeViews$Basic;->file:Lsun/nio/fs/UnixPath;

    invoke-static {v0, p1, p2}, Lsun/nio/fs/UnixNativeDispatcher;->lchown(Lsun/nio/fs/UnixPath;II)V
    :try_end_14
    .catch Lsun/nio/fs/UnixException; {:try_start_3 .. :try_end_14} :catch_d

    .line 269
    :goto_14
    goto :goto_1b

    .line 267
    :goto_15
    nop

    .line 268
    .local v0, "x":Lsun/nio/fs/UnixException;
    iget-object v1, p0, Lsun/nio/fs/UnixFileAttributeViews$Basic;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v0, v1}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V

    .line 270
    .end local v0    # "x":Lsun/nio/fs/UnixException;
    :goto_1b
    return-void
.end method

.method public whitelist test-api setPermissions(Ljava/util/Set;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/nio/file/attribute/PosixFilePermission;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 276
    .local p1, "perms":Ljava/util/Set;, "Ljava/util/Set<Ljava/nio/file/attribute/PosixFilePermission;>;"
    invoke-static {p1}, Lsun/nio/fs/UnixFileModeAttribute;->toUnixMode(Ljava/util/Set;)I

    move-result v0

    invoke-virtual {p0, v0}, Lsun/nio/fs/UnixFileAttributeViews$Posix;->setMode(I)V

    .line 277
    return-void
.end method
