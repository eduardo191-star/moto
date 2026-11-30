.class public final Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet$Builder;
.super Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSet$Builder;
.source "ImmutableSortedSet.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private final comparator:Ljava/util/Comparator;


# direct methods
.method public constructor <init>(Ljava/util/Comparator;)V
    .registers 2

    .line 450
    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSet$Builder;-><init>()V

    .line 451
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Comparator;

    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet$Builder;->comparator:Ljava/util/Comparator;

    return-void
.end method


# virtual methods
.method public bridge synthetic add(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSet$Builder;
    .registers 2

    .line 436
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet$Builder;->add(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet$Builder;

    move-result-object p0

    return-object p0
.end method

.method public add(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet$Builder;
    .registers 2

    .line 471
    invoke-super {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSet$Builder;->add(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSet$Builder;

    return-object p0
.end method

.method public varargs add([Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet$Builder;
    .registers 2

    .line 486
    invoke-super {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSet$Builder;->add([Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSet$Builder;

    return-object p0
.end method

.method public build()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;
    .registers 4

    .line 534
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableCollection$ArrayBasedBuilder;->contents:[Ljava/lang/Object;

    .line 535
    iget-object v1, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet$Builder;->comparator:Ljava/util/Comparator;

    iget v2, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableCollection$ArrayBasedBuilder;->size:I

    invoke-static {v1, v2, v0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;->construct(Ljava/util/Comparator;I[Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSortedSet;

    move-result-object v0

    .line 536
    invoke-virtual {v0}, Ljava/util/AbstractCollection;->size()I

    move-result v1

    iput v1, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableCollection$ArrayBasedBuilder;->size:I

    const/4 v1, 0x1

    .line 537
    iput-boolean v1, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableCollection$ArrayBasedBuilder;->forceCopy:Z

    return-object v0
.end method
