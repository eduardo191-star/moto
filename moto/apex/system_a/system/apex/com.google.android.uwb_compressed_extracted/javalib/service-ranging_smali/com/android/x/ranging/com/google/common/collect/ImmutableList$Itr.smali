.class Lcom/android/x/ranging/com/google/common/collect/ImmutableList$Itr;
.super Lcom/android/x/ranging/com/google/common/collect/AbstractIndexedListIterator;
.source "ImmutableList.java"


# instance fields
.field private final list:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;


# direct methods
.method constructor <init>(Lcom/android/x/ranging/com/google/common/collect/ImmutableList;I)V
    .registers 4

    .line 402
    invoke-virtual {p1}, Ljava/util/AbstractCollection;->size()I

    move-result v0

    invoke-direct {p0, v0, p2}, Lcom/android/x/ranging/com/google/common/collect/AbstractIndexedListIterator;-><init>(II)V

    .line 403
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableList$Itr;->list:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    return-void
.end method


# virtual methods
.method protected get(I)Ljava/lang/Object;
    .registers 2

    .line 408
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableList$Itr;->list:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
