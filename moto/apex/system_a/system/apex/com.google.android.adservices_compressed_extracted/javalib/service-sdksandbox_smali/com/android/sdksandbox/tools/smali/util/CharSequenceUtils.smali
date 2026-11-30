.class public abstract Lcom/android/sdksandbox/tools/smali/util/CharSequenceUtils;
.super Ljava/lang/Object;
.source "CharSequenceUtils.java"


# static fields
.field private static final TO_STRING:Ljava/util/function/Function;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 39
    new-instance v0, Lcom/android/sdksandbox/tools/smali/util/CharSequenceUtils$1;

    invoke-direct {v0}, Lcom/android/sdksandbox/tools/smali/util/CharSequenceUtils$1;-><init>()V

    sput-object v0, Lcom/android/sdksandbox/tools/smali/util/CharSequenceUtils;->TO_STRING:Ljava/util/function/Function;

    return-void
.end method

.method public static listEquals(Ljava/util/List;Ljava/util/List;)Z
    .registers 4

    .line 51
    new-instance v0, Lcom/android/sdksandbox/tools/smali/util/TransformedIterator;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    sget-object v1, Lcom/android/sdksandbox/tools/smali/util/CharSequenceUtils;->TO_STRING:Ljava/util/function/Function;

    invoke-direct {v0, p0, v1}, Lcom/android/sdksandbox/tools/smali/util/TransformedIterator;-><init>(Ljava/util/Iterator;Ljava/util/function/Function;)V

    invoke-static {v0}, Lcom/android/sdksandbox/tools/smali/util/IteratorUtils;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p0

    new-instance v0, Lcom/android/sdksandbox/tools/smali/util/TransformedIterator;

    .line 52
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-direct {v0, p1, v1}, Lcom/android/sdksandbox/tools/smali/util/TransformedIterator;-><init>(Ljava/util/Iterator;Ljava/util/function/Function;)V

    invoke-static {v0}, Lcom/android/sdksandbox/tools/smali/util/IteratorUtils;->toList(Ljava/util/Iterator;)Ljava/util/List;

    move-result-object p1

    .line 51
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method
