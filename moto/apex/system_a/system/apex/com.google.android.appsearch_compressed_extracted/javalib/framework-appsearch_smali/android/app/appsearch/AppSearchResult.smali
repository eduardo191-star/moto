.class public final Landroid/app/appsearch/AppSearchResult;
.super Ljava/lang/Object;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/app/appsearch/AppSearchResult$ResultCode;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<ValueType:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field public static final blacklist RESULT_ABORTED:I = 0xd

.field public static final whitelist RESULT_ALREADY_EXISTS:I = 0xc

.field public static final whitelist RESULT_DENIED:I = 0x9

.field public static final whitelist RESULT_INTERNAL_ERROR:I = 0x2

.field public static final whitelist RESULT_INVALID_ARGUMENT:I = 0x3

.field public static final whitelist RESULT_INVALID_SCHEMA:I = 0x7

.field public static final whitelist RESULT_IO_ERROR:I = 0x4

.field public static final whitelist RESULT_NOT_FOUND:I = 0x6

.field public static final whitelist RESULT_OK:I = 0x0

.field public static final whitelist RESULT_OUT_OF_SPACE:I = 0x5

.field public static final whitelist RESULT_RATE_LIMITED:I = 0xa

.field public static final whitelist RESULT_SECURITY_ERROR:I = 0x8

.field public static final whitelist RESULT_UNAVAILABLE:I = 0xe

.field public static final whitelist RESULT_UNKNOWN_ERROR:I = 0x1

.field private static final blacklist TAG:Ljava/lang/String; = "AppSearchResult"


# instance fields
.field private final blacklist mErrorMessage:Ljava/lang/String;

.field private final blacklist mResultCode:I

.field private final blacklist mResultValue:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TValueType;"
        }
    .end annotation
.end field


