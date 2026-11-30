.class final Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForValue;
.super Lcom/android/x/ranging/com/google/common/collect/AbstractMapEntry;
.source "HashBiMap.java"


# instance fields
.field final biMap:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

.field index:I

.field final value:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/android/x/ranging/com/google/common/collect/HashBiMap;I)V
    .registers 3

    .line 1090
    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/collect/AbstractMapEntry;-><init>()V

    .line 1091
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForValue;->biMap:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    .line 1093
    iget-object p1, p1, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->values:[Ljava/lang/Object;

    aget-object p1, p1, p2

    invoke-static {p1}, Lcom/android/x/ranging/com/google/common/collect/NullnessCasts;->uncheckedCastNullableTToT(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForValue;->value:Ljava/lang/Object;

    .line 1094
    iput p2, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForValue;->index:I

    return-void
.end method

.method private updateIndex()V
    .registers 4

    .line 1098
    iget v0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForValue;->index:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_19

    iget-object v1, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForValue;->biMap:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    iget v2, v1, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->size:I

    if-gt v0, v2, :cond_19

    iget-object v2, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForValue;->value:Ljava/lang/Object;

    iget-object v1, v1, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->values:[Ljava/lang/Object;

    aget-object v0, v1, v0

    invoke-static {v2, v0}, Lcom/android/x/ranging/com/google/common/base/Objects;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    goto :goto_19

    :cond_18
    return-void

    .line 1099
    :cond_19
    :goto_19
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForValue;->biMap:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    iget-object v1, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForValue;->value:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->findEntryByValue(Ljava/lang/Object;)I

    move-result v0

    iput v0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForValue;->index:I

    return-void
.end method


# virtual methods
.method public getKey()Ljava/lang/Object;
    .registers 1

    .line 1106
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForValue;->value:Ljava/lang/Object;

    return-object p0
.end method

.method public getValue()Ljava/lang/Object;
    .registers 3

    .line 1112
    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForValue;->updateIndex()V

    .line 1114
    iget v0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForValue;->index:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_d

    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/NullnessCasts;->unsafeNull()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_d
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForValue;->biMap:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->keys:[Ljava/lang/Object;

    aget-object p0, p0, v0

    invoke-static {p0}, Lcom/android/x/ranging/com/google/common/collect/NullnessCasts;->uncheckedCastNullableTToT(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public setValue(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    .line 1120
    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForValue;->updateIndex()V

    .line 1121
    iget v0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForValue;->index:I

    .line 1125
    iget-object v1, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForValue;->biMap:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    const/4 v2, 0x0

    const/4 v3, -0x1

    if-ne v0, v3, :cond_15

    .line 1122
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForValue;->value:Ljava/lang/Object;

    invoke-virtual {v1, p0, p1, v2}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->putInverse(Ljava/lang/Object;Ljava/lang/Object;Z)Ljava/lang/Object;

    .line 1123
    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/NullnessCasts;->unsafeNull()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 1125
    :cond_15
    iget-object v1, v1, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->keys:[Ljava/lang/Object;

    aget-object v0, v1, v0

    invoke-static {v0}, Lcom/android/x/ranging/com/google/common/collect/NullnessCasts;->uncheckedCastNullableTToT(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1126
    invoke-static {v0, p1}, Lcom/android/x/ranging/com/google/common/base/Objects;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_24

    return-object p1

    .line 1129
    :cond_24
    iget-object v1, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForValue;->biMap:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    iget p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$EntryForValue;->index:I

    # invokes: Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->replaceKeyInEntry(ILjava/lang/Object;Z)V
    invoke-static {v1, p0, p1, v2}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->access$400(Lcom/android/x/ranging/com/google/common/collect/HashBiMap;ILjava/lang/Object;Z)V

    return-object v0
.end method
