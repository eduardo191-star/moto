.class public final Lcom/android/server/permission/jarjar/kotlin/jdk7/AutoCloseableKt;
.super Ljava/lang/Object;
.source "AutoCloseableJVM.kt"


# direct methods
.method public static final closeFinally(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V
    .registers 3
    .param p0, "$this$closeFinally"    # Ljava/lang/AutoCloseable;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param
    .param p1, "cause"    # Ljava/lang/Throwable;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param

    .line 44
    nop

    .line 45
    if-eqz p0, :cond_12

    .line 46
    if-nez p1, :cond_9

    invoke-interface {p0}, Ljava/lang/AutoCloseable;->close()V

    goto :goto_12

    .line 48
    :cond_9
    nop

    .line 49
    :try_start_a
    invoke-interface {p0}, Ljava/lang/AutoCloseable;->close()V
    :try_end_d
    .catchall {:try_start_a .. :try_end_d} :catchall_e

    goto :goto_12

    .line 50
    :catchall_e
    move-exception v0

    .line 51
    .local v0, "closeException":Ljava/lang/Throwable;
    invoke-static {p1, v0}, Lcom/android/server/permission/jarjar/kotlin/ExceptionsKt;->addSuppressed(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    .line 53
    .end local v0    # "closeException":Ljava/lang/Throwable;
    :cond_12
    :goto_12
    return-void
.end method