# direct methods
.method private constructor blacklist <init>(ILjava/lang/Object;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITValueType;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput p1, p0, Landroid/app/appsearch/AppSearchResult;->mResultCode:I

    .line 5
    .line 6
    iput-object p2, p0, Landroid/app/appsearch/AppSearchResult;->mResultValue:Ljava/lang/Object;

    .line 7
    .line 8
    iput-object p3, p0, Landroid/app/appsearch/AppSearchResult;->mErrorMessage:Ljava/lang/String;

    .line 9
    .line 10
    return-void
.end method

.method public static whitelist newFailedResult(ILjava/lang/String;)Landroid/app/appsearch/AppSearchResult;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<ValueType:",
            "Ljava/lang/Object;",
            ">(I",
            "Ljava/lang/String;",
            ")",
            "Landroid/app/appsearch/AppSearchResult<",
            "TValueType;>;"
        }
    .end annotation

    .line 25
    new-instance v0, Landroid/app/appsearch/AppSearchResult;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1, p1}, Landroid/app/appsearch/AppSearchResult;-><init>(ILjava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method public static blacklist newFailedResult(Landroid/app/appsearch/AppSearchResult;)Landroid/app/appsearch/AppSearchResult;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<ValueType:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/app/appsearch/AppSearchResult<",
            "*>;)",
            "Landroid/app/appsearch/AppSearchResult<",
            "TValueType;>;"
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchResult;->isSuccess()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    xor-int/lit8 v0, v0, 0x1

    .line 6
    .line 7
    const-string v1, "Cannot convert a success result to a failed result"

    .line 8
    .line 9
    invoke-static {v0, v1}, Landroid/app/appsearch/internal/util/Preconditions;->checkState(ZLjava/lang/String;)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchResult;->getErrorMessage()Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    invoke-static {v0, p0}, Landroid/app/appsearch/AppSearchResult;->newFailedResult(ILjava/lang/String;)Landroid/app/appsearch/AppSearchResult;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    return-object p0
.end method

.method public static whitelist newSuccessfulResult(Ljava/lang/Object;)Landroid/app/appsearch/AppSearchResult;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<ValueType:",
            "Ljava/lang/Object;",
            ">(TValueType;)",
            "Landroid/app/appsearch/AppSearchResult<",
            "TValueType;>;"
        }
    .end annotation

    .line 1
    new-instance v0, Landroid/app/appsearch/AppSearchResult;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x0

    .line 5
    invoke-direct {v0, v1, p0, v2}, Landroid/app/appsearch/AppSearchResult;-><init>(ILjava/lang/Object;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-object v0
.end method

.method public static blacklist throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<ValueType:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Throwable;",
            ")",
            "Landroid/app/appsearch/AppSearchResult<",
            "TValueType;>;"
        }
    .end annotation

    .line 1
    instance-of v0, p0, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 2
    .line 3
    const-string v1, "AppSearchResult"

    .line 4
    .line 5
    if-eqz v0, :cond_26

    .line 6
    .line 7
    move-object v2, p0

    .line 8
    check-cast v2, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 9
    .line 10
    invoke-virtual {v2}, Landroid/app/appsearch/exceptions/AppSearchException;->getResultCode()I

    .line 11
    .line 12
    .line 13
    move-result v2

    .line 14
    const/4 v3, 0x6

    .line 15
    if-ne v2, v3, :cond_26

    .line 16
    .line 17
    sget-boolean v2, Landroid/app/appsearch/util/LogUtil;->DEBUG:Z

    .line 18
    .line 19
    if-eqz v2, :cond_2b

    .line 20
    .line 21
    new-instance v2, Ljava/lang/StringBuilder;

    .line 22
    .line 23
    const-string v3, "Converting throwable to failed result: "

    .line 24
    .line 25
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 29
    .line 30
    .line 31
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v2

    .line 35
    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 36
    .line 37
    .line 38
    goto :goto_2b

    .line 39
    :cond_26
    const-string v2, "Converting throwable to failed result."

    .line 40
    .line 41
    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 42
    .line 43
    .line 44
    :cond_2b
    :goto_2b
    if-eqz v0, :cond_34

    .line 45
    .line 46
    check-cast p0, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 47
    .line 48
    invoke-virtual {p0}, Landroid/app/appsearch/exceptions/AppSearchException;->toAppSearchResult()Landroid/app/appsearch/AppSearchResult;

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    return-object p0

    .line 53
    :cond_34
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v0

    .line 61
    instance-of v1, p0, Ljava/util/concurrent/CancellationException;

    .line 62
    .line 63
    if-nez v1, :cond_69

    .line 64
    .line 65
    instance-of v1, p0, Ljava/lang/InterruptedException;

    .line 66
    .line 67
    if-eqz v1, :cond_45

    .line 68
    .line 69
    goto :goto_69

    .line 70
    :cond_45
    instance-of v1, p0, Ljava/lang/IllegalStateException;

    .line 71
    .line 72
    if-nez v1, :cond_67

    .line 73
    .line 74
    instance-of v1, p0, Ljava/lang/NullPointerException;

    .line 75
    .line 76
    if-nez v1, :cond_67

    .line 77
    .line 78
    instance-of v1, p0, Ljava/util/concurrent/ExecutionException;

    .line 79
    .line 80
    if-eqz v1, :cond_52

    .line 81
    .line 82
    goto :goto_67

    .line 83
    :cond_52
    instance-of v1, p0, Ljava/lang/IllegalArgumentException;

    .line 84
    .line 85
    if-eqz v1, :cond_58

    .line 86
    .line 87
    const/4 v1, 0x3

    .line 88
    goto :goto_6b

    .line 89
    :cond_58
    instance-of v1, p0, Ljava/io/IOException;

    .line 90
    .line 91
    if-eqz v1, :cond_5e

    .line 92
    .line 93
    const/4 v1, 0x4

    .line 94
    goto :goto_6b

    .line 95
    :cond_5e
    instance-of v1, p0, Ljava/lang/SecurityException;

    .line 96
    .line 97
    if-eqz v1, :cond_65

    .line 98
    .line 99
    const/16 v1, 0x8

    .line 100
    .line 101
    goto :goto_6b

    .line 102
    :cond_65
    const/4 v1, 0x1

    .line 103
    goto :goto_6b

    .line 104
    :cond_67
    :goto_67
    const/4 v1, 0x2

    .line 105
    goto :goto_6b

    .line 106
    :cond_69
    :goto_69
    const/16 v1, 0xd

    .line 107
    .line 108
    :goto_6b
    new-instance v2, Ljava/lang/StringBuilder;

    .line 109
    .line 110
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 111
    .line 112
    .line 113
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    .line 115
    .line 116
    const-string v0, ": "

    .line 117
    .line 118
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    .line 120
    .line 121
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object p0

    .line 125
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 126
    .line 127
    .line 128
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 129
    .line 130
    .line 131
    move-result-object p0

    .line 132
    invoke-static {v1, p0}, Landroid/app/appsearch/AppSearchResult;->newFailedResult(ILjava/lang/String;)Landroid/app/appsearch/AppSearchResult;

    .line 133
    .line 134
    .line 135
    move-result-object p0

    .line 136
    return-object p0
.end method


