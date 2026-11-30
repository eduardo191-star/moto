.class Lsun/nio/fs/PollingWatchService;
.super Lsun/nio/fs/AbstractWatchService;
.source "PollingWatchService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lsun/nio/fs/PollingWatchService$PollingWatchKey;,
        Lsun/nio/fs/PollingWatchService$CacheEntry;
    }
.end annotation


# instance fields
.field private final blacklist map:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Lsun/nio/fs/PollingWatchService$PollingWatchKey;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist scheduledExecutor:Ljava/util/concurrent/ScheduledExecutorService;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmap(Lsun/nio/fs/PollingWatchService;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Lsun/nio/fs/PollingWatchService;->map:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetscheduledExecutor(Lsun/nio/fs/PollingWatchService;)Ljava/util/concurrent/ScheduledExecutorService;
    .registers 1

    .line 0
    iget-object p0, p0, Lsun/nio/fs/PollingWatchService;->scheduledExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$mdoPrivilegedRegister(Lsun/nio/fs/PollingWatchService;Ljava/nio/file/Path;Ljava/util/Set;I)Lsun/nio/fs/PollingWatchService$PollingWatchKey;
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lsun/nio/fs/PollingWatchService;->doPrivilegedRegister(Ljava/nio/file/Path;Ljava/util/Set;I)Lsun/nio/fs/PollingWatchService$PollingWatchKey;

    move-result-object p0

    return-object p0
.end method

.method constructor blacklist <init>()V
    .registers 2

    .line 70
    invoke-direct {p0}, Lsun/nio/fs/AbstractWatchService;-><init>()V

    .line 65
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lsun/nio/fs/PollingWatchService;->map:Ljava/util/Map;

    .line 72
    new-instance v0, Lsun/nio/fs/PollingWatchService$1;

    invoke-direct {v0, p0}, Lsun/nio/fs/PollingWatchService$1;-><init>(Lsun/nio/fs/PollingWatchService;)V

    .line 73
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Lsun/nio/fs/PollingWatchService;->scheduledExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    .line 80
    return-void
.end method

.method private blacklist doPrivilegedRegister(Ljava/nio/file/Path;Ljava/util/Set;I)Lsun/nio/fs/PollingWatchService$PollingWatchKey;
    .registers 11
    .param p1, "path"    # Ljava/nio/file/Path;
    .param p3, "sensitivityInSeconds"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/file/Path;",
            "Ljava/util/Set<",
            "+",
            "Ljava/nio/file/WatchEvent$Kind<",
            "*>;>;I)",
            "Lsun/nio/fs/PollingWatchService$PollingWatchKey;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 166
    .local p2, "events":Ljava/util/Set;, "Ljava/util/Set<+Ljava/nio/file/WatchEvent$Kind<*>;>;"
    const-class v0, Ljava/nio/file/attribute/BasicFileAttributes;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/nio/file/LinkOption;

    invoke-static {p1, v0, v1}, Ljava/nio/file/Files;->readAttributes(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/BasicFileAttributes;

    move-result-object v0

    .line 167
    .local v0, "attrs":Ljava/nio/file/attribute/BasicFileAttributes;
    invoke-interface {v0}, Ljava/nio/file/attribute/BasicFileAttributes;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_59

    .line 170
    invoke-interface {v0}, Ljava/nio/file/attribute/BasicFileAttributes;->fileKey()Ljava/lang/Object;

    move-result-object v1

    .line 171
    .local v1, "fileKey":Ljava/lang/Object;
    if-eqz v1, :cond_51

    .line 175
    invoke-virtual {p0}, Lsun/nio/fs/AbstractWatchService;->closeLock()Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 176
    :try_start_1a
    invoke-virtual {p0}, Lsun/nio/fs/AbstractWatchService;->isOpen()Z

    move-result v3

    if-eqz v3, :cond_49

    .line 180
    iget-object v3, p0, Lsun/nio/fs/PollingWatchService;->map:Ljava/util/Map;

    monitor-enter v3
    :try_end_23
    .catchall {:try_start_1a .. :try_end_23} :catchall_45

    .line 181
    :try_start_23
    iget-object v4, p0, Lsun/nio/fs/PollingWatchService;->map:Ljava/util/Map;

    invoke-interface {v4, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lsun/nio/fs/PollingWatchService$PollingWatchKey;

    .line 182
    .local v4, "watchKey":Lsun/nio/fs/PollingWatchService$PollingWatchKey;
    if-nez v4, :cond_3b

    .line 184
    new-instance v5, Lsun/nio/fs/PollingWatchService$PollingWatchKey;

    invoke-direct {v5, p0, p1, p0, v1}, Lsun/nio/fs/PollingWatchService$PollingWatchKey;-><init>(Lsun/nio/fs/PollingWatchService;Ljava/nio/file/Path;Lsun/nio/fs/PollingWatchService;Ljava/lang/Object;)V

    move-object v4, v5

    .line 185
    iget-object v5, p0, Lsun/nio/fs/PollingWatchService;->map:Ljava/util/Map;

    invoke-interface {v5, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3e

    .line 190
    .end local v4    # "watchKey":Lsun/nio/fs/PollingWatchService$PollingWatchKey;
    :catchall_39
    move-exception v4

    goto :goto_47

    .line 188
    .restart local v4    # "watchKey":Lsun/nio/fs/PollingWatchService$PollingWatchKey;
    :cond_3b
    invoke-virtual {v4}, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->disable()V

    .line 190
    :goto_3e
    monitor-exit v3
    :try_end_3f
    .catchall {:try_start_23 .. :try_end_3f} :catchall_39

    .line 191
    int-to-long v5, p3

    :try_start_40
    invoke-virtual {v4, p2, v5, v6}, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->enable(Ljava/util/Set;J)V

    .line 192
    monitor-exit v2
    :try_end_44
    .catchall {:try_start_40 .. :try_end_44} :catchall_45

    return-object v4

    .line 193
    .end local v4    # "watchKey":Lsun/nio/fs/PollingWatchService$PollingWatchKey;
    :catchall_45
    move-exception v3

    goto :goto_4f

    .line 190
    :goto_47
    :try_start_47
    monitor-exit v3
    :try_end_48
    .catchall {:try_start_47 .. :try_end_48} :catchall_39

    .end local v0    # "attrs":Ljava/nio/file/attribute/BasicFileAttributes;
    .end local v1    # "fileKey":Ljava/lang/Object;
    .end local p0    # "this":Lsun/nio/fs/PollingWatchService;
    .end local p1    # "path":Ljava/nio/file/Path;
    .end local p2    # "events":Ljava/util/Set;, "Ljava/util/Set<+Ljava/nio/file/WatchEvent$Kind<*>;>;"
    .end local p3    # "sensitivityInSeconds":I
    :try_start_48
    throw v4

    .line 177
    .restart local v0    # "attrs":Ljava/nio/file/attribute/BasicFileAttributes;
    .restart local v1    # "fileKey":Ljava/lang/Object;
    .restart local p0    # "this":Lsun/nio/fs/PollingWatchService;
    .restart local p1    # "path":Ljava/nio/file/Path;
    .restart local p2    # "events":Ljava/util/Set;, "Ljava/util/Set<+Ljava/nio/file/WatchEvent$Kind<*>;>;"
    .restart local p3    # "sensitivityInSeconds":I
    :cond_49
    new-instance v3, Ljava/nio/file/ClosedWatchServiceException;

    invoke-direct {v3}, Ljava/nio/file/ClosedWatchServiceException;-><init>()V

    .end local v0    # "attrs":Ljava/nio/file/attribute/BasicFileAttributes;
    .end local v1    # "fileKey":Ljava/lang/Object;
    .end local p0    # "this":Lsun/nio/fs/PollingWatchService;
    .end local p1    # "path":Ljava/nio/file/Path;
    .end local p2    # "events":Ljava/util/Set;, "Ljava/util/Set<+Ljava/nio/file/WatchEvent$Kind<*>;>;"
    .end local p3    # "sensitivityInSeconds":I
    throw v3

    .line 193
    .restart local v0    # "attrs":Ljava/nio/file/attribute/BasicFileAttributes;
    .restart local v1    # "fileKey":Ljava/lang/Object;
    .restart local p0    # "this":Lsun/nio/fs/PollingWatchService;
    .restart local p1    # "path":Ljava/nio/file/Path;
    .restart local p2    # "events":Ljava/util/Set;, "Ljava/util/Set<+Ljava/nio/file/WatchEvent$Kind<*>;>;"
    .restart local p3    # "sensitivityInSeconds":I
    :goto_4f
    monitor-exit v2
    :try_end_50
    .catchall {:try_start_48 .. :try_end_50} :catchall_45

    throw v3

    .line 172
    :cond_51
    new-instance v2, Ljava/lang/AssertionError;

    const-string v3, "File keys must be supported"

    invoke-direct {v2, v3}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v2

    .line 168
    .end local v1    # "fileKey":Ljava/lang/Object;
    :cond_59
    new-instance v1, Ljava/nio/file/NotDirectoryException;

    invoke-interface {p1}, Ljava/nio/file/Path;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/nio/file/NotDirectoryException;-><init>(Ljava/lang/String;)V

    throw v1
.end method


# virtual methods
.method blacklist implClose()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 199
    iget-object v0, p0, Lsun/nio/fs/PollingWatchService;->map:Ljava/util/Map;

    monitor-enter v0

    .line 200
    :try_start_3
    iget-object v1, p0, Lsun/nio/fs/PollingWatchService;->map:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_28

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 201
    .local v2, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Object;Lsun/nio/fs/PollingWatchService$PollingWatchKey;>;"
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lsun/nio/fs/PollingWatchService$PollingWatchKey;

    .line 202
    .local v3, "watchKey":Lsun/nio/fs/PollingWatchService$PollingWatchKey;
    invoke-virtual {v3}, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->disable()V

    .line 203
    invoke-virtual {v3}, Lsun/nio/fs/PollingWatchService$PollingWatchKey;->invalidate()V

    .line 204
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Object;Lsun/nio/fs/PollingWatchService$PollingWatchKey;>;"
    .end local v3    # "watchKey":Lsun/nio/fs/PollingWatchService$PollingWatchKey;
    goto :goto_d

    .line 206
    :catchall_26
    move-exception v1

    goto :goto_37

    .line 205
    :cond_28
    iget-object v1, p0, Lsun/nio/fs/PollingWatchService;->map:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 206
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_3 .. :try_end_2e} :catchall_26

    .line 207
    new-instance v0, Lsun/nio/fs/PollingWatchService$3;

    invoke-direct {v0, p0}, Lsun/nio/fs/PollingWatchService$3;-><init>(Lsun/nio/fs/PollingWatchService;)V

    invoke-static {v0}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedAction;)Ljava/lang/Object;

    .line 214
    return-void

    .line 206
    :goto_37
    :try_start_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_37 .. :try_end_38} :catchall_26

    throw v1
.end method

.method varargs blacklist register(Ljava/nio/file/Path;[Ljava/nio/file/WatchEvent$Kind;[Ljava/nio/file/WatchEvent$Modifier;)Ljava/nio/file/WatchKey;
    .registers 10
    .param p1, "path"    # Ljava/nio/file/Path;
    .param p3, "modifiers"    # [Ljava/nio/file/WatchEvent$Modifier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/file/Path;",
            "[",
            "Ljava/nio/file/WatchEvent$Kind<",
            "*>;[",
            "Ljava/nio/file/WatchEvent$Modifier;",
            ")",
            "Ljava/nio/file/WatchKey;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 92
    .local p2, "events":[Ljava/nio/file/WatchEvent$Kind;, "[Ljava/nio/file/WatchEvent$Kind<*>;"
    new-instance v0, Ljava/util/HashSet;

    array-length v1, p2

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    .line 93
    .local v0, "eventSet":Ljava/util/Set;, "Ljava/util/Set<Ljava/nio/file/WatchEvent$Kind<*>;>;"
    array-length v1, p2

    const/4 v2, 0x0

    move v3, v2

    :goto_9
    if-ge v3, v1, :cond_3a

    aget-object v4, p2, v3

    .line 95
    .local v4, "event":Ljava/nio/file/WatchEvent$Kind;, "Ljava/nio/file/WatchEvent$Kind<*>;"
    sget-object v5, Ljava/nio/file/StandardWatchEventKinds;->ENTRY_CREATE:Ljava/nio/file/WatchEvent$Kind;

    if-eq v4, v5, :cond_19

    sget-object v5, Ljava/nio/file/StandardWatchEventKinds;->ENTRY_MODIFY:Ljava/nio/file/WatchEvent$Kind;

    if-eq v4, v5, :cond_19

    sget-object v5, Ljava/nio/file/StandardWatchEventKinds;->ENTRY_DELETE:Ljava/nio/file/WatchEvent$Kind;

    if-ne v4, v5, :cond_1a

    :cond_19
    goto :goto_33

    .line 104
    :cond_1a
    sget-object v5, Ljava/nio/file/StandardWatchEventKinds;->OVERFLOW:Ljava/nio/file/WatchEvent$Kind;

    if-ne v4, v5, :cond_1f

    .line 105
    goto :goto_37

    .line 109
    :cond_1f
    if-nez v4, :cond_29

    .line 110
    new-instance v1, Ljava/lang/NullPointerException;

    const-string v2, "An element in event set is \'null\'"

    invoke-direct {v1, v2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 111
    :cond_29
    new-instance v1, Ljava/lang/UnsupportedOperationException;

    invoke-interface {v4}, Ljava/nio/file/WatchEvent$Kind;->name()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 99
    :goto_33
    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 100
    nop

    .line 93
    .end local v4    # "event":Ljava/nio/file/WatchEvent$Kind;, "Ljava/nio/file/WatchEvent$Kind<*>;"
    :goto_37
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    .line 113
    :cond_3a
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_ca

    .line 117
    const/16 v1, 0xa

    .line 118
    .local v1, "sensitivity":I
    array-length v3, p3

    if-lez v3, :cond_9c

    .line 119
    array-length v3, p3

    :goto_46
    nop

    if-ge v2, v3, :cond_9c

    aget-object v4, p3, v2

    .line 120
    .local v4, "modifier":Ljava/nio/file/WatchEvent$Modifier;
    if-eqz v4, :cond_96

    .line 123
    sget-object v5, Lsun/nio/fs/ExtendedOptions;->SENSITIVITY_HIGH:Lsun/nio/fs/ExtendedOptions$InternalOption;

    invoke-virtual {v5, v4}, Lsun/nio/fs/ExtendedOptions$InternalOption;->matches(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_62

    .line 124
    sget-object v5, Lsun/nio/fs/ExtendedOptions;->SENSITIVITY_HIGH:Lsun/nio/fs/ExtendedOptions$InternalOption;

    invoke-virtual {v5}, Lsun/nio/fs/ExtendedOptions$InternalOption;->parameter()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_8b

    .line 125
    :cond_62
    sget-object v5, Lsun/nio/fs/ExtendedOptions;->SENSITIVITY_MEDIUM:Lsun/nio/fs/ExtendedOptions$InternalOption;

    invoke-virtual {v5, v4}, Lsun/nio/fs/ExtendedOptions$InternalOption;->matches(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_77

    .line 126
    sget-object v5, Lsun/nio/fs/ExtendedOptions;->SENSITIVITY_MEDIUM:Lsun/nio/fs/ExtendedOptions$InternalOption;

    invoke-virtual {v5}, Lsun/nio/fs/ExtendedOptions$InternalOption;->parameter()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_8b

    .line 127
    :cond_77
    sget-object v5, Lsun/nio/fs/ExtendedOptions;->SENSITIVITY_LOW:Lsun/nio/fs/ExtendedOptions$InternalOption;

    invoke-virtual {v5, v4}, Lsun/nio/fs/ExtendedOptions$InternalOption;->matches(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8e

    .line 128
    sget-object v5, Lsun/nio/fs/ExtendedOptions;->SENSITIVITY_LOW:Lsun/nio/fs/ExtendedOptions$InternalOption;

    invoke-virtual {v5}, Lsun/nio/fs/ExtendedOptions$InternalOption;->parameter()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 119
    .end local v4    # "modifier":Ljava/nio/file/WatchEvent$Modifier;
    :goto_8b
    add-int/lit8 v2, v2, 0x1

    goto :goto_46

    .line 130
    .restart local v4    # "modifier":Ljava/nio/file/WatchEvent$Modifier;
    :cond_8e
    new-instance v2, Ljava/lang/UnsupportedOperationException;

    const-string v3, "Modifier not supported"

    invoke-direct {v2, v3}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 121
    :cond_96
    new-instance v2, Ljava/lang/NullPointerException;

    invoke-direct {v2}, Ljava/lang/NullPointerException;-><init>()V

    throw v2

    .line 136
    .end local v4    # "modifier":Ljava/nio/file/WatchEvent$Modifier;
    :cond_9c
    invoke-virtual {p0}, Lsun/nio/fs/AbstractWatchService;->isOpen()Z

    move-result v2

    if-eqz v2, :cond_c4

    .line 142
    move v2, v1

    .line 143
    .local v2, "value":I
    :try_start_a3
    new-instance v3, Lsun/nio/fs/PollingWatchService$2;

    invoke-direct {v3, p0, p1, v0, v2}, Lsun/nio/fs/PollingWatchService$2;-><init>(Lsun/nio/fs/PollingWatchService;Ljava/nio/file/Path;Ljava/util/Set;I)V

    invoke-static {v3}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedExceptionAction;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/nio/file/WatchKey;
    :try_end_ae
    .catch Ljava/security/PrivilegedActionException; {:try_start_a3 .. :try_end_ae} :catch_af

    return-object v3

    .line 150
    .end local v2    # "value":I
    :catch_af
    move-exception v2

    .line 151
    .local v2, "pae":Ljava/security/PrivilegedActionException;
    invoke-virtual {v2}, Ljava/security/PrivilegedActionException;->getCause()Ljava/lang/Throwable;

    move-result-object v3

    .line 152
    .local v3, "cause":Ljava/lang/Throwable;
    if-eqz v3, :cond_be

    instance-of v4, v3, Ljava/io/IOException;

    if-eqz v4, :cond_be

    .line 153
    move-object v4, v3

    check-cast v4, Ljava/io/IOException;

    throw v4

    .line 154
    :cond_be
    new-instance v4, Ljava/lang/AssertionError;

    invoke-direct {v4, v2}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v4

    .line 137
    .end local v2    # "pae":Ljava/security/PrivilegedActionException;
    .end local v3    # "cause":Ljava/lang/Throwable;
    :cond_c4
    new-instance v2, Ljava/nio/file/ClosedWatchServiceException;

    invoke-direct {v2}, Ljava/nio/file/ClosedWatchServiceException;-><init>()V

    throw v2

    .line 114
    .end local v1    # "sensitivity":I
    :cond_ca
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "No events to register"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
