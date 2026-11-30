.class Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
.super Ljava/lang/Object;
.source "TransactionManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/extensions/embedding/TransactionManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "TransactionRecord"
.end annotation


# instance fields
.field private mOriginType:I

.field private final mTaskFragmentTransactionToken:Landroid/os/IBinder;

.field private final mTransaction:Landroid/window/WindowContainerTransaction;

.field final synthetic this$0:Landroidx/window/extensions/embedding/TransactionManager;


# direct methods
.method constructor <init>(Landroidx/window/extensions/embedding/TransactionManager;Landroid/os/IBinder;)V
    .registers 4
    .param p1, "this$0"    # Landroidx/window/extensions/embedding/TransactionManager;
    .param p2, "taskFragmentTransactionToken"    # Landroid/os/IBinder;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 130
    iput-object p1, p0, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->this$0:Landroidx/window/extensions/embedding/TransactionManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 109
    new-instance v0, Landroid/window/WindowContainerTransaction;

    invoke-direct {v0}, Landroid/window/WindowContainerTransaction;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->mTransaction:Landroid/window/WindowContainerTransaction;

    .line 127
    const/4 v0, 0x0

    iput v0, p0, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->mOriginType:I

    .line 131
    iput-object p2, p0, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->mTaskFragmentTransactionToken:Landroid/os/IBinder;

    .line 132
    return-void
.end method

.method private dispose()V
    .registers 3

    .line 182
    iget-object v0, p0, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->this$0:Landroidx/window/extensions/embedding/TransactionManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroidx/window/extensions/embedding/TransactionManager;->-$$Nest$fputmCurrentTransaction(Landroidx/window/extensions/embedding/TransactionManager;Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;)V

    .line 183
    return-void
.end method

.method private ensureCurrentTransaction()V
    .registers 3

    .line 186
    iget-object v0, p0, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->this$0:Landroidx/window/extensions/embedding/TransactionManager;

    invoke-static {v0}, Landroidx/window/extensions/embedding/TransactionManager;->-$$Nest$fgetmCurrentTransaction(Landroidx/window/extensions/embedding/TransactionManager;)Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    move-result-object v0

    if-ne v0, p0, :cond_9

    .line 190
    return-void

    .line 187
    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "This transaction has already been apply() or abort()."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method abort()V
    .registers 1

    .line 177
    invoke-direct {p0}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->ensureCurrentTransaction()V

    .line 178
    invoke-direct {p0}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->dispose()V

    .line 179
    return-void
.end method

.method apply(Z)V
    .registers 6
    .param p1, "shouldApplyIndependently"    # Z

    .line 163
    invoke-direct {p0}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->ensureCurrentTransaction()V

    .line 164
    iget-object v0, p0, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->mTaskFragmentTransactionToken:Landroid/os/IBinder;

    if-eqz v0, :cond_19

    .line 166
    iget-object v0, p0, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->this$0:Landroidx/window/extensions/embedding/TransactionManager;

    invoke-static {v0}, Landroidx/window/extensions/embedding/TransactionManager;->-$$Nest$fgetmOrganizer(Landroidx/window/extensions/embedding/TransactionManager;)Landroid/window/TaskFragmentOrganizer;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->mTaskFragmentTransactionToken:Landroid/os/IBinder;

    iget-object v2, p0, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->mTransaction:Landroid/window/WindowContainerTransaction;

    .line 167
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->getTransactionTransitionType()I

    move-result v3

    .line 166
    invoke-virtual {v0, v1, v2, v3, p1}, Landroid/window/TaskFragmentOrganizer;->onTransactionHandled(Landroid/os/IBinder;Landroid/window/WindowContainerTransaction;IZ)V

    goto :goto_28

    .line 169
    :cond_19
    iget-object v0, p0, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->this$0:Landroidx/window/extensions/embedding/TransactionManager;

    invoke-static {v0}, Landroidx/window/extensions/embedding/TransactionManager;->-$$Nest$fgetmOrganizer(Landroidx/window/extensions/embedding/TransactionManager;)Landroid/window/TaskFragmentOrganizer;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->mTransaction:Landroid/window/WindowContainerTransaction;

    invoke-virtual {p0}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->getTransactionTransitionType()I

    move-result v2

    invoke-virtual {v0, v1, v2, p1}, Landroid/window/TaskFragmentOrganizer;->applyTransaction(Landroid/window/WindowContainerTransaction;IZ)V

    .line 172
    :goto_28
    invoke-direct {p0}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->dispose()V

    .line 173
    return-void
.end method

.method getTransaction()Landroid/window/WindowContainerTransaction;
    .registers 2

    .line 136
    invoke-direct {p0}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->ensureCurrentTransaction()V

    .line 137
    iget-object v0, p0, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->mTransaction:Landroid/window/WindowContainerTransaction;

    return-object v0
.end method

.method getTransactionTransitionType()I
    .registers 2

    .line 200
    iget v0, p0, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->mOriginType:I

    if-eqz v0, :cond_7

    .line 201
    iget v0, p0, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->mOriginType:I

    goto :goto_8

    .line 202
    :cond_7
    const/4 v0, 0x6

    .line 200
    :goto_8
    return v0
.end method

.method setOriginType(I)V
    .registers 3
    .param p1, "type"    # I

    .line 145
    invoke-direct {p0}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->ensureCurrentTransaction()V

    .line 146
    iget v0, p0, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->mOriginType:I

    if-eqz v0, :cond_8

    .line 148
    return-void

    .line 150
    :cond_8
    iput p1, p0, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->mOriginType:I

    .line 151
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 208
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "{token="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->mTaskFragmentTransactionToken:Landroid/os/IBinder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 210
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->getTransactionTransitionType()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", transaction="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->mTransaction:Landroid/window/WindowContainerTransaction;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 208
    return-object v0
.end method
