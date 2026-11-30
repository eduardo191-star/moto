.class abstract Lcom/android/x/ranging/com/google/common/collect/HashBiMap$View;
.super Ljava/util/AbstractSet;
.source "HashBiMap.java"


# instance fields
.field final biMap:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;


# direct methods
.method constructor <init>(Lcom/android/x/ranging/com/google/common/collect/HashBiMap;)V
    .registers 2

    .line 685
    invoke-direct {p0}, Ljava/util/AbstractSet;-><init>()V

    .line 686
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$View;->biMap:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    return-void
.end method


# virtual methods
.method public clear()V
    .registers 1

    .line 749
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$View;->biMap:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->clear()V

    return-void
.end method

.method abstract forEntry(I)Ljava/lang/Object;
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 2

    .line 694
    new-instance v0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$View$1;

    invoke-direct {v0, p0}, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$View$1;-><init>(Lcom/android/x/ranging/com/google/common/collect/HashBiMap$View;)V

    return-object v0
.end method

.method public size()I
    .registers 1

    .line 744
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap$View;->biMap:Lcom/android/x/ranging/com/google/common/collect/HashBiMap;

    iget p0, p0, Lcom/android/x/ranging/com/google/common/collect/HashBiMap;->size:I

    return p0
.end method
