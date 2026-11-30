.class final Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$KeySet;
.super Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSet;
.source "RegularImmutableMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "KeySet"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSet<",
        "TK;>;"
    }
.end annotation


# instance fields
.field private final transient list:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

.field private final transient map:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableMap;


# direct methods
.method constructor <init>(Lcom/android/server/deviceconfig/internal/common/collect/ImmutableMap;Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;)V
    .registers 3

    .line 529
    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSet;-><init>()V

    .line 530
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$KeySet;->map:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableMap;

    .line 531
    iput-object p2, p0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$KeySet;->list:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    return-void
.end method


# virtual methods
.method public asList()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;
    .registers 1

    .line 546
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$KeySet;->list:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    return-object p0
.end method

.method public contains(Ljava/lang/Object;)Z
    .registers 2

    .line 551
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$KeySet;->map:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableMap;

    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method copyIntoArray([Ljava/lang/Object;I)I
    .registers 3

    .line 541
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$KeySet;->asList()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->copyIntoArray([Ljava/lang/Object;I)I

    move-result p0

    return p0
.end method

.method public iterator()Lcom/android/server/deviceconfig/internal/common/collect/UnmodifiableIterator;
    .registers 1

    .line 536
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$KeySet;->asList()Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->iterator()Lcom/android/server/deviceconfig/internal/common/collect/UnmodifiableIterator;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic iterator()Ljava/util/Iterator;
    .registers 1

    .line 525
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$KeySet;->iterator()Lcom/android/server/deviceconfig/internal/common/collect/UnmodifiableIterator;

    move-result-object p0

    return-object p0
.end method

.method public size()I
    .registers 1

    .line 561
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/RegularImmutableMap$KeySet;->map:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableMap;

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    return p0
.end method

.method writeReplace()Ljava/lang/Object;
    .registers 1

    .line 570
    invoke-super {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableSet;->writeReplace()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
