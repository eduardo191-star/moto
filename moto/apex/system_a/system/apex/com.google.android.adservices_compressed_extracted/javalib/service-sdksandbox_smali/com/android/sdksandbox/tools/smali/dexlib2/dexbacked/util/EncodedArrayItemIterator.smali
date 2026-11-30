.class public abstract Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;
.super Ljava/lang/Object;
.source "EncodedArrayItemIterator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator$EncodedArrayItemIteratorImpl;
    }
.end annotation


# static fields
.field public static final EMPTY:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 43
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator$1;

    invoke-direct {v0}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator$1;-><init>()V

    sput-object v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->EMPTY:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static newOrEmpty(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;I)Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;
    .registers 3

    if-nez p1, :cond_5

    .line 58
    sget-object p0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->EMPTY:Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;

    return-object p0

    .line 60
    :cond_5
    new-instance v0, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator$EncodedArrayItemIteratorImpl;

    invoke-direct {v0, p0, p1}, Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator$EncodedArrayItemIteratorImpl;-><init>(Lcom/android/sdksandbox/tools/smali/dexlib2/dexbacked/DexBackedDexFile;I)V

    return-object v0
.end method


# virtual methods
.method public abstract getItemCount()I
.end method

.method public abstract getNextOrNull()Lcom/android/sdksandbox/tools/smali/dexlib2/iface/value/EncodedValue;
.end method

.method public abstract skipNext()V
.end method
