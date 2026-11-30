.class Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator$1;
.super Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;
.source "EncodedArrayItemIterator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 43
    invoke-direct {p0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;-><init>()V

    return-void
.end method


# virtual methods
.method public getItemCount()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getNextOrNull()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;
    .registers 1

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public skipNext()V
    .registers 1

    .line 0
    return-void
.end method
