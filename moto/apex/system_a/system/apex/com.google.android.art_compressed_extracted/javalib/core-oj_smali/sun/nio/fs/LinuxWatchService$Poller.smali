.class Lsun/nio/fs/LinuxWatchService$Poller;
.super Lsun/nio/fs/AbstractPoller;
.source "LinuxWatchService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lsun/nio/fs/LinuxWatchService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Poller"
.end annotation


# static fields
.field private static final blacklist BUFFER_SIZE:I = 0x2000

.field private static final blacklist IN_ATTRIB:I = 0x4

.field private static final blacklist IN_CREATE:I = 0x100

.field private static final blacklist IN_DELETE:I = 0x200

.field private static final blacklist IN_IGNORED:I = 0x8000

.field private static final blacklist IN_MODIFY:I = 0x2

.field private static final blacklist IN_MOVED_FROM:I = 0x40

.field private static final blacklist IN_MOVED_TO:I = 0x80

.field private static final blacklist IN_Q_OVERFLOW:I = 0x4000

.field private static final blacklist IN_UNMOUNT:I = 0x2000

.field private static final blacklist OFFSETOF_LEN:I

.field private static final blacklist OFFSETOF_MASK:I

.field private static final blacklist OFFSETOF_NAME:I

.field private static final blacklist OFFSETOF_WD:I

.field private static final blacklist SIZEOF_INOTIFY_EVENT:I

