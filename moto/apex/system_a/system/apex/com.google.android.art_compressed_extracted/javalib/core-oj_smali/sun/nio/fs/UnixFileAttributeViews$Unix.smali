.class Lsun/nio/fs/UnixFileAttributeViews$Unix;
.super Lsun/nio/fs/UnixFileAttributeViews$Posix;
.source "UnixFileAttributeViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lsun/nio/fs/UnixFileAttributeViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Unix"
.end annotation


# static fields
.field private static final blacklist CTIME_NAME:Ljava/lang/String; = "ctime"

.field private static final blacklist DEV_NAME:Ljava/lang/String; = "dev"

.field private static final blacklist GID_NAME:Ljava/lang/String; = "gid"

.field private static final blacklist INO_NAME:Ljava/lang/String; = "ino"

.field private static final blacklist MODE_NAME:Ljava/lang/String; = "mode"

.field private static final blacklist NLINK_NAME:Ljava/lang/String; = "nlink"

.field private static final blacklist RDEV_NAME:Ljava/lang/String; = "rdev"

.field private static final blacklist UID_NAME:Ljava/lang/String; = "uid"

.field static final blacklist unixAttributeNames:Ljava/util/Set;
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
    .registers 9

    .line 322
    sget-object v0, Lsun/nio/fs/UnixFileAttributeViews$Posix;->posixAttributeNames:Ljava/util/Set;

    const-string v7, "gid"

    const-string v8, "ctime"

    const-string v1, "mode"

    const-string v2, "ino"

    const-string v3, "dev"

    const-string v4, "rdev"

    const-string v5, "nlink"

    const-string v6, "uid"

    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v1

    .line 323
    invoke-static {v0, v1}, Lsun/nio/fs/Util;->newSet(Ljava/util/Set;[Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lsun/nio/fs/UnixFileAttributeViews$Unix;->unixAttributeNames:Ljava/util/Set;

    .line 322
    return-void
.end method

.method constructor blacklist <init>(Lsun/nio/fs/UnixPath;Z)V
    .registers 3
    .param p1, "file"    # Lsun/nio/fs/UnixPath;
    .param p2, "followLinks"    # Z

    .line 328
    invoke-direct {p0, p1, p2}, Lsun/nio/fs/UnixFileAttributeViews$Posix;-><init>(Lsun/nio/fs/UnixPath;Z)V

    .line 329
    return-void
.end method


# virtual methods
.method public whitelist test-api name()Ljava/lang/String;
    .registers 2

    .line 333
    const-string v0, "unix"

    return-object v0
.end method

.method public blacklist readAttributes([Ljava/lang/String;)Ljava/util/Map;
    .registers 7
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

    .line 359
    sget-object v0, Lsun/nio/fs/UnixFileAttributeViews$Unix;->unixAttributeNames:Ljava/util/Set;

    .line 360
    invoke-static {v0, p1}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->create(Ljava/util/Set;[Ljava/lang/String;)Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;

    move-result-object v0

    .line 361
    .local v0, "builder":Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;
    invoke-virtual {p0}, Lsun/nio/fs/UnixFileAttributeViews$Posix;->readAttributes()Lsun/nio/fs/UnixFileAttributes;

    move-result-object v1

    .line 362
    .local v1, "attrs":Lsun/nio/fs/UnixFileAttributes;
    invoke-virtual {p0, v1, v0}, Lsun/nio/fs/UnixFileAttributeViews$Posix;->addRequestedPosixAttributes(Ljava/nio/file/attribute/PosixFileAttributes;Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;)V

    .line 363
    const-string v2, "mode"

    invoke-virtual {v0, v2}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->match(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_20

    .line 364
    invoke-virtual {v1}, Lsun/nio/fs/UnixFileAttributes;->mode()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->add(Ljava/lang/String;Ljava/lang/Object;)V

    .line 365
    :cond_20
    const-string v2, "ino"

    invoke-virtual {v0, v2}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->match(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_33

    .line 366
    invoke-virtual {v1}, Lsun/nio/fs/UnixFileAttributes;->ino()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->add(Ljava/lang/String;Ljava/lang/Object;)V

    .line 367
    :cond_33
    const-string v2, "dev"

    invoke-virtual {v0, v2}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->match(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_46

    .line 368
    invoke-virtual {v1}, Lsun/nio/fs/UnixFileAttributes;->dev()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->add(Ljava/lang/String;Ljava/lang/Object;)V

    .line 369
    :cond_46
    const-string v2, "rdev"

    invoke-virtual {v0, v2}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->match(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_59

    .line 370
    invoke-virtual {v1}, Lsun/nio/fs/UnixFileAttributes;->rdev()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->add(Ljava/lang/String;Ljava/lang/Object;)V

    .line 371
    :cond_59
    const-string v2, "nlink"

    invoke-virtual {v0, v2}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->match(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_6c

    .line 372
    invoke-virtual {v1}, Lsun/nio/fs/UnixFileAttributes;->nlink()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->add(Ljava/lang/String;Ljava/lang/Object;)V

    .line 373
    :cond_6c
    const-string v2, "uid"

    invoke-virtual {v0, v2}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->match(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7f

    .line 374
    invoke-virtual {v1}, Lsun/nio/fs/UnixFileAttributes;->uid()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->add(Ljava/lang/String;Ljava/lang/Object;)V

    .line 375
    :cond_7f
    const-string v2, "gid"

    invoke-virtual {v0, v2}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->match(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_92

    .line 376
    invoke-virtual {v1}, Lsun/nio/fs/UnixFileAttributes;->gid()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->add(Ljava/lang/String;Ljava/lang/Object;)V

    .line 377
    :cond_92
    const-string v2, "ctime"

    invoke-virtual {v0, v2}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->match(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_a1

    .line 378
    invoke-virtual {v1}, Lsun/nio/fs/UnixFileAttributes;->ctime()Ljava/nio/file/attribute/FileTime;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->add(Ljava/lang/String;Ljava/lang/Object;)V

    .line 379
    :cond_a1
    invoke-virtual {v0}, Lsun/nio/fs/AbstractBasicFileAttributeView$AttributesBuilder;->unmodifiableMap()Ljava/util/Map;

    move-result-object v2

    return-object v2
.end method

.method public blacklist setAttribute(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5
    .param p1, "attribute"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 340
    const-string v0, "mode"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 341
    move-object v0, p2

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lsun/nio/fs/UnixFileAttributeViews$Posix;->setMode(I)V

    .line 342
    return-void

    .line 344
    :cond_13
    const-string v0, "uid"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_27

    .line 345
    move-object v0, p2

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0, v0, v1}, Lsun/nio/fs/UnixFileAttributeViews$Posix;->setOwners(II)V

    .line 346
    return-void

    .line 348
    :cond_27
    const-string v0, "gid"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 349
    move-object v0, p2

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0, v1, v0}, Lsun/nio/fs/UnixFileAttributeViews$Posix;->setOwners(II)V

    .line 350
    return-void

    .line 352
    :cond_3a
    invoke-super {p0, p1, p2}, Lsun/nio/fs/UnixFileAttributeViews$Posix;->setAttribute(Ljava/lang/String;Ljava/lang/Object;)V

    .line 353
    return-void
.end method
