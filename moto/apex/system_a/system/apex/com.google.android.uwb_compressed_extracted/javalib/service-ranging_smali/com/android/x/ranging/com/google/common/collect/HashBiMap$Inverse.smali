.class Lcom/android/x/ranging/com/google/common/collect/HashBiMap$Inverse;
.super Ljava/util/AbstractMap;
.source "HashBiMap.java"

# interfaces
.implements Lcom/android/x/ranging/com/google/common/collect/BiMap;
.implements Ljava/io/Serializable;


# instance fields
.field private final forward:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

.field private transient inverseEntrySet:Ljava/util/Set;


# direct methods
.method constructor <init>(Lcom/android/x/ranging/com/google/common/collect/HashBiMap;)V
    .registers 2

    .line 958
    invoke-direct {p0}, Ljava/util/AbstractMap;-><init>()V

    .line 959
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$Inverse;->forward:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    return-void
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ClassNotFoundException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1034
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    .line 1035
    iget-object p1, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$Inverse;->forward:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    # setter for: Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->inverse:Lcom/android/x/ranging/com/google/common/collect/BiMap;
    invoke-static {p1, p0}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->access$302(Lcom/android/x/ranging/com/google/common/collect/HashBiMap;Lcom/android/x/ranging/com/google/common/collect/BiMap;)Lcom/android/x/ranging/com/google/common/collect/BiMap;

    return-void
.end method


# virtual methods
.method public clear()V
    .registers 1

    .line 1011
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$Inverse;->forward:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->clear()V

    return-void
.end method

.method public containsKey(Ljava/lang/Object;)Z
    .registers 2

    .line 969
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$Inverse;->forward:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->containsValue(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public containsValue(Ljava/lang/Object;)Z
    .registers 2

    .line 980
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$Inverse;->forward:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public entrySet()Ljava/util/Set;
    .registers 3

    .line 1028
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$Inverse;->inverseEntrySet:Ljava/util/Set;

    if-nez v0, :cond_d

    .line 1029
    new-instance v0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$InverseEntrySet;

    iget-object v1, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$Inverse;->forward:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    invoke-direct {v0, v1}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$InverseEntrySet;-><init>(Lcom/android/x/ranging/com/google/common/collect/HashBiMap;)V

    iput-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$Inverse;->inverseEntrySet:Ljava/util/Set;

    :cond_d
    return-object v0
.end method

.method public get(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 975
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$Inverse;->forward:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->getInverse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public inverse()Lcom/android/x/ranging/com/google/common/collect/BiMap;
    .registers 1

    .line 999
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$Inverse;->forward:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    return-object p0
.end method

.method public keySet()Ljava/util/Set;
    .registers 1

    .line 1016
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$Inverse;->forward:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->values()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 987
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$Inverse;->forward:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->putInverse(Ljava/lang/Object;Ljava/lang/Object;Z)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public remove(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 1006
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$Inverse;->forward:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->removeInverse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public size()I
    .registers 1

    .line 964
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$Inverse;->forward:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    iget p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->size:I

    return p0
.end method

.method public bridge synthetic values()Ljava/util/Collection;
    .registers 1

    .line 954
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$Inverse;->values()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public values()Ljava/util/Set;
    .registers 1

    .line 1021
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$Inverse;->forward:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->keySet()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method
