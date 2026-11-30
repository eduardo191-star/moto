.class final Lcom/motorola/android/server/checkin/CheckinProvider$AllowedList;
.super Ljava/lang/Object;
.source "CheckinProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/android/server/checkin/CheckinProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "AllowedList"
.end annotation


# instance fields
.field private blacklist _isExclusive:Z

.field private final blacklist _string:Ljava/lang/String;

.field private volatile blacklist _values:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor blacklist <init>(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 313
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 314
    invoke-interface {p1}, Ljava/util/List;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/android/server/checkin/CheckinProvider$AllowedList;->_string:Ljava/lang/String;

    .line 318
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/motorola/android/server/checkin/CheckinProvider$AllowedList;->_values:Ljava/util/Set;

    .line 319
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_39

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 321
    .local v1, "s":Ljava/lang/String;
    const-string v2, "-"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    iput-boolean v2, p0, Lcom/motorola/android/server/checkin/CheckinProvider$AllowedList;->_isExclusive:Z

    .line 322
    iget-object v2, p0, Lcom/motorola/android/server/checkin/CheckinProvider$AllowedList;->_values:Ljava/util/Set;

    iget-boolean v3, p0, Lcom/motorola/android/server/checkin/CheckinProvider$AllowedList;->_isExclusive:Z

    if-eqz v3, :cond_34

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_35

    :cond_34
    move-object v3, v1

    :goto_35
    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 323
    .end local v1    # "s":Ljava/lang/String;
    goto :goto_14

    .line 324
    :cond_39
    return-void
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 4
    .param p1, "o"    # Ljava/lang/Object;

    .line 346
    instance-of v0, p1, Lcom/motorola/android/server/checkin/CheckinProvider$AllowedList;

    if-eqz v0, :cond_13

    move-object v0, p1

    check-cast v0, Lcom/motorola/android/server/checkin/CheckinProvider$AllowedList;

    iget-object v0, v0, Lcom/motorola/android/server/checkin/CheckinProvider$AllowedList;->_string:Ljava/lang/String;

    iget-object v1, p0, Lcom/motorola/android/server/checkin/CheckinProvider$AllowedList;->_string:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    const/4 v0, 0x1

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    :goto_14
    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 2

    .line 341
    iget-object v0, p0, Lcom/motorola/android/server/checkin/CheckinProvider$AllowedList;->_string:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public blacklist isAllowed(Ljava/lang/String;)Z
    .registers 4
    .param p1, "event"    # Ljava/lang/String;

    .line 336
    iget-object v0, p0, Lcom/motorola/android/server/checkin/CheckinProvider$AllowedList;->_values:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    iget-boolean v1, p0, Lcom/motorola/android/server/checkin/CheckinProvider$AllowedList;->_isExclusive:Z

    xor-int/2addr v0, v1

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 351
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 352
    .local v0, "result":Ljava/lang/StringBuilder;
    iget-object v1, p0, Lcom/motorola/android/server/checkin/CheckinProvider$AllowedList;->_string:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 353
    const-string v1, "==>isExclusive="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 354
    iget-boolean v1, p0, Lcom/motorola/android/server/checkin/CheckinProvider$AllowedList;->_isExclusive:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 355
    const-string v1, " values="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 356
    iget-object v1, p0, Lcom/motorola/android/server/checkin/CheckinProvider$AllowedList;->_values:Ljava/util/Set;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 358
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public blacklist values()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 327
    iget-object v0, p0, Lcom/motorola/android/server/checkin/CheckinProvider$AllowedList;->_values:Ljava/util/Set;

    return-object v0
.end method
