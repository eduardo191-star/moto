.class public final Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$ContactsObserver;
.super Landroid/database/ContentObserver;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public final synthetic this$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;


# direct methods
.method public constructor <init>(Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;)V
    .registers 2

    .line 1
    iput-object p1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$ContactsObserver;->this$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;

    .line 2
    .line 3
    const/4 p1, 0x0

    .line 4
    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    .line 5
    .line 6
    .line 7
    return-void
.end method


# virtual methods
.method public final onChange(ZLjava/util/Collection;I)V
    .registers 4

    .line 1
    if-nez p1, :cond_12

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$ContactsObserver;->this$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;

    .line 4
    .line 5
    new-instance p1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda4;

    .line 6
    .line 7
    const/4 p2, 0x3

    .line 8
    invoke-direct {p1, p2}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda4;-><init>(I)V

    .line 9
    .line 10
    .line 11
    iput-object p0, p1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda4;->f$0:Ljava/lang/Object;

    .line 12
    .line 13
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p0, p1}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->executeOnSingleThreadedExecutor(Ljava/lang/Runnable;)V

    .line 17
    .line 18
    .line 19
    :cond_12
    return-void
.end method
