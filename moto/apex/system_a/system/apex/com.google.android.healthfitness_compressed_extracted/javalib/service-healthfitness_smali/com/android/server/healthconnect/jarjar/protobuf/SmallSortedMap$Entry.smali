.class public final Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/Map$Entry;
.implements Ljava/lang/Comparable;


# instance fields
.field public final key:Ljava/lang/Comparable;

.field public final synthetic this$0:Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;

.field public value:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;Ljava/lang/Comparable;Ljava/lang/Object;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;->this$0:Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;->key:Ljava/lang/Comparable;

    .line 7
    .line 8
    iput-object p3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;->value:Ljava/lang/Object;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final compareTo(Ljava/lang/Object;)I
    .registers 2

    .line 1
    check-cast p1, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;->key:Ljava/lang/Comparable;

    .line 4
    .line 5
    iget-object p1, p1, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;->key:Ljava/lang/Comparable;

    .line 6
    .line 7
    invoke-interface {p0, p1}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    return p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    .line 1
    const/4 v0, 0x1

    .line 2
    if-ne p1, p0, :cond_4

    .line 3
    .line 4
    goto :goto_34

    .line 5
    :cond_4
    instance-of v1, p1, Ljava/util/Map$Entry;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    if-nez v1, :cond_a

    .line 9
    .line 10
    goto :goto_35

    .line 11
    :cond_a
    check-cast p1, Ljava/util/Map$Entry;

    .line 12
    .line 13
    iget-object v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;->key:Ljava/lang/Comparable;

    .line 14
    .line 15
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v3

    .line 19
    if-nez v1, :cond_1a

    .line 20
    .line 21
    if-nez v3, :cond_18

    .line 22
    .line 23
    move v1, v0

    .line 24
    goto :goto_1e

    .line 25
    :cond_18
    move v1, v2

    .line 26
    goto :goto_1e

    .line 27
    :cond_1a
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    move-result v1

    .line 31
    :goto_1e
    if-eqz v1, :cond_35

    .line 32
    .line 33
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;->value:Ljava/lang/Object;

    .line 34
    .line 35
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object p1

    .line 39
    if-nez p0, :cond_2e

    .line 40
    .line 41
    if-nez p1, :cond_2c

    .line 42
    .line 43
    move p0, v0

    .line 44
    goto :goto_32

    .line 45
    :cond_2c
    move p0, v2

    .line 46
    goto :goto_32

    .line 47
    :cond_2e
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 48
    .line 49
    .line 50
    move-result p0

    .line 51
    :goto_32
    if-eqz p0, :cond_35

    .line 52
    .line 53
    :goto_34
    return v0

    .line 54
    :cond_35
    :goto_35
    return v2
.end method

.method public final getKey()Ljava/lang/Object;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;->key:Ljava/lang/Comparable;

    .line 2
    .line 3
    return-object p0
.end method

.method public final getValue()Ljava/lang/Object;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;->value:Ljava/lang/Object;

    .line 2
    .line 3
    return-object p0
.end method

.method public final hashCode()I
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;->key:Ljava/lang/Comparable;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-nez v0, :cond_7

    .line 5
    .line 6
    move v0, v1

    .line 7
    goto :goto_b

    .line 8
    :cond_7
    invoke-interface {v0}, Ljava/lang/Comparable;->hashCode()I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    :goto_b
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;->value:Ljava/lang/Object;

    .line 13
    .line 14
    if-nez p0, :cond_10

    .line 15
    .line 16
    goto :goto_14

    .line 17
    :cond_10
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    .line 18
    .line 19
    .line 20
    move-result v1

    .line 21
    :goto_14
    xor-int p0, v0, v1

    .line 22
    .line 23
    return p0
.end method

.method public final setValue(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;->this$0:Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$1;->checkMutable()V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;->value:Ljava/lang/Object;

    .line 7
    .line 8
    iput-object p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;->value:Ljava/lang/Object;

    .line 9
    .line 10
    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;->key:Ljava/lang/Comparable;

    .line 7
    .line 8
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 9
    .line 10
    .line 11
    const-string v1, "="

    .line 12
    .line 13
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 14
    .line 15
    .line 16
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/SmallSortedMap$Entry;->value:Ljava/lang/Object;

    .line 17
    .line 18
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    return-object p0
.end method
