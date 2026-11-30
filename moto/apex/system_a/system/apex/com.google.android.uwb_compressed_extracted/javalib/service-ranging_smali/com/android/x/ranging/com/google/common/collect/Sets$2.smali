.class Lcom/android/x/ranging/com/google/common/collect/Sets$2;
.super Lcom/android/x/ranging/com/google/common/collect/Sets$SetView;
.source "Sets.java"


# instance fields
.field final synthetic val$set1:Ljava/util/Set;

.field final synthetic val$set2:Ljava/util/Set;


# direct methods
.method constructor <init>(Ljava/util/Set;Ljava/util/Set;)V
    .registers 3

    .line 826
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/collect/Sets$2;->val$set1:Ljava/util/Set;

    iput-object p2, p0, Lcom/android/x/ranging/com/google/common/collect/Sets$2;->val$set2:Ljava/util/Set;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/Sets$SetView;-><init>(Lcom/android/x/ranging/com/google/common/collect/Sets$1;)V

    return-void
.end method


# virtual methods
.method public contains(Ljava/lang/Object;)Z
    .registers 3

    .line 864
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/Sets$2;->val$set1:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/Sets$2;->val$set2:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method public containsAll(Ljava/util/Collection;)Z
    .registers 3

    .line 869
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/Sets$2;->val$set1:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->containsAll(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/Sets$2;->val$set2:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->containsAll(Ljava/util/Collection;)Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method public isEmpty()Z
    .registers 2

    .line 859
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/Sets$2;->val$set2:Ljava/util/Set;

    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/Sets$2;->val$set1:Ljava/util/Set;

    invoke-static {v0, p0}, Ljava/util/Collections;->disjoint(Ljava/util/Collection;Ljava/util/Collection;)Z

    move-result p0

    return p0
.end method

.method public iterator()Lcom/android/x/ranging/com/google/common/collect/UnmodifiableIterator;
    .registers 2

    .line 829
    new-instance v0, Lcom/android/x/ranging/com/google/common/collect/Sets$2$1;

    invoke-direct {v0, p0}, Lcom/android/x/ranging/com/google/common/collect/Sets$2$1;-><init>(Lcom/android/x/ranging/com/google/common/collect/Sets$2;)V

    return-object v0
.end method

.method public bridge synthetic iterator()Ljava/util/Iterator;
    .registers 1

    .line 826
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/Sets$2;->iterator()Lcom/android/x/ranging/com/google/common/collect/UnmodifiableIterator;

    move-result-object p0

    return-object p0
.end method

.method public size()I
    .registers 5

    .line 849
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/Sets$2;->val$set1:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_7
    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 850
    iget-object v3, p0, Lcom/android/x/ranging/com/google/common/collect/Sets$2;->val$set2:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_1c
    return v1
.end method
