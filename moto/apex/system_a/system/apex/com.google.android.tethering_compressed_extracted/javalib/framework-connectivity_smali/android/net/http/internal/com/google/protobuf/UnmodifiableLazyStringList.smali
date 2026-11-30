.class public Landroid/net/http/internal/com/google/protobuf/UnmodifiableLazyStringList;
.super Ljava/util/AbstractList;
.source "UnmodifiableLazyStringList.java"

# interfaces
.implements Landroid/net/http/internal/com/google/protobuf/LazyStringList;
.implements Ljava/util/RandomAccess;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractList<",
        "Ljava/lang/String;",
        ">;",
        "Landroid/net/http/internal/com/google/protobuf/LazyStringList;",
        "Ljava/util/RandomAccess;"
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field private final blacklist list:Landroid/net/http/internal/com/google/protobuf/LazyStringList;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetlist(Landroid/net/http/internal/com/google/protobuf/UnmodifiableLazyStringList;)Landroid/net/http/internal/com/google/protobuf/LazyStringList;
    .registers 1

    iget-object p0, p0, Landroid/net/http/internal/com/google/protobuf/UnmodifiableLazyStringList;->list:Landroid/net/http/internal/com/google/protobuf/LazyStringList;

    return-object p0
.end method

.method public constructor blacklist <init>(Landroid/net/http/internal/com/google/protobuf/LazyStringList;)V
    .registers 2
    .param p1, "list"    # Landroid/net/http/internal/com/google/protobuf/LazyStringList;

    .line 31
    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    .line 32
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/UnmodifiableLazyStringList;->list:Landroid/net/http/internal/com/google/protobuf/LazyStringList;

    .line 33
    return-void
.end method


# virtual methods
.method public blacklist add(Landroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 3
    .param p1, "element"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 57
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public blacklist add([B)V
    .registers 3
    .param p1, "element"    # [B

    .line 77
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public blacklist addAllByteArray(Ljava/util/Collection;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "[B>;)Z"
        }
    .end annotation

    .line 87
    .local p1, "element":Ljava/util/Collection;, "Ljava/util/Collection<[B>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public blacklist addAllByteString(Ljava/util/Collection;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Landroid/net/http/internal/com/google/protobuf/ByteString;",
            ">;)Z"
        }
    .end annotation

    .line 67
    .local p1, "element":Ljava/util/Collection;, "Ljava/util/Collection<+Landroid/net/http/internal/com/google/protobuf/ByteString;>;"
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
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

    .line 177
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/UnmodifiableLazyStringList;->list:Landroid/net/http/internal/com/google/protobuf/LazyStringList;

    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/LazyStringList;->asByteArrayList()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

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

    .line 182
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/UnmodifiableLazyStringList;->list:Landroid/net/http/internal/com/google/protobuf/LazyStringList;

    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/LazyStringList;->asByteStringList()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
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

    .line 25
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/UnmodifiableLazyStringList;->get(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public blacklist get(I)Ljava/lang/String;
    .registers 3
    .param p1, "index"    # I

    .line 37
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/UnmodifiableLazyStringList;->list:Landroid/net/http/internal/com/google/protobuf/LazyStringList;

    invoke-interface {v0, p1}, Landroid/net/http/internal/com/google/protobuf/LazyStringList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getByteArray(I)[B
    .registers 3
    .param p1, "index"    # I

    .line 72
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/UnmodifiableLazyStringList;->list:Landroid/net/http/internal/com/google/protobuf/LazyStringList;

    invoke-interface {v0, p1}, Landroid/net/http/internal/com/google/protobuf/LazyStringList;->getByteArray(I)[B

    move-result-object v0

    return-object v0
.end method

.method public blacklist getByteString(I)Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 3
    .param p1, "index"    # I

    .line 52
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/UnmodifiableLazyStringList;->list:Landroid/net/http/internal/com/google/protobuf/LazyStringList;

    invoke-interface {v0, p1}, Landroid/net/http/internal/com/google/protobuf/LazyStringList;->getByteString(I)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getRaw(I)Ljava/lang/Object;
    .registers 3
    .param p1, "index"    # I

    .line 42
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/UnmodifiableLazyStringList;->list:Landroid/net/http/internal/com/google/protobuf/LazyStringList;

    invoke-interface {v0, p1}, Landroid/net/http/internal/com/google/protobuf/LazyStringList;->getRaw(I)Ljava/lang/Object;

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

    .line 167
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/UnmodifiableLazyStringList;->list:Landroid/net/http/internal/com/google/protobuf/LazyStringList;

    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/LazyStringList;->getUnderlyingElements()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getUnmodifiableView()Landroid/net/http/internal/com/google/protobuf/LazyStringList;
    .registers 1

    .line 187
    return-object p0
.end method

.method public whitelist test-api iterator()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 144
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/UnmodifiableLazyStringList$2;

    invoke-direct {v0, p0}, Landroid/net/http/internal/com/google/protobuf/UnmodifiableLazyStringList$2;-><init>(Landroid/net/http/internal/com/google/protobuf/UnmodifiableLazyStringList;)V

    return-object v0
.end method

.method public whitelist test-api listIterator(I)Ljava/util/ListIterator;
    .registers 3
    .param p1, "index"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/ListIterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 92
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/UnmodifiableLazyStringList$1;

    invoke-direct {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/UnmodifiableLazyStringList$1;-><init>(Landroid/net/http/internal/com/google/protobuf/UnmodifiableLazyStringList;I)V

    return-object v0
.end method

.method public blacklist mergeFrom(Landroid/net/http/internal/com/google/protobuf/LazyStringList;)V
    .registers 3
    .param p1, "other"    # Landroid/net/http/internal/com/google/protobuf/LazyStringList;

    .line 172
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public blacklist set(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 4
    .param p1, "index"    # I
    .param p2, "element"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 62
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public blacklist set(I[B)V
    .registers 4
    .param p1, "index"    # I
    .param p2, "element"    # [B

    .line 82
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist test-api size()I
    .registers 2

    .line 47
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/UnmodifiableLazyStringList;->list:Landroid/net/http/internal/com/google/protobuf/LazyStringList;

    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/LazyStringList;->size()I

    move-result v0

    return v0
.end method
