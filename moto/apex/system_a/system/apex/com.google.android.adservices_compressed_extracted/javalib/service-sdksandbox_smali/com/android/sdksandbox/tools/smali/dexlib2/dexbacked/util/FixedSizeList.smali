.class public abstract Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/FixedSizeList;
.super Ljava/util/AbstractList;
.source "FixedSizeList.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 40
    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    return-void
.end method


# virtual methods
.method public get(I)Ljava/lang/Object;
    .registers 3

    if-ltz p1, :cond_d

    .line 43
    invoke-virtual {p0}, Ljava/util/AbstractList;->size()I

    move-result v0

    if-ge p1, v0, :cond_d

    .line 46
    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/FixedSizeList;->readItem(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 44
    :cond_d
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0
.end method

.method public abstract readItem(I)Ljava/lang/Object;
.end method
