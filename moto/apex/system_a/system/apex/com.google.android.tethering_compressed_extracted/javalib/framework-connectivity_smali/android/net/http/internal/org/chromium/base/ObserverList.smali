.class public Landroid/net/http/internal/org/chromium/base/ObserverList;
.super Ljava/lang/Object;
.source "ObserverList.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/base/ObserverList$ObserverListIterator;,
        Landroid/net/http/internal/org/chromium/base/ObserverList$RewindableIterator;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "TE;>;"
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z


# instance fields
.field private blacklist mCount:I

.field private blacklist mEnableThreadAsserts:Z

.field private blacklist mIterationDepth:I

.field private blacklist mNeedsCompact:Z

.field public final blacklist mObservers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TE;>;"
        }
    .end annotation
.end field

.field private final blacklist mThreadChecker:Landroid/net/http/internal/org/chromium/base/ThreadUtils$ThreadChecker;


# direct methods
.method static bridge synthetic blacklist -$$Nest$massertSameThreadUsed(Landroid/net/http/internal/org/chromium/base/ObserverList;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/ObserverList;->assertSameThreadUsed()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mcapacity(Landroid/net/http/internal/org/chromium/base/ObserverList;)I
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/ObserverList;->capacity()I

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$mdecrementIterationDepthAndCompactIfNeeded(Landroid/net/http/internal/org/chromium/base/ObserverList;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/ObserverList;->decrementIterationDepthAndCompactIfNeeded()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mgetObserverAt(Landroid/net/http/internal/org/chromium/base/ObserverList;I)Ljava/lang/Object;
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/http/internal/org/chromium/base/ObserverList;->getObserverAt(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$mincrementIterationDepth(Landroid/net/http/internal/org/chromium/base/ObserverList;)V
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/ObserverList;->incrementIterationDepth()V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 0

    .line 32
    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 2

    .line 53
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/ObserverList;, "Landroid/net/http/internal/org/chromium/base/ObserverList<TE;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mObservers:Ljava/util/List;

    .line 51
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mEnableThreadAsserts:Z

    .line 54
    new-instance v0, Landroid/net/http/internal/org/chromium/base/ThreadUtils$ThreadChecker;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/ThreadUtils$ThreadChecker;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mThreadChecker:Landroid/net/http/internal/org/chromium/base/ThreadUtils$ThreadChecker;

    .line 55
    return-void
.end method

.method private blacklist assertSameThreadUsed()V
    .registers 4

    .line 183
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/ObserverList;, "Landroid/net/http/internal/org/chromium/base/ObserverList<TE;>;"
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mEnableThreadAsserts:Z

    if-nez v0, :cond_5

    return-void

    .line 185
    :cond_5
    :try_start_5
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mThreadChecker:Landroid/net/http/internal/org/chromium/base/ThreadUtils$ThreadChecker;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/ThreadUtils$ThreadChecker;->assertOnValidThread()V
    :try_end_a
    .catch Ljava/lang/AssertionError; {:try_start_5 .. :try_end_a} :catch_c

    .line 191
    nop

    .line 192
    return-void

    .line 186
    :catch_c
    move-exception v0

    .line 187
    .local v0, "e":Ljava/lang/AssertionError;
    new-instance v1, Ljava/lang/AssertionError;

    const-string v2, "ObserverList is not thread-safe; Observers MUST be added, removed and will be notified on the thread that created the ObserverList."

    invoke-direct {v1, v2, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private blacklist capacity()I
    .registers 2

    .line 226
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/ObserverList;, "Landroid/net/http/internal/org/chromium/base/ObserverList<TE;>;"
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mObservers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method private blacklist compact()V
    .registers 3

    .line 200
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/ObserverList;, "Landroid/net/http/internal/org/chromium/base/ObserverList<TE;>;"
    nop

    .line 201
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mObservers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_9
    if-ltz v0, :cond_1b

    .line 202
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mObservers:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_18

    .line 203
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mObservers:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 201
    :cond_18
    add-int/lit8 v0, v0, -0x1

    goto :goto_9

    .line 206
    .end local v0    # "i":I
    :cond_1b
    return-void
.end method

.method private blacklist decrementIterationDepthAndCompactIfNeeded()V
    .registers 2

    .line 213
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/ObserverList;, "Landroid/net/http/internal/org/chromium/base/ObserverList<TE;>;"
    iget v0, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mIterationDepth:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mIterationDepth:I

    .line 214
    nop

    .line 215
    iget v0, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mIterationDepth:I

    if-lez v0, :cond_c

    return-void

    .line 216
    :cond_c
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mNeedsCompact:Z

    if-nez v0, :cond_11

    return-void

    .line 217
    :cond_11
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mNeedsCompact:Z

    .line 218
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/ObserverList;->compact()V

    .line 219
    return-void
.end method

.method private blacklist getObserverAt(I)Ljava/lang/Object;
    .registers 3
    .param p1, "index"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TE;"
        }
    .end annotation

    .line 230
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/ObserverList;, "Landroid/net/http/internal/org/chromium/base/ObserverList<TE;>;"
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mObservers:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private blacklist incrementIterationDepth()V
    .registers 2

    .line 209
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/ObserverList;, "Landroid/net/http/internal/org/chromium/base/ObserverList<TE;>;"
    iget v0, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mIterationDepth:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mIterationDepth:I

    .line 210
    return-void
.end method


# virtual methods
.method public blacklist addObserver(Ljava/lang/Object;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)Z"
        }
    .end annotation

    .line 74
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/ObserverList;, "Landroid/net/http/internal/org/chromium/base/ObserverList<TE;>;"
    .local p1, "obs":Ljava/lang/Object;, "TE;"
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/ObserverList;->assertSameThreadUsed()V

    .line 77
    if-eqz p1, :cond_1c

    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mObservers:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_1c

    .line 83
    :cond_e
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mObservers:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v0

    .line 84
    .local v0, "result":Z
    nop

    .line 86
    iget v1, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mCount:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mCount:I

    .line 87
    return v2

    .line 78
    .end local v0    # "result":Z
    :cond_1c
    :goto_1c
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist clear()V
    .registers 5

    .line 127
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/ObserverList;, "Landroid/net/http/internal/org/chromium/base/ObserverList<TE;>;"
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/ObserverList;->assertSameThreadUsed()V

    .line 129
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mCount:I

    .line 131
    iget v1, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mIterationDepth:I

    .line 136
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mObservers:Ljava/util/List;

    .line 131
    if-nez v1, :cond_10

    .line 132
    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 133
    return-void

    .line 136
    :cond_10
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v1

    .line 137
    .local v1, "size":I
    iget-boolean v2, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mNeedsCompact:Z

    if-eqz v1, :cond_19

    const/4 v0, 0x1

    :cond_19
    or-int/2addr v0, v2

    iput-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mNeedsCompact:Z

    .line 138
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1d
    if-ge v0, v1, :cond_28

    .line 139
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mObservers:Ljava/util/List;

    const/4 v3, 0x0

    invoke-interface {v2, v0, v3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 138
    add-int/lit8 v0, v0, 0x1

    goto :goto_1d

    .line 141
    .end local v0    # "i":I
    :cond_28
    return-void
.end method

.method public blacklist disableThreadAsserts()V
    .registers 2

    .line 62
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/ObserverList;, "Landroid/net/http/internal/org/chromium/base/ObserverList<TE;>;"
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mEnableThreadAsserts:Z

    .line 63
    return-void
.end method

.method public blacklist hasObserver(Ljava/lang/Object;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)Z"
        }
    .end annotation

    .line 122
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/ObserverList;, "Landroid/net/http/internal/org/chromium/base/ObserverList<TE;>;"
    .local p1, "obs":Ljava/lang/Object;, "TE;"
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/ObserverList;->assertSameThreadUsed()V

    .line 123
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mObservers:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public blacklist isEmpty()Z
    .registers 2

    .line 170
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/ObserverList;, "Landroid/net/http/internal/org/chromium/base/ObserverList<TE;>;"
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/ObserverList;->assertSameThreadUsed()V

    .line 171
    iget v0, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mCount:I

    if-nez v0, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return v0
.end method

.method public whitelist test-api iterator()Ljava/util/Iterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TE;>;"
        }
    .end annotation

    .line 145
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/ObserverList;, "Landroid/net/http/internal/org/chromium/base/ObserverList<TE;>;"
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/ObserverList;->assertSameThreadUsed()V

    .line 146
    new-instance v0, Landroid/net/http/internal/org/chromium/base/ObserverList$ObserverListIterator;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/net/http/internal/org/chromium/base/ObserverList$ObserverListIterator;-><init>(Landroid/net/http/internal/org/chromium/base/ObserverList;Landroid/net/http/internal/org/chromium/base/ObserverList-IA;)V

    return-object v0
.end method

.method public blacklist removeObserver(Ljava/lang/Object;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)Z"
        }
    .end annotation

    .line 96
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/ObserverList;, "Landroid/net/http/internal/org/chromium/base/ObserverList<TE;>;"
    .local p1, "obs":Ljava/lang/Object;, "TE;"
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/ObserverList;->assertSameThreadUsed()V

    .line 99
    const/4 v0, 0x0

    if-nez p1, :cond_7

    .line 100
    return v0

    .line 103
    :cond_7
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mObservers:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    .line 104
    .local v1, "index":I
    const/4 v2, -0x1

    if-ne v1, v2, :cond_11

    .line 105
    return v0

    .line 108
    :cond_11
    iget v0, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mIterationDepth:I

    const/4 v2, 0x1

    if-nez v0, :cond_1c

    .line 110
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mObservers:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_24

    .line 112
    :cond_1c
    iput-boolean v2, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mNeedsCompact:Z

    .line 113
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mObservers:Ljava/util/List;

    const/4 v3, 0x0

    invoke-interface {v0, v1, v3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 115
    :goto_24
    iget v0, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mCount:I

    sub-int/2addr v0, v2

    iput v0, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mCount:I

    .line 116
    nop

    .line 118
    return v2
.end method

.method public blacklist rewindableIterator()Landroid/net/http/internal/org/chromium/base/ObserverList$RewindableIterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/net/http/internal/org/chromium/base/ObserverList$RewindableIterator<",
            "TE;>;"
        }
    .end annotation

    .line 155
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/ObserverList;, "Landroid/net/http/internal/org/chromium/base/ObserverList<TE;>;"
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/ObserverList;->assertSameThreadUsed()V

    .line 156
    new-instance v0, Landroid/net/http/internal/org/chromium/base/ObserverList$ObserverListIterator;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/net/http/internal/org/chromium/base/ObserverList$ObserverListIterator;-><init>(Landroid/net/http/internal/org/chromium/base/ObserverList;Landroid/net/http/internal/org/chromium/base/ObserverList-IA;)V

    return-object v0
.end method

.method public blacklist size()I
    .registers 2

    .line 164
    .local p0, "this":Landroid/net/http/internal/org/chromium/base/ObserverList;, "Landroid/net/http/internal/org/chromium/base/ObserverList<TE;>;"
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/ObserverList;->assertSameThreadUsed()V

    .line 165
    iget v0, p0, Landroid/net/http/internal/org/chromium/base/ObserverList;->mCount:I

    return v0
.end method
