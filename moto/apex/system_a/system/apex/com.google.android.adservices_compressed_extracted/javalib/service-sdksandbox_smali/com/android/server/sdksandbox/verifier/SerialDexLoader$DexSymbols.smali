.class public Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;
.super Ljava/lang/Object;
.source "SerialDexLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sdksandbox/verifier/SerialDexLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DexSymbols"
.end annotation


# instance fields
.field private mClassIndex:Ljava/util/ArrayList;

.field private mDexEntry:Ljava/lang/String;

.field private mReferencedClasses:Ljava/util/ArrayList;

.field private mReferencedMethods:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 185
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 192
    new-instance v0, Ljava/util/ArrayList;

    const/high16 v1, 0x10000

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;->mReferencedClasses:Ljava/util/ArrayList;

    .line 195
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;->mReferencedMethods:Ljava/util/ArrayList;

    .line 198
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;->mClassIndex:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public addReferencedMethod(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 213
    iget-object v0, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;->mReferencedClasses:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;->mReferencedClasses:Ljava/util/ArrayList;

    .line 214
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_21

    .line 215
    :cond_1c
    iget-object v0, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;->mReferencedClasses:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 217
    :cond_21
    iget-object p1, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;->mReferencedMethods:Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 218
    iget-object p1, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;->mClassIndex:Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;->mReferencedClasses:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public clearAndSetDexEntry(Ljava/lang/String;)V
    .registers 2

    .line 232
    iput-object p1, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;->mDexEntry:Ljava/lang/String;

    .line 233
    iget-object p1, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;->mReferencedClasses:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 234
    iget-object p1, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;->mReferencedMethods:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 235
    iget-object p0, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;->mClassIndex:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public getClassForMethodAtIndex(I)Ljava/lang/String;
    .registers 4

    if-ltz p1, :cond_1f

    .line 256
    iget-object v0, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;->mReferencedMethods:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_1f

    .line 259
    iget-object v0, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;->mReferencedClasses:Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;->mClassIndex:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    .line 257
    :cond_1f
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Method index out of bounds: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getReferencedMethodAtIndex(I)Ljava/lang/String;
    .registers 4

    if-ltz p1, :cond_13

    .line 248
    iget-object v0, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;->mReferencedMethods:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_13

    .line 251
    iget-object p0, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;->mReferencedMethods:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    .line 249
    :cond_13
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Method index out of bounds: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public getReferencedMethodCount()I
    .registers 1

    .line 240
    iget-object p0, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;->mReferencedMethods:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    return p0
.end method

.method hasReferencedMethod(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    .line 223
    iget-object v0, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;->mReferencedMethods:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result p2

    if-ltz p2, :cond_24

    .line 224
    iget-object v0, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;->mReferencedClasses:Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;->mClassIndex:Ljava/util/ArrayList;

    .line 225
    invoke-virtual {p0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_24

    const/4 p0, 0x1

    return p0

    :cond_24
    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 264
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DexSymbols: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/sdksandbox/verifier/SerialDexLoader$DexSymbols;->mDexEntry:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
