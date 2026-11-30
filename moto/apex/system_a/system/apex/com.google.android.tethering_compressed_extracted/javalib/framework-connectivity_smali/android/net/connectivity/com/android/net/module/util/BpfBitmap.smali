.class public Landroid/net/connectivity/com/android/net/module/util/BpfBitmap;
.super Ljava/lang/Object;
.source "BpfBitmap.java"


# instance fields
.field private final blacklist mBpfMap:Landroid/net/connectivity/com/android/net/module/util/BpfMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/connectivity/com/android/net/module/util/BpfMap<",
            "Landroid/net/connectivity/com/android/net/module/util/Struct$S32;",
            "Landroid/net/connectivity/com/android/net/module/util/Struct$S64;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mMapFd:I


# direct methods
.method public static synthetic blacklist $r8$lambda$GIvQEKS83DJQP7pPaA8WEKbFQN8(Landroid/net/connectivity/com/android/net/module/util/BpfBitmap;Landroid/net/connectivity/com/android/net/module/util/Struct$S32;Landroid/net/connectivity/com/android/net/module/util/Struct$S64;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/BpfBitmap;->lambda$clear$0(Landroid/net/connectivity/com/android/net/module/util/Struct$S32;Landroid/net/connectivity/com/android/net/module/util/Struct$S64;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 36
    const-class v0, Landroid/net/connectivity/com/android/net/module/util/BpfBitmap;

    invoke-virtual {v0}, Ljava/lang/Class;->getPackage()Ljava/lang/Package;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/JniUtil;->getJniLibraryName(Ljava/lang/Package;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 37
    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;)V
    .registers 5
    .param p1, "path"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/BpfMap;

    const-class v1, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    const-class v2, Landroid/net/connectivity/com/android/net/module/util/Struct$S64;

    invoke-direct {v0, p1, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;-><init>(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Class;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/BpfBitmap;->mBpfMap:Landroid/net/connectivity/com/android/net/module/util/BpfMap;

    .line 49
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/BpfBitmap;->mBpfMap:Landroid/net/connectivity/com/android/net/module/util/BpfMap;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->getFd()I

    move-result v0

    iput v0, p0, Landroid/net/connectivity/com/android/net/module/util/BpfBitmap;->mMapFd:I

    .line 50
    return-void
.end method

.method private synthetic blacklist lambda$clear$0(Landroid/net/connectivity/com/android/net/module/util/Struct$S32;Landroid/net/connectivity/com/android/net/module/util/Struct$S64;)V
    .registers 7
    .param p1, "key"    # Landroid/net/connectivity/com/android/net/module/util/Struct$S32;
    .param p2, "value"    # Landroid/net/connectivity/com/android/net/module/util/Struct$S64;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 115
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/BpfBitmap;->mBpfMap:Landroid/net/connectivity/com/android/net/module/util/BpfMap;

    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/Struct$S64;

    const-wide/16 v2, 0x0

    invoke-direct {v1, v2, v3}, Landroid/net/connectivity/com/android/net/module/util/Struct$S64;-><init>(J)V

    invoke-virtual {v0, p1, v1}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->updateEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;Landroid/net/connectivity/com/android/net/module/util/Struct;)V

    .line 116
    return-void
.end method

.method private static native blacklist nativeGet(II)I
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method

.method private static native blacklist nativeSet(IIZ)I
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method


# virtual methods
.method public blacklist clear()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 114
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/BpfBitmap;->mBpfMap:Landroid/net/connectivity/com/android/net/module/util/BpfMap;

    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/BpfBitmap$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/net/module/util/BpfBitmap$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/net/module/util/BpfBitmap;)V

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->forEach(Landroid/net/connectivity/com/android/net/module/util/IBpfMap$ThrowingBiConsumer;)V

    .line 117
    return-void
.end method

.method public blacklist get(I)Z
    .registers 6
    .param p1, "index"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 66
    const/4 v0, 0x0

    if-gez p1, :cond_4

    return v0

    .line 68
    :cond_4
    iget v1, p0, Landroid/net/connectivity/com/android/net/module/util/BpfBitmap;->mMapFd:I

    invoke-static {v1, p1}, Landroid/net/connectivity/com/android/net/module/util/BpfBitmap;->nativeGet(II)I

    move-result v1

    .line 69
    .local v1, "ret":I
    if-ltz v1, :cond_10

    .line 72
    if-lez v1, :cond_f

    const/4 v0, 0x1

    :cond_f
    return v0

    .line 70
    :cond_10
    new-instance v0, Landroid/system/ErrnoException;

    const-string v2, "nativeGet"

    neg-int v3, v1

    invoke-direct {v0, v2, v3}, Landroid/system/ErrnoException;-><init>(Ljava/lang/String;I)V

    throw v0
.end method

.method public blacklist isEmpty()Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 123
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/BpfBitmap;->mBpfMap:Landroid/net/connectivity/com/android/net/module/util/BpfMap;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->getFirstKey()Landroid/net/connectivity/com/android/net/module/util/Struct;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    .line 124
    .local v0, "key":Landroid/net/connectivity/com/android/net/module/util/Struct$S32;
    :goto_8
    if-eqz v0, :cond_28

    .line 125
    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/BpfBitmap;->mBpfMap:Landroid/net/connectivity/com/android/net/module/util/BpfMap;

    invoke-virtual {v1, v0}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->getValue(Landroid/net/connectivity/com/android/net/module/util/Struct;)Landroid/net/connectivity/com/android/net/module/util/Struct;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/net/module/util/Struct$S64;

    .line 126
    .local v1, "val":Landroid/net/connectivity/com/android/net/module/util/Struct$S64;
    if-eqz v1, :cond_1e

    iget-wide v2, v1, Landroid/net/connectivity/com/android/net/module/util/Struct$S64;->val:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_1e

    .line 127
    const/4 v2, 0x0

    return v2

    .line 129
    :cond_1e
    iget-object v2, p0, Landroid/net/connectivity/com/android/net/module/util/BpfBitmap;->mBpfMap:Landroid/net/connectivity/com/android/net/module/util/BpfMap;

    invoke-virtual {v2, v0}, Landroid/net/connectivity/com/android/net/module/util/BpfMap;->getNextKey(Landroid/net/connectivity/com/android/net/module/util/Struct;)Landroid/net/connectivity/com/android/net/module/util/Struct;

    move-result-object v2

    move-object v0, v2

    check-cast v0, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    .line 130
    .end local v1    # "val":Landroid/net/connectivity/com/android/net/module/util/Struct$S64;
    goto :goto_8

    .line 131
    :cond_28
    const/4 v1, 0x1

    return v1
.end method

.method public blacklist set(I)V
    .registers 3
    .param p1, "index"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 96
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Landroid/net/connectivity/com/android/net/module/util/BpfBitmap;->set(IZ)V

    .line 97
    return-void
.end method

.method public blacklist set(IZ)V
    .registers 7
    .param p1, "index"    # I
    .param p2, "set"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 82
    if-ltz p1, :cond_14

    .line 84
    iget v0, p0, Landroid/net/connectivity/com/android/net/module/util/BpfBitmap;->mMapFd:I

    invoke-static {v0, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/BpfBitmap;->nativeSet(IIZ)I

    move-result v0

    .line 85
    .local v0, "ret":I
    if-ltz v0, :cond_b

    .line 88
    return-void

    .line 86
    :cond_b
    new-instance v1, Landroid/system/ErrnoException;

    const-string v2, "nativeSet"

    neg-int v3, v0

    invoke-direct {v1, v2, v3}, Landroid/system/ErrnoException;-><init>(Ljava/lang/String;I)V

    throw v1

    .line 82
    .end local v0    # "ret":I
    :cond_14
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Index out of bounds."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist unset(I)V
    .registers 3
    .param p1, "index"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 105
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/net/connectivity/com/android/net/module/util/BpfBitmap;->set(IZ)V

    .line 106
    return-void
.end method
