.class public Ljava/lang/Runtime;
.super Ljava/lang/Object;
.source "Runtime.java"


# static fields
.field private static final greylist-max-o currentRuntime:Ljava/lang/Runtime;

.field private static greylist-max-o finalizeOnExit:Z


# instance fields
.field private volatile greylist mLibPaths:[Ljava/lang/String;

.field private greylist-max-o shutdownHooks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Thread;",
            ">;"
        }
    .end annotation
.end field

.field private greylist-max-o shuttingDown:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 69
    new-instance v0, Ljava/lang/Runtime;

    invoke-direct {v0}, Ljava/lang/Runtime;-><init>()V

    sput-object v0, Ljava/lang/Runtime;->currentRuntime:Ljava/lang/Runtime;

    return-void
.end method

.method private constructor greylist-max-r <init>()V
    .registers 2

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljava/lang/Runtime;->shutdownHooks:Ljava/util/List;

    .line 1112
    const/4 v0, 0x0

    iput-object v0, p0, Ljava/lang/Runtime;->mLibPaths:[Ljava/lang/String;

    .line 105
    return-void
.end method

.method private greylist-max-o checkTargetSdkVersionForLoad(Ljava/lang/String;)V
    .registers 6
    .param p1, "methodName"    # Ljava/lang/String;

    .line 899
    invoke-static {}, Ldalvik/system/VMRuntime;->getRuntime()Ldalvik/system/VMRuntime;

    move-result-object v0

    invoke-virtual {v0}, Ldalvik/system/VMRuntime;->getTargetSdkVersion()I

    move-result v0

    .line 900
    .local v0, "targetSdkVersion":I
    const/16 v1, 0x18

    if-gt v0, v1, :cond_d

    .line 904
    return-void

    .line 901
    :cond_d
    new-instance v1, Ljava/lang/UnsupportedOperationException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " is not supported on SDK "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private greylist-max-o getLibPaths()[Ljava/lang/String;
    .registers 2

    .line 1115
    iget-object v0, p0, Ljava/lang/Runtime;->mLibPaths:[Ljava/lang/String;

    if-nez v0, :cond_16

    .line 1116
    monitor-enter p0

    .line 1117
    :try_start_5
    iget-object v0, p0, Ljava/lang/Runtime;->mLibPaths:[Ljava/lang/String;

    if-nez v0, :cond_12

    .line 1118
    invoke-static {}, Ljava/lang/Runtime;->initLibPaths()[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljava/lang/Runtime;->mLibPaths:[Ljava/lang/String;

    goto :goto_12

    .line 1120
    :catchall_10
    move-exception v0

    goto :goto_14

    :cond_12
    :goto_12
    monitor-exit p0

    goto :goto_16

    :goto_14
    monitor-exit p0
    :try_end_15
    .catchall {:try_start_5 .. :try_end_15} :catchall_10

    throw v0

    .line 1122
    :cond_16
    :goto_16
    iget-object v0, p0, Ljava/lang/Runtime;->mLibPaths:[Ljava/lang/String;

    return-object v0
.end method

.method public static whitelist test-api getRuntime()Ljava/lang/Runtime;
    .registers 1

    .line 101
    sget-object v0, Ljava/lang/Runtime;->currentRuntime:Ljava/lang/Runtime;

    return-object v0
.end method

.method private static greylist-max-o initLibPaths()[Ljava/lang/String;
    .registers 6

    .line 1126
    const-string v0, "java.library.path"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1127
    .local v0, "javaLibraryPath":Ljava/lang/String;
    if-nez v0, :cond_b

    .line 1128
    sget-object v1, Llibcore/util/EmptyArray;->STRING:[Ljava/lang/String;

    return-object v1

    .line 1130
    :cond_b
    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 1132
    .local v1, "paths":[Ljava/lang/String;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_12
    array-length v3, v1

    if-ge v2, v3, :cond_35

    .line 1133
    aget-object v3, v1, v2

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_32

    .line 1134
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v5, v1, v2

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    .line 1132
    :cond_32
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    :cond_35
    nop

    .line 1137
    .end local v2    # "i":I
    return-object v1
.end method

.method private declared-synchronized blacklist loadLibrary0(Ljava/lang/ClassLoader;Ljava/lang/Class;Ljava/lang/String;)V
    .registers 9
    .param p1, "loader"    # Ljava/lang/ClassLoader;
    .param p3, "libname"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/ClassLoader;",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .local p2, "callerClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    monitor-enter p0

    .line 1062
    :try_start_1
    sget-char v0, Ljava/io/File;->separatorChar:C

    invoke-virtual {p3, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_77

    .line 1066
    move-object v0, p3

    .line 1070
    .local v0, "libraryName":Ljava/lang/String;
    if-eqz p1, :cond_62

    instance-of v1, p1, Ljava/lang/BootClassLoader;

    if-nez v1, :cond_62

    .line 1071
    invoke-virtual {p1, v0}, Ljava/lang/ClassLoader;->findLibrary(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1072
    .local v1, "filename":Ljava/lang/String;
    if-nez v1, :cond_2f

    .line 1073
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Ldalvik/system/PathClassLoader;

    if-eq v2, v3, :cond_2a

    .line 1074
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Ldalvik/system/DelegateLastClassLoader;

    if-ne v2, v3, :cond_2f

    goto :goto_2a

    .line 1061
    .end local v0    # "libraryName":Ljava/lang/String;
    .end local v1    # "filename":Ljava/lang/String;
    .end local p0    # "this":Ljava/lang/Runtime;
    .end local p1    # "loader":Ljava/lang/ClassLoader;
    .end local p2    # "callerClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local p3    # "libname":Ljava/lang/String;
    :catchall_28
    move-exception p1

    goto :goto_8e

    .line 1085
    .restart local v0    # "libraryName":Ljava/lang/String;
    .restart local v1    # "filename":Ljava/lang/String;
    .restart local p1    # "loader":Ljava/lang/ClassLoader;
    .restart local p2    # "callerClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .restart local p3    # "libname":Ljava/lang/String;
    :cond_2a
    :goto_2a
    invoke-static {v0}, Ljava/lang/System;->mapLibraryName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object v1, v2

    .line 1087
    :cond_2f
    if-eqz v1, :cond_3f

    .line 1095
    invoke-static {v1, p1, p2}, Ljava/lang/Runtime;->nativeLoad(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v2
    :try_end_35
    .catchall {:try_start_1 .. :try_end_35} :catchall_28

    .line 1096
    .local v2, "error":Ljava/lang/String;
    if-nez v2, :cond_39

    .line 1099
    monitor-exit p0

    return-void

    .line 1097
    .restart local p0    # "this":Ljava/lang/Runtime;
    :cond_39
    :try_start_39
    new-instance v3, Ljava/lang/UnsatisfiedLinkError;

    invoke-direct {v3, v2}, Ljava/lang/UnsatisfiedLinkError;-><init>(Ljava/lang/String;)V

    throw v3

    .line 1092
    .end local v2    # "error":Ljava/lang/String;
    .end local p0    # "this":Ljava/lang/Runtime;
    :cond_3f
    new-instance v2, Ljava/lang/UnsatisfiedLinkError;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " couldn\'t find \""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1093
    invoke-static {v0}, Ljava/lang/System;->mapLibraryName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/UnsatisfiedLinkError;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1104
    .end local v1    # "filename":Ljava/lang/String;
    :cond_62
    invoke-direct {p0}, Ljava/lang/Runtime;->getLibPaths()[Ljava/lang/String;

    .line 1105
    invoke-static {v0}, Ljava/lang/System;->mapLibraryName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1106
    .restart local v1    # "filename":Ljava/lang/String;
    invoke-static {v1, p1, p2}, Ljava/lang/Runtime;->nativeLoad(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v2
    :try_end_6d
    .catchall {:try_start_39 .. :try_end_6d} :catchall_28

    .line 1107
    .restart local v2    # "error":Ljava/lang/String;
    if-nez v2, :cond_71

    .line 1110
    monitor-exit p0

    return-void

    .line 1108
    .restart local p0    # "this":Ljava/lang/Runtime;
    :cond_71
    :try_start_71
    new-instance v3, Ljava/lang/UnsatisfiedLinkError;

    invoke-direct {v3, v2}, Ljava/lang/UnsatisfiedLinkError;-><init>(Ljava/lang/String;)V

    throw v3

    .line 1063
    .end local v0    # "libraryName":Ljava/lang/String;
    .end local v1    # "filename":Ljava/lang/String;
    .end local v2    # "error":Ljava/lang/String;
    .end local p0    # "this":Ljava/lang/Runtime;
    :cond_77
    new-instance v0, Ljava/lang/UnsatisfiedLinkError;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Directory separator should not appear in library name: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/UnsatisfiedLinkError;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1061
    .end local p1    # "loader":Ljava/lang/ClassLoader;
    .end local p2    # "callerClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local p3    # "libname":Ljava/lang/String;
    :goto_8e
    monitor-exit p0
    :try_end_8f
    .catchall {:try_start_71 .. :try_end_8f} :catchall_28

    throw p1
.end method

.method private static native greylist-max-o nativeExit(I)V
.end method

.method private native blacklist nativeGc()V
.end method

.method private static greylist nativeLoad(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/String;
    .registers 3
    .param p0, "filename"    # Ljava/lang/String;
    .param p1, "loader"    # Ljava/lang/ClassLoader;

    .line 1142
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Ljava/lang/Runtime;->nativeLoad(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static native blacklist nativeLoad(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/ClassLoader;",
            "Ljava/lang/Class<",
            "*>;)",
            "Ljava/lang/String;"
        }
    .end annotation
.end method

.method public static whitelist test-api runFinalizersOnExit(Z)V
    .registers 1
    .param p0, "value"    # Z
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 398
    sput-boolean p0, Ljava/lang/Runtime;->finalizeOnExit:Z

    .line 399
    return-void
.end method


# virtual methods
.method public whitelist test-api addShutdownHook(Ljava/lang/Thread;)V
    .registers 5
    .param p1, "hook"    # Ljava/lang/Thread;

    .line 273
    if-eqz p1, :cond_38

    .line 277
    iget-boolean v0, p0, Ljava/lang/Runtime;->shuttingDown:Z

    if-nez v0, :cond_30

    .line 281
    iget-boolean v0, p1, Ljava/lang/Thread;->started:Z

    if-nez v0, :cond_28

    .line 285
    iget-object v0, p0, Ljava/lang/Runtime;->shutdownHooks:Ljava/util/List;

    monitor-enter v0

    .line 286
    :try_start_d
    iget-object v1, p0, Ljava/lang/Runtime;->shutdownHooks:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1e

    .line 290
    iget-object v1, p0, Ljava/lang/Runtime;->shutdownHooks:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 291
    monitor-exit v0

    .line 292
    return-void

    .line 291
    :catchall_1c
    move-exception v1

    goto :goto_26

    .line 287
    :cond_1e
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Hook already registered."

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Ljava/lang/Runtime;
    .end local p1    # "hook":Ljava/lang/Thread;
    throw v1

    .line 291
    .restart local p0    # "this":Ljava/lang/Runtime;
    .restart local p1    # "hook":Ljava/lang/Thread;
    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_d .. :try_end_27} :catchall_1c

    throw v1

    .line 282
    :cond_28
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Hook has already been started"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 278
    :cond_30
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "VM already shutting down"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 274
    :cond_38
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "hook == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api availableProcessors()I
    .registers 3

    .line 726
    sget-object v0, Llibcore/io/Libcore;->os:Llibcore/io/Os;

    sget v1, Landroid/system/OsConstants;->_SC_NPROCESSORS_CONF:I

    invoke-interface {v0, v1}, Llibcore/io/Os;->sysconf(I)J

    move-result-wide v0

    long-to-int v0, v0

    return v0
.end method

.method public whitelist test-api exec(Ljava/lang/String;)Ljava/lang/Process;
    .registers 3
    .param p1, "command"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 431
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, v0}, Ljava/lang/Runtime;->exec(Ljava/lang/String;[Ljava/lang/String;Ljava/io/File;)Ljava/lang/Process;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api exec(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Process;
    .registers 4
    .param p1, "command"    # Ljava/lang/String;
    .param p2, "envp"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 472
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Ljava/lang/Runtime;->exec(Ljava/lang/String;[Ljava/lang/String;Ljava/io/File;)Ljava/lang/Process;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api exec(Ljava/lang/String;[Ljava/lang/String;Ljava/io/File;)Ljava/lang/Process;
    .registers 8
    .param p1, "command"    # Ljava/lang/String;
    .param p2, "envp"    # [Ljava/lang/String;
    .param p3, "dir"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 527
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_27

    .line 530
    new-instance v0, Ljava/util/StringTokenizer;

    invoke-direct {v0, p1}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;)V

    .line 531
    .local v0, "st":Ljava/util/StringTokenizer;
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->countTokens()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    .line 532
    .local v1, "cmdarray":[Ljava/lang/String;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_12
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v3

    if-eqz v3, :cond_21

    .line 533
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    .line 532
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    :cond_21
    nop

    .line 534
    .end local v2    # "i":I
    invoke-virtual {p0, v1, p2, p3}, Ljava/lang/Runtime;->exec([Ljava/lang/String;[Ljava/lang/String;Ljava/io/File;)Ljava/lang/Process;

    move-result-object v2

    return-object v2

    .line 528
    .end local v0    # "st":Ljava/util/StringTokenizer;
    .end local v1    # "cmdarray":[Ljava/lang/String;
    :cond_27
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Empty command"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api exec([Ljava/lang/String;)Ljava/lang/Process;
    .registers 3
    .param p1, "cmdarray"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 569
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, v0}, Ljava/lang/Runtime;->exec([Ljava/lang/String;[Ljava/lang/String;Ljava/io/File;)Ljava/lang/Process;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api exec([Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Process;
    .registers 4
    .param p1, "cmdarray"    # [Ljava/lang/String;
    .param p2, "envp"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 612
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Ljava/lang/Runtime;->exec([Ljava/lang/String;[Ljava/lang/String;Ljava/io/File;)Ljava/lang/Process;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api exec([Ljava/lang/String;[Ljava/lang/String;Ljava/io/File;)Ljava/lang/Process;
    .registers 5
    .param p1, "cmdarray"    # [Ljava/lang/String;
    .param p2, "envp"    # [Ljava/lang/String;
    .param p3, "dir"    # Ljava/io/File;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 707
    new-instance v0, Ljava/lang/ProcessBuilder;

    invoke-direct {v0, p1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 708
    invoke-virtual {v0, p2}, Ljava/lang/ProcessBuilder;->environment([Ljava/lang/String;)Ljava/lang/ProcessBuilder;

    move-result-object v0

    .line 709
    invoke-virtual {v0, p3}, Ljava/lang/ProcessBuilder;->directory(Ljava/io/File;)Ljava/lang/ProcessBuilder;

    move-result-object v0

    .line 710
    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    .line 707
    return-object v0
.end method

.method public whitelist test-api exit(I)V
    .registers 7
    .param p1, "status"    # I

    .line 143
    monitor-enter p0

    .line 144
    :try_start_1
    iget-boolean v0, p0, Ljava/lang/Runtime;->shuttingDown:Z

    if-nez v0, :cond_43

    .line 145
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljava/lang/Runtime;->shuttingDown:Z

    .line 148
    iget-object v0, p0, Ljava/lang/Runtime;->shutdownHooks:Ljava/util/List;

    monitor-enter v0
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_26

    .line 150
    :try_start_b
    iget-object v1, p0, Ljava/lang/Runtime;->shutdownHooks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/Thread;

    .line 151
    .local v1, "hooks":[Ljava/lang/Thread;
    iget-object v2, p0, Ljava/lang/Runtime;->shutdownHooks:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 152
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_b .. :try_end_19} :catchall_40

    .line 155
    :try_start_19
    array-length v0, v1

    const/4 v2, 0x0

    move v3, v2

    :goto_1c
    if-ge v3, v0, :cond_28

    aget-object v4, v1, v3

    .line 156
    .local v4, "hook":Ljava/lang/Thread;
    invoke-virtual {v4}, Ljava/lang/Thread;->start()V

    .line 155
    .end local v4    # "hook":Ljava/lang/Thread;
    add-int/lit8 v3, v3, 0x1

    goto :goto_1c

    .line 176
    .end local v1    # "hooks":[Ljava/lang/Thread;
    :catchall_26
    move-exception v0

    goto :goto_45

    .line 160
    .restart local v1    # "hooks":[Ljava/lang/Thread;
    :cond_28
    array-length v0, v1

    :goto_29
    if-ge v2, v0, :cond_35

    aget-object v3, v1, v2
    :try_end_2d
    .catchall {:try_start_19 .. :try_end_2d} :catchall_26

    .line 162
    .local v3, "hook":Ljava/lang/Thread;
    :try_start_2d
    invoke-virtual {v3}, Ljava/lang/Thread;->join()V
    :try_end_30
    .catch Ljava/lang/InterruptedException; {:try_start_2d .. :try_end_30} :catch_31
    .catchall {:try_start_2d .. :try_end_30} :catchall_26

    .line 165
    goto :goto_32

    .line 163
    :catch_31
    move-exception v4

    .line 160
    .end local v3    # "hook":Ljava/lang/Thread;
    :goto_32
    add-int/lit8 v2, v2, 0x1

    goto :goto_29

    .line 169
    :cond_35
    :try_start_35
    sget-boolean v0, Ljava/lang/Runtime;->finalizeOnExit:Z

    if-eqz v0, :cond_3c

    .line 170
    invoke-virtual {p0}, Ljava/lang/Runtime;->runFinalization()V

    .line 174
    :cond_3c
    invoke-static {p1}, Ljava/lang/Runtime;->nativeExit(I)V
    :try_end_3f
    .catchall {:try_start_35 .. :try_end_3f} :catchall_26

    goto :goto_43

    .line 152
    .end local v1    # "hooks":[Ljava/lang/Thread;
    :catchall_40
    move-exception v1

    :try_start_41
    monitor-exit v0
    :try_end_42
    .catchall {:try_start_41 .. :try_end_42} :catchall_40

    .end local p0    # "this":Ljava/lang/Runtime;
    .end local p1    # "status":I
    :try_start_42
    throw v1

    .line 176
    .restart local p0    # "this":Ljava/lang/Runtime;
    .restart local p1    # "status":I
    :cond_43
    :goto_43
    monitor-exit p0

    .line 177
    return-void

    .line 176
    :goto_45
    monitor-exit p0
    :try_end_46
    .catchall {:try_start_42 .. :try_end_46} :catchall_26

    throw v0
.end method

.method public native whitelist test-api freeMemory()J
    .annotation build Ldalvik/annotation/optimization/FastNative;
    .end annotation
.end method

.method public whitelist test-api gc()V
    .registers 2

    .line 786
    invoke-static {}, Ldalvik/system/BlockGuard;->getThreadPolicy()Ldalvik/system/BlockGuard$Policy;

    move-result-object v0

    invoke-interface {v0}, Ldalvik/system/BlockGuard$Policy;->onExplicitGc()V

    .line 787
    invoke-direct {p0}, Ljava/lang/Runtime;->nativeGc()V

    .line 788
    return-void
.end method

.method public greylist getLocalizedInputStream(Ljava/io/InputStream;)Ljava/io/InputStream;
    .registers 2
    .param p1, "in"    # Ljava/io/InputStream;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1172
    return-object p1
.end method

.method public greylist getLocalizedOutputStream(Ljava/io/OutputStream;)Ljava/io/OutputStream;
    .registers 2
    .param p1, "out"    # Ljava/io/OutputStream;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1200
    return-object p1
.end method

.method public whitelist test-api halt(I)V
    .registers 2
    .param p1, "status"    # I

    .line 367
    invoke-static {p1}, Ljava/lang/Runtime;->nativeExit(I)V

    .line 368
    return-void
.end method

.method public whitelist test-api load(Ljava/lang/String;)V
    .registers 3
    .param p1, "filename"    # Ljava/lang/String;
    .annotation runtime Lsun/reflect/CallerSensitive;
    .end annotation

    .line 894
    invoke-static {}, Lsun/reflect/Reflection;->getCallerClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Ljava/lang/Runtime;->load0(Ljava/lang/Class;Ljava/lang/String;)V

    .line 895
    return-void
.end method

.method greylist load(Ljava/lang/String;Ljava/lang/ClassLoader;)V
    .registers 5
    .param p1, "absolutePath"    # Ljava/lang/String;
    .param p2, "loader"    # Ljava/lang/ClassLoader;

    .line 908
    const-string v0, "java.lang.Runtime#load(String, ClassLoader)"

    invoke-direct {p0, v0}, Ljava/lang/Runtime;->checkTargetSdkVersionForLoad(Ljava/lang/String;)V

    .line 910
    const-string v0, "java.lang.Runtime#load(String, ClassLoader) is private and will be removed in a future Android release"

    invoke-static {v0}, Ljava/lang/System;->logE(Ljava/lang/String;)V

    .line 912
    if-eqz p1, :cond_19

    .line 915
    invoke-static {p1, p2}, Ljava/lang/Runtime;->nativeLoad(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/String;

    move-result-object v0

    .line 916
    .local v0, "error":Ljava/lang/String;
    if-nez v0, :cond_13

    .line 919
    return-void

    .line 917
    :cond_13
    new-instance v1, Ljava/lang/UnsatisfiedLinkError;

    invoke-direct {v1, v0}, Ljava/lang/UnsatisfiedLinkError;-><init>(Ljava/lang/String;)V

    throw v1

    .line 913
    .end local v0    # "error":Ljava/lang/String;
    :cond_19
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "absolutePath == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method declared-synchronized greylist-max-o load0(Ljava/lang/Class;Ljava/lang/String;)V
    .registers 7
    .param p2, "filename"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .local p1, "fromClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    monitor-enter p0

    .line 929
    :try_start_1
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 930
    .local v0, "file":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->isAbsolute()Z

    move-result v1

    if-eqz v1, :cond_66

    .line 934
    if-eqz p2, :cond_5e

    .line 937
    invoke-static {}, Lcom/android/libcore/Flags;->readOnlyDynamicCodeLoad()Z

    move-result v1

    if-eqz v1, :cond_4c

    .line 938
    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    invoke-interface {v1}, Ljava/nio/file/Path;->getFileSystem()Ljava/nio/file/FileSystem;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/file/FileSystem;->isReadOnly()Z

    move-result v1

    if-nez v1, :cond_4c

    invoke-virtual {v0}, Ljava/io/File;->canWrite()Z

    move-result v1

    if-eqz v1, :cond_4c

    .line 939
    invoke-static {}, Ldalvik/system/VMRuntime;->getSdkVersion()I

    move-result v1

    const/16 v2, 0x23

    if-lt v1, v2, :cond_4c

    .line 940
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Attempt to load writable file: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ". This will throw on a future Android version"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/System;->logW(Ljava/lang/String;)V

    goto :goto_4c

    .line 928
    .end local v0    # "file":Ljava/io/File;
    .end local p0    # "this":Ljava/lang/Runtime;
    .end local p1    # "fromClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local p2    # "filename":Ljava/lang/String;
    :catchall_4a
    move-exception p1

    goto :goto_7d

    .line 946
    .restart local v0    # "file":Ljava/io/File;
    .restart local p1    # "fromClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .restart local p2    # "filename":Ljava/lang/String;
    :cond_4c
    :goto_4c
    invoke-virtual {p1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-static {p2, v1, p1}, Ljava/lang/Runtime;->nativeLoad(Ljava/lang/String;Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v1
    :try_end_54
    .catchall {:try_start_1 .. :try_end_54} :catchall_4a

    .line 947
    .local v1, "error":Ljava/lang/String;
    if-nez v1, :cond_58

    .line 950
    monitor-exit p0

    return-void

    .line 948
    .restart local p0    # "this":Ljava/lang/Runtime;
    :cond_58
    :try_start_58
    new-instance v2, Ljava/lang/UnsatisfiedLinkError;

    invoke-direct {v2, v1}, Ljava/lang/UnsatisfiedLinkError;-><init>(Ljava/lang/String;)V

    throw v2

    .line 935
    .end local v1    # "error":Ljava/lang/String;
    .end local p0    # "this":Ljava/lang/Runtime;
    :cond_5e
    new-instance v1, Ljava/lang/NullPointerException;

    const-string v2, "filename == null"

    invoke-direct {v1, v2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 931
    :cond_66
    new-instance v1, Ljava/lang/UnsatisfiedLinkError;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Expecting an absolute path of the library: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/UnsatisfiedLinkError;-><init>(Ljava/lang/String;)V

    throw v1

    .line 928
    .end local v0    # "file":Ljava/io/File;
    .end local p1    # "fromClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local p2    # "filename":Ljava/lang/String;
    :goto_7d
    monitor-exit p0
    :try_end_7e
    .catchall {:try_start_58 .. :try_end_7e} :catchall_4a

    throw p1
.end method

.method public whitelist test-api loadLibrary(Ljava/lang/String;)V
    .registers 3
    .param p1, "libname"    # Ljava/lang/String;
    .annotation runtime Lsun/reflect/CallerSensitive;
    .end annotation

    .line 1000
    invoke-static {}, Lsun/reflect/Reflection;->getCallerClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Ljava/lang/Runtime;->loadLibrary0(Ljava/lang/Class;Ljava/lang/String;)V

    .line 1001
    return-void
.end method

.method public greylist loadLibrary(Ljava/lang/String;Ljava/lang/ClassLoader;)V
    .registers 4
    .param p1, "libname"    # Ljava/lang/String;
    .param p2, "classLoader"    # Ljava/lang/ClassLoader;

    .line 1033
    const-string v0, "java.lang.Runtime#loadLibrary(String, ClassLoader)"

    invoke-direct {p0, v0}, Ljava/lang/Runtime;->checkTargetSdkVersionForLoad(Ljava/lang/String;)V

    .line 1034
    const-string v0, "java.lang.Runtime#loadLibrary(String, ClassLoader) is private and will be removed in a future Android release"

    invoke-static {v0}, Ljava/lang/System;->logE(Ljava/lang/String;)V

    .line 1038
    const/4 v0, 0x0

    invoke-direct {p0, p2, v0, p1}, Ljava/lang/Runtime;->loadLibrary0(Ljava/lang/ClassLoader;Ljava/lang/Class;Ljava/lang/String;)V

    .line 1039
    return-void
.end method

.method blacklist loadLibrary0(Ljava/lang/Class;Ljava/lang/String;)V
    .registers 4
    .param p2, "libname"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 1018
    .local p1, "fromClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-static {p1}, Ljava/lang/ClassLoader;->getClassLoader(Ljava/lang/Class;)Ljava/lang/ClassLoader;

    move-result-object v0

    .line 1019
    .local v0, "classLoader":Ljava/lang/ClassLoader;
    invoke-direct {p0, v0, p1, p2}, Ljava/lang/Runtime;->loadLibrary0(Ljava/lang/ClassLoader;Ljava/lang/Class;Ljava/lang/String;)V

    .line 1020
    return-void
.end method

.method greylist loadLibrary0(Ljava/lang/ClassLoader;Ljava/lang/String;)V
    .registers 4
    .param p1, "loader"    # Ljava/lang/ClassLoader;
    .param p2, "libname"    # Ljava/lang/String;

    .line 1045
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2}, Ljava/lang/Runtime;->loadLibrary0(Ljava/lang/ClassLoader;Ljava/lang/Class;Ljava/lang/String;)V

    .line 1046
    return-void
.end method

.method public native whitelist test-api maxMemory()J
    .annotation build Ldalvik/annotation/optimization/FastNative;
    .end annotation
.end method

.method public whitelist test-api removeShutdownHook(Ljava/lang/Thread;)Z
    .registers 4
    .param p1, "hook"    # Ljava/lang/Thread;

    .line 316
    if-eqz p1, :cond_1c

    .line 320
    iget-boolean v0, p0, Ljava/lang/Runtime;->shuttingDown:Z

    if-nez v0, :cond_14

    .line 324
    iget-object v0, p0, Ljava/lang/Runtime;->shutdownHooks:Ljava/util/List;

    monitor-enter v0

    .line 325
    :try_start_9
    iget-object v1, p0, Ljava/lang/Runtime;->shutdownHooks:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result v1

    monitor-exit v0

    return v1

    .line 326
    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_9 .. :try_end_13} :catchall_11

    throw v1

    .line 321
    :cond_14
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "VM already shutting down"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 317
    :cond_1c
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "hook == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api runFinalization()V
    .registers 3

    .line 813
    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Ldalvik/system/VMRuntime;->runFinalization(J)V

    .line 814
    return-void
.end method

.method public native whitelist test-api totalMemory()J
    .annotation build Ldalvik/annotation/optimization/FastNative;
    .end annotation
.end method

.method public whitelist test-api traceInstructions(Z)V
    .registers 2
    .param p1, "on"    # Z
    .annotation runtime Ljava/lang/Deprecated;
        forRemoval = true
        since = "9"
    .end annotation

    .line 826
    return-void
.end method

.method public whitelist test-api traceMethodCalls(Z)V
    .registers 3
    .param p1, "on"    # Z
    .annotation runtime Ljava/lang/Deprecated;
        forRemoval = true
        since = "9"
    .end annotation

    .line 843
    if-nez p1, :cond_3

    .line 846
    return-void

    .line 844
    :cond_3
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
