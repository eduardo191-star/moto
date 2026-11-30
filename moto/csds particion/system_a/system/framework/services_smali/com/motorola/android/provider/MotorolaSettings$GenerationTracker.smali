.class final Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;
.super Ljava/lang/Object;
.source "MotorolaSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/android/provider/MotorolaSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "GenerationTracker"
.end annotation


# instance fields
.field private final mArray:Landroid/util/MemoryIntArray;

.field private mCurrentGeneration:I

.field private final mErrorHandler:Ljava/lang/Runnable;

.field private final mIndex:I


# direct methods
.method public constructor <init>(Landroid/util/MemoryIntArray;IILjava/lang/Runnable;)V
    .registers 5
    .param p1, "array"    # Landroid/util/MemoryIntArray;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "index"    # I
    .param p3, "generation"    # I
    .param p4, "errorHandler"    # Ljava/lang/Runnable;

    .line 268
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 269
    iput-object p1, p0, Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;->mArray:Landroid/util/MemoryIntArray;

    .line 270
    iput p2, p0, Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;->mIndex:I

    .line 271
    iput-object p4, p0, Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;->mErrorHandler:Ljava/lang/Runnable;

    .line 272
    iput p3, p0, Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;->mCurrentGeneration:I

    .line 273
    return-void
.end method

.method private readCurrentGeneration()I
    .registers 4

    .line 292
    :try_start_0
    iget-object v0, p0, Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;->mArray:Landroid/util/MemoryIntArray;

    iget v1, p0, Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;->mIndex:I

    invoke-virtual {v0, v1}, Landroid/util/MemoryIntArray;->get(I)I

    move-result v0
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_8} :catch_9

    return v0

    .line 293
    :catch_9
    move-exception v0

    .line 294
    .local v0, "e":Ljava/io/IOException;
    const-string v1, "MotorolaSettings"

    const-string v2, "Error getting current generation"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 295
    iget-object v1, p0, Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;->mErrorHandler:Ljava/lang/Runnable;

    if-eqz v1, :cond_1a

    .line 296
    iget-object v1, p0, Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;->mErrorHandler:Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 299
    .end local v0    # "e":Ljava/io/IOException;
    :cond_1a
    const/4 v0, -0x1

    return v0
.end method


# virtual methods
.method public destroy()V
    .registers 4

    .line 304
    :try_start_0
    iget-object v0, p0, Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;->mArray:Landroid/util/MemoryIntArray;

    invoke-virtual {v0}, Landroid/util/MemoryIntArray;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_5} :catch_6

    .line 310
    goto :goto_17

    .line 305
    :catch_6
    move-exception v0

    .line 306
    .local v0, "e":Ljava/io/IOException;
    const-string v1, "MotorolaSettings"

    const-string v2, "Error closing backing array"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 307
    iget-object v1, p0, Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;->mErrorHandler:Ljava/lang/Runnable;

    if-eqz v1, :cond_17

    .line 308
    iget-object v1, p0, Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;->mErrorHandler:Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 311
    .end local v0    # "e":Ljava/io/IOException;
    :cond_17
    :goto_17
    return-void
.end method

.method public getCurrentGeneration()I
    .registers 2

    .line 287
    iget v0, p0, Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;->mCurrentGeneration:I

    return v0
.end method

.method public isGenerationChanged()Z
    .registers 3

    .line 276
    invoke-direct {p0}, Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;->readCurrentGeneration()I

    move-result v0

    .line 277
    .local v0, "currentGeneration":I
    if-ltz v0, :cond_e

    .line 278
    iget v1, p0, Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;->mCurrentGeneration:I

    if-ne v0, v1, :cond_c

    .line 279
    const/4 v1, 0x0

    return v1

    .line 281
    :cond_c
    iput v0, p0, Lcom/motorola/android/provider/MotorolaSettings$GenerationTracker;->mCurrentGeneration:I

    .line 283
    :cond_e
    const/4 v1, 0x1

    return v1
.end method
