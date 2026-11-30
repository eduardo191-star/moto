.class public abstract Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap;
.super Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimapGwtSerializationDependencies;
.source "LinkedHashMultimap.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;,
        Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;,
        Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSet;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimapGwtSerializationDependencies<",
        "TK;TV;>;"
    }
.end annotation


# static fields
.field static final VALUE_SET_LOAD_FACTOR:D = 1.0

.field private static final serialVersionUID:J = 0x1L


# direct methods
.method static synthetic access$200(Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;)V
    .registers 2

    .line 84
    invoke-static {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap;->succeedsInValueSet(Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;)V

    return-void
.end method

.method static synthetic access$300(Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap;)Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;
    .registers 1

    const/4 p0, 0x0

    .line 84
    throw p0
.end method

.method static synthetic access$400(Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;)V
    .registers 2

    .line 84
    invoke-static {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap;->succeedsInMultimap(Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;)V

    return-void
.end method

.method static synthetic access$500(Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;)V
    .registers 1

    .line 84
    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap;->deleteFromValueSet(Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;)V

    return-void
.end method

.method static synthetic access$600(Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;)V
    .registers 1

    .line 84
    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap;->deleteFromMultimap(Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;)V

    return-void
.end method

.method private static deleteFromMultimap(Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;)V
    .registers 2

    .line 152
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;->getPredecessorInMultimap()Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;->getSuccessorInMultimap()Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap;->succeedsInMultimap(Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;)V

    return-void
.end method

.method private static deleteFromValueSet(Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;)V
    .registers 2

    .line 147
    invoke-interface {p0}, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;->getPredecessorInValueSet()Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;

    move-result-object v0

    invoke-interface {p0}, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;->getSuccessorInValueSet()Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap;->succeedsInValueSet(Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;)V

    return-void
.end method

.method private static succeedsInMultimap(Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;)V
    .registers 2

    .line 141
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;->setSuccessorInMultimap(Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;)V

    .line 142
    invoke-virtual {p1, p0}, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;->setPredecessorInMultimap(Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueEntry;)V

    return-void
.end method

.method private static succeedsInValueSet(Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;)V
    .registers 2

    .line 135
    invoke-interface {p0, p1}, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;->setSuccessorInValueSet(Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;)V

    .line 136
    invoke-interface {p1, p0}, Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;->setPredecessorInValueSet(Lcom/android/server/deviceconfig/internal/common/collect/LinkedHashMultimap$ValueSetLink;)V

    return-void
.end method
