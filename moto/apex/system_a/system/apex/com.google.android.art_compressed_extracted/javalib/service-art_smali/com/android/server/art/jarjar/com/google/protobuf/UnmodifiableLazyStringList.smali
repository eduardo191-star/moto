.class public Lcom/android/server/art/jarjar/com/google/protobuf/UnmodifiableLazyStringList;
.super Ljava/util/AbstractList;
.source "UnmodifiableLazyStringList.java"

# interfaces
.implements Lcom/android/server/art/jarjar/com/google/protobuf/LazyStringList;
.implements Ljava/util/RandomAccess;


# instance fields
.field private final list:Lcom/android/server/art/jarjar/com/google/protobuf/LazyStringList;


# direct methods
.method public constructor <init>(Lcom/android/server/art/jarjar/com/google/protobuf/LazyStringList;)V
    .registers 2

    .line 31
    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/UnmodifiableLazyStringList;->list:Lcom/android/server/art/jarjar/com/google/protobuf/LazyStringList;

    return-void
.end method

.method static synthetic access$000(Lcom/android/server/art/jarjar/com/google/protobuf/UnmodifiableLazyStringList;)Lcom/android/server/art/jarjar/com/google/protobuf/LazyStringList;
    .registers 1

    .line 26
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/UnmodifiableLazyStringList;->list:Lcom/android/server/art/jarjar/com/google/protobuf/LazyStringList;

    return-object p0
.end method


# virtual methods
.method public add(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V
    .registers 2

    .line 57
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .registers 2

    .line 25
    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnmodifiableLazyStringList;->get(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public get(I)Ljava/lang/String;
    .registers 2

    .line 37
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/UnmodifiableLazyStringList;->list:Lcom/android/server/art/jarjar/com/google/protobuf/LazyStringList;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public getRaw(I)Ljava/lang/Object;
    .registers 2

    .line 42
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/UnmodifiableLazyStringList;->list:Lcom/android/server/art/jarjar/com/google/protobuf/LazyStringList;

    invoke-interface {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/LazyStringList;->getRaw(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public getUnderlyingElements()Ljava/util/List;
    .registers 1

    .line 167
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/UnmodifiableLazyStringList;->list:Lcom/android/server/art/jarjar/com/google/protobuf/LazyStringList;

    invoke-interface {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/LazyStringList;->getUnderlyingElements()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getUnmodifiableView()Lcom/android/server/art/jarjar/com/google/protobuf/LazyStringList;
    .registers 1

    .line 0
    return-object p0
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 2

    .line 144
    new-instance v0, Lcom/android/server/art/jarjar/com/google/protobuf/UnmodifiableLazyStringList$2;

    invoke-direct {v0, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/UnmodifiableLazyStringList$2;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/UnmodifiableLazyStringList;)V

    return-object v0
.end method

.method public listIterator(I)Ljava/util/ListIterator;
    .registers 3

    .line 92
    new-instance v0, Lcom/android/server/art/jarjar/com/google/protobuf/UnmodifiableLazyStringList$1;

    invoke-direct {v0, p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnmodifiableLazyStringList$1;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/UnmodifiableLazyStringList;I)V

    return-object v0
.end method

.method public size()I
    .registers 1

    .line 47
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/UnmodifiableLazyStringList;->list:Lcom/android/server/art/jarjar/com/google/protobuf/LazyStringList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method
