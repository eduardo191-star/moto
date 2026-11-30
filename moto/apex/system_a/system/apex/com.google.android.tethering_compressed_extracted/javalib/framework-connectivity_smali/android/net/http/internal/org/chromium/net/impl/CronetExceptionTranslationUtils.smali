.class Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionTranslationUtils;
.super Ljava/lang/Object;
.source "CronetExceptionTranslationUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionTranslationUtils$CronetWork;
    }
.end annotation


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist executeTranslatingCronetExceptions(Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionTranslationUtils$CronetWork;Ljava/lang/Class;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "E:",
            "Ljava/lang/Exception;",
            ">(",
            "Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionTranslationUtils$CronetWork<",
            "TT;TE;>;",
            "Ljava/lang/Class<",
            "TE;>;)TT;^",
            "Landroid/net/http/internal/org/chromium/net/CronetException;",
            "^TE;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/net/http/internal/org/chromium/net/CronetException;,
            Ljava/lang/Exception;
        }
    .end annotation

    .line 22
    .local p0, "work":Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionTranslationUtils$CronetWork;, "Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionTranslationUtils$CronetWork<TT;TE;>;"
    .local p1, "nonCronetException":Ljava/lang/Class;, "Ljava/lang/Class<TE;>;"
    :try_start_0
    invoke-interface {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionTranslationUtils$CronetWork;->run()Ljava/lang/Object;

    move-result-object v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_4} :catch_5

    return-object v0

    .line 23
    :catch_5
    move-exception v0

    .line 24
    .local v0, "e":Ljava/lang/Exception;
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionTranslationUtils;->isUncheckedAndroidCronetException(Ljava/lang/Exception;)Z

    move-result v1

    if-nez v1, :cond_1f

    .line 26
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionTranslationUtils;->isCheckedAndroidCronetException(Ljava/lang/Exception;)Z

    move-result v1

    if-nez v1, :cond_1a

    .line 28
    invoke-virtual {p1, v0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_19

    .line 29
    throw v0

    .line 31
    :cond_19
    throw v0

    .line 27
    :cond_1a
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionTranslationUtils;->translateCheckedAndroidCronetException(Ljava/lang/Exception;)Landroid/net/http/internal/org/chromium/net/CronetException;

    move-result-object v1

    throw v1

    .line 25
    :cond_1f
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionTranslationUtils;->translateUncheckedAndroidCronetException(Ljava/lang/Exception;)Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public static blacklist isCheckedAndroidCronetException(Ljava/lang/Exception;)Z
    .registers 2
    .param p0, "e"    # Ljava/lang/Exception;

    .line 41
    instance-of v0, p0, Landroid/net/http/HttpException;

    return v0
.end method

.method public static blacklist isUncheckedAndroidCronetException(Ljava/lang/Exception;)Z
    .registers 2
    .param p0, "e"    # Ljava/lang/Exception;

    .line 37
    instance-of v0, p0, Landroid/net/http/InlineExecutionProhibitedException;

    return v0
.end method

.method public static blacklist translateCheckedAndroidCronetException(Ljava/lang/Exception;)Landroid/net/http/internal/org/chromium/net/CronetException;
    .registers 3
    .param p0, "e"    # Ljava/lang/Exception;

    .line 61
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionTranslationUtils;->isCheckedAndroidCronetException(Ljava/lang/Exception;)Z

    move-result v0

    if-eqz v0, :cond_42

    .line 65
    instance-of v0, p0, Landroid/net/http/QuicException;

    if-eqz v0, :cond_13

    .line 66
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidQuicExceptionWrapper;

    move-object v1, p0

    check-cast v1, Landroid/net/http/QuicException;

    invoke-direct {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidQuicExceptionWrapper;-><init>(Landroid/net/http/QuicException;)V

    return-object v0

    .line 67
    :cond_13
    instance-of v0, p0, Landroid/net/http/NetworkException;

    if-eqz v0, :cond_20

    .line 68
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidNetworkExceptionWrapper;

    move-object v1, p0

    check-cast v1, Landroid/net/http/NetworkException;

    invoke-direct {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidNetworkExceptionWrapper;-><init>(Landroid/net/http/NetworkException;)V

    return-object v0

    .line 69
    :cond_20
    instance-of v0, p0, Landroid/net/http/CallbackException;

    if-eqz v0, :cond_2d

    .line 70
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidCallbackExceptionWrapper;

    move-object v1, p0

    check-cast v1, Landroid/net/http/CallbackException;

    invoke-direct {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidCallbackExceptionWrapper;-><init>(Landroid/net/http/CallbackException;)V

    return-object v0

    .line 71
    :cond_2d
    instance-of v0, p0, Landroid/net/http/HttpException;

    if-eqz v0, :cond_3a

    .line 72
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpExceptionWrapper;

    move-object v1, p0

    check-cast v1, Landroid/net/http/HttpException;

    invoke-direct {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/AndroidHttpExceptionWrapper;-><init>(Landroid/net/http/HttpException;)V

    return-object v0

    .line 75
    :cond_3a
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Checked exception translation discrepancy"

    invoke-direct {v0, v1, p0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 62
    :cond_42
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Not an Android Cronet exception"

    invoke-direct {v0, v1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static blacklist translateUncheckedAndroidCronetException(Ljava/lang/Exception;)Ljava/lang/RuntimeException;
    .registers 3
    .param p0, "e"    # Ljava/lang/Exception;

    .line 45
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetExceptionTranslationUtils;->isUncheckedAndroidCronetException(Ljava/lang/Exception;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 49
    instance-of v0, p0, Landroid/net/http/InlineExecutionProhibitedException;

    if-eqz v0, :cond_13

    .line 51
    new-instance v0, Landroid/net/http/internal/org/chromium/net/InlineExecutionProhibitedException;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/net/InlineExecutionProhibitedException;-><init>()V

    .line 53
    .local v0, "wrappedException":Landroid/net/http/internal/org/chromium/net/InlineExecutionProhibitedException;
    invoke-virtual {v0, p0}, Landroid/net/http/internal/org/chromium/net/InlineExecutionProhibitedException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 54
    return-object v0

    .line 57
    .end local v0    # "wrappedException":Landroid/net/http/internal/org/chromium/net/InlineExecutionProhibitedException;
    :cond_13
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Unchecked exception translation discrepancy"

    invoke-direct {v0, v1, p0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 46
    :cond_1b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Not an Android Cronet exception"

    invoke-direct {v0, v1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method
