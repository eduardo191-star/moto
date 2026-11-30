.class public final Lcom/android/adservices/shared/errorlogging/StatsdAdServicesErrorLoggerImpl;
.super Ljava/lang/Object;
.source "StatsdAdServicesErrorLoggerImpl.java"

# interfaces
.implements Lcom/android/adservices/shared/errorlogging/StatsdAdServicesErrorLogger;


# static fields
.field private static final sStatsdAdServicesErrorLogger:Lcom/android/adservices/shared/errorlogging/StatsdAdServicesErrorLogger;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 26
    new-instance v0, Lcom/android/adservices/shared/errorlogging/StatsdAdServicesErrorLoggerImpl;

    invoke-direct {v0}, Lcom/android/adservices/shared/errorlogging/StatsdAdServicesErrorLoggerImpl;-><init>()V

    sput-object v0, Lcom/android/adservices/shared/errorlogging/StatsdAdServicesErrorLoggerImpl;->sStatsdAdServicesErrorLogger:Lcom/android/adservices/shared/errorlogging/StatsdAdServicesErrorLogger;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/android/adservices/shared/errorlogging/StatsdAdServicesErrorLogger;
    .registers 1

    .line 34
    sget-object v0, Lcom/android/adservices/shared/errorlogging/StatsdAdServicesErrorLoggerImpl;->sStatsdAdServicesErrorLogger:Lcom/android/adservices/shared/errorlogging/StatsdAdServicesErrorLogger;

    return-object v0
.end method


# virtual methods
.method public logAdServicesError(Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats;)V
    .registers 9

    .line 41
    invoke-virtual {p1}, Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats;->getErrorCode()I

    move-result v1

    .line 42
    invoke-virtual {p1}, Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats;->getPpapiName()I

    move-result v2

    .line 43
    invoke-virtual {p1}, Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats;->getClassName()Ljava/lang/String;

    move-result-object v3

    .line 44
    invoke-virtual {p1}, Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats;->getMethodName()Ljava/lang/String;

    move-result-object v4

    .line 45
    invoke-virtual {p1}, Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats;->getLineNumber()I

    move-result v5

    .line 46
    invoke-virtual {p1}, Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats;->getLastObservedExceptionName()Ljava/lang/String;

    move-result-object v6

    const/16 v0, 0x296

    .line 39
    invoke-static/range {v0 .. v6}, Lcom/android/adservices/service/stats/AdServicesStatsLog;->write(IIILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method
