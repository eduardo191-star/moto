.class public abstract Landroidx/window/extensions/embedding/EmbeddingRule;
.super Ljava/lang/Object;
.source "EmbeddingRule.java"


# instance fields
.field private final mTag:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2
    .param p1, "tag"    # Ljava/lang/String;

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Landroidx/window/extensions/embedding/EmbeddingRule;->mTag:Ljava/lang/String;

    .line 35
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5
    .param p1, "other"    # Ljava/lang/Object;

    .line 53
    if-ne p0, p1, :cond_4

    const/4 v0, 0x1

    return v0

    .line 54
    :cond_4
    instance-of v0, p1, Landroidx/window/extensions/embedding/EmbeddingRule;

    if-nez v0, :cond_a

    const/4 v0, 0x0

    return v0

    .line 55
    :cond_a
    move-object v0, p1

    check-cast v0, Landroidx/window/extensions/embedding/EmbeddingRule;

    .line 56
    .local v0, "otherRule":Landroidx/window/extensions/embedding/EmbeddingRule;
    iget-object v1, p0, Landroidx/window/extensions/embedding/EmbeddingRule;->mTag:Ljava/lang/String;

    iget-object v2, v0, Landroidx/window/extensions/embedding/EmbeddingRule;->mTag:Ljava/lang/String;

    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    return v1
.end method

.method public getTag()Ljava/lang/String;
    .registers 2
    .annotation runtime Landroidx/window/extensions/RequiresVendorApiLevel;
        level = 0x2
    .end annotation

    .line 48
    iget-object v0, p0, Landroidx/window/extensions/embedding/EmbeddingRule;->mTag:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 2

    .line 61
    iget-object v0, p0, Landroidx/window/extensions/embedding/EmbeddingRule;->mTag:Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result v0

    return v0
.end method
