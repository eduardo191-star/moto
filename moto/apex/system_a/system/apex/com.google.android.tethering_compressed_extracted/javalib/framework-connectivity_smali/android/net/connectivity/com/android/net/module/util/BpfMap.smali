.class public Landroid/net/connectivity/com/android/net/module/util/BpfMap;
.super Ljava/lang/Object;
.source "BpfMap.java"

# interfaces
.implements Landroid/net/connectivity/com/android/net/module/util/IBpfMap;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Landroid/net/connectivity/com/android/net/module/util/Struct;",
        "V:",
        "Landroid/net/connectivity/com/android/net/module/util/Struct;",
        ">",
        "Ljava/lang/Object;",
        "Landroid/net/connectivity/com/android/net/module/util/IBpfMap<",
        "TK;TV;>;"
    }
.end annotation


# static fields
.field private static final blacklist BPF_ANY:I = 0x0

.field private static final blacklist BPF_EXIST:I = 0x2

.field private static final blacklist BPF_F_NO_PREALLOC:I = 0x1

.field public static final blacklist BPF_F_RDONLY:I = 0x8

.field public static final blacklist BPF_F_RDWR:I = 0x0

.field public static final blacklist BPF_F_RDWR_EXCLUSIVE:I = 0x18

.field public static final blacklist BPF_F_WRONLY:I = 0x10

.field public static final blacklist BPF_MAP_TYPE_HASH:I = 0x1

.field private static final blacklist BPF_NOEXIST:I = 0x1

.field private static blacklist sFdCache:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;",
            "Landroid/os/ParcelFileDescriptor;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mKeyClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "TK;>;"
        }
    .end annotation
.end field

.field private final blacklist mKeySize:I

.field private final blacklist mMapFd:Landroid/os/ParcelFileDescriptor;

.field private final blacklist mValueClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "TV;>;"
        }
    .end annotation
.end field

.field private final blacklist mValueSize:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 48
    const-class v0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;

    invoke-virtual {v0}, Ljava/lang/Class;->getPackage()Ljava/lang/Package;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/JniUtil;->getJniLibraryName(Ljava/lang/Package;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 78
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->sFdCache:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;ILjava/lang/Class;Ljava/lang/Class;)V
    .registers 7
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "flag"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/Class<",
            "TK;>;",
            "Ljava/lang/Class<",
            "TV;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;,
            Ljava/lang/NullPointerException;
        }
    .end annotation

    .line 122
    .local p0, "this":Landroid/net/connectivity/com/android/net/module/util/BpfMap;, "Landroid/net/connectivity/com/android/net/module/util/BpfMap<TK;TV;>;"
    .local p3, "key":Ljava/lang/Class;, "Ljava/lang/Class<TK;>;"
    .local p4, "value":Ljava/lang/Class;, "Ljava/lang/Class<TV;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 123
    iput-object p3, p0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->mKeyClass:Ljava/lang/Class;

    .line 124
    iput-object p4, p0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->mValueClass:Ljava/lang/Class;

    .line 125
    invoke-static {p3}, Landroid/net/connectivity/com/android/net/module/util/Struct;->getSize(Ljava/lang/Class;)I

    move-result v0

    iput v0, p0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->mKeySize:I

    .line 126
    invoke-static {p4}, Landroid/net/connectivity/com/android/net/module/util/Struct;->getSize(Ljava/lang/Class;)I

    move-result v0

    iput v0, p0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->mValueSize:I

    .line 127
    iget v0, p0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->mKeySize:I

    iget v1, p0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->mValueSize:I

    invoke-static {p1, p2, v0, v1}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->cachedBpfFdGet(Ljava/lang/String;III)Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->mMapFd:Landroid/os/ParcelFileDescriptor;

    .line 128
    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;)V
    .registers 5
    .param p1, "path"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TK;>;",
            "Ljava/lang/Class<",
            "TV;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;,
            Ljava/lang/NullPointerException;
        }
    .end annotation

    .line 138
    .local p0, "this":Landroid/net/connectivity/com/android/net/module/util/BpfMap;, "Landroid/net/connectivity/com/android/net/module/util/BpfMap<TK;TV;>;"
    .local p2, "key":Ljava/lang/Class;, "Ljava/lang/Class<TK;>;"
    .local p3, "value":Ljava/lang/Class;, "Ljava/lang/Class<TV;>;"
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2, p3}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;-><init>(Ljava/lang/String;ILjava/lang/Class;Ljava/lang/Class;)V

    .line 139
    return-void
