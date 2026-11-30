.class Landroidx/window/extensions/embedding/TransactionManager;
.super Ljava/lang/Object;
.source "TransactionManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
    }
.end annotation


# instance fields
.field private mCurrentTransaction:Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

.field private final mOrganizer:Landroid/window/TaskFragmentOrganizer;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCurrentTransaction(Landroidx/window/extensions/embedding/TransactionManager;)Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
    .registers 1

    iget-object p0, p0, Landroidx/window/extensions/embedding/TransactionManager;->mCurrentTransaction:Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmOrganizer(Landroidx/window/extensions/embedding/TransactionManager;)Landroid/window/TaskFragmentOrganizer;
    .registers 1

    iget-object p0, p0, Landroidx/window/extensions/embedding/TransactionManager;->mOrganizer:Landroid/window/TaskFragmentOrganizer;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmCurrentTransaction(Landroidx/window/extensions/embedding/TransactionManager;Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;)V
    .registers 2

    iput-object p1, p0, Landroidx/window/extensions/embedding/TransactionManager;->mCurrentTransaction:Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    return-void
.end method

.method constructor <init>(Landroid/window/TaskFragmentOrganizer;)V
    .registers 2
    .param p1, "organizer"    # Landroid/window/TaskFragmentOrganizer;

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    iput-object p1, p0, Landroidx/window/extensions/embedding/TransactionManager;->mOrganizer:Landroid/window/TaskFragmentOrganizer;

    .line 61
    return-void
.end method


# virtual methods
.method getCurrentTransactionRecord()Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
    .registers 3

    .line 95
    iget-object v0, p0, Landroidx/window/extensions/embedding/TransactionManager;->mCurrentTransaction:Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    if-eqz v0, :cond_7

    .line 99
    iget-object v0, p0, Landroidx/window/extensions/embedding/TransactionManager;->mCurrentTransaction:Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    return-object v0

    .line 96
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "startNewTransaction() is not invoked before calling getCurrentTransactionRecord()."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method startNewTransaction()Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
    .registers 2

    .line 65
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroidx/window/extensions/embedding/TransactionManager;->startNewTransaction(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    move-result-object v0

    return-object v0
.end method

.method startNewTransaction(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
    .registers 6
    .param p1, "taskFragmentTransactionToken"    # Landroid/os/IBinder;

    .line 79
    iget-object v0, p0, Landroidx/window/extensions/embedding/TransactionManager;->mCurrentTransaction:Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    if-nez v0, :cond_e

    .line 86
    new-instance v0, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    invoke-direct {v0, p0, p1}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;-><init>(Landroidx/window/extensions/embedding/TransactionManager;Landroid/os/IBinder;)V

    iput-object v0, p0, Landroidx/window/extensions/embedding/TransactionManager;->mCurrentTransaction:Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    .line 87
    iget-object v0, p0, Landroidx/window/extensions/embedding/TransactionManager;->mCurrentTransaction:Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    return-object v0

    .line 80
    :cond_e
    iget-object v0, p0, Landroidx/window/extensions/embedding/TransactionManager;->mCurrentTransaction:Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    .line 81
    .local v0, "lastTransaction":Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
    const/4 v1, 0x0

    iput-object v1, p0, Landroidx/window/extensions/embedding/TransactionManager;->mCurrentTransaction:Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    .line 82
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "The previous transaction:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " has not been applied or aborted."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
