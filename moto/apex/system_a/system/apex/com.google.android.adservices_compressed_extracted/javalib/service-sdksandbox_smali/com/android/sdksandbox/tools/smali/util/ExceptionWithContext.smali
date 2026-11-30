.class public Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;
.super Ljava/lang/RuntimeException;
.source "ExceptionWithContext.java"


# instance fields
.field private context:Ljava/lang/StringBuffer;


# direct methods
.method public varargs constructor <init>(Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 4

    const/4 v0, 0x0

    .line 67
    invoke-direct {p0, v0, p1, p2}, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;-><init>(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Throwable;)V
    .registers 4

    const/4 v0, 0x0

    .line 76
    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-direct {p0, p1, v1, v0}, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;-><init>(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public varargs constructor <init>(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 5

    if-eqz p2, :cond_7

    .line 86
    invoke-static {p2, p3}, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;->formatMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    goto :goto_f

    :cond_7
    if-eqz p1, :cond_e

    .line 87
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    goto :goto_f

    :cond_e
    const/4 p2, 0x0

    .line 86
    :goto_f
    invoke-direct {p0, p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 90
    instance-of p2, p1, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;

    const/16 p3, 0xc8

    if-eqz p2, :cond_30

    .line 91
    check-cast p1, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;

    iget-object p1, p1, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;->context:Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    .line 92
    new-instance p2, Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v0, p3

    invoke-direct {p2, v0}, Ljava/lang/StringBuffer;-><init>(I)V

    iput-object p2, p0, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;->context:Ljava/lang/StringBuffer;

    .line 93
    invoke-virtual {p2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    return-void

    .line 95
    :cond_30
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1, p3}, Ljava/lang/StringBuffer;-><init>(I)V

    iput-object p1, p0, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;->context:Ljava/lang/StringBuffer;

    return-void
.end method

.method private static varargs formatMessage(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 2

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 103
    :cond_4
    invoke-static {p0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static varargs withContext(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;
    .registers 4

    .line 51
    instance-of v0, p0, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;

    if-eqz v0, :cond_7

    .line 52
    check-cast p0, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;

    goto :goto_d

    .line 54
    :cond_7
    new-instance v0, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;

    invoke-direct {v0, p0}, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;-><init>(Ljava/lang/Throwable;)V

    move-object p0, v0

    .line 57
    :goto_d
    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;->addContext(Ljava/lang/String;)V

    return-object p0
.end method


# virtual methods
.method public addContext(Ljava/lang/String;)V
    .registers 3

    if-eqz p1, :cond_17

    .line 130
    iget-object v0, p0, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;->context:Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 131
    const-string v0, "\n"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_16

    .line 132
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;->context:Ljava/lang/StringBuffer;

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    :cond_16
    return-void

    .line 127
    :cond_17
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "str == null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public printStackTrace(Ljava/io/PrintStream;)V
    .registers 2

    .line 109
    invoke-super {p0, p1}, Ljava/lang/RuntimeException;->printStackTrace(Ljava/io/PrintStream;)V

    .line 110
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;->context:Ljava/lang/StringBuffer;

    invoke-virtual {p1, p0}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    return-void
.end method

.method public printStackTrace(Ljava/io/PrintWriter;)V
    .registers 2

    .line 116
    invoke-super {p0, p1}, Ljava/lang/RuntimeException;->printStackTrace(Ljava/io/PrintWriter;)V

    .line 117
    iget-object p0, p0, Lcom/android/sdksandbox/tools/smali/util/ExceptionWithContext;->context:Ljava/lang/StringBuffer;

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    return-void
.end method
