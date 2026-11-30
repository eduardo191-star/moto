.class public final Ljdk/internal/misc/ScopedMemoryAccess$ScopedAccessError;
.super Ljava/lang/Error;
.source "ScopedMemoryAccess.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljdk/internal/misc/ScopedMemoryAccess;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ScopedAccessError"
.end annotation


# static fields
.field static final whitelist serialVersionUID:J = 0x1L


# instance fields
.field private final blacklist runtimeExceptionSupplier:Ljava/util/function/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Supplier<",
            "Ljava/lang/RuntimeException;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor blacklist <init>(Ljava/util/function/Supplier;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Supplier<",
            "Ljava/lang/RuntimeException;",
            ">;)V"
        }
    .end annotation

    .line 80
    .local p1, "runtimeExceptionSupplier":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<Ljava/lang/RuntimeException;>;"
    const/4 v0, 0x0

    const/4 v1, 0x0

    const-string v2, "Invalid memory access"

    invoke-direct {p0, v2, v0, v1, v1}, Ljava/lang/Error;-><init>(Ljava/lang/String;Ljava/lang/Throwable;ZZ)V

    .line 81
    iput-object p1, p0, Ljdk/internal/misc/ScopedMemoryAccess$ScopedAccessError;->runtimeExceptionSupplier:Ljava/util/function/Supplier;

    .line 82
    return-void
.end method


# virtual methods
.method public final blacklist newRuntimeException()Ljava/lang/RuntimeException;
    .registers 2

    .line 87
    iget-object v0, p0, Ljdk/internal/misc/ScopedMemoryAccess$ScopedAccessError;->runtimeExceptionSupplier:Ljava/util/function/Supplier;

    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/RuntimeException;

    return-object v0
.end method
