.class public abstract Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;
.super Ljava/lang/Object;
.source "GrowingIntArray.java"


# instance fields
.field private mLength:I

.field private mValues:[I


# direct methods
.method public static synthetic $r8$lambda$bkpg7pJgr0l2WWq1mEjjcE65RTo(Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;Ljava/util/StringJoiner;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;->lambda$toString$0(Ljava/util/StringJoiner;I)V

    return-void
.end method

.method protected constructor <init>([I)V
    .registers 2

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;->mValues:[I

    .line 58
    array-length p1, p1

    iput p1, p0, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;->mLength:I

    return-void
.end method

.method private synthetic lambda$toString$0(Ljava/util/StringJoiner;I)V
    .registers 3

    .line 187
    invoke-virtual {p0, p2}, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;->valueToString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    return-void
.end method


# virtual methods
.method public add(I)V
    .registers 5

    const/4 v0, 0x1

    .line 65
    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;->ensureHasCapacity(I)V

    .line 66
    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;->mValues:[I

    iget v2, p0, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;->mLength:I

    aput p1, v1, v2

    add-int/2addr v2, v0

    .line 67
    iput v2, p0, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;->mLength:I

    return-void
.end method

.method public clear()V
    .registers 2

    const/4 v0, 0x0

    .line 135
    iput v0, p0, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;->mLength:I

    return-void
.end method

.method public contains(I)Z
    .registers 5

    const/4 v0, 0x0

    move v1, v0

    .line 123
    :goto_2
    iget v2, p0, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;->mLength:I

    if-ge v1, v2, :cond_11

    .line 124
    iget-object v2, p0, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;->mValues:[I

    aget v2, v2, v1

    if-ne v2, p1, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_11
    return v0
.end method

.method public ensureHasCapacity(I)V
    .registers 6

    .line 144
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;->mValues:[I

    array-length v1, v0

    iget v2, p0, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;->mLength:I

    add-int v3, v2, p1

    if-lt v1, v3, :cond_a

    return-void

    :cond_a
    add-int/2addr v2, p1

    .line 147
    invoke-static {v0, v2}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;->mValues:[I

    return-void
.end method

.method public forEach(Ljava/util/function/IntConsumer;)V
    .registers 4

    const/4 v0, 0x0

    .line 93
    :goto_1
    iget v1, p0, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;->mLength:I

    if-ge v0, v1, :cond_f

    .line 94
    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;->mValues:[I

    aget v1, v1, v0

    invoke-interface {p1, v1}, Ljava/util/function/IntConsumer;->accept(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_f
    return-void
.end method

.method getBackingArrayLength()I
    .registers 1

    .line 152
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;->mValues:[I

    array-length p0, p0

    return p0
.end method

.method public getMinimizedBackingArray()[I
    .registers 1

    .line 172
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;->shrinkToLength()V

    .line 173
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;->mValues:[I

    return-object p0
.end method

.method public removeValues(Ljava/util/function/IntPredicate;)Z
    .registers 7

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    .line 105
    :goto_3
    iget v3, p0, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;->mLength:I

    if-ge v1, v3, :cond_1a

    .line 106
    iget-object v3, p0, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;->mValues:[I

    aget v3, v3, v1

    .line 107
    invoke-interface {p1, v3}, Ljava/util/function/IntPredicate;->test(I)Z

    move-result v4

    if-nez v4, :cond_17

    .line 108
    iget-object v4, p0, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;->mValues:[I

    aput v3, v4, v2

    add-int/lit8 v2, v2, 0x1

    :cond_17
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_1a
    if-eq v3, v2, :cond_20

    .line 113
    iput v2, p0, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;->mLength:I

    const/4 p0, 0x1

    return p0

    :cond_20
    return v0
.end method

.method public shrinkToLength()V
    .registers 4

    .line 159
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;->mValues:[I

    array-length v1, v0

    iget v2, p0, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;->mLength:I

    if-eq v1, v2, :cond_d

    .line 160
    invoke-static {v0, v2}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;->mValues:[I

    :cond_d
    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 186
    new-instance v0, Ljava/util/StringJoiner;

    const-string v1, "["

    const-string v2, "]"

    const-string v3, ","

    invoke-direct {v0, v3, v1, v2}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V

    .line 187
    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0}, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;Ljava/util/StringJoiner;)V

    invoke-virtual {p0, v1}, Landroid/net/connectivity/com/android/net/module/util/GrowingIntArray;->forEach(Ljava/util/function/IntConsumer;)V

    .line 188
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected abstract valueToString(I)Ljava/lang/String;
.end method
