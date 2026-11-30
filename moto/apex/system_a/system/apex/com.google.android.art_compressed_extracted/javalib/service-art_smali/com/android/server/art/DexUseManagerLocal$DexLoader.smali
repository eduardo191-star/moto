.class public abstract Lcom/android/server/art/DexUseManagerLocal$DexLoader;
.super Ljava/lang/Object;
.source "DexUseManagerLocal.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/DexUseManagerLocal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "DexLoader"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/android/server/art/DexUseManagerLocal$DexLoader;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1264
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static create(Ljava/lang/String;Z)Lcom/android/server/art/DexUseManagerLocal$DexLoader;
    .registers 3

    .line 1266
    new-instance v0, Lcom/android/server/art/AutoValue_DexUseManagerLocal_DexLoader;

    invoke-direct {v0, p0, p1}, Lcom/android/server/art/AutoValue_DexUseManagerLocal_DexLoader;-><init>(Ljava/lang/String;Z)V

    return-object v0
.end method


# virtual methods
.method public compareTo(Lcom/android/server/art/DexUseManagerLocal$DexLoader;)I
    .registers 4

    .line 1282
    new-instance v0, Lcom/android/server/art/DexUseManagerLocal$DexLoader$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/server/art/DexUseManagerLocal$DexLoader$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v0

    new-instance v1, Lcom/android/server/art/DexUseManagerLocal$DexLoader$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/android/server/art/DexUseManagerLocal$DexLoader$$ExternalSyntheticLambda1;-><init>()V

    .line 1283
    invoke-interface {v0, v1}, Ljava/util/Comparator;->thenComparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v0

    .line 1284
    invoke-interface {v0, p0, p1}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    .line 1262
    check-cast p1, Lcom/android/server/art/DexUseManagerLocal$DexLoader;

    invoke-virtual {p0, p1}, Lcom/android/server/art/DexUseManagerLocal$DexLoader;->compareTo(Lcom/android/server/art/DexUseManagerLocal$DexLoader;)I

    move-result p0

    return p0
.end method

.method abstract isolatedProcess()Z
.end method

.method abstract loadingPackageName()Ljava/lang/String;
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 1277
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/server/art/DexUseManagerLocal$DexLoader;->loadingPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/server/art/DexUseManagerLocal$DexLoader;->isolatedProcess()Z

    move-result p0

    if-eqz p0, :cond_15

    const-string p0, " (isolated)"

    goto :goto_17

    :cond_15
    const-string p0, ""

    :goto_17
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
