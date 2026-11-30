.class public Lcom/mediatek/boostfwk/info/RenderInfo;
.super Ljava/lang/Object;
.source "RenderInfo.java"


# instance fields
.field blacklist knownDepNameList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field blacklist knownDepTidList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field blacklist renderName:Ljava/lang/String;

.field blacklist renderPid:I

.field blacklist renderTid:I


# direct methods
.method public constructor blacklist <init>()V
    .registers 2

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/boostfwk/info/RenderInfo;->knownDepNameList:Ljava/util/List;

    .line 50
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/boostfwk/info/RenderInfo;->knownDepTidList:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "obj"    # Ljava/lang/Object;

    .line 95
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    .line 96
    return v0

    .line 99
    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_31

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_12

    goto :goto_31

    .line 103
    :cond_12
    move-object v2, p1

    check-cast v2, Lcom/mediatek/boostfwk/info/RenderInfo;

    .line 104
    .local v2, "compare":Lcom/mediatek/boostfwk/info/RenderInfo;
    iget v3, v2, Lcom/mediatek/boostfwk/info/RenderInfo;->renderTid:I

    iget v4, p0, Lcom/mediatek/boostfwk/info/RenderInfo;->renderTid:I

    if-ne v3, v4, :cond_2f

    iget-object v3, p0, Lcom/mediatek/boostfwk/info/RenderInfo;->renderName:Ljava/lang/String;

    if-eqz v3, :cond_2a

    iget-object v3, p0, Lcom/mediatek/boostfwk/info/RenderInfo;->renderName:Ljava/lang/String;

    iget-object v4, v2, Lcom/mediatek/boostfwk/info/RenderInfo;->renderName:Ljava/lang/String;

    .line 105
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2f

    goto :goto_2e

    :cond_2a
    iget-object v3, v2, Lcom/mediatek/boostfwk/info/RenderInfo;->renderName:Ljava/lang/String;

    if-nez v3, :cond_2f

    :goto_2e
    goto :goto_30

    :cond_2f
    move v0, v1

    .line 104
    :goto_30
    return v0

    .line 100
    .end local v2    # "compare":Lcom/mediatek/boostfwk/info/RenderInfo;
    :cond_31
    :goto_31
    return v1
.end method

.method public blacklist getKnownDepNameStr()Ljava/lang/String;
    .registers 6

    .line 69
    const-string v0, ""

    .line 70
    .local v0, "result":Ljava/lang/String;
    iget-object v1, p0, Lcom/mediatek/boostfwk/info/RenderInfo;->knownDepNameList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_32

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 71
    .local v2, "name":Ljava/lang/String;
    if-eqz v2, :cond_31

    const-string v3, ""

    if-eq v2, v3, :cond_31

    .line 72
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 74
    .end local v2    # "name":Ljava/lang/String;
    :cond_31
    goto :goto_8

    .line 75
    :cond_32
    return-object v0
.end method

.method public blacklist getKnownDepSize()I
    .registers 2

    .line 79
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/RenderInfo;->knownDepNameList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public blacklist getKnownDepTidList()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 65
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/RenderInfo;->knownDepTidList:Ljava/util/List;

    return-object v0
.end method

.method public blacklist getRenderName()Ljava/lang/String;
    .registers 2

    .line 53
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/RenderInfo;->renderName:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getRenderPid()I
    .registers 2

    .line 61
    iget v0, p0, Lcom/mediatek/boostfwk/info/RenderInfo;->renderPid:I

    return v0
.end method

.method public blacklist getRenderTid()I
    .registers 2

    .line 57
    iget v0, p0, Lcom/mediatek/boostfwk/info/RenderInfo;->renderTid:I

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 4

    .line 110
    iget-object v0, p0, Lcom/mediatek/boostfwk/info/RenderInfo;->renderName:Ljava/lang/String;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/mediatek/boostfwk/info/RenderInfo;->renderName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    .line 111
    .local v0, "result":I
    :goto_c
    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/mediatek/boostfwk/info/RenderInfo;->renderTid:I

    add-int/2addr v1, v2

    .line 112
    .end local v0    # "result":I
    .local v1, "result":I
    return v1
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 6

    .line 84
    const-string v0, ""

    .line 85
    .local v0, "tids":Ljava/lang/String;
    iget-object v1, p0, Lcom/mediatek/boostfwk/info/RenderInfo;->knownDepTidList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v3, ","

    if-eqz v2, :cond_30

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 86
    .local v2, "tid":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 87
    .end local v2    # "tid":I
    goto :goto_8

    .line 88
    :cond_30
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "render["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/boostfwk/info/RenderInfo;->renderName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/boostfwk/info/RenderInfo;->renderTid:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/boostfwk/info/RenderInfo;->renderPid:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "] knownDepName["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 89
    invoke-virtual {p0}, Lcom/mediatek/boostfwk/info/RenderInfo;->getKnownDepNameStr()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "] knownDepTid["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 88
    return-object v1
.end method
