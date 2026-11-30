.class Lcom/android/server/deviceconfig/internal/protobuf/UnmodifiableLazyStringList$2;
.super Ljava/lang/Object;
.source "UnmodifiableLazyStringList.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/server/deviceconfig/internal/protobuf/UnmodifiableLazyStringList;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field iter:Ljava/util/Iterator;

.field final synthetic this$0:Lcom/android/server/deviceconfig/internal/protobuf/UnmodifiableLazyStringList;


# direct methods
.method constructor <init>(Lcom/android/server/deviceconfig/internal/protobuf/UnmodifiableLazyStringList;)V
    .registers 2

    .line 144
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnmodifiableLazyStringList$2;->this$0:Lcom/android/server/deviceconfig/internal/protobuf/UnmodifiableLazyStringList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 145
    # getter for: Lcom/android/server/deviceconfig/internal/protobuf/UnmodifiableLazyStringList;->list:Lcom/android/server/deviceconfig/internal/protobuf/LazyStringList;
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/protobuf/UnmodifiableLazyStringList;->access$000(Lcom/android/server/deviceconfig/internal/protobuf/UnmodifiableLazyStringList;)Lcom/android/server/deviceconfig/internal/protobuf/LazyStringList;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnmodifiableLazyStringList$2;->iter:Ljava/util/Iterator;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 1

    .line 149
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnmodifiableLazyStringList$2;->iter:Ljava/util/Iterator;

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    return p0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 1

    .line 144
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/UnmodifiableLazyStringList$2;->next()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public next()Ljava/lang/String;
    .registers 1

    .line 154
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/UnmodifiableLazyStringList$2;->iter:Ljava/util/Iterator;

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public remove()V
    .registers 1

    .line 159
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method
