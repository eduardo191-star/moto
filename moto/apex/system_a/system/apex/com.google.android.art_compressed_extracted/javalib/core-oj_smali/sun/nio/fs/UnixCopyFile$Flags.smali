.class Lsun/nio/fs/UnixCopyFile$Flags;
.super Ljava/lang/Object;
.source "UnixCopyFile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lsun/nio/fs/UnixCopyFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Flags"
.end annotation


# instance fields
.field blacklist atomicMove:Z

.field blacklist copyBasicAttributes:Z

.field blacklist copyNonPosixAttributes:Z

.field blacklist copyPosixAttributes:Z

.field blacklist failIfUnableToCopyBasic:Z

.field blacklist failIfUnableToCopyNonPosix:Z

.field blacklist failIfUnableToCopyPosix:Z

.field blacklist followLinks:Z

.field blacklist interruptible:Z

.field blacklist replaceExisting:Z


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static varargs blacklist fromCopyOptions([Ljava/nio/file/CopyOption;)Lsun/nio/fs/UnixCopyFile$Flags;
    .registers 8
    .param p0, "options"    # [Ljava/nio/file/CopyOption;

    .line 70
    new-instance v0, Lsun/nio/fs/UnixCopyFile$Flags;

    invoke-direct {v0}, Lsun/nio/fs/UnixCopyFile$Flags;-><init>()V

    .line 71
    .local v0, "flags":Lsun/nio/fs/UnixCopyFile$Flags;
    const/4 v1, 0x1

    iput-boolean v1, v0, Lsun/nio/fs/UnixCopyFile$Flags;->followLinks:Z

    .line 72
    array-length v2, p0

    const/4 v3, 0x0

    move v4, v3

    :goto_b
    if-ge v4, v2, :cond_48

    aget-object v5, p0, v4

    .line 73
    .local v5, "option":Ljava/nio/file/CopyOption;
    sget-object v6, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    if-ne v5, v6, :cond_16

    .line 74
    iput-boolean v1, v0, Lsun/nio/fs/UnixCopyFile$Flags;->replaceExisting:Z

    .line 75
    goto :goto_35

    .line 77
    :cond_16
    sget-object v6, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    if-ne v5, v6, :cond_1d

    .line 78
    iput-boolean v3, v0, Lsun/nio/fs/UnixCopyFile$Flags;->followLinks:Z

    .line 79
    goto :goto_35

    .line 81
    :cond_1d
    sget-object v6, Ljava/nio/file/StandardCopyOption;->COPY_ATTRIBUTES:Ljava/nio/file/StandardCopyOption;

    if-ne v5, v6, :cond_2a

    .line 84
    iput-boolean v1, v0, Lsun/nio/fs/UnixCopyFile$Flags;->copyBasicAttributes:Z

    .line 85
    iput-boolean v1, v0, Lsun/nio/fs/UnixCopyFile$Flags;->copyPosixAttributes:Z

    .line 86
    iput-boolean v1, v0, Lsun/nio/fs/UnixCopyFile$Flags;->copyNonPosixAttributes:Z

    .line 87
    iput-boolean v1, v0, Lsun/nio/fs/UnixCopyFile$Flags;->failIfUnableToCopyBasic:Z

    .line 88
    goto :goto_35

    .line 90
    :cond_2a
    sget-object v6, Lsun/nio/fs/ExtendedOptions;->INTERRUPTIBLE:Lsun/nio/fs/ExtendedOptions$InternalOption;

    invoke-virtual {v6, v5}, Lsun/nio/fs/ExtendedOptions$InternalOption;->matches(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_38

    .line 91
    iput-boolean v1, v0, Lsun/nio/fs/UnixCopyFile$Flags;->interruptible:Z

    .line 92
    nop

    .line 72
    .end local v5    # "option":Ljava/nio/file/CopyOption;
    :goto_35
    add-int/lit8 v4, v4, 0x1

    goto :goto_b

    .line 94
    .restart local v5    # "option":Ljava/nio/file/CopyOption;
    :cond_38
    if-nez v5, :cond_40

    .line 95
    new-instance v1, Ljava/lang/NullPointerException;

    invoke-direct {v1}, Ljava/lang/NullPointerException;-><init>()V

    throw v1

    .line 96
    :cond_40
    new-instance v1, Ljava/lang/UnsupportedOperationException;

    const-string v2, "Unsupported copy option"

    invoke-direct {v1, v2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 98
    .end local v5    # "option":Ljava/nio/file/CopyOption;
    :cond_48
    return-object v0
.end method

.method static varargs blacklist fromMoveOptions([Ljava/nio/file/CopyOption;)Lsun/nio/fs/UnixCopyFile$Flags;
    .registers 7
    .param p0, "options"    # [Ljava/nio/file/CopyOption;

    .line 102
    new-instance v0, Lsun/nio/fs/UnixCopyFile$Flags;

    invoke-direct {v0}, Lsun/nio/fs/UnixCopyFile$Flags;-><init>()V

    .line 103
    .local v0, "flags":Lsun/nio/fs/UnixCopyFile$Flags;
    array-length v1, p0

    const/4 v2, 0x0

    :goto_7
    const/4 v3, 0x1

    if-ge v2, v1, :cond_32

    aget-object v4, p0, v2

    .line 104
    .local v4, "option":Ljava/nio/file/CopyOption;
    sget-object v5, Ljava/nio/file/StandardCopyOption;->ATOMIC_MOVE:Ljava/nio/file/StandardCopyOption;

    if-ne v4, v5, :cond_13

    .line 105
    iput-boolean v3, v0, Lsun/nio/fs/UnixCopyFile$Flags;->atomicMove:Z

    .line 106
    goto :goto_1f

    .line 108
    :cond_13
    sget-object v5, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    if-ne v4, v5, :cond_1a

    .line 109
    iput-boolean v3, v0, Lsun/nio/fs/UnixCopyFile$Flags;->replaceExisting:Z

    .line 110
    goto :goto_1f

    .line 112
    :cond_1a
    sget-object v3, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    if-ne v4, v3, :cond_22

    .line 114
    nop

    .line 103
    .end local v4    # "option":Ljava/nio/file/CopyOption;
    :goto_1f
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 116
    .restart local v4    # "option":Ljava/nio/file/CopyOption;
    :cond_22
    if-nez v4, :cond_2a

    .line 117
    new-instance v1, Ljava/lang/NullPointerException;

    invoke-direct {v1}, Ljava/lang/NullPointerException;-><init>()V

    throw v1

    .line 118
    :cond_2a
    new-instance v1, Ljava/lang/UnsupportedOperationException;

    const-string v2, "Unsupported copy option"

    invoke-direct {v1, v2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 123
    .end local v4    # "option":Ljava/nio/file/CopyOption;
    :cond_32
    iput-boolean v3, v0, Lsun/nio/fs/UnixCopyFile$Flags;->copyBasicAttributes:Z

    .line 124
    iput-boolean v3, v0, Lsun/nio/fs/UnixCopyFile$Flags;->copyPosixAttributes:Z

    .line 125
    iput-boolean v3, v0, Lsun/nio/fs/UnixCopyFile$Flags;->copyNonPosixAttributes:Z

    .line 126
    iput-boolean v3, v0, Lsun/nio/fs/UnixCopyFile$Flags;->failIfUnableToCopyBasic:Z

    .line 127
    return-object v0
.end method
