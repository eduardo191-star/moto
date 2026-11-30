.class final Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForKey;
.super Lcom/android/x/ranging/com/google/common/collect/AbstractMapEntry;
.source "HashBiMap.java"


# instance fields
.field index:I

.field final key:Ljava/lang/Object;

.field final synthetic this$0:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;


# direct methods
.method constructor <init>(Lcom/android/x/ranging/com/google/common/collect/HashBiMap;I)V
    .registers 3

    .line 888
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForKey;->this$0:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/collect/AbstractMapEntry;-><init>()V

    .line 890
    iget-object p1, p1, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->keys:[Ljava/lang/Object;

    aget-object p1, p1, p2

    invoke-static {p1}, Lcom/android/x/ranging/com/google/common/collect/NullnessCasts;->uncheckedCastNullableTToT(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForKey;->key:Ljava/lang/Object;

    .line 891
    iput p2, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForKey;->index:I

    return-void
.end method


# virtual methods
.method public getKey()Ljava/lang/Object;
    .registers 1

    .line 903
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForKey;->key:Ljava/lang/Object;

    return-object p0
.end method

.method public getValue()Ljava/lang/Object;
    .registers 3

    .line 909
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForKey;->updateIndex()V

    .line 921
    iget v0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForKey;->index:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_d

    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/NullnessCasts;->unsafeNull()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_d
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForKey;->this$0:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->values:[Ljava/lang/Object;

    aget-object p0, p0, v0

    invoke-static {p0}, Lcom/android/x/ranging/com/google/common/collect/NullnessCasts;->uncheckedCastNullableTToT(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public setValue(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 927
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForKey;->updateIndex()V

    .line 928
    iget v0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForKey;->index:I

    .line 937
    iget-object v1, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForKey;->this$0:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    const/4 v2, -0x1

    if-ne v0, v2, :cond_14

    .line 929
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForKey;->key:Ljava/lang/Object;

    invoke-virtual {v1, p0, p1}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 930
    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/NullnessCasts;->unsafeNull()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 937
    :cond_14
    iget-object v1, v1, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->values:[Ljava/lang/Object;

    aget-object v0, v1, v0

    invoke-static {v0}, Lcom/android/x/ranging/com/google/common/collect/NullnessCasts;->uncheckedCastNullableTToT(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 938
    invoke-static {v0, p1}, Lcom/android/x/ranging/com/google/common/base/Objects;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_23

    return-object p1

    .line 941
    :cond_23
    iget-object v1, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForKey;->this$0:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    iget p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForKey;->index:I

    const/4 v2, 0x0

    # invokes: Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->replaceValueInEntry(ILjava/lang/Object;Z)V
    invoke-static {v1, p0, p1, v2}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->access$200(Lcom/android/x/ranging/com/google/common/collect/HashBiMap;ILjava/lang/Object;Z)V

    return-object v0
.end method

.method updateIndex()V
    .registers 4

    .line 895
    iget v0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForKey;->index:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_19

    iget-object v1, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForKey;->this$0:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    iget v2, v1, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->size:I

    if-gt v0, v2, :cond_19

    iget-object v1, v1, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->keys:[Ljava/lang/Object;

    aget-object v0, v1, v0

    iget-object v1, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForKey;->key:Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/android/x/ranging/com/google/common/base/Objects;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    goto :goto_19

    :cond_18
    return-void

    .line 896
    :cond_19
    :goto_19
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForKey;->this$0:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    iget-object v1, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForKey;->key:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->findEntryByKey(Ljava/lang/Object;)I

    move-result v0

    iput v0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForKey;->index:I

    return-void
.end method
