.class public Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap$UnmodifiableEntry;
.super Ljava/lang/Object;
.source "UnmodifiableRangeMap.java"

# interfaces
.implements Ljava/util/Map$Entry;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "UnmodifiableEntry"
.end annotation


# instance fields
.field private final key:Ljava/lang/Object;

.field private final value:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    .line 185
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 186
    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap$UnmodifiableEntry;->key:Ljava/lang/Object;

    .line 187
    iput-object p2, p0, Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap$UnmodifiableEntry;->value:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public getKey()Ljava/lang/Object;
    .registers 1

    .line 192
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap$UnmodifiableEntry;->key:Ljava/lang/Object;

    return-object p0
.end method

.method public getValue()Ljava/lang/Object;
    .registers 1

    .line 197
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/util/UnmodifiableRangeMap$UnmodifiableEntry;->value:Ljava/lang/Object;

    return-object p0
.end method

.method public setValue(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 202
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method
