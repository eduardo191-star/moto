.class public final Lcom/android/x/ranging/com/google/common/base/Splitter;
.super Ljava/lang/Object;
.source "Splitter.java"


# instance fields
.field private final limit:I

.field private final omitEmptyStrings:Z

.field private final strategy:Lcom/android/x/ranging/com/google/common/base/Splitter$Strategy;

.field private final trimmer:Lcom/android/x/ranging/com/google/common/base/CharMatcher;


# direct methods
.method private constructor <init>(Lcom/android/x/ranging/com/google/common/base/Splitter$Strategy;)V
    .registers 5

    .line 108
    invoke-static {}, Lcom/android/x/ranging/com/google/common/base/CharMatcher;->none()Lcom/android/x/ranging/com/google/common/base/CharMatcher;

    move-result-object v0

    const v1, 0x7fffffff

    const/4 v2, 0x0

    invoke-direct {p0, p1, v2, v0, v1}, Lcom/android/x/ranging/com/google/common/base/Splitter;-><init>(Lcom/android/x/ranging/com/google/common/base/Splitter$Strategy;ZLcom/android/x/ranging/com/google/common/base/CharMatcher;I)V

    return-void
.end method

.method private constructor <init>(Lcom/android/x/ranging/com/google/common/base/Splitter$Strategy;ZLcom/android/x/ranging/com/google/common/base/CharMatcher;I)V
    .registers 5

    .line 111
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 112
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/base/Splitter;->strategy:Lcom/android/x/ranging/com/google/common/base/Splitter$Strategy;

    .line 113
    iput-boolean p2, p0, Lcom/android/x/ranging/com/google/common/base/Splitter;->omitEmptyStrings:Z

    .line 114
    iput-object p3, p0, Lcom/android/x/ranging/com/google/common/base/Splitter;->trimmer:Lcom/android/x/ranging/com/google/common/base/CharMatcher;

    .line 115
    iput p4, p0, Lcom/android/x/ranging/com/google/common/base/Splitter;->limit:I

    return-void
.end method

.method static synthetic access$200(Lcom/android/x/ranging/com/google/common/base/Splitter;)Lcom/android/x/ranging/com/google/common/base/CharMatcher;
    .registers 1

    .line 101
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/base/Splitter;->trimmer:Lcom/android/x/ranging/com/google/common/base/CharMatcher;

    return-object p0
.end method

.method static synthetic access$300(Lcom/android/x/ranging/com/google/common/base/Splitter;)Z
    .registers 1

    .line 101
    iget-boolean p0, p0, Lcom/android/x/ranging/com/google/common/base/Splitter;->omitEmptyStrings:Z

    return p0
.end method

.method static synthetic access$400(Lcom/android/x/ranging/com/google/common/base/Splitter;)I
    .registers 1

    .line 101
    iget p0, p0, Lcom/android/x/ranging/com/google/common/base/Splitter;->limit:I

    return p0
.end method

.method public static on(C)Lcom/android/x/ranging/com/google/common/base/Splitter;
    .registers 1

    .line 126
    invoke-static {p0}, Lcom/android/x/ranging/com/google/common/base/CharMatcher;->is(C)Lcom/android/x/ranging/com/google/common/base/CharMatcher;

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/ranging/com/google/common/base/Splitter;->on(Lcom/android/x/ranging/com/google/common/base/CharMatcher;)Lcom/android/x/ranging/com/google/common/base/Splitter;

    move-result-object p0

    return-object p0
.end method

.method public static on(Lcom/android/x/ranging/com/google/common/base/CharMatcher;)Lcom/android/x/ranging/com/google/common/base/Splitter;
    .registers 3

    .line 140
    invoke-static {p0}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 142
    new-instance v0, Lcom/android/x/ranging/com/google/common/base/Splitter;

    new-instance v1, Lcom/android/x/ranging/com/google/common/base/Splitter$1;

    invoke-direct {v1, p0}, Lcom/android/x/ranging/com/google/common/base/Splitter$1;-><init>(Lcom/android/x/ranging/com/google/common/base/CharMatcher;)V

    invoke-direct {v0, v1}, Lcom/android/x/ranging/com/google/common/base/Splitter;-><init>(Lcom/android/x/ranging/com/google/common/base/Splitter$Strategy;)V

    return-object v0
.end method

.method private splittingIterator(Ljava/lang/CharSequence;)Ljava/util/Iterator;
    .registers 3

    .line 402
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/base/Splitter;->strategy:Lcom/android/x/ranging/com/google/common/base/Splitter$Strategy;

    invoke-interface {v0, p0, p1}, Lcom/android/x/ranging/com/google/common/base/Splitter$Strategy;->iterator(Lcom/android/x/ranging/com/google/common/base/Splitter;Ljava/lang/CharSequence;)Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public splitToList(Ljava/lang/CharSequence;)Ljava/util/List;
    .registers 3

    .line 414
    invoke-static {p1}, Lcom/android/x/ranging/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 416
    invoke-direct {p0, p1}, Lcom/android/x/ranging/com/google/common/base/Splitter;->splittingIterator(Ljava/lang/CharSequence;)Ljava/util/Iterator;

    move-result-object p0

    .line 417
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 419
    :goto_c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 420
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_c

    .line 423
    :cond_1c
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
