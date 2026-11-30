.class public Lsun/nio/fs/DefaultFileSystemProvider;
.super Ljava/lang/Object;
.source "DefaultFileSystemProvider.java"


# static fields
.field private static final blacklist INSTANCE:Lsun/nio/fs/LinuxFileSystemProvider;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 35
    new-instance v0, Lsun/nio/fs/LinuxFileSystemProvider;

    invoke-direct {v0}, Lsun/nio/fs/LinuxFileSystemProvider;-><init>()V

    sput-object v0, Lsun/nio/fs/DefaultFileSystemProvider;->INSTANCE:Lsun/nio/fs/LinuxFileSystemProvider;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist instance()Lsun/nio/fs/LinuxFileSystemProvider;
    .registers 1

    .line 44
    sget-object v0, Lsun/nio/fs/DefaultFileSystemProvider;->INSTANCE:Lsun/nio/fs/LinuxFileSystemProvider;

    return-object v0
.end method

.method public static blacklist theFileSystem()Ljava/nio/file/FileSystem;
    .registers 1

    .line 51
    sget-object v0, Lsun/nio/fs/DefaultFileSystemProvider;->INSTANCE:Lsun/nio/fs/LinuxFileSystemProvider;

    invoke-virtual {v0}, Lsun/nio/fs/UnixFileSystemProvider;->theFileSystem()Lsun/nio/fs/UnixFileSystem;

    move-result-object v0

    return-object v0
.end method
