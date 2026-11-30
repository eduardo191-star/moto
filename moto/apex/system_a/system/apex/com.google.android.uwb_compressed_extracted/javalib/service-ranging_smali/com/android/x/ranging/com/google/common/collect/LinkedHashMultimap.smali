.class public abstract Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap;
.super Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimapGwtSerializationDependencies;
.source "LinkedHashMultimap.java"


# static fields
.field static final VALUE_SET_LOAD_FACTOR:D = 1.0

.field private static final serialVersionUID:J = 0x1L


# direct methods
.method static synthetic access$200(Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueSetLink;Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueSetLink;)V
    .registers 2

    .line 84
    invoke-static {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap;->succeedsInValueSet(Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueSetLink;Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueSetLink;)V

    return-void
.end method

.method static synthetic access$300(Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap;)Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueEntry;
    .registers 1

    const/4 p0, 0x0

    .line 84
    throw p0
.end method

.method static synthetic access$400(Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueEntry;Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueEntry;)V
    .registers 2

    .line 84
    invoke-static {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap;->succeedsInMultimap(Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueEntry;Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueEntry;)V

    return-void
.end method

.method static synthetic access$500(Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueSetLink;)V
    .registers 1

    .line 84
    invoke-static {p0}, Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap;->deleteFromValueSet(Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueSetLink;)V

    return-void
.end method

.method static synthetic access$600(Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueEntry;)V
    .registers 1

    .line 84
    invoke-static {p0}, Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap;->deleteFromMultimap(Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueEntry;)V

    return-void
.end method

.method private static deleteFromMultimap(Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueEntry;)V
    .registers 2

    .line 152
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueEntry;->getPredecessorInMultimap()Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueEntry;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueEntry;->getSuccessorInMultimap()Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueEntry;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap;->succeedsInMultimap(Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueEntry;Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueEntry;)V

    return-void
.end method

.method private static deleteFromValueSet(Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueSetLink;)V
    .registers 2

    .line 147
    invoke-interface {p0}, Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueSetLink;->getPredecessorInValueSet()Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueSetLink;

    move-result-object v0

    invoke-interface {p0}, Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueSetLink;->getSuccessorInValueSet()Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueSetLink;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap;->succeedsInValueSet(Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueSetLink;Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueSetLink;)V

    return-void
.end method

.method private static succeedsInMultimap(Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueEntry;Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueEntry;)V
    .registers 2

    .line 141
    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueEntry;->setSuccessorInMultimap(Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueEntry;)V

    .line 142
    invoke-virtual {p1, p0}, Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueEntry;->setPredecessorInMultimap(Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueEntry;)V

    return-void
.end method

.method private static succeedsInValueSet(Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueSetLink;Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueSetLink;)V
    .registers 2

    .line 135
    invoke-interface {p0, p1}, Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueSetLink;->setSuccessorInValueSet(Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueSetLink;)V

    .line 136
    invoke-interface {p1, p0}, Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueSetLink;->setPredecessorInValueSet(Lcom/android/x/ranging/com/google/common/collect/LinkedHashMultimap$ValueSetLink;)V

    return-void
.end method
