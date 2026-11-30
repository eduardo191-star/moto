.class public Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntrySet;
.super Ljava/util/AbstractSet;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public final synthetic this$0:Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;


# direct methods
.method public constructor <init>(Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;)V
    .registers 2

    .line 1
    iput-object p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntrySet;->this$0:Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/util/AbstractSet;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final add(Ljava/lang/Object;)Z
    .registers 3

    .line 1
    check-cast p1, Ljava/util/Map$Entry;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntrySet;->contains(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_19

    .line 8
    .line 9
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntrySet;->this$0:Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;

    .line 10
    .line 11
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    check-cast v0, Ljava/lang/Comparable;

    .line 16
    .line 17
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    invoke-virtual {p0, v0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->put(Ljava/lang/Comparable;Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    const/4 p0, 0x1

    .line 25
    return p0

    .line 26
    :cond_19
    const/4 p0, 0x0

    .line 27
    return p0
.end method

.method public final clear()V
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntrySet;->this$0:Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->clear()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final contains(Ljava/lang/Object;)Z
    .registers 3

    .line 1
    check-cast p1, Ljava/util/Map$Entry;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntrySet;->this$0:Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;

    .line 4
    .line 5
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    if-eq p0, p1, :cond_1d

    .line 18
    .line 19
    if-eqz p0, :cond_1b

    .line 20
    .line 21
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result p0

    .line 25
    if-eqz p0, :cond_1b

    .line 26
    .line 27
    goto :goto_1d

    .line 28
    :cond_1b
    const/4 p0, 0x0

    .line 29
    return p0

    .line 30
    :cond_1d
    :goto_1d
    const/4 p0, 0x1

    .line 31
    return p0
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntryIterator;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntrySet;->this$0:Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;

    .line 4
    .line 5
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    iput-object p0, v0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntryIterator;->this$0:Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;

    .line 9
    .line 10
    const/4 p0, -0x1

    .line 11
    iput p0, v0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntryIterator;->pos:I

    .line 12
    .line 13
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 14
    .line 15
    .line 16
    return-object v0
.end method

.method public final remove(Ljava/lang/Object;)Z
    .registers 3

    .line 1
    check-cast p1, Ljava/util/Map$Entry;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntrySet;->contains(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_13

    .line 8
    .line 9
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntrySet;->this$0:Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;

    .line 10
    .line 11
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    const/4 p0, 0x1

    .line 19
    return p0

    .line 20
    :cond_13
    const/4 p0, 0x0

    .line 21
    return p0
.end method

.method public final size()I
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$EntrySet;->this$0:Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->size()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method
