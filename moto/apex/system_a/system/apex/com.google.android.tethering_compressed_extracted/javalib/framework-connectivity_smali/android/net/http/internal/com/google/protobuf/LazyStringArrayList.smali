.class public Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;
.super Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;
.source "LazyStringArrayList.java"

# interfaces
.implements Landroid/net/http/internal/com/google/protobuf/LazyStringList;
.implements Ljava/util/RandomAccess;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList$ByteArrayListView;,
        Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList$ByteStringListView;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList<",
        "Ljava/lang/String;",
        ">;",
        "Landroid/net/http/internal/com/google/protobuf/LazyStringList;",
        "Ljava/util/RandomAccess;"
    }
.end annotation


# static fields
.field public static final blacklist EMPTY:Landroid/net/http/internal/com/google/protobuf/LazyStringList;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final blacklist EMPTY_LIST:Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;


# instance fields
.field private final blacklist list:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$madd(Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;ILandroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->add(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$madd(Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;I[B)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->add(I[B)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetAndReturn(Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;ILandroid/net/http/internal/com/google/protobuf/ByteString;)Ljava/lang/Object;
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->setAndReturn(ILandroid/net/http/internal/com/google/protobuf/ByteString;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$msetAndReturn(Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;I[B)Ljava/lang/Object;
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->setAndReturn(I[B)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$smasByteArray(Ljava/lang/Object;)[B
    .registers 1

    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->asByteArray(Ljava/lang/Object;)[B

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$smasByteString(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 1

    invoke-static {p0}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->asByteString(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object p0

    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 42
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;-><init>(Z)V

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->EMPTY_LIST:Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;

    .line 54
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->emptyList()Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->EMPTY:Landroid/net/http/internal/com/google/protobuf/LazyStringList;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 2

    .line 59
    const/16 v0, 0xa

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;-><init>(I)V

    .line 60
    return-void
.end method

.method public constructor blacklist <init>(I)V
    .registers 3
    .param p1, "initialCapacity"    # I

    .line 68
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;-><init>(Ljava/util/ArrayList;)V

    .line 69
    return-void
.end method

.method public constructor blacklist <init>(Landroid/net/http/internal/com/google/protobuf/LazyStringList;)V
    .registers 4
    .param p1, "from"    # Landroid/net/http/internal/com/google/protobuf/LazyStringList;

    .line 71
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;-><init>()V

    .line 72
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Landroid/net/http/internal/com/google/protobuf/LazyStringList;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->list:Ljava/util/List;

    .line 73
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->addAll(Ljava/util/Collection;)Z

    .line 74
    return-void
.end method

.method private constructor blacklist <init>(Ljava/util/ArrayList;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 80
    .local p1, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;-><init>()V

    .line 81
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->list:Ljava/util/List;

    .line 82
    return-void
.end method

.method public constructor blacklist <init>(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 77
    .local p1, "from":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;-><init>(Ljava/util/ArrayList;)V

    .line 78
    return-void
.end method

.method private constructor blacklist <init>(Z)V
    .registers 3
    .param p1, "isMutable"    # Z

    .line 63
    invoke-direct {p0, p1}, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;-><init>(Z)V

    .line 64
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->list:Ljava/util/List;

    .line 65
    return-void
.end method

.method private blacklist add(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 4
    .param p1, "index"    # I
    .param p2, "element"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 129
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->ensureIsMutable()V

    .line 130
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->list:Ljava/util/List;

    invoke-interface {v0, p1, p2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 131
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->modCount:I

    .line 132
    return-void
.end method

.method private blacklist add(I[B)V
    .registers 4
    .param p1, "index"    # I
    .param p2, "element"    # [B

    .line 135
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->ensureIsMutable()V

    .line 136
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->list:Ljava/util/List;

    invoke-interface {v0, p1, p2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 137
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->modCount:I

    .line 138
    return-void
.end method

.method private static blacklist asByteArray(Ljava/lang/Object;)[B
    .registers 2
    .param p0, "o"    # Ljava/lang/Object;

    .line 288
    instance-of v0, p0, [B

    if-eqz v0, :cond_8

    .line 289
    move-object v0, p0

    check-cast v0, [B

    return-object v0

    .line 290
    :cond_8
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_14

    .line 291
    move-object v0, p0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/Internal;->toByteArray(Ljava/lang/String;)[B

    move-result-object v0

    return-object v0

    .line 293
    :cond_14
    move-object v0, p0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->toByteArray()[B

    move-result-object v0

    return-object v0
.end method

.method private static blacklist asByteString(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 2
    .param p0, "o"    # Ljava/lang/Object;

    .line 278
    instance-of v0, p0, Landroid/net/http/internal/com/google/protobuf/ByteString;

    if-eqz v0, :cond_8

    .line 279
    move-object v0, p0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/ByteString;

    return-object v0

    .line 280
    :cond_8
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_14

    .line 281
    move-object v0, p0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->copyFromUtf8(Ljava/lang/String;)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v0

    return-object v0

    .line 283
    :cond_14
    move-object v0, p0

    check-cast v0, [B

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->copyFrom([B)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v0

    return-object v0
.end method

.method private static blacklist asString(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2
    .param p0, "o"    # Ljava/lang/Object;

    .line 268
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_8

    .line 269
    move-object v0, p0

    check-cast v0, Ljava/lang/String;

    return-object v0

    .line 270
    :cond_8
    instance-of v0, p0, Landroid/net/http/internal/com/google/protobuf/ByteString;

    if-eqz v0, :cond_14

    .line 271
    move-object v0, p0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->toStringUtf8()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 273
    :cond_14
    move-object v0, p0

    check-cast v0, [B

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/Internal;->toStringUtf8([B)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist emptyList()Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;
    .registers 1

    .line 46
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->EMPTY_LIST:Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;

    return-object v0
.end method

.method private blacklist setAndReturn(ILandroid/net/http/internal/com/google/protobuf/ByteString;)Ljava/lang/Object;
    .registers 4
    .param p1, "index"    # I
    .param p2, "s"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 258
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->ensureIsMutable()V

    .line 259
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->list:Ljava/util/List;

    invoke-interface {v0, p1, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private blacklist setAndReturn(I[B)Ljava/lang/Object;
    .registers 4
    .param p1, "index"    # I
    .param p2, "s"    # [B

    .line 263
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->ensureIsMutable()V

    .line 264
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->list:Ljava/util/List;

    invoke-interface {v0, p1, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public bridge synthetic whitelist test-api add(ILjava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 39
    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->add(ILjava/lang/String;)V

    return-void
.end method

.method public blacklist add(ILjava/lang/String;)V
    .registers 4
    .param p1, "index"    # I
    .param p2, "element"    # Ljava/lang/String;

    .line 123
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->ensureIsMutable()V

    .line 124
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->list:Ljava/util/List;

    invoke-interface {v0, p1, p2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 125
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->modCount:I

    .line 126
    return-void
.end method

.method public blacklist add(Landroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 3
    .param p1, "element"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 151
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->ensureIsMutable()V

    .line 152
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 153
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->modCount:I

    .line 154
    return-void
.end method

.method public blacklist add([B)V
    .registers 3
    .param p1, "element"    # [B

    .line 158
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->ensureIsMutable()V

    .line 159
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 160
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->modCount:I

    .line 161
    return-void
.end method

.method public bridge synthetic whitelist test-api add(Ljava/lang/Object;)Z
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 39
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->add(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public blacklist add(Ljava/lang/String;)Z
    .registers 4
    .param p1, "element"    # Ljava/lang/String;

    .line 143
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->ensureIsMutable()V

    .line 144
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 145
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->modCount:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->modCount:I

    .line 146
    return v1
.end method

.method public whitelist test-api addAll(ILjava/util/Collection;)Z
    .registers 6
    .param p1, "index"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Collection<",
            "+",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 174
    .local p2, "c":Ljava/util/Collection;, "Ljava/util/Collection<+Ljava/lang/String;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->ensureIsMutable()V

    .line 178
    instance-of v0, p2, Landroid/net/http/internal/com/google/protobuf/LazyStringList;

    if-eqz v0, :cond_f

    move-object v0, p2

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/LazyStringList;

    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/LazyStringList;->getUnderlyingElements()Ljava/util/List;

    move-result-object v0

    goto :goto_10

    :cond_f
    move-object v0, p2

    .line 179
    .local v0, "collection":Ljava/util/Collection;, "Ljava/util/Collection<*>;"
    :goto_10
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->list:Ljava/util/List;

    invoke-interface {v1, p1, v0}, Ljava/util/List;->addAll(ILjava/util/Collection;)Z

    move-result v1

    .line 180
    .local v1, "ret":Z
    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->modCount:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->modCount:I

    .line 181
    return v1
.end method

.method public whitelist test-api addAll(Ljava/util/Collection;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 169
    .local p1, "c":Ljava/util/Collection;, "Ljava/util/Collection<+Ljava/lang/String;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->size()I

    move-result v0

    invoke-virtual {p0, v0, p1}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->addAll(ILjava/util/Collection;)Z

    move-result v0

    return v0
.end method

.method public blacklist addAllByteArray(Ljava/util/Collection;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "[B>;)Z"
        }
    .end annotation

    .line 194
    .local p1, "c":Ljava/util/Collection;, "Ljava/util/Collection<[B>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->ensureIsMutable()V

    .line 195
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    move-result v0

    .line 196
    .local v0, "ret":Z
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->modCount:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->modCount:I

    .line 197
    return v0
.end method

.method public blacklist addAllByteString(Ljava/util/Collection;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Landroid/net/http/internal/com/google/protobuf/ByteString;",
            ">;)Z"
        }
    .end annotation

    .line 186
    .local p1, "values":Ljava/util/Collection;, "Ljava/util/Collection<+Landroid/net/http/internal/com/google/protobuf/ByteString;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->ensureIsMutable()V

    .line 187
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    move-result v0

    .line 188
    .local v0, "ret":Z
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->modCount:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->modCount:I

    .line 189
    return v0
.end method

.method public blacklist asByteArrayList()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 357
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList$ByteArrayListView;

    invoke-direct {v0, p0}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList$ByteArrayListView;-><init>(Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;)V

    return-object v0
.end method

.method public blacklist asByteStringList()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/net/http/internal/com/google/protobuf/ByteString;",
            ">;"
        }
    .end annotation

    .line 400
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList$ByteStringListView;

    invoke-direct {v0, p0}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList$ByteStringListView;-><init>(Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;)V

    return-object v0
.end method

.method public whitelist test-api clear()V
    .registers 2

    .line 210
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->ensureIsMutable()V

    .line 211
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 212
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->modCount:I

    .line 213
    return-void
.end method

.method public bridge synthetic whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 39
    invoke-super {p0, p1}, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic whitelist test-api get(I)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 39
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->get(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public blacklist get(I)Ljava/lang/String;
    .registers 6
    .param p1, "index"    # I

    .line 96
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    .line 97
    .local v0, "o":Ljava/lang/Object;
    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :cond_e

    .line 98
    move-object v1, v0

    check-cast v1, Ljava/lang/String;

    return-object v1

    .line 99
    :cond_e
    instance-of v1, v0, Landroid/net/http/internal/com/google/protobuf/ByteString;

    if-eqz v1, :cond_25

    .line 100
    move-object v1, v0

    check-cast v1, Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 101
    .local v1, "bs":Landroid/net/http/internal/com/google/protobuf/ByteString;
    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->toStringUtf8()Ljava/lang/String;

    move-result-object v2

    .line 102
    .local v2, "s":Ljava/lang/String;
    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->isValidUtf8()Z

    move-result v3

    if-eqz v3, :cond_24

    .line 103
    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->list:Ljava/util/List;

    invoke-interface {v3, p1, v2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 105
    :cond_24
    return-object v2

    .line 107
    .end local v1    # "bs":Landroid/net/http/internal/com/google/protobuf/ByteString;
    .end local v2    # "s":Ljava/lang/String;
    :cond_25
    move-object v1, v0

    check-cast v1, [B

    .line 108
    .local v1, "ba":[B
    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/Internal;->toStringUtf8([B)Ljava/lang/String;

    move-result-object v2

    .line 109
    .restart local v2    # "s":Ljava/lang/String;
    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/Internal;->isValidUtf8([B)Z

    move-result v3

    if-eqz v3, :cond_37

    .line 110
    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->list:Ljava/util/List;

    invoke-interface {v3, p1, v2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 112
    :cond_37
    return-object v2
.end method

.method public blacklist getByteArray(I)[B
    .registers 5
    .param p1, "index"    # I

    .line 232
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    .line 233
    .local v0, "o":Ljava/lang/Object;
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->asByteArray(Ljava/lang/Object;)[B

    move-result-object v1

    .line 234
    .local v1, "b":[B
    if-eq v1, v0, :cond_11

    .line 235
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->list:Ljava/util/List;

    invoke-interface {v2, p1, v1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 237
    :cond_11
    return-object v1
.end method

.method public blacklist getByteString(I)Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 5
    .param p1, "index"    # I

    .line 222
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    .line 223
    .local v0, "o":Ljava/lang/Object;
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->asByteString(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v1

    .line 224
    .local v1, "b":Landroid/net/http/internal/com/google/protobuf/ByteString;
    if-eq v1, v0, :cond_11

    .line 225
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->list:Ljava/util/List;

    invoke-interface {v2, p1, v1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 227
    :cond_11
    return-object v1
.end method

.method public blacklist getRaw(I)Ljava/lang/Object;
    .registers 3
    .param p1, "index"    # I

    .line 217
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getUnderlyingElements()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "*>;"
        }
    .end annotation

    .line 299
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->list:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getUnmodifiableView()Landroid/net/http/internal/com/google/protobuf/LazyStringList;
    .registers 2

    .line 405
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->isModifiable()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 406
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/UnmodifiableLazyStringList;

    invoke-direct {v0, p0}, Landroid/net/http/internal/com/google/protobuf/UnmodifiableLazyStringList;-><init>(Landroid/net/http/internal/com/google/protobuf/LazyStringList;)V

    return-object v0

    .line 408
    :cond_c
    return-object p0
.end method

.method public bridge synthetic whitelist test-api hashCode()I
    .registers 2

    .line 39
    invoke-super {p0}, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;->hashCode()I

    move-result v0

    return v0
.end method

.method public bridge synthetic blacklist isModifiable()Z
    .registers 2

    .line 39
    invoke-super {p0}, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;->isModifiable()Z

    move-result v0

    return v0
.end method

.method public blacklist mergeFrom(Landroid/net/http/internal/com/google/protobuf/LazyStringList;)V
    .registers 7
    .param p1, "other"    # Landroid/net/http/internal/com/google/protobuf/LazyStringList;

    .line 304
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->ensureIsMutable()V

    .line 305
    invoke-interface {p1}, Landroid/net/http/internal/com/google/protobuf/LazyStringList;->getUnderlyingElements()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 306
    .local v1, "o":Ljava/lang/Object;
    instance-of v2, v1, [B

    if-eqz v2, :cond_27

    .line 307
    move-object v2, v1

    check-cast v2, [B

    .line 310
    .local v2, "b":[B
    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->list:Ljava/util/List;

    array-length v4, v2

    invoke-static {v2, v4}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 311
    .end local v2    # "b":[B
    goto :goto_2c

    .line 312
    :cond_27
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->list:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 314
    .end local v1    # "o":Ljava/lang/Object;
    :goto_2c
    goto :goto_b

    .line 315
    :cond_2d
    return-void
.end method

.method public bridge synthetic blacklist mutableCopyWithCapacity(I)Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 39
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->mutableCopyWithCapacity(I)Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;

    move-result-object p1

    return-object p1
.end method

.method public blacklist mutableCopyWithCapacity(I)Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;
    .registers 4
    .param p1, "capacity"    # I

    .line 86
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->size()I

    move-result v0

    if-lt p1, v0, :cond_16

    .line 89
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(I)V

    .line 90
    .local v0, "newList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->list:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 91
    new-instance v1, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;

    invoke-direct {v1, v0}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;-><init>(Ljava/util/ArrayList;)V

    return-object v1

    .line 87
    .end local v0    # "newList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Object;>;"
    :cond_16
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method public bridge synthetic whitelist test-api remove(I)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 39
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->remove(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public blacklist remove(I)Ljava/lang/String;
    .registers 4
    .param p1, "index"    # I

    .line 202
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->ensureIsMutable()V

    .line 203
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->list:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v0

    .line 204
    .local v0, "o":Ljava/lang/Object;
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->modCount:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->modCount:I

    .line 205
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->asString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public bridge synthetic whitelist test-api remove(Ljava/lang/Object;)Z
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 39
    invoke-super {p0, p1}, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;->remove(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic whitelist test-api removeAll(Ljava/util/Collection;)Z
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 39
    invoke-super {p0, p1}, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;->removeAll(Ljava/util/Collection;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic whitelist test-api retainAll(Ljava/util/Collection;)Z
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 39
    invoke-super {p0, p1}, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;->retainAll(Ljava/util/Collection;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic whitelist test-api set(ILjava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 39
    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->set(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public blacklist set(ILjava/lang/String;)Ljava/lang/String;
    .registers 5
    .param p1, "index"    # I
    .param p2, "s"    # Ljava/lang/String;

    .line 242
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->ensureIsMutable()V

    .line 243
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->list:Ljava/util/List;

    invoke-interface {v0, p1, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 244
    .local v0, "o":Ljava/lang/Object;
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->asString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public blacklist set(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 3
    .param p1, "index"    # I
    .param p2, "s"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 249
    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->setAndReturn(ILandroid/net/http/internal/com/google/protobuf/ByteString;)Ljava/lang/Object;

    .line 250
    return-void
.end method

.method public blacklist set(I[B)V
    .registers 3
    .param p1, "index"    # I
    .param p2, "s"    # [B

    .line 254
    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->setAndReturn(I[B)Ljava/lang/Object;

    .line 255
    return-void
.end method

.method public whitelist test-api size()I
    .registers 2

    .line 118
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->list:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method
