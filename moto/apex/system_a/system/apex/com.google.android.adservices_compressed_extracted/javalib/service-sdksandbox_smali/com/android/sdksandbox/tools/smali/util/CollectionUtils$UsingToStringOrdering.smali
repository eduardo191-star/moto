.class public final Lcom/android/sdksandbox/tools/smali/util/CollectionUtils$UsingToStringOrdering;
.super Ljava/lang/Object;
.source "CollectionUtils.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/sdksandbox/tools/smali/util/CollectionUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "UsingToStringOrdering"
.end annotation


# static fields
.field static final INSTANCE:Lcom/android/sdksandbox/tools/smali/util/CollectionUtils$UsingToStringOrdering;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 245
    new-instance v0, Lcom/android/sdksandbox/tools/smali/util/CollectionUtils$UsingToStringOrdering;

    invoke-direct {v0}, Lcom/android/sdksandbox/tools/smali/util/CollectionUtils$UsingToStringOrdering;-><init>()V

    sput-object v0, Lcom/android/sdksandbox/tools/smali/util/CollectionUtils$UsingToStringOrdering;->INSTANCE:Lcom/android/sdksandbox/tools/smali/util/CollectionUtils$UsingToStringOrdering;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 252
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 249
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0
.end method
