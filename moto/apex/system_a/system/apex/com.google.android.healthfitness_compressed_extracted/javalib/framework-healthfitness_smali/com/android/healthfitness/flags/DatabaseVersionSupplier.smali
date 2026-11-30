.class public final Lcom/android/healthfitness/flags/DatabaseVersionSupplier;
.super Ljava/lang/Object;
.source "DatabaseVersionSupplier.java"


# instance fields
.field private final blacklist mDbVersionToDbFlagMap:Ljava/util/SortedMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/SortedMap<",
            "Ljava/lang/Integer;",
            "Ljava/util/function/BooleanSupplier;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mLastRolledOutVersion:I


# direct methods
.method public constructor blacklist <init>(ILjava/util/SortedMap;)V
    .registers 3
    .param p1, "lastRolledOutVersion"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/SortedMap<",
            "Ljava/lang/Integer;",
            "Ljava/util/function/BooleanSupplier;",
            ">;)V"
        }
    .end annotation

    .line 30
    .local p2, "dbVersionToDbFlagMap":Ljava/util/SortedMap;, "Ljava/util/SortedMap<Ljava/lang/Integer;Ljava/util/function/BooleanSupplier;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput p1, p0, Lcom/android/healthfitness/flags/DatabaseVersionSupplier;->mLastRolledOutVersion:I

    .line 32
    iput-object p2, p0, Lcom/android/healthfitness/flags/DatabaseVersionSupplier;->mDbVersionToDbFlagMap:Ljava/util/SortedMap;

    .line 33
    return-void
.end method


# virtual methods
.method public blacklist get()I
    .registers 5

    .line 37
    iget v0, p0, Lcom/android/healthfitness/flags/DatabaseVersionSupplier;->mLastRolledOutVersion:I

    .line 38
    .local v0, "dbVersion":I
    iget-object v1, p0, Lcom/android/healthfitness/flags/DatabaseVersionSupplier;->mDbVersionToDbFlagMap:Ljava/util/SortedMap;

    invoke-interface {v1}, Ljava/util/SortedMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_30

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 39
    .local v2, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Ljava/util/function/BooleanSupplier;>;"
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/function/BooleanSupplier;

    invoke-interface {v3}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result v3

    if-nez v3, :cond_25

    .line 40
    goto :goto_30

    .line 42
    :cond_25
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 43
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/Integer;Ljava/util/function/BooleanSupplier;>;"
    goto :goto_c

    .line 44
    :cond_30
    :goto_30
    return v0
.end method
