.class public final Lcom/android/server/permission/jarjar/kotlin/io/CloseableKt;
.super Ljava/lang/Object;
.source "Closeable.kt"


# direct methods
.method public static final closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    .registers 3
    .param p0, "$this$closeFinally"    # Ljava/io/Closeable;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param
    .param p1, "cause"    # Ljava/lang/Throwable;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param

    .line 54
    nop

    .line 55
    if-eqz p0, :cond_12

    .line 56
    if-nez p1, :cond_9

    invoke-interface {p0}, Ljava/io/Closeable;->close()V

    goto :goto_12

    .line 58
    :cond_9
    nop

    .line 59
    :try_start_a
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_d
    .catchall {:try_start_a .. :try_end_d} :catchall_e

    goto :goto_12

    .line 60
    :catchall_e
    move-exception v0

    .line 61
    .local v0, "closeException":Ljava/lang/Throwable;
    invoke-static {p1, v0}, Lcom/android/server/permission/jarjar/kotlin/ExceptionsKt;->addSuppressed(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    .line 63
    .end local v0    # "closeException":Ljava/lang/Throwable;
    :cond_12
    :goto_12
    return-void
.end method
