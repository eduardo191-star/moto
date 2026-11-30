.class public final Lcom/android/x/ranging/com/google/common/collect/ImmutableList$Builder;
.super Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$ArrayBasedBuilder;
.source "ImmutableList.java"


# direct methods
.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x4

    .line 777
    invoke-direct {p0, v0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableList$Builder;-><init>(I)V

    return-void
.end method

.method constructor <init>(I)V
    .registers 2

    .line 781
    invoke-direct {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$ArrayBasedBuilder;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic add(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$Builder;
    .registers 2

    .line 771
    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableList$Builder;

    move-result-object p0

    return-object p0
.end method

.method public add(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableList$Builder;
    .registers 2

    .line 794
    invoke-super {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$ArrayBasedBuilder;->add(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$ArrayBasedBuilder;

    return-object p0
.end method

.method public addAll(Ljava/util/Iterator;)Lcom/android/x/ranging/com/google/common/collect/ImmutableList$Builder;
    .registers 2

    .line 836
    invoke-super {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$Builder;->addAll(Ljava/util/Iterator;)Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$Builder;

    return-object p0
.end method

.method public build()Lcom/android/x/ranging/com/google/common/collect/ImmutableList;
    .registers 2

    const/4 v0, 0x1

    .line 851
    iput-boolean v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$ArrayBasedBuilder;->forceCopy:Z

    .line 852
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$ArrayBasedBuilder;->contents:[Ljava/lang/Object;

    iget p0, p0, Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$ArrayBasedBuilder;->size:I

    invoke-static {v0, p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableList;->asImmutableList([Ljava/lang/Object;I)Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    move-result-object p0

    return-object p0
.end method

.method combine(Lcom/android/x/ranging/com/google/common/collect/ImmutableList$Builder;)Lcom/android/x/ranging/com/google/common/collect/ImmutableList$Builder;
    .registers 3

    .line 842
    iget-object v0, p1, Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$ArrayBasedBuilder;->contents:[Ljava/lang/Object;

    iget p1, p1, Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$ArrayBasedBuilder;->size:I

    invoke-virtual {p0, v0, p1}, Lcom/android/x/ranging/com/google/common/collect/ImmutableCollection$ArrayBasedBuilder;->addAll([Ljava/lang/Object;I)V

    return-object p0
.end method
