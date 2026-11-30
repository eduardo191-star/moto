.class public final synthetic Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/util/function/BiFunction;


# instance fields
.field public synthetic f$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;

.field public synthetic f$1:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

.field public synthetic f$2:J


# virtual methods
.method public final apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda2;->f$1:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 4
    .line 5
    iget-wide v2, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda2;->f$2:J

    .line 6
    .line 7
    check-cast p1, Ljava/lang/Void;

    .line 8
    .line 9
    check-cast p2, Ljava/lang/Throwable;

    .line 10
    .line 11
    if-eqz p2, :cond_34

    .line 12
    .line 13
    const-string p0, "ContactsIndexerUserInst"

    .line 14
    .line 15
    const-string p1, "Failed to perform full update"

    .line 16
    .line 17
    invoke-static {p0, p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 18
    .line 19
    .line 20
    iget-object p0, v1, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mUpdateStatuses:Ljava/util/Set;

    .line 21
    .line 22
    check-cast p0, Landroid/util/ArraySet;

    .line 23
    .line 24
    invoke-virtual {p0}, Landroid/util/ArraySet;->isEmpty()Z

    .line 25
    .line 26
    .line 27
    move-result p0

    .line 28
    if-eqz p0, :cond_34

    .line 29
    .line 30
    iget-object p0, v1, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mDeleteStatuses:Ljava/util/Set;

    .line 31
    .line 32
    check-cast p0, Landroid/util/ArraySet;

    .line 33
    .line 34
    invoke-virtual {p0}, Landroid/util/ArraySet;->isEmpty()Z

    .line 35
    .line 36
    .line 37
    move-result p0

    .line 38
    if-eqz p0, :cond_34

    .line 39
    .line 40
    iget-object p0, v1, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mUpdateStatuses:Ljava/util/Set;

    .line 41
    .line 42
    const/16 p1, 0x27d8

    .line 43
    .line 44
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 45
    .line 46
    .line 47
    move-result-object p1

    .line 48
    check-cast p0, Landroid/util/ArraySet;

    .line 49
    .line 50
    invoke-virtual {p0, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 51
    .line 52
    .line 53
    :cond_34
    iget-object p0, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mSettings:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;

    .line 54
    .line 55
    iput-wide v2, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->mLastFullUpdateTimestampMillis:J

    .line 56
    .line 57
    iput-wide v2, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->mLastContactUpdateTimestampMillis:J

    .line 58
    .line 59
    iput-wide v2, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->mLastContactDeleteTimestampMillis:J

    .line 60
    .line 61
    invoke-virtual {v0}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->persistSettings()V

    .line 62
    .line 63
    .line 64
    invoke-virtual {v0, v1}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->logStats(Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;)V

    .line 65
    .line 66
    .line 67
    const/4 p0, 0x0

    .line 68
    return-object p0
.end method
