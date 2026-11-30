.class Landroidx/window/extensions/embedding/SplitController$FoldingFeatureListener;
.super Ljava/lang/Object;
.source "SplitController.java"

# interfaces
.implements Ljava/util/function/Consumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/window/extensions/embedding/SplitController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FoldingFeatureListener"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Consumer<",
        "Ljava/util/List<",
        "Landroidx/window/common/CommonFoldingFeature;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Landroidx/window/extensions/embedding/SplitController;


# direct methods
.method private constructor <init>(Landroidx/window/extensions/embedding/SplitController;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 239
    iput-object p1, p0, Landroidx/window/extensions/embedding/SplitController$FoldingFeatureListener;->this$0:Landroidx/window/extensions/embedding/SplitController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroidx/window/extensions/embedding/SplitController;Landroidx/window/extensions/embedding/SplitController$FoldingFeatureListener-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroidx/window/extensions/embedding/SplitController$FoldingFeatureListener;-><init>(Landroidx/window/extensions/embedding/SplitController;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic accept(Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 239
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Landroidx/window/extensions/embedding/SplitController$FoldingFeatureListener;->accept(Ljava/util/List;)V

    return-void
.end method

.method public accept(Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/window/common/CommonFoldingFeature;",
            ">;)V"
        }
    .end annotation

    .line 243
    .local p1, "foldingFeatures":Ljava/util/List;, "Ljava/util/List<Landroidx/window/common/CommonFoldingFeature;>;"
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController$FoldingFeatureListener;->this$0:Landroidx/window/extensions/embedding/SplitController;

    iget-object v0, v0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 244
    :try_start_5
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController$FoldingFeatureListener;->this$0:Landroidx/window/extensions/embedding/SplitController;

    iget-object v1, v1, Landroidx/window/extensions/embedding/SplitController;->mTransactionManager:Landroidx/window/extensions/embedding/TransactionManager;

    .line 245
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TransactionManager;->startNewTransaction()Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    move-result-object v1

    .line 246
    .local v1, "transactionRecord":Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->getTransaction()Landroid/window/WindowContainerTransaction;

    move-result-object v2

    .line 247
    .local v2, "wct":Landroid/window/WindowContainerTransaction;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_12
    iget-object v4, p0, Landroidx/window/extensions/embedding/SplitController$FoldingFeatureListener;->this$0:Landroidx/window/extensions/embedding/SplitController;

    iget-object v4, v4, Landroidx/window/extensions/embedding/SplitController;->mTaskContainers:Landroid/util/SparseArray;

    invoke-virtual {v4}, Landroid/util/SparseArray;->size()I

    move-result v4

    if-ge v3, v4, :cond_4a

    .line 248
    iget-object v4, p0, Landroidx/window/extensions/embedding/SplitController$FoldingFeatureListener;->this$0:Landroidx/window/extensions/embedding/SplitController;

    iget-object v4, v4, Landroidx/window/extensions/embedding/SplitController;->mTaskContainers:Landroid/util/SparseArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/window/extensions/embedding/TaskContainer;

    .line 249
    .local v4, "taskContainer":Landroidx/window/extensions/embedding/TaskContainer;
    invoke-virtual {v4}, Landroidx/window/extensions/embedding/TaskContainer;->isVisible()Z

    move-result v5

    if-nez v5, :cond_2d

    .line 250
    goto :goto_47

    .line 252
    :cond_2d
    invoke-virtual {v4}, Landroidx/window/extensions/embedding/TaskContainer;->getDisplayId()I

    move-result v5

    if-eqz v5, :cond_34

    .line 253
    goto :goto_47

    .line 256
    :cond_34
    invoke-virtual {v4}, Landroidx/window/extensions/embedding/TaskContainer;->isInMultiWindow()Z

    move-result v5

    if-eqz v5, :cond_3b

    .line 257
    goto :goto_47

    .line 259
    :cond_3b
    invoke-virtual {v4}, Landroidx/window/extensions/embedding/TaskContainer;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_42

    .line 260
    goto :goto_47

    .line 262
    :cond_42
    iget-object v5, p0, Landroidx/window/extensions/embedding/SplitController$FoldingFeatureListener;->this$0:Landroidx/window/extensions/embedding/SplitController;

    invoke-static {v5, v2, v4}, Landroidx/window/extensions/embedding/SplitController;->-$$Nest$mupdateContainersInTask(Landroidx/window/extensions/embedding/SplitController;Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskContainer;)V

    .line 247
    .end local v4    # "taskContainer":Landroidx/window/extensions/embedding/TaskContainer;
    :goto_47
    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    .line 266
    .end local v3    # "i":I
    :cond_4a
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->apply(Z)V

    .line 267
    .end local v1    # "transactionRecord":Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
    .end local v2    # "wct":Landroid/window/WindowContainerTransaction;
    monitor-exit v0

    .line 268
    return-void

    .line 267
    :catchall_50
    move-exception v1

    monitor-exit v0
    :try_end_52
    .catchall {:try_start_5 .. :try_end_52} :catchall_50

    throw v1
.end method
