.class final Lcom/android/server/deviceconfig/internal/common/collect/Iterators$SingletonIterator;
.super Lcom/android/server/deviceconfig/internal/common/collect/UnmodifiableIterator;
.source "Iterators.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/common/collect/Iterators;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SingletonIterator"
.end annotation


# instance fields
.field private done:Z

.field private final value:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .registers 2

    .line 1111
    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/common/collect/UnmodifiableIterator;-><init>()V

    .line 1112
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/Iterators$SingletonIterator;->value:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 1

    .line 1117
    iget-boolean p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/Iterators$SingletonIterator;->done:Z

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public next()Ljava/lang/Object;
    .registers 2

    .line 1123
    iget-boolean v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/Iterators$SingletonIterator;->done:Z

    if-nez v0, :cond_a

    const/4 v0, 0x1

    .line 1126
    iput-boolean v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/Iterators$SingletonIterator;->done:Z

    .line 1127
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/Iterators$SingletonIterator;->value:Ljava/lang/Object;

    return-object p0

    .line 1124
    :cond_a
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method