.field private static final blacklist offsets:[I


# instance fields
.field private final blacklist address:J

.field private final blacklist fs:Lsun/nio/fs/UnixFileSystem;

.field private final blacklist guard:Ldalvik/system/CloseGuard;
    .annotation runtime Ldalvik/annotation/optimization/ReachabilitySensitive;
    .end annotation
.end field

.field private final blacklist ifd:I

.field private final blacklist socketpair:[I

.field private final blacklist watcher:Lsun/nio/fs/LinuxWatchService;

.field private final blacklist wdToKey:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lsun/nio/fs/LinuxWatchService$LinuxWatchKey;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 159
    invoke-static {}, Lsun/nio/fs/LinuxWatchService;->-$$Nest$smeventSize()I

    move-result v0

    sput v0, Lsun/nio/fs/LinuxWatchService$Poller;->SIZEOF_INOTIFY_EVENT:I

    .line 160
    invoke-static {}, Lsun/nio/fs/LinuxWatchService;->-$$Nest$smeventOffsets()[I

    move-result-object v0

    sput-object v0, Lsun/nio/fs/LinuxWatchService$Poller;->offsets:[I

    .line 161
    sget-object v0, Lsun/nio/fs/LinuxWatchService$Poller;->offsets:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    sput v0, Lsun/nio/fs/LinuxWatchService$Poller;->OFFSETOF_WD:I

    .line 162
    sget-object v0, Lsun/nio/fs/LinuxWatchService$Poller;->offsets:[I

    const/4 v1, 0x1

    aget v0, v0, v1

    sput v0, Lsun/nio/fs/LinuxWatchService$Poller;->OFFSETOF_MASK:I

    .line 163
    sget-object v0, Lsun/nio/fs/LinuxWatchService$Poller;->offsets:[I

    const/4 v1, 0x3

    aget v0, v0, v1

    sput v0, Lsun/nio/fs/LinuxWatchService$Poller;->OFFSETOF_LEN:I

    .line 164
    sget-object v0, Lsun/nio/fs/LinuxWatchService$Poller;->offsets:[I

    const/4 v1, 0x4

    aget v0, v0, v1

    sput v0, Lsun/nio/fs/LinuxWatchService$Poller;->OFFSETOF_NAME:I

    return-void
.end method

.method constructor blacklist <init>(Lsun/nio/fs/UnixFileSystem;Lsun/nio/fs/LinuxWatchService;I[I)V
    .registers 8
    .param p1, "fs"    # Lsun/nio/fs/UnixFileSystem;
    .param p2, "watcher"    # Lsun/nio/fs/LinuxWatchService;
    .param p3, "ifd"    # I
    .param p4, "sp"    # [I

    .line 196
    invoke-direct {p0}, Lsun/nio/fs/AbstractPoller;-><init>()V

    .line 193
    nop

    .line 194
    invoke-static {}, Ldalvik/system/CloseGuard;->get()Ldalvik/system/CloseGuard;

    move-result-object v0

    iput-object v0, p0, Lsun/nio/fs/LinuxWatchService$Poller;->guard:Ldalvik/system/CloseGuard;

    .line 197
    iput-object p1, p0, Lsun/nio/fs/LinuxWatchService$Poller;->fs:Lsun/nio/fs/UnixFileSystem;

    .line 198
    iput-object p2, p0, Lsun/nio/fs/LinuxWatchService$Poller;->watcher:Lsun/nio/fs/LinuxWatchService;

    .line 199
    iput p3, p0, Lsun/nio/fs/LinuxWatchService$Poller;->ifd:I

    .line 200
    iput-object p4, p0, Lsun/nio/fs/LinuxWatchService$Poller;->socketpair:[I

    .line 201
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lsun/nio/fs/LinuxWatchService$Poller;->wdToKey:Ljava/util/Map;

    .line 202
    invoke-static {}, Lsun/nio/fs/LinuxWatchService;->-$$Nest$sfgetunsafe()Ljdk/internal/misc/Unsafe;

    move-result-object v0

    const-wide/16 v1, 0x2000

    invoke-virtual {v0, v1, v2}, Ljdk/internal/misc/Unsafe;->allocateMemory(J)J

    move-result-wide v0

    iput-wide v0, p0, Lsun/nio/fs/LinuxWatchService$Poller;->address:J

    .line 204
    iget-object v0, p0, Lsun/nio/fs/LinuxWatchService$Poller;->guard:Ldalvik/system/CloseGuard;

    const-string v1, "close"

    invoke-virtual {v0, v1}, Ldalvik/system/CloseGuard;->open(Ljava/lang/String;)V

    .line 205
    return-void
.end method

.method private blacklist maskToEventKind(I)Ljava/nio/file/WatchEvent$Kind;
    .registers 3
    .param p1, "mask"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/nio/file/WatchEvent$Kind<",
            "*>;"
        }
    .end annotation

    .line 409
    and-int/lit8 v0, p1, 0x2

    if-lez v0, :cond_7

    .line 410
    sget-object v0, Ljava/nio/file/StandardWatchEventKinds;->ENTRY_MODIFY:Ljava/nio/file/WatchEvent$Kind;

    return-object v0

    .line 411
    :cond_7
    and-int/lit8 v0, p1, 0x4

    if-lez v0, :cond_e

    .line 412
    sget-object v0, Ljava/nio/file/StandardWatchEventKinds;->ENTRY_MODIFY:Ljava/nio/file/WatchEvent$Kind;

    return-object v0

    .line 413
    :cond_e
    and-int/lit16 v0, p1, 0x100

    if-lez v0, :cond_15

    .line 414
    sget-object v0, Ljava/nio/file/StandardWatchEventKinds;->ENTRY_CREATE:Ljava/nio/file/WatchEvent$Kind;

    return-object v0

    .line 415
    :cond_15
    and-int/lit16 v0, p1, 0x80

    if-lez v0, :cond_1c

    .line 416
    sget-object v0, Ljava/nio/file/StandardWatchEventKinds;->ENTRY_CREATE:Ljava/nio/file/WatchEvent$Kind;

    return-object v0

    .line 417
    :cond_1c
    and-int/lit16 v0, p1, 0x200

    if-lez v0, :cond_23

    .line 418
    sget-object v0, Ljava/nio/file/StandardWatchEventKinds;->ENTRY_DELETE:Ljava/nio/file/WatchEvent$Kind;

    return-object v0

    .line 419
    :cond_23
    and-int/lit8 v0, p1, 0x40

    if-lez v0, :cond_2a

    .line 420
    sget-object v0, Ljava/nio/file/StandardWatchEventKinds;->ENTRY_DELETE:Ljava/nio/file/WatchEvent$Kind;

    return-object v0

    .line 421
    :cond_2a
    const/4 v0, 0x0

    return-object v0
.end method

.method private blacklist processEvent(IILsun/nio/fs/UnixPath;)V
    .registers 9
    .param p1, "wd"    # I
    .param p2, "mask"    # I
    .param p3, "name"    # Lsun/nio/fs/UnixPath;

    .line 429
    and-int/lit16 v0, p2, 0x4000

    if-lez v0, :cond_28

    .line 430
    iget-object v0, p0, Lsun/nio/fs/LinuxWatchService$Poller;->wdToKey:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_27

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 431
    .local v1, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Lsun/nio/fs/LinuxWatchService$LinuxWatchKey;>;"
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lsun/nio/fs/LinuxWatchService$LinuxWatchKey;

    sget-object v3, Ljava/nio/file/StandardWatchEventKinds;->OVERFLOW:Ljava/nio/file/WatchEvent$Kind;

    .line 432
    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lsun/nio/fs/AbstractWatchKey;->signalEvent(Ljava/nio/file/WatchEvent$Kind;Ljava/lang/Object;)V

    .line 433
    .end local v1    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Lsun/nio/fs/LinuxWatchService$LinuxWatchKey;>;"
    goto :goto_e

    .line 434
    :cond_27
    return-void

    .line 438
    :cond_28
    iget-object v0, p0, Lsun/nio/fs/LinuxWatchService$Poller;->wdToKey:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lsun/nio/fs/LinuxWatchService$LinuxWatchKey;

    .line 439
    .local v0, "key":Lsun/nio/fs/LinuxWatchService$LinuxWatchKey;
    if-nez v0, :cond_37

    .line 440
    return-void

    .line 443
    :cond_37
    const v1, 0x8000

    and-int/2addr v1, p2

    if-lez v1, :cond_4e

    .line 444
    iget-object v1, p0, Lsun/nio/fs/LinuxWatchService$Poller;->wdToKey:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 445
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lsun/nio/fs/LinuxWatchService$LinuxWatchKey;->invalidate(Z)V

    .line 446
    invoke-virtual {v0}, Lsun/nio/fs/AbstractWatchKey;->signal()V

    .line 447
    return-void

    .line 451
    :cond_4e
    if-nez p3, :cond_51

    .line 452
    return-void

    .line 455
    :cond_51
    invoke-direct {p0, p2}, Lsun/nio/fs/LinuxWatchService$Poller;->maskToEventKind(I)Ljava/nio/file/WatchEvent$Kind;

    move-result-object v1

    .line 456
    .local v1, "kind":Ljava/nio/file/WatchEvent$Kind;, "Ljava/nio/file/WatchEvent$Kind<*>;"
    if-eqz v1, :cond_5a

    .line 457
    invoke-virtual {v0, v1, p3}, Lsun/nio/fs/AbstractWatchKey;->signalEvent(Ljava/nio/file/WatchEvent$Kind;Ljava/lang/Object;)V

    .line 459
    :cond_5a
    return-void
.end method


# virtual methods
.method protected whitelist test-api finalize()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 321
    :try_start_0
    iget-object v0, p0, Lsun/nio/fs/LinuxWatchService$Poller;->guard:Ldalvik/system/CloseGuard;

    if-eqz v0, :cond_c

    .line 322
    iget-object v0, p0, Lsun/nio/fs/LinuxWatchService$Poller;->guard:Ldalvik/system/CloseGuard;

    invoke-virtual {v0}, Ldalvik/system/CloseGuard;->warnIfOpen()V

    goto :goto_c

    .line 326
    :catchall_a
    move-exception v0

    goto :goto_14

    .line 324
    :cond_c
    :goto_c
    invoke-virtual {p0}, Lsun/nio/fs/AbstractPoller;->close()V
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_a

    .line 326
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 327
    nop

    .line 328
    return-void

    .line 326
    :goto_14
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 327
    throw v0
.end method

.method blacklist implCancelKey(Ljava/nio/file/WatchKey;)V
    .registers 5
    .param p1, "obj"    # Ljava/nio/file/WatchKey;

    .line 293
    move-object v0, p1

    check-cast v0, Lsun/nio/fs/LinuxWatchService$LinuxWatchKey;

    .line 294
    .local v0, "key":Lsun/nio/fs/LinuxWatchService$LinuxWatchKey;
    invoke-virtual {v0}, Lsun/nio/fs/LinuxWatchService$LinuxWatchKey;->isValid()Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 295
    iget-object v1, p0, Lsun/nio/fs/LinuxWatchService$Poller;->wdToKey:Ljava/util/Map;

    invoke-virtual {v0}, Lsun/nio/fs/LinuxWatchService$LinuxWatchKey;->descriptor()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 296
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lsun/nio/fs/LinuxWatchService$LinuxWatchKey;->invalidate(Z)V

    .line 298
    :cond_1a
    return-void
.end method

.method blacklist implCloseAll()V
    .registers 6

    .line 304
    iget-object v0, p0, Lsun/nio/fs/LinuxWatchService$Poller;->guard:Ldalvik/system/CloseGuard;

    invoke-virtual {v0}, Ldalvik/system/CloseGuard;->close()V

    .line 306
    iget-object v0, p0, Lsun/nio/fs/LinuxWatchService$Poller;->wdToKey:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 307
    .local v1, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Lsun/nio/fs/LinuxWatchService$LinuxWatchKey;>;"
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lsun/nio/fs/LinuxWatchService$LinuxWatchKey;

    invoke-virtual {v3, v2}, Lsun/nio/fs/LinuxWatchService$LinuxWatchKey;->invalidate(Z)V

    .line 308
    .end local v1    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Lsun/nio/fs/LinuxWatchService$LinuxWatchKey;>;"
    goto :goto_f

    .line 309
    :cond_26
    iget-object v0, p0, Lsun/nio/fs/LinuxWatchService$Poller;->wdToKey:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 312
    invoke-static {}, Lsun/nio/fs/LinuxWatchService;->-$$Nest$sfgetunsafe()Ljdk/internal/misc/Unsafe;

    move-result-object v0

    iget-wide v3, p0, Lsun/nio/fs/LinuxWatchService$Poller;->address:J

    invoke-virtual {v0, v3, v4}, Ljdk/internal/misc/Unsafe;->freeMemory(J)V

    .line 313
    iget-object v0, p0, Lsun/nio/fs/LinuxWatchService$Poller;->socketpair:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    invoke-static {v0}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V

    .line 314
    iget-object v0, p0, Lsun/nio/fs/LinuxWatchService$Poller;->socketpair:[I

    aget v0, v0, v2

    invoke-static {v0}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V

    .line 315
    iget v0, p0, Lsun/nio/fs/LinuxWatchService$Poller;->ifd:I

    invoke-static {v0}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V

    .line 316
    return-void
.end method

.method varargs blacklist implRegister(Ljava/nio/file/Path;Ljava/util/Set;[Ljava/nio/file/WatchEvent$Modifier;)Ljava/lang/Object;
    .registers 12
    .param p1, "obj"    # Ljava/nio/file/Path;
    .param p3, "modifiers"    # [Ljava/nio/file/WatchEvent$Modifier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/file/Path;",
            "Ljava/util/Set<",
            "+",
            "Ljava/nio/file/WatchEvent$Kind<",
            "*>;>;[",
            "Ljava/nio/file/WatchEvent$Modifier;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 222
    .local p2, "events":Ljava/util/Set;, "Ljava/util/Set<+Ljava/nio/file/WatchEvent$Kind<*>;>;"
    move-object v0, p1

    check-cast v0, Lsun/nio/fs/UnixPath;

    .line 224
    .local v0, "dir":Lsun/nio/fs/UnixPath;
    const/4 v1, 0x0

    .line 225
    .local v1, "mask":I
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/nio/file/WatchEvent$Kind;

    .line 226
    .local v3, "event":Ljava/nio/file/WatchEvent$Kind;, "Ljava/nio/file/WatchEvent$Kind<*>;"
    sget-object v4, Ljava/nio/file/StandardWatchEventKinds;->ENTRY_CREATE:Ljava/nio/file/WatchEvent$Kind;

    if-ne v3, v4, :cond_1b

    .line 227
    or-int/lit16 v1, v1, 0x180

    .line 228
    goto :goto_8

    .line 230
    :cond_1b
    sget-object v4, Ljava/nio/file/StandardWatchEventKinds;->ENTRY_DELETE:Ljava/nio/file/WatchEvent$Kind;

    if-ne v3, v4, :cond_22

    .line 231
    or-int/lit16 v1, v1, 0x240

    .line 232
    goto :goto_8

    .line 234
    :cond_22
    sget-object v4, Ljava/nio/file/StandardWatchEventKinds;->ENTRY_MODIFY:Ljava/nio/file/WatchEvent$Kind;

    if-ne v3, v4, :cond_29

    .line 235
    or-int/lit8 v1, v1, 0x6

    .line 236
    goto :goto_8

    .line 234
    :cond_29
    nop

    .line 238
    .end local v3    # "event":Ljava/nio/file/WatchEvent$Kind;, "Ljava/nio/file/WatchEvent$Kind<*>;"
    goto :goto_8

    .line 241
    :cond_2b
    array-length v2, p3

    if-lez v2, :cond_62

    .line 242
    array-length v2, p3

    const/4 v3, 0x0

    :goto_30
    nop

    if-ge v3, v2, :cond_62

    aget-object v4, p3, v3

    .line 243
    .local v4, "modifier":Ljava/nio/file/WatchEvent$Modifier;
    if-nez v4, :cond_3d

    .line 244
    new-instance v2, Ljava/lang/NullPointerException;

    invoke-direct {v2}, Ljava/lang/NullPointerException;-><init>()V

    return-object v2

    .line 245
    :cond_3d
    sget-object v5, Lsun/nio/fs/ExtendedOptions;->SENSITIVITY_HIGH:Lsun/nio/fs/ExtendedOptions$InternalOption;

    invoke-virtual {v5, v4}, Lsun/nio/fs/ExtendedOptions$InternalOption;->matches(Ljava/lang/Object;)Z

    move-result v5

    nop

    if-nez v5, :cond_5f

    sget-object v5, Lsun/nio/fs/ExtendedOptions;->SENSITIVITY_MEDIUM:Lsun/nio/fs/ExtendedOptions$InternalOption;

    .line 246
    invoke-virtual {v5, v4}, Lsun/nio/fs/ExtendedOptions$InternalOption;->matches(Ljava/lang/Object;)Z

    move-result v5

    nop

    if-nez v5, :cond_5f

    sget-object v5, Lsun/nio/fs/ExtendedOptions;->SENSITIVITY_LOW:Lsun/nio/fs/ExtendedOptions$InternalOption;

    .line 247
    invoke-virtual {v5, v4}, Lsun/nio/fs/ExtendedOptions$InternalOption;->matches(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5f

    .line 248
    new-instance v2, Ljava/lang/UnsupportedOperationException;

    const-string v3, "Modifier not supported"

    invoke-direct {v2, v3}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    return-object v2

    .line 242
    .end local v4    # "modifier":Ljava/nio/file/WatchEvent$Modifier;
    :cond_5f
    add-int/lit8 v3, v3, 0x1

    goto :goto_30

    .line 254
    :cond_62
    const/4 v2, 0x0

    .line 256
    .local v2, "attrs":Lsun/nio/fs/UnixFileAttributes;
    const/4 v3, 0x1

    :try_start_64
    invoke-static {v0, v3}, Lsun/nio/fs/UnixFileAttributes;->get(Lsun/nio/fs/UnixPath;Z)Lsun/nio/fs/UnixFileAttributes;

    move-result-object v3
    :try_end_68
    .catch Lsun/nio/fs/UnixException; {:try_start_64 .. :try_end_68} :catch_d3

    .line 259
    .end local v2    # "attrs":Lsun/nio/fs/UnixFileAttributes;
    .local v3, "attrs":Lsun/nio/fs/UnixFileAttributes;
    nop

    .line 260
    invoke-virtual {v3}, Lsun/nio/fs/UnixFileAttributes;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_79

    .line 261
    new-instance v2, Ljava/nio/file/NotDirectoryException;

    invoke-virtual {v0}, Lsun/nio/fs/UnixPath;->getPathForExceptionMessage()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/nio/file/NotDirectoryException;-><init>(Ljava/lang/String;)V

    return-object v2

    .line 265
    :cond_79
    const/4 v2, -0x1

    .line 267
    .local v2, "wd":I
    nop

    .line 268
    :try_start_7b
    invoke-virtual {v0}, Lsun/nio/fs/UnixPath;->getByteArrayForSysCalls()[B

    move-result-object v4

    invoke-static {v4}, Lsun/nio/fs/NativeBuffers;->asNativeBuffer([B)Lsun/nio/fs/NativeBuffer;

    move-result-object v4
    :try_end_83
    .catch Lsun/nio/fs/UnixException; {:try_start_7b .. :try_end_83} :catch_b5

    .line 270
    .local v4, "buffer":Lsun/nio/fs/NativeBuffer;
    :try_start_83
    iget v5, p0, Lsun/nio/fs/LinuxWatchService$Poller;->ifd:I

    invoke-virtual {v4}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v6

    invoke-static {v5, v6, v7, v1}, Lsun/nio/fs/LinuxWatchService;->-$$Nest$sminotifyAddWatch(IJI)I

    move-result v5
    :try_end_8d
    .catchall {:try_start_83 .. :try_end_8d} :catchall_b7

    move v2, v5

    .line 272
    :try_start_8e
    invoke-virtual {v4}, Lsun/nio/fs/NativeBuffer;->release()V
    :try_end_91
    .catch Lsun/nio/fs/UnixException; {:try_start_8e .. :try_end_91} :catch_b5

    .line 273
    nop

    .line 279
    .end local v4    # "buffer":Lsun/nio/fs/NativeBuffer;
    nop

    .line 282
    iget-object v4, p0, Lsun/nio/fs/LinuxWatchService$Poller;->wdToKey:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lsun/nio/fs/LinuxWatchService$LinuxWatchKey;

    .line 283
    .local v4, "key":Lsun/nio/fs/LinuxWatchService$LinuxWatchKey;
    if-nez v4, :cond_b4

    .line 284
    new-instance v5, Lsun/nio/fs/LinuxWatchService$LinuxWatchKey;

    iget-object v6, p0, Lsun/nio/fs/LinuxWatchService$Poller;->watcher:Lsun/nio/fs/LinuxWatchService;

    iget v7, p0, Lsun/nio/fs/LinuxWatchService$Poller;->ifd:I

    invoke-direct {v5, v0, v6, v7, v2}, Lsun/nio/fs/LinuxWatchService$LinuxWatchKey;-><init>(Lsun/nio/fs/UnixPath;Lsun/nio/fs/LinuxWatchService;II)V

    move-object v4, v5

    .line 285
    iget-object v5, p0, Lsun/nio/fs/LinuxWatchService$Poller;->wdToKey:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 287
    :cond_b4
    return-object v4

    .line 274
    .end local v4    # "key":Lsun/nio/fs/LinuxWatchService$LinuxWatchKey;
    :catch_b5
    move-exception v4

    goto :goto_bd

    .line 272
    .local v4, "buffer":Lsun/nio/fs/NativeBuffer;
    :catchall_b7
    move-exception v5

    :try_start_b8
    invoke-virtual {v4}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 273
    nop

    .end local v0    # "dir":Lsun/nio/fs/UnixPath;
    .end local v1    # "mask":I
    .end local v2    # "wd":I
    .end local v3    # "attrs":Lsun/nio/fs/UnixFileAttributes;
    .end local p0    # "this":Lsun/nio/fs/LinuxWatchService$Poller;
    .end local p1    # "obj":Ljava/nio/file/Path;
    .end local p2    # "events":Ljava/util/Set;, "Ljava/util/Set<+Ljava/nio/file/WatchEvent$Kind<*>;>;"
    .end local p3    # "modifiers":[Ljava/nio/file/WatchEvent$Modifier;
    throw v5
    :try_end_bd
    .catch Lsun/nio/fs/UnixException; {:try_start_b8 .. :try_end_bd} :catch_b5

    .line 274
    .end local v4    # "buffer":Lsun/nio/fs/NativeBuffer;
    .restart local v0    # "dir":Lsun/nio/fs/UnixPath;
    .restart local v1    # "mask":I
    .restart local v2    # "wd":I
    .restart local v3    # "attrs":Lsun/nio/fs/UnixFileAttributes;
    .restart local p0    # "this":Lsun/nio/fs/LinuxWatchService$Poller;
    .restart local p1    # "obj":Ljava/nio/file/Path;
    .restart local p2    # "events":Ljava/util/Set;, "Ljava/util/Set<+Ljava/nio/file/WatchEvent$Kind<*>;>;"
    .restart local p3    # "modifiers":[Ljava/nio/file/WatchEvent$Modifier;
    :goto_bd
    nop

    .line 275
    .local v4, "x":Lsun/nio/fs/UnixException;
    invoke-virtual {v4}, Lsun/nio/fs/UnixException;->errno()I

    move-result v5

    sget v6, Lsun/nio/fs/UnixConstants;->ENOSPC:I

    if-ne v5, v6, :cond_ce

    .line 276
    new-instance v5, Ljava/io/IOException;

    const-string v6, "User limit of inotify watches reached"

    invoke-direct {v5, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    return-object v5

    .line 278
    :cond_ce
    invoke-virtual {v4, v0}, Lsun/nio/fs/UnixException;->asIOException(Lsun/nio/fs/UnixPath;)Ljava/io/IOException;

    move-result-object v5

    return-object v5

    .line 257
    .end local v3    # "attrs":Lsun/nio/fs/UnixFileAttributes;
    .end local v4    # "x":Lsun/nio/fs/UnixException;
    .local v2, "attrs":Lsun/nio/fs/UnixFileAttributes;
    :catch_d3
    move-exception v3

    .line 258
    .local v3, "x":Lsun/nio/fs/UnixException;
    invoke-virtual {v3, v0}, Lsun/nio/fs/UnixException;->asIOException(Lsun/nio/fs/UnixPath;)Ljava/io/IOException;

    move-result-object v4

    return-object v4
.end method

.method public whitelist test-api run()V
    .registers 26

    .line 340
    move-object/from16 v1, p0

    :goto_2
    :try_start_2
    iget v0, v1, Lsun/nio/fs/LinuxWatchService$Poller;->ifd:I

    iget-object v2, v1, Lsun/nio/fs/LinuxWatchService$Poller;->socketpair:[I

    const/4 v3, 0x0

    aget v2, v2, v3

    invoke-static {v0, v2}, Lsun/nio/fs/LinuxWatchService;->-$$Nest$smpoll(II)I

    move-result v0
    :try_end_d
    .catch Lsun/nio/fs/UnixException; {:try_start_2 .. :try_end_d} :catch_2e

    move v2, v0

    .line 344
    .local v2, "nReady":I
    const/16 v4, 0x2000

    :try_start_10
    iget v0, v1, Lsun/nio/fs/LinuxWatchService$Poller;->ifd:I

    iget-wide v5, v1, Lsun/nio/fs/LinuxWatchService$Poller;->address:J

    invoke-static {v0, v5, v6, v4}, Lsun/nio/fs/UnixNativeDispatcher;->read(IJI)I

    move-result v0
    :try_end_18
    .catch Lsun/nio/fs/UnixException; {:try_start_10 .. :try_end_18} :catch_1a

    .line 349
    .local v0, "bytesRead":I
    move v5, v0

    goto :goto_32

    .line 345
    .end local v0    # "bytesRead":I
    :catch_1a
    move-exception v0

    .line 346
    .local v0, "x":Lsun/nio/fs/UnixException;
    :try_start_1b
    invoke-virtual {v0}, Lsun/nio/fs/UnixException;->errno()I

    move-result v5

    sget v6, Lsun/nio/fs/UnixConstants;->EAGAIN:I

    if-eq v5, v6, :cond_2b

    invoke-virtual {v0}, Lsun/nio/fs/UnixException;->errno()I

    move-result v5

    sget v6, Lsun/nio/fs/UnixConstants;->EWOULDBLOCK:I

    if-ne v5, v6, :cond_2c

    :cond_2b
    goto :goto_31

    .line 347
    :cond_2c
    nop

    .end local p0    # "this":Lsun/nio/fs/LinuxWatchService$Poller;
    throw v0

    .line 399
    .end local v0    # "x":Lsun/nio/fs/UnixException;
    .end local v2    # "nReady":I
    .restart local p0    # "this":Lsun/nio/fs/LinuxWatchService$Poller;
    :catch_2e
    move-exception v0

    goto/16 :goto_e7

    .line 348
    .restart local v0    # "x":Lsun/nio/fs/UnixException;
    .restart local v2    # "nReady":I
    :goto_31
    const/4 v5, 0x0

    .line 352
    .end local v0    # "x":Lsun/nio/fs/UnixException;
    .local v5, "bytesRead":I
    :goto_32
    const/4 v0, 0x0

    move v6, v0

    .line 353
    .local v6, "offset":I
    :goto_34
    if-ge v6, v5, :cond_b4

    .line 354
    iget-wide v7, v1, Lsun/nio/fs/LinuxWatchService$Poller;->address:J

    int-to-long v9, v6

    add-long/2addr v7, v9

    .line 355
    .local v7, "event":J
    invoke-static {}, Lsun/nio/fs/LinuxWatchService;->-$$Nest$sfgetunsafe()Ljdk/internal/misc/Unsafe;

    move-result-object v0

    sget v9, Lsun/nio/fs/LinuxWatchService$Poller;->OFFSETOF_WD:I

    int-to-long v9, v9

    add-long/2addr v9, v7

    invoke-virtual {v0, v9, v10}, Ljdk/internal/misc/Unsafe;->getInt(J)I

    move-result v0

    .line 356
    .local v0, "wd":I
    invoke-static {}, Lsun/nio/fs/LinuxWatchService;->-$$Nest$sfgetunsafe()Ljdk/internal/misc/Unsafe;

    move-result-object v9

    sget v10, Lsun/nio/fs/LinuxWatchService$Poller;->OFFSETOF_MASK:I

    int-to-long v10, v10

    add-long/2addr v10, v7

    invoke-virtual {v9, v10, v11}, Ljdk/internal/misc/Unsafe;->getInt(J)I

    move-result v9

    .line 357
    .local v9, "mask":I
    invoke-static {}, Lsun/nio/fs/LinuxWatchService;->-$$Nest$sfgetunsafe()Ljdk/internal/misc/Unsafe;

    move-result-object v10

    sget v11, Lsun/nio/fs/LinuxWatchService$Poller;->OFFSETOF_LEN:I

    int-to-long v11, v11

    add-long/2addr v11, v7

    invoke-virtual {v10, v11, v12}, Ljdk/internal/misc/Unsafe;->getInt(J)I

    move-result v10

    .line 360
    .local v10, "len":I
    const/4 v11, 0x0

    .line 361
    .local v11, "name":Lsun/nio/fs/UnixPath;
    if-lez v10, :cond_a8

    .line 362
    move v12, v10

    .line 366
    .local v12, "actual":I
    :goto_62
    if-lez v12, :cond_80

    .line 367
    sget v13, Lsun/nio/fs/LinuxWatchService$Poller;->OFFSETOF_NAME:I

    int-to-long v13, v13

    add-long/2addr v13, v7

    move v15, v3

    int-to-long v3, v12

    add-long/2addr v13, v3

    const-wide/16 v3, 0x1

    sub-long/2addr v13, v3

    .line 368
    .local v13, "last":J
    invoke-static {}, Lsun/nio/fs/LinuxWatchService;->-$$Nest$sfgetunsafe()Ljdk/internal/misc/Unsafe;

    move-result-object v3

    invoke-virtual {v3, v13, v14}, Ljdk/internal/misc/Unsafe;->getByte(J)B

    move-result v3

    if-eqz v3, :cond_79

    .line 369
    goto :goto_81

    .line 370
    :cond_79
    nop

    .end local v13    # "last":J
    add-int/lit8 v12, v12, -0x1

    .line 371
    move v3, v15

    const/16 v4, 0x2000

    goto :goto_62

    .line 366
    :cond_80
    move v15, v3

    .line 372
    :goto_81
    if-lez v12, :cond_a9

    .line 373
    new-array v3, v12, [B

    move-object/from16 v20, v3

    .line 374
    .local v20, "buf":[B
    invoke-static {}, Lsun/nio/fs/LinuxWatchService;->-$$Nest$sfgetunsafe()Ljdk/internal/misc/Unsafe;

    move-result-object v16

    sget v3, Lsun/nio/fs/LinuxWatchService$Poller;->OFFSETOF_NAME:I

    int-to-long v3, v3

    add-long v18, v7, v3

    sget v3, Ljdk/internal/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    int-to-long v3, v3

    int-to-long v13, v12

    const/16 v17, 0x0

    move-wide/from16 v21, v3

    move-wide/from16 v23, v13

    invoke-virtual/range {v16 .. v24}, Ljdk/internal/misc/Unsafe;->copyMemory(Ljava/lang/Object;JLjava/lang/Object;JJ)V

    move-object/from16 v3, v20

    .line 376
    .end local v20    # "buf":[B
    .local v3, "buf":[B
    new-instance v4, Lsun/nio/fs/UnixPath;

    iget-object v13, v1, Lsun/nio/fs/LinuxWatchService$Poller;->fs:Lsun/nio/fs/UnixFileSystem;

    invoke-direct {v4, v13, v3}, Lsun/nio/fs/UnixPath;-><init>(Lsun/nio/fs/UnixFileSystem;[B)V

    move-object v11, v4

    goto :goto_a9

    .line 361
    .end local v3    # "buf":[B
    .end local v12    # "actual":I
    :cond_a8
    move v15, v3

    .line 381
    :cond_a9
    :goto_a9
    invoke-direct {v1, v0, v9, v11}, Lsun/nio/fs/LinuxWatchService$Poller;->processEvent(IILsun/nio/fs/UnixPath;)V

    .line 383
    sget v3, Lsun/nio/fs/LinuxWatchService$Poller;->SIZEOF_INOTIFY_EVENT:I
    :try_end_ae
    .catch Lsun/nio/fs/UnixException; {:try_start_1b .. :try_end_ae} :catch_2e

    add-int/2addr v3, v10

    add-int/2addr v6, v3

    .line 384
    .end local v0    # "wd":I
    .end local v7    # "event":J
    .end local v9    # "mask":I
    .end local v10    # "len":I
    .end local v11    # "name":Lsun/nio/fs/UnixPath;
    move v3, v15

    const/16 v4, 0x2000

    goto :goto_34

    .line 387
    :cond_b4
    move v15, v3

    const/4 v0, 0x1

    if-gt v2, v0, :cond_bc

    if-ne v2, v0, :cond_e5

    if-nez v5, :cond_e5

    .line 389
    :cond_bc
    :try_start_bc
    iget-object v0, v1, Lsun/nio/fs/LinuxWatchService$Poller;->socketpair:[I

    aget v0, v0, v15

    iget-wide v3, v1, Lsun/nio/fs/LinuxWatchService$Poller;->address:J

    const/16 v7, 0x2000

    invoke-static {v0, v3, v4, v7}, Lsun/nio/fs/UnixNativeDispatcher;->read(IJI)I

    .line 390
    invoke-virtual {v1}, Lsun/nio/fs/AbstractPoller;->processRequests()Z

    move-result v0
    :try_end_cb
    .catch Lsun/nio/fs/UnixException; {:try_start_bc .. :try_end_cb} :catch_d1

    .line 391
    .local v0, "shutdown":Z
    if-eqz v0, :cond_cf

    .line 392
    nop

    .line 401
    .end local v0    # "shutdown":Z
    .end local v2    # "nReady":I
    .end local v5    # "bytesRead":I
    .end local v6    # "offset":I
    goto :goto_eb

    .line 391
    .restart local v0    # "shutdown":Z
    .restart local v2    # "nReady":I
    .restart local v5    # "bytesRead":I
    .restart local v6    # "offset":I
    :cond_cf
    nop

    .line 396
    .end local v0    # "shutdown":Z
    goto :goto_e5

    .line 393
    :catch_d1
    move-exception v0

    .line 394
    .local v0, "x":Lsun/nio/fs/UnixException;
    :try_start_d2
    invoke-virtual {v0}, Lsun/nio/fs/UnixException;->errno()I

    move-result v3

    sget v4, Lsun/nio/fs/UnixConstants;->EAGAIN:I

    if-eq v3, v4, :cond_e2

    invoke-virtual {v0}, Lsun/nio/fs/UnixException;->errno()I

    move-result v3

    sget v4, Lsun/nio/fs/UnixConstants;->EWOULDBLOCK:I

    if-ne v3, v4, :cond_e3

    :cond_e2
    goto :goto_e5

    .line 395
    :cond_e3
    nop

    .end local p0    # "this":Lsun/nio/fs/LinuxWatchService$Poller;
    throw v0
    :try_end_e5
    .catch Lsun/nio/fs/UnixException; {:try_start_d2 .. :try_end_e5} :catch_2e

    .line 398
    .end local v0    # "x":Lsun/nio/fs/UnixException;
    .end local v2    # "nReady":I
    .end local v5    # "bytesRead":I
    .end local v6    # "offset":I
    .restart local p0    # "this":Lsun/nio/fs/LinuxWatchService$Poller;
    :cond_e5
    :goto_e5
    goto/16 :goto_2

    .line 399
    :goto_e7
    nop

    .line 400
    .restart local v0    # "x":Lsun/nio/fs/UnixException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 402
    .end local v0    # "x":Lsun/nio/fs/UnixException;
    :goto_eb
    return-void
.end method

.method blacklist wakeup()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 211
    :try_start_0
    iget-object v0, p0, Lsun/nio/fs/LinuxWatchService$Poller;->socketpair:[I

    const/4 v1, 0x1

    aget v0, v0, v1

    iget-wide v2, p0, Lsun/nio/fs/LinuxWatchService$Poller;->address:J

    invoke-static {v0, v2, v3, v1}, Lsun/nio/fs/UnixNativeDispatcher;->write(IJI)I
    :try_end_a
    .catch Lsun/nio/fs/UnixException; {:try_start_0 .. :try_end_a} :catch_c

    .line 214
    nop

    .line 215
    return-void

    .line 212
    :catch_c
    move-exception v0

    .line 213
    .local v0, "x":Lsun/nio/fs/UnixException;
    new-instance v1, Ljava/io/IOException;

    invoke-virtual {v0}, Lsun/nio/fs/UnixException;->errorString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