.end method

.method private static blacklist cachedBpfFdGet(Ljava/lang/String;III)Landroid/os/ParcelFileDescriptor;
    .registers 8
    .param p0, "path"    # Ljava/lang/String;
    .param p1, "mode"    # I
    .param p2, "keySize"    # I
    .param p3, "valueSize"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;,
            Ljava/lang/NullPointerException;
        }
    .end annotation

    .line 92
    const/16 v0, 0x3ff

    if-gt p2, v0, :cond_6c

    .line 95
    const v0, 0xffff

    if-gt p3, v0, :cond_4d

    .line 98
    shl-int/lit8 v0, p1, 0x1a

    shl-int/lit8 v1, p2, 0x10

    xor-int/2addr v0, v1

    xor-int/2addr v0, p3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    .line 100
    .local v0, "key":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;"
    sget-object v1, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->sFdCache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/ParcelFileDescriptor;

    .line 101
    .local v1, "fd":Landroid/os/ParcelFileDescriptor;
    if-eqz v1, :cond_26

    invoke-static {v1, p1}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->checkModeExclusivity(Landroid/os/ParcelFileDescriptor;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v2

    return-object v2

    .line 103
    :cond_26
    const-class v2, Landroid/net/connectivity/com/android/net/module/util/BpfMap;

    monitor-enter v2

    .line 105
    :try_start_29
    sget-object v3, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->sFdCache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/ParcelFileDescriptor;

    move-object v1, v3

    .line 106
    if-eqz v1, :cond_3a

    invoke-static {v1, p1}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->checkModeExclusivity(Landroid/os/ParcelFileDescriptor;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v3

    monitor-exit v2

    return-object v3

    .line 108
    :cond_3a
    invoke-static {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->nativeBpfFdGet(Ljava/lang/String;III)I

    move-result v3

    invoke-static {v3}, Landroid/os/ParcelFileDescriptor;->adoptFd(I)Landroid/os/ParcelFileDescriptor;

    move-result-object v3

    move-object v1, v3

    .line 109
    sget-object v3, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->sFdCache:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3, v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    monitor-exit v2

    return-object v1

    .line 111
    :catchall_4a
    move-exception v3

    monitor-exit v2
    :try_end_4c
    .catchall {:try_start_29 .. :try_end_4c} :catchall_4a

    throw v3

    .line 96
    .end local v0    # "key":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v1    # "fd":Landroid/os/ParcelFileDescriptor;
    :cond_4d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Value size "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " exceeds 65535"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 93
    :cond_6c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Key size "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " exceeds 1023"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist checkModeExclusivity(Landroid/os/ParcelFileDescriptor;I)Landroid/os/ParcelFileDescriptor;
    .registers 5
    .param p0, "fd"    # Landroid/os/ParcelFileDescriptor;
    .param p1, "mode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 83
    const/16 v0, 0x18

    if-eq p1, v0, :cond_5

    .line 84
    return-object p0

    .line 83
    :cond_5
    new-instance v0, Landroid/system/ErrnoException;

    const-string v1, "cachedBpfFdGet"

    sget v2, Landroid/system/OsConstants;->EBUSY:I

    invoke-direct {v0, v1, v2}, Landroid/system/ErrnoException;-><init>(Ljava/lang/String;I)V

    throw v0
.end method

.method private blacklist getNextKeyInternal(Landroid/net/connectivity/com/android/net/module/util/Struct;)Landroid/net/connectivity/com/android/net/module/util/Struct;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)TK;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 223
    .local p0, "this":Landroid/net/connectivity/com/android/net/module/util/BpfMap;, "Landroid/net/connectivity/com/android/net/module/util/BpfMap<TK;TV;>;"
    .local p1, "key":Landroid/net/connectivity/com/android/net/module/util/Struct;, "TK;"
    iget v0, p0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->mKeySize:I

    new-array v0, v0, [B

    .line 225
    .local v0, "rawKey":[B
    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->mMapFd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->getFd()I

    move-result v1

    .line 226
    const/4 v2, 0x0

    if-nez p1, :cond_f

    move-object v3, v2

    goto :goto_13

    :cond_f
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToBytes()[B

    move-result-object v3

    .line 225
    :goto_13
    invoke-direct {p0, v1, v3, v0}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->nativeGetNextMapKey(I[B[B)Z

    move-result v1

    if-nez v1, :cond_1a

    .line 227
    return-object v2

    .line 229
    :cond_1a
    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->mKeyClass:Ljava/lang/Class;

    invoke-static {v1, v0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->parse(Ljava/lang/Class;[B)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/net/module/util/Struct;

    return-object v1
.end method

.method private static native blacklist nativeBpfFdGet(Ljava/lang/String;III)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;,
            Ljava/lang/NullPointerException;
        }
    .end annotation

    .annotation build Ldalvik/annotation/optimization/FastNative;
    .end annotation
.end method

.method private native blacklist nativeDeleteMapEntry(I[B)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .annotation build Ldalvik/annotation/optimization/FastNative;
    .end annotation
.end method

.method private native blacklist nativeFindMapEntry(I[B[B)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .annotation build Ldalvik/annotation/optimization/FastNative;
    .end annotation
.end method

.method private native blacklist nativeGetNextMapKey(I[B[B)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .annotation build Ldalvik/annotation/optimization/FastNative;
    .end annotation
.end method

.method private static native blacklist nativeSynchronizeKernelRCU()I
.end method

.method private native blacklist nativeWriteToMapEntry(I[B[BI)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .annotation build Ldalvik/annotation/optimization/FastNative;
    .end annotation
.end method

.method public static blacklist synchronizeKernelRCU()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 272
    invoke-static {}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->nativeSynchronizeKernelRCU()I

    move-result v0

    .line 273
    .local v0, "err":I
    if-nez v0, :cond_7

    .line 277
    return-void

    .line 274
    :cond_7
    neg-int v1, v0

    .line 275
    .local v1, "errno":I
    new-instance v2, Landroid/system/ErrnoException;

    const-string v3, "nativeSynchronizeKernelRCU"

    invoke-direct {v2, v3, v1}, Landroid/system/ErrnoException;-><init>(Ljava/lang/String;I)V

    throw v2
.end method


# virtual methods
.method public blacklist containsKey(Landroid/net/connectivity/com/android/net/module/util/Struct;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 253
    .local p0, "this":Landroid/net/connectivity/com/android/net/module/util/BpfMap;, "Landroid/net/connectivity/com/android/net/module/util/BpfMap<TK;TV;>;"
    .local p1, "key":Landroid/net/connectivity/com/android/net/module/util/Struct;, "TK;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 255
    iget v0, p0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->mValueSize:I

    new-array v0, v0, [B

    .line 256
    .local v0, "rawValue":[B
    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->mMapFd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->getFd()I

    move-result v1

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToBytes()[B

    move-result-object v2

    invoke-direct {p0, v1, v2, v0}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->nativeFindMapEntry(I[B[B)Z

    move-result v1

    return v1
.end method

.method public blacklist deleteEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 219
    .local p0, "this":Landroid/net/connectivity/com/android/net/module/util/BpfMap;, "Landroid/net/connectivity/com/android/net/module/util/BpfMap<TK;TV;>;"
    .local p1, "key":Landroid/net/connectivity/com/android/net/module/util/Struct;, "TK;"
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->mMapFd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->getFd()I

    move-result v0

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToBytes()[B

    move-result-object v1

    invoke-direct {p0, v0, v1}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->nativeDeleteMapEntry(I[B)Z

    move-result v0

    return v0
.end method

.method blacklist getFd()I
    .registers 2

    .line 75
    .local p0, "this":Landroid/net/connectivity/com/android/net/module/util/BpfMap;, "Landroid/net/connectivity/com/android/net/module/util/BpfMap<TK;TV;>;"
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->mMapFd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->getFd()I

    move-result v0

    return v0
.end method

.method public blacklist getFirstKey()Landroid/net/connectivity/com/android/net/module/util/Struct;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TK;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 247
    .local p0, "this":Landroid/net/connectivity/com/android/net/module/util/BpfMap;, "Landroid/net/connectivity/com/android/net/module/util/BpfMap<TK;TV;>;"
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->getNextKeyInternal(Landroid/net/connectivity/com/android/net/module/util/Struct;)Landroid/net/connectivity/com/android/net/module/util/Struct;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getNextKey(Landroid/net/connectivity/com/android/net/module/util/Struct;)Landroid/net/connectivity/com/android/net/module/util/Struct;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)TK;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 240
    .local p0, "this":Landroid/net/connectivity/com/android/net/module/util/BpfMap;, "Landroid/net/connectivity/com/android/net/module/util/BpfMap<TK;TV;>;"
    .local p1, "key":Landroid/net/connectivity/com/android/net/module/util/Struct;, "TK;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 241
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->getNextKeyInternal(Landroid/net/connectivity/com/android/net/module/util/Struct;)Landroid/net/connectivity/com/android/net/module/util/Struct;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getValue(Landroid/net/connectivity/com/android/net/module/util/Struct;)Landroid/net/connectivity/com/android/net/module/util/Struct;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)TV;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 262
    .local p0, "this":Landroid/net/connectivity/com/android/net/module/util/BpfMap;, "Landroid/net/connectivity/com/android/net/module/util/BpfMap<TK;TV;>;"
    .local p1, "key":Landroid/net/connectivity/com/android/net/module/util/Struct;, "TK;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 264
    iget v0, p0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->mValueSize:I

    new-array v0, v0, [B

    .line 265
    .local v0, "rawValue":[B
    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->mMapFd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->getFd()I

    move-result v1

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToBytes()[B

    move-result-object v2

    invoke-direct {p0, v1, v2, v0}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->nativeFindMapEntry(I[B[B)Z

    move-result v1

    if-nez v1, :cond_19

    const/4 v1, 0x0

    return-object v1

    .line 267
    :cond_19
    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->mValueClass:Ljava/lang/Class;

    invoke-static {v1, v0}, Landroid/net/connectivity/com/android/net/module/util/Struct;->parse(Ljava/lang/Class;[B)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/net/module/util/Struct;

    return-object v1
.end method

.method public blacklist insertEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;Landroid/net/connectivity/com/android/net/module/util/Struct;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;TV;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;,
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 158
    .local p0, "this":Landroid/net/connectivity/com/android/net/module/util/BpfMap;, "Landroid/net/connectivity/com/android/net/module/util/BpfMap<TK;TV;>;"
    .local p1, "key":Landroid/net/connectivity/com/android/net/module/util/Struct;, "TK;"
    .local p2, "value":Landroid/net/connectivity/com/android/net/module/util/Struct;, "TV;"
    :try_start_0
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->mMapFd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->getFd()I

    move-result v0

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToBytes()[B

    move-result-object v1

    invoke-virtual {p2}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToBytes()[B

    move-result-object v2

    const/4 v3, 0x1

    invoke-direct {p0, v0, v1, v2, v3}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->nativeWriteToMapEntry(I[B[BI)V
    :try_end_12
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_12} :catch_14

    .line 164
    nop

    .line 165
    return-void

    .line 160
    :catch_14
    move-exception v0

    .line 161
    .local v0, "e":Landroid/system/ErrnoException;
    iget v1, v0, Landroid/system/ErrnoException;->errno:I

    sget v2, Landroid/system/OsConstants;->EEXIST:I

    if-ne v1, v2, :cond_34

    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " already exists"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 163
    :cond_34
    throw v0
.end method

.method public blacklist insertOrReplaceEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;Landroid/net/connectivity/com/android/net/module/util/Struct;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;TV;)Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 194
    .local p0, "this":Landroid/net/connectivity/com/android/net/module/util/BpfMap;, "Landroid/net/connectivity/com/android/net/module/util/BpfMap<TK;TV;>;"
    .local p1, "key":Landroid/net/connectivity/com/android/net/module/util/Struct;, "TK;"
    .local p2, "value":Landroid/net/connectivity/com/android/net/module/util/Struct;, "TV;"
    :try_start_0
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->mMapFd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->getFd()I

    move-result v0

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToBytes()[B

    move-result-object v1

    invoke-virtual {p2}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToBytes()[B

    move-result-object v2

    const/4 v3, 0x1

    invoke-direct {p0, v0, v1, v2, v3}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->nativeWriteToMapEntry(I[B[BI)V
    :try_end_12
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_12} :catch_13

    .line 196
    return v3

    .line 197
    :catch_13
    move-exception v0

    .line 198
    .local v0, "e":Landroid/system/ErrnoException;
    iget v1, v0, Landroid/system/ErrnoException;->errno:I

    sget v2, Landroid/system/OsConstants;->EEXIST:I

    if-ne v1, v2, :cond_37

    .line 201
    .end local v0    # "e":Landroid/system/ErrnoException;
    const/4 v0, 0x0

    :try_start_1b
    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->mMapFd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->getFd()I

    move-result v1

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToBytes()[B

    move-result-object v2

    invoke-virtual {p2}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToBytes()[B

    move-result-object v3

    const/4 v4, 0x2

    invoke-direct {p0, v1, v2, v3, v4}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->nativeWriteToMapEntry(I[B[BI)V
    :try_end_2d
    .catch Landroid/system/ErrnoException; {:try_start_1b .. :try_end_2d} :catch_2e

    .line 203
    return v0

    .line 204
    :catch_2e
    move-exception v1

    .line 205
    .local v1, "e":Landroid/system/ErrnoException;
    iget v2, v1, Landroid/system/ErrnoException;->errno:I

    sget v3, Landroid/system/OsConstants;->ENOENT:I

    if-ne v2, v3, :cond_36

    .line 213
    .end local v1    # "e":Landroid/system/ErrnoException;
    return v0

    .line 205
    .restart local v1    # "e":Landroid/system/ErrnoException;
    :cond_36
    throw v1

    .line 198
    .end local v1    # "e":Landroid/system/ErrnoException;
    .restart local v0    # "e":Landroid/system/ErrnoException;
    :cond_37
    throw v0
.end method

.method public blacklist replaceEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;Landroid/net/connectivity/com/android/net/module/util/Struct;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;TV;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;,
            Ljava/util/NoSuchElementException;
        }
    .end annotation

    .line 175
    .local p0, "this":Landroid/net/connectivity/com/android/net/module/util/BpfMap;, "Landroid/net/connectivity/com/android/net/module/util/BpfMap<TK;TV;>;"
    .local p1, "key":Landroid/net/connectivity/com/android/net/module/util/Struct;, "TK;"
    .local p2, "value":Landroid/net/connectivity/com/android/net/module/util/Struct;, "TV;"
    :try_start_0
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->mMapFd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->getFd()I

    move-result v0

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToBytes()[B

    move-result-object v1

    invoke-virtual {p2}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToBytes()[B

    move-result-object v2

    const/4 v3, 0x2

    invoke-direct {p0, v0, v1, v2, v3}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->nativeWriteToMapEntry(I[B[BI)V
    :try_end_12
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_12} :catch_14

    .line 181
    nop

    .line 182
    return-void

    .line 177
    :catch_14
    move-exception v0

    .line 178
    .local v0, "e":Landroid/system/ErrnoException;
    iget v1, v0, Landroid/system/ErrnoException;->errno:I

    sget v2, Landroid/system/OsConstants;->ENOENT:I

    if-ne v1, v2, :cond_34

    new-instance v1, Ljava/util/NoSuchElementException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " not found"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 180
    :cond_34
    throw v0
.end method

.method public blacklist updateEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;Landroid/net/connectivity/com/android/net/module/util/Struct;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;TV;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 147
    .local p0, "this":Landroid/net/connectivity/com/android/net/module/util/BpfMap;, "Landroid/net/connectivity/com/android/net/module/util/BpfMap<TK;TV;>;"
    .local p1, "key":Landroid/net/connectivity/com/android/net/module/util/Struct;, "TK;"
    .local p2, "value":Landroid/net/connectivity/com/android/net/module/util/Struct;, "TV;"
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->mMapFd:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->getFd()I

    move-result v0

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToBytes()[B

    move-result-object v1

    invoke-virtual {p2}, Landroid/net/connectivity/com/android/net/module/util/Struct;->writeToBytes()[B

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {p0, v0, v1, v2, v3}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->nativeWriteToMapEntry(I[B[BI)V

    .line 148
    return-void
.end method
