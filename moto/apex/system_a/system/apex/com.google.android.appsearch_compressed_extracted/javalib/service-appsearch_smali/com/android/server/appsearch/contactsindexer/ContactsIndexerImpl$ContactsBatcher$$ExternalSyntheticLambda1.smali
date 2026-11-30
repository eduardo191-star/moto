.class public final synthetic Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;

.field public synthetic f$1:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda1;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda1;->$r8$classId:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_2e

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;

    .line 7
    .line 8
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda1;->f$1:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 9
    .line 10
    check-cast p1, Ljava/lang/Void;

    .line 11
    .line 12
    iget-object p1, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->mPendingIndexContacts:Ljava/util/List;

    .line 13
    .line 14
    check-cast p1, Ljava/util/ArrayList;

    .line 15
    .line 16
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 17
    .line 18
    .line 19
    move-result p1

    .line 20
    const/16 v1, 0x32

    .line 21
    .line 22
    if-lt p1, v1, :cond_1c

    .line 23
    .line 24
    invoke-virtual {v0, p0}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->flushPendingIndexAsync(Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;)Ljava/util/concurrent/CompletableFuture;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    goto :goto_21

    .line 29
    :cond_1c
    const/4 p0, 0x0

    .line 30
    invoke-static {p0}, Ljava/util/concurrent/CompletableFuture;->completedFuture(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    :goto_21
    return-object p0

    .line 35
    :pswitch_22
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;

    .line 36
    .line 37
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher$$ExternalSyntheticLambda1;->f$1:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 38
    .line 39
    check-cast p1, Ljava/lang/Void;

    .line 40
    .line 41
    invoke-virtual {v0, p0}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->flushPendingIndexAsync(Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;)Ljava/util/concurrent/CompletableFuture;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    return-object p0

    .line 46
    nop

    .line 47
    :pswitch_data_2e
    .packed-switch 0x0
        :pswitch_22
    .end packed-switch
.end method
