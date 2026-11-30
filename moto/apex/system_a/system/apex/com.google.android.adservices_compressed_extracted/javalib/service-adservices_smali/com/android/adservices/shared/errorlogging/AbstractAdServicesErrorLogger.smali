.class public abstract Lcom/android/adservices/shared/errorlogging/AbstractAdServicesErrorLogger;
.super Ljava/lang/Object;
.source "AbstractAdServicesErrorLogger.java"

# interfaces
.implements Lcom/android/adservices/shared/errorlogging/AdServicesErrorLogger;


# instance fields
.field private final mStatsdAdServicesErrorLogger:Lcom/android/adservices/shared/errorlogging/StatsdAdServicesErrorLogger;


# direct methods
.method protected constructor <init>(Lcom/android/adservices/shared/errorlogging/StatsdAdServicesErrorLogger;)V
    .registers 2

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p1, Lcom/android/adservices/shared/errorlogging/StatsdAdServicesErrorLogger;

    iput-object p1, p0, Lcom/android/adservices/shared/errorlogging/AbstractAdServicesErrorLogger;->mStatsdAdServicesErrorLogger:Lcom/android/adservices/shared/errorlogging/StatsdAdServicesErrorLogger;

    return-void
.end method

.method private getLastElement(Ljava/lang/String;I)Ljava/lang/String;
    .registers 3

    .line 130
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_7

    return-object p1

    :cond_7
    invoke-virtual {p1, p2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    invoke-virtual {p1, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getRootCauseException(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    .registers 4

    const/4 p0, 0x5

    move-object v0, p1

    .line 95
    :goto_2
    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_20

    add-int/lit8 v1, p0, -0x1

    if-lez p0, :cond_20

    .line 96
    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    .line 97
    invoke-virtual {p1}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p0

    if-eqz p0, :cond_1e

    invoke-virtual {p1}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p0

    array-length p0, p0

    if-lez p0, :cond_1e

    move-object v0, p1

    :cond_1e
    move p0, v1

    goto :goto_2

    :cond_20
    return-object v0
.end method

.method private populateClassInfo(Ljava/lang/StackTraceElement;Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;)V
    .registers 5

    .line 119
    invoke-virtual {p1}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2e

    invoke-direct {p0, v0, v1}, Lcom/android/adservices/shared/errorlogging/AbstractAdServicesErrorLogger;->getLastElement(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    .line 120
    invoke-virtual {p2, p0}, Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;->setClassName(Ljava/lang/String;)Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;

    move-result-object p0

    .line 121
    invoke-virtual {p1}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;->setMethodName(Ljava/lang/String;)Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;

    move-result-object p0

    .line 122
    invoke-virtual {p1}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;->setLineNumber(I)Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;

    return-void
.end method

.method private populateExceptionInfo(Ljava/lang/Throwable;Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;)V
    .registers 5

    .line 105
    invoke-virtual {p1}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    array-length v0, v0

    if-nez v0, :cond_8

    return-void

    .line 109
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    .line 110
    invoke-direct {p0, v0, p2}, Lcom/android/adservices/shared/errorlogging/AbstractAdServicesErrorLogger;->populateClassInfo(Ljava/lang/StackTraceElement;Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;)V

    .line 112
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x2e

    invoke-direct {p0, p1, v0}, Lcom/android/adservices/shared/errorlogging/AbstractAdServicesErrorLogger;->getLastElement(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    .line 113
    invoke-virtual {p2, p0}, Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;->setLastObservedExceptionName(Ljava/lang/String;)Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;

    return-void
.end method


# virtual methods
.method protected abstract isEnabled(I)Z
.end method

.method public logError(II)V
    .registers 5

    .line 40
    new-instance v0, Ljava/lang/Throwable;

    invoke-direct {v0}, Ljava/lang/Throwable;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, p2, v1}, Lcom/android/adservices/shared/errorlogging/AbstractAdServicesErrorLogger;->logErrorInternal(Ljava/lang/Throwable;IIZ)V

    return-void
.end method

.method logErrorInternal(Ljava/lang/Throwable;IIZ)V
    .registers 6

    .line 66
    invoke-virtual {p0, p2}, Lcom/android/adservices/shared/errorlogging/AbstractAdServicesErrorLogger;->isEnabled(I)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 71
    :cond_7
    invoke-static {}, Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats;->builder()Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;->setErrorCode(I)Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;

    move-result-object p2

    invoke-virtual {p2, p3}, Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;->setPpapiName(I)Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;

    move-result-object p2

    if-nez p4, :cond_2a

    .line 73
    invoke-virtual {p1}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p1

    .line 78
    array-length p3, p1

    const/4 p4, 0x3

    if-ge p3, p4, :cond_23

    .line 79
    const-string p0, "Stack trace length less than 3, skipping client error logging"

    invoke-static {p0}, Lcom/android/adservices/shared/util/LogUtil;->w(Ljava/lang/String;)I

    return-void

    :cond_23
    const/4 p3, 0x2

    .line 82
    aget-object p1, p1, p3

    .line 83
    invoke-direct {p0, p1, p2}, Lcom/android/adservices/shared/errorlogging/AbstractAdServicesErrorLogger;->populateClassInfo(Ljava/lang/StackTraceElement;Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;)V

    goto :goto_31

    .line 85
    :cond_2a
    invoke-direct {p0, p1}, Lcom/android/adservices/shared/errorlogging/AbstractAdServicesErrorLogger;->getRootCauseException(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    move-result-object p1

    .line 86
    invoke-direct {p0, p1, p2}, Lcom/android/adservices/shared/errorlogging/AbstractAdServicesErrorLogger;->populateExceptionInfo(Ljava/lang/Throwable;Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;)V

    .line 89
    :goto_31
    iget-object p0, p0, Lcom/android/adservices/shared/errorlogging/AbstractAdServicesErrorLogger;->mStatsdAdServicesErrorLogger:Lcom/android/adservices/shared/errorlogging/StatsdAdServicesErrorLogger;

    invoke-virtual {p2}, Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;->build()Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/android/adservices/shared/errorlogging/StatsdAdServicesErrorLogger;->logAdServicesError(Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats;)V

    return-void
.end method
