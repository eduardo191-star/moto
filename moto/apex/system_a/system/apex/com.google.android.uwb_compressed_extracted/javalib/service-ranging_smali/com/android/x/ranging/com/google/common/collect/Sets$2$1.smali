.class Lcom/android/x/ranging/com/google/common/collect/Sets$2$1;
.super Lcom/android/x/ranging/com/google/common/collect/AbstractIterator;
.source "Sets.java"


# instance fields
.field final itr:Ljava/util/Iterator;

.field final synthetic this$0:Lcom/android/x/ranging/com/google/common/collect/Sets$2;


# direct methods
.method constructor <init>(Lcom/android/x/ranging/com/google/common/collect/Sets$2;)V
    .registers 2

    .line 829
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/collect/Sets$2$1;->this$0:Lcom/android/x/ranging/com/google/common/collect/Sets$2;

    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/collect/AbstractIterator;-><init>()V

    .line 830
    iget-object p1, p1, Lcom/android/x/ranging/com/google/common/collect/Sets$2;->val$set1:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/collect/Sets$2$1;->itr:Ljava/util/Iterator;

    return-void
.end method


# virtual methods
.method protected computeNext()Ljava/lang/Object;
    .registers 3

    .line 835
    :cond_0
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/Sets$2$1;->itr:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_19

    .line 836
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/Sets$2$1;->itr:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 837
    iget-object v1, p0, Lcom/android/x/ranging/com/google/common/collect/Sets$2$1;->this$0:Lcom/android/x/ranging/com/google/common/collect/Sets$2;

    iget-object v1, v1, Lcom/android/x/ranging/com/google/common/collect/Sets$2;->val$set2:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 841
    :cond_19
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/AbstractIterator;->endOfData()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
