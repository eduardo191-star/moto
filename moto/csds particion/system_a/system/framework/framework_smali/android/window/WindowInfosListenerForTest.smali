.class public Landroid/window/WindowInfosListenerForTest;
.super Ljava/lang/Object;
.source "WindowInfosListenerForTest.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/window/WindowInfosListenerForTest$WindowInfo;
    }
.end annotation


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "WindowInfosListenerForTest"


# instance fields
.field private blacklist mListeners:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/util/function/Consumer<",
            "Ljava/util/List<",
            "Landroid/window/WindowInfosListenerForTest$WindowInfo;",
            ">;>;",
            "Landroid/window/WindowInfosListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$smbuildWindowInfos([Landroid/view/InputWindowHandle;[Landroid/window/WindowInfosListener$DisplayInfo;)Ljava/util/List;
    .registers 2

    invoke-static {p0, p1}, Landroid/window/WindowInfosListenerForTest;->buildWindowInfos([Landroid/view/InputWindowHandle;[Landroid/window/WindowInfosListener$DisplayInfo;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public constructor blacklist <init>()V
    .registers 2

    .line 157
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 158
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/window/WindowInfosListenerForTest;->mListeners:Landroid/util/ArrayMap;

    .line 159
    return-void
.end method

.method private static blacklist buildWindowInfos([Landroid/view/InputWindowHandle;[Landroid/window/WindowInfosListener$DisplayInfo;)Ljava/util/List;
    .registers 20
    .param p0, "windowHandles"    # [Landroid/view/InputWindowHandle;
    .param p1, "displayInfos"    # [Landroid/window/WindowInfosListener$DisplayInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Landroid/view/InputWindowHandle;",
            "[",
            "Landroid/window/WindowInfosListener$DisplayInfo;",
            ")",
            "Ljava/util/List<",
            "Landroid/window/WindowInfosListenerForTest$WindowInfo;",
            ">;"
        }
    .end annotation

    .line 206
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Ljava/util/ArrayList;

    array-length v3, v0

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 208
    .local v2, "windowInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/window/WindowInfosListenerForTest$WindowInfo;>;"
    new-instance v3, Landroid/util/SparseArray;

    array-length v4, v1

    invoke-direct {v3, v4}, Landroid/util/SparseArray;-><init>(I)V

    .line 209
    .local v3, "displayInfoById":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/window/WindowInfosListener$DisplayInfo;>;"
    array-length v4, v1

    const/4 v5, 0x0

    move v6, v5

    :goto_13
    if-ge v6, v4, :cond_1f

    aget-object v7, v1, v6

    .line 210
    .local v7, "displayInfo":Landroid/window/WindowInfosListener$DisplayInfo;
    iget v8, v7, Landroid/window/WindowInfosListener$DisplayInfo;->mDisplayId:I

    invoke-virtual {v3, v8, v7}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 209
    .end local v7    # "displayInfo":Landroid/window/WindowInfosListener$DisplayInfo;
    add-int/lit8 v6, v6, 0x1

    goto :goto_13

    .line 213
    :cond_1f
    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4}, Landroid/graphics/RectF;-><init>()V

    .line 214
    .local v4, "tmp":Landroid/graphics/RectF;
    array-length v6, v0

    :goto_25
    if-ge v5, v6, :cond_67

    aget-object v7, v0, v5

    .line 215
    .local v7, "handle":Landroid/view/InputWindowHandle;
    new-instance v8, Landroid/graphics/Rect;

    iget-object v9, v7, Landroid/view/InputWindowHandle;->frame:Landroid/graphics/Rect;

    invoke-direct {v8, v9}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 218
    .local v8, "bounds":Landroid/graphics/Rect;
    iget v9, v7, Landroid/view/InputWindowHandle;->displayId:I

    invoke-virtual {v3, v9}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/window/WindowInfosListener$DisplayInfo;

    .line 219
    .local v9, "display":Landroid/window/WindowInfosListener$DisplayInfo;
    if-eqz v9, :cond_45

    .line 220
    invoke-virtual {v4, v8}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 221
    iget-object v10, v9, Landroid/window/WindowInfosListener$DisplayInfo;->mTransform:Landroid/graphics/Matrix;

    invoke-virtual {v10, v4}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 222
    invoke-virtual {v4, v8}, Landroid/graphics/RectF;->round(Landroid/graphics/Rect;)V

    .line 225
    :cond_45
    new-instance v15, Landroid/window/WindowInfosListenerForTest$WindowInfo;

    invoke-virtual {v7}, Landroid/view/InputWindowHandle;->getWindowToken()Landroid/os/IBinder;

    move-result-object v11

    iget-object v12, v7, Landroid/view/InputWindowHandle;->name:Ljava/lang/String;

    iget v13, v7, Landroid/view/InputWindowHandle;->displayId:I

    iget v14, v7, Landroid/view/InputWindowHandle;->inputConfig:I

    iget-object v10, v7, Landroid/view/InputWindowHandle;->transform:Landroid/graphics/Matrix;

    move-object/from16 v16, v10

    move-object v10, v15

    move/from16 v17, v14

    move-object v14, v8

    move-object v0, v15

    move/from16 v15, v17

    invoke-direct/range {v10 .. v16}, Landroid/window/WindowInfosListenerForTest$WindowInfo;-><init>(Landroid/os/IBinder;Ljava/lang/String;ILandroid/graphics/Rect;ILandroid/graphics/Matrix;)V

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 214
    .end local v7    # "handle":Landroid/view/InputWindowHandle;
    .end local v8    # "bounds":Landroid/graphics/Rect;
    .end local v9    # "display":Landroid/window/WindowInfosListener$DisplayInfo;
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v0, p0

    goto :goto_25

    .line 228
    :cond_67
    return-object v2
.end method


# virtual methods
.method public blacklist addWindowInfosListener(Ljava/util/function/Consumer;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/util/List<",
            "Landroid/window/WindowInfosListenerForTest$WindowInfo;",
            ">;>;)V"
        }
    .end annotation

    .line 171
    .local p1, "consumer":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/util/List<Landroid/window/WindowInfosListenerForTest$WindowInfo;>;>;"
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 172
    .local v0, "calledWithInitialState":Ljava/util/concurrent/CountDownLatch;
    new-instance v1, Landroid/window/WindowInfosListenerForTest$1;

    invoke-direct {v1, p0, v0, p1}, Landroid/window/WindowInfosListenerForTest$1;-><init>(Landroid/window/WindowInfosListenerForTest;Ljava/util/concurrent/CountDownLatch;Ljava/util/function/Consumer;)V

    .line 186
    .local v1, "listener":Landroid/window/WindowInfosListenerForTest$1;
    iget-object v2, p0, Landroid/window/WindowInfosListenerForTest;->mListeners:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 187
    nop

    .line 188
    invoke-virtual {v1}, Landroid/window/WindowInfosListenerForTest$1;->register()Landroid/util/Pair;

    move-result-object v2

    .line 189
    .local v2, "initialState":Landroid/util/Pair;, "Landroid/util/Pair<[Landroid/view/InputWindowHandle;[Landroid/window/WindowInfosListener$DisplayInfo;>;"
    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, [Landroid/view/InputWindowHandle;

    iget-object v4, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, [Landroid/window/WindowInfosListener$DisplayInfo;

    invoke-static {v3, v4}, Landroid/window/WindowInfosListenerForTest;->buildWindowInfos([Landroid/view/InputWindowHandle;[Landroid/window/WindowInfosListener$DisplayInfo;)Ljava/util/List;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 190
    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 191
    return-void
.end method

.method public blacklist removeWindowInfosListener(Ljava/util/function/Consumer;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/util/List<",
            "Landroid/window/WindowInfosListenerForTest$WindowInfo;",
            ">;>;)V"
        }
    .end annotation

    .line 197
    .local p1, "consumer":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/util/List<Landroid/window/WindowInfosListenerForTest$WindowInfo;>;>;"
    iget-object v0, p0, Landroid/window/WindowInfosListenerForTest;->mListeners:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/window/WindowInfosListener;

    .line 198
    .local v0, "listener":Landroid/window/WindowInfosListener;
    if-nez v0, :cond_b

    .line 199
    return-void

    .line 201
    :cond_b
    invoke-virtual {v0}, Landroid/window/WindowInfosListener;->unregister()V

    .line 202
    return-void
.end method
