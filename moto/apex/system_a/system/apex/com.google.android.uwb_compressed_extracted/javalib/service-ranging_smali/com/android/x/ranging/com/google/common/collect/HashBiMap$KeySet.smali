.class final Lcom/android/x/ranging/com/google/common/collect/HashBiMap$KeySet;
.super Lcom/android/x/ranging/com/google/common/collect/HashBiMap$View;
.source "HashBiMap.java"


# instance fields
.field final synthetic this$0:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;


# direct methods
.method constructor <init>(Lcom/android/x/ranging/com/google/common/collect/HashBiMap;)V
    .registers 2

    .line 762
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$KeySet;->this$0:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    .line 763
    invoke-direct {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$View;-><init>(Lcom/android/x/ranging/com/google/common/collect/HashBiMap;)V

    return-void
.end method


# virtual methods
.method public contains(Ljava/lang/Object;)Z
    .registers 2

    .line 775
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$KeySet;->this$0:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method forEntry(I)Ljava/lang/Object;
    .registers 2

    .line 770
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$KeySet;->this$0:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->keys:[Ljava/lang/Object;

    aget-object p0, p0, p1

    invoke-static {p0}, Lcom/android/x/ranging/com/google/common/collect/NullnessCasts;->uncheckedCastNullableTToT(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public remove(Ljava/lang/Object;)Z
    .registers 4

    .line 780
    invoke-static {p1}, Lcom/android/x/ranging/com/google/common/collect/Hashing;->smearedHash(Ljava/lang/Object;)I

    move-result v0

    .line 781
    iget-object v1, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$KeySet;->this$0:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    invoke-virtual {v1, p1, v0}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->findEntryByKey(Ljava/lang/Object;I)I

    move-result p1

    const/4 v1, -0x1

    if-eq p1, v1, :cond_14

    .line 783
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$KeySet;->this$0:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    invoke-virtual {p0, p1, v0}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->removeEntryKeyHashKnown(II)V

    const/4 p0, 0x1

    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method
