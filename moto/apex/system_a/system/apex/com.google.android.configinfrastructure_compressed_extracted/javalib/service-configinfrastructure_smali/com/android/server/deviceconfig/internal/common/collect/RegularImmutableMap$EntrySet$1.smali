.class Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet$1;
.super Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;
.source "RegularImmutableMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet;->createAsList()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList<",
        "Ljava/util/Map$Entry<",
        "TK;TV;>;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet;


# direct methods
.method constructor <init>(Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet;)V
    .registers 2

    .line 415
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet$1;->this$0:Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet;

    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic get(I)Ljava/lang/Object;
    .registers 2

    .line 415
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet$1;->get(I)Ljava/util/Map$Entry;

    move-result-object p0

    return-object p0
.end method

.method public get(I)Ljava/util/Map$Entry;
    .registers 4

    .line 418
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet$1;->this$0:Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet;

    # getter for: Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet;->size:I
    invoke-static {v0}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet;->access$000(Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet;)I

    move-result v0

    invoke-static {p1, v0}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkElementIndex(II)I

    .line 424
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet$1;->this$0:Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet;

    # getter for: Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet;->alternatingKeysAndValues:[Ljava/lang/Object;
    invoke-static {v0}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet;->access$100(Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet;)[Ljava/lang/Object;

    move-result-object v0

    mul-int/lit8 p1, p1, 0x2

    iget-object v1, p0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet$1;->this$0:Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet;

    # getter for: Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet;->keyOffset:I
    invoke-static {v1}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet;->access$200(Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet;)I

    move-result v1

    add-int/2addr v1, p1

    aget-object v0, v0, v1

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 426
    iget-object v1, p0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet$1;->this$0:Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet;

    # getter for: Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet;->alternatingKeysAndValues:[Ljava/lang/Object;
    invoke-static {v1}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet;->access$100(Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet;)[Ljava/lang/Object;

    move-result-object v1

    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet$1;->this$0:Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet;

    # getter for: Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet;->keyOffset:I
    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet;->access$200(Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet;)I

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    add-int/2addr p1, p0

    aget-object p0, v1, p1

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 427
    new-instance p1, Ljava/util/AbstractMap$SimpleImmutableEntry;

    invoke-direct {p1, v0, p0}, Ljava/util/AbstractMap$SimpleImmutableEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1
.end method

.method public size()I
    .registers 1

    .line 432
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet$1;->this$0:Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet;

    # getter for: Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet;->size:I
    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet;->access$000(Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$EntrySet;)I

    move-result p0

    return p0
.end method

.method writeReplace()Ljava/lang/Object;
    .registers 1

    .line 445
    invoke-super {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->writeReplace()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