# virtual methods
.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 6

    .line 1
    const/4 v0, 0x1

    .line 2
    if-ne p0, p1, :cond_4

    .line 3
    .line 4
    return v0

    .line 5
    :cond_4
    instance-of v1, p1, Landroid/app/appsearch/AppSearchResult;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    if-nez v1, :cond_a

    .line 9
    .line 10
    return v2

    .line 11
    :cond_a
    check-cast p1, Landroid/app/appsearch/AppSearchResult;

    .line 12
    .line 13
    iget v1, p0, Landroid/app/appsearch/AppSearchResult;->mResultCode:I

    .line 14
    .line 15
    iget v3, p1, Landroid/app/appsearch/AppSearchResult;->mResultCode:I

    .line 16
    .line 17
    if-ne v1, v3, :cond_27

    .line 18
    .line 19
    iget-object v1, p0, Landroid/app/appsearch/AppSearchResult;->mResultValue:Ljava/lang/Object;

    .line 20
    .line 21
    iget-object v3, p1, Landroid/app/appsearch/AppSearchResult;->mResultValue:Ljava/lang/Object;

    .line 22
    .line 23
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 24
    .line 25
    .line 26
    move-result v1

    .line 27
    if-eqz v1, :cond_27

    .line 28
    .line 29
    iget-object p0, p0, Landroid/app/appsearch/AppSearchResult;->mErrorMessage:Ljava/lang/String;

    .line 30
    .line 31
    iget-object p1, p1, Landroid/app/appsearch/AppSearchResult;->mErrorMessage:Ljava/lang/String;

    .line 32
    .line 33
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    move-result p0

    .line 37
    if-eqz p0, :cond_27

    .line 38
    .line 39
    return v0

    .line 40
    :cond_27
    return v2
.end method

.method public whitelist getErrorMessage()Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Landroid/app/appsearch/AppSearchResult;->mErrorMessage:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public whitelist getResultCode()I
    .registers 1

    .line 1
    iget p0, p0, Landroid/app/appsearch/AppSearchResult;->mResultCode:I

    .line 2
    .line 3
    return p0
.end method

.method public whitelist getResultValue()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TValueType;"
        }
    .end annotation

    .line 1
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchResult;->isSuccess()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_9

    .line 6
    .line 7
    iget-object p0, p0, Landroid/app/appsearch/AppSearchResult;->mResultValue:Ljava/lang/Object;

    .line 8
    .line 9
    return-object p0

    .line 10
    :cond_9
    const-string v0, "AppSearchResult is a failure: "

    .line 11
    .line 12
    invoke-static {p0, v0}, Landroid/app/appsearch/AppSearchResult$$ExternalSyntheticBUOutline0;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    const/4 p0, 0x0

    .line 16
    return-object p0
.end method

.method public whitelist test-api hashCode()I
    .registers 3

    .line 1
    iget v0, p0, Landroid/app/appsearch/AppSearchResult;->mResultCode:I

    .line 2
    .line 3
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-object v1, p0, Landroid/app/appsearch/AppSearchResult;->mResultValue:Ljava/lang/Object;

    .line 8
    .line 9
    iget-object p0, p0, Landroid/app/appsearch/AppSearchResult;->mErrorMessage:Ljava/lang/String;

    .line 10
    .line 11
    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    return p0
.end method

.method public whitelist isSuccess()Z
    .registers 1

    .line 1
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-nez p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 1
    invoke-virtual {p0}, Landroid/app/appsearch/AppSearchResult;->isSuccess()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_17

    .line 6
    .line 7
    new-instance v0, Ljava/lang/StringBuilder;

    .line 8
    .line 9
    const-string v1, "[SUCCESS]: "

    .line 10
    .line 11
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    iget-object p0, p0, Landroid/app/appsearch/AppSearchResult;->mResultValue:Ljava/lang/Object;

    .line 15
    .line 16
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    return-object p0

    .line 24
    :cond_17
    new-instance v0, Ljava/lang/StringBuilder;

    .line 25
    .line 26
    const-string v1, "[FAILURE("

    .line 27
    .line 28
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    iget v1, p0, Landroid/app/appsearch/AppSearchResult;->mResultCode:I

    .line 32
    .line 33
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 34
    .line 35
    .line 36
    const-string v1, ")]: "

    .line 37
    .line 38
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 39
    .line 40
    .line 41
    iget-object p0, p0, Landroid/app/appsearch/AppSearchResult;->mErrorMessage:Ljava/lang/String;

    .line 42
    .line 43
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 44
    .line 45
    .line 46
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    return-object p0
.end method
