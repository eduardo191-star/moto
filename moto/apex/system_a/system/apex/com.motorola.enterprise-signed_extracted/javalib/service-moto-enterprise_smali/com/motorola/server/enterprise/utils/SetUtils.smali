.class public abstract Lcom/motorola/server/enterprise/utils/SetUtils;
.super Ljava/lang/Object;
.source "SetUtils.java"


# direct methods
.method public static difference(Ljava/util/Set;Ljava/util/Set;)Ljava/util/Set;
    .registers 3

    .line 27
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0, p0}, Ljava/util/TreeSet;-><init>(Ljava/util/Collection;)V

    .line 28
    invoke-interface {v0, p1}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    return-object v0
.end method
