.class final Lcom/android/server/deviceconfig/internal/common/collect/ByFunctionOrdering;
.super Lcom/android/server/deviceconfig/internal/common/collect/Ordering;
.source "ByFunctionOrdering.java"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<F:",
        "Ljava/lang/Object;",
        "T:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/android/server/deviceconfig/internal/common/collect/Ordering;",
        "Ljava/io/Serializable;"
    }
.end annotation


# static fields
.field private static final serialVersionUID:J


# instance fields
.field final function:Lcom/android/server/deviceconfig/internal/common/base/Function;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/deviceconfig/internal/common/base/Function;"
        }
    .end annotation
.end field

.field final ordering:Lcom/android/server/deviceconfig/internal/common/collect/Ordering;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/deviceconfig/internal/common/collect/Ordering;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/android/server/deviceconfig/internal/common/base/Function;Lcom/android/server/deviceconfig/internal/common/collect/Ordering;)V
    .registers 3

    .line 39
    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/common/collect/Ordering;-><init>()V

    .line 40
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/deviceconfig/internal/common/base/Function;

    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/ByFunctionOrdering;->function:Lcom/android/server/deviceconfig/internal/common/base/Function;

    .line 41
    invoke-static {p2}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/deviceconfig/internal/common/collect/Ordering;

    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/ByFunctionOrdering;->ordering:Lcom/android/server/deviceconfig/internal/common/collect/Ordering;

    return-void
.end method


# virtual methods
.method public compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 5

    .line 46
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ByFunctionOrdering;->ordering:Lcom/android/server/deviceconfig/internal/common/collect/Ordering;

    iget-object v1, p0, Lcom/android/server/deviceconfig/internal/common/collect/ByFunctionOrdering;->function:Lcom/android/server/deviceconfig/internal/common/base/Function;

    invoke-interface {v1, p1}, Lcom/android/server/deviceconfig/internal/common/base/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ByFunctionOrdering;->function:Lcom/android/server/deviceconfig/internal/common/base/Function;

    invoke-interface {p0, p2}, Lcom/android/server/deviceconfig/internal/common/base/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Lcom/android/server/deviceconfig/internal/common/collect/Ordering;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 54
    :cond_4
    instance-of v1, p1, Lcom/android/server/deviceconfig/internal/common/collect/ByFunctionOrdering;

    const/4 v2, 0x0

    if-eqz v1, :cond_20

    .line 55
    check-cast p1, Lcom/android/server/deviceconfig/internal/common/collect/ByFunctionOrdering;

    .line 56
    iget-object v1, p0, Lcom/android/server/deviceconfig/internal/common/collect/ByFunctionOrdering;->function:Lcom/android/server/deviceconfig/internal/common/base/Function;

    iget-object v3, p1, Lcom/android/server/deviceconfig/internal/common/collect/ByFunctionOrdering;->function:Lcom/android/server/deviceconfig/internal/common/base/Function;

    invoke-interface {v1, v3}, Lcom/android/server/deviceconfig/internal/common/base/Function;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20

    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ByFunctionOrdering;->ordering:Lcom/android/server/deviceconfig/internal/common/collect/Ordering;

    iget-object p1, p1, Lcom/android/server/deviceconfig/internal/common/collect/ByFunctionOrdering;->ordering:Lcom/android/server/deviceconfig/internal/common/collect/Ordering;

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_20

    return v0

    :cond_20
    return v2
.end method

.method public hashCode()I
    .registers 2

    .line 63
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ByFunctionOrdering;->function:Lcom/android/server/deviceconfig/internal/common/base/Function;

    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ByFunctionOrdering;->ordering:Lcom/android/server/deviceconfig/internal/common/collect/Ordering;

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/common/base/Objects;->hashCode([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 68
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/android/server/deviceconfig/internal/common/collect/ByFunctionOrdering;->ordering:Lcom/android/server/deviceconfig/internal/common/collect/Ordering;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ".onResultOf("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ByFunctionOrdering;->function:Lcom/android/server/deviceconfig/internal/common/base/Function;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
