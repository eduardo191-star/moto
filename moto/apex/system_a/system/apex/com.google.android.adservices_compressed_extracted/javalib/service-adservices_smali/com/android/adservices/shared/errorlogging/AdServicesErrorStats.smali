.class public abstract Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats;
.super Ljava/lang/Object;
.source "AdServicesErrorStats.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static builder()Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;
    .registers 2

    .line 47
    new-instance v0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats$Builder;

    invoke-direct {v0}, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats$Builder;-><init>()V

    .line 48
    const-string v1, ""

    invoke-virtual {v0, v1}, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats$Builder;->setClassName(Ljava/lang/String;)Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;

    move-result-object v0

    .line 49
    invoke-virtual {v0, v1}, Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;->setMethodName(Ljava/lang/String;)Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;

    move-result-object v0

    .line 50
    invoke-virtual {v0, v1}, Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;->setLastObservedExceptionName(Ljava/lang/String;)Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;

    move-result-object v0

    const/4 v1, 0x0

    .line 51
    invoke-virtual {v0, v1}, Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;->setLineNumber(I)Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;

    move-result-object v0

    .line 52
    invoke-virtual {v0, v1}, Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;->setPpapiName(I)Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public abstract getClassName()Ljava/lang/String;
.end method

.method public abstract getErrorCode()I
.end method

.method public abstract getLastObservedExceptionName()Ljava/lang/String;
.end method

.method public abstract getLineNumber()I
.end method

.method public abstract getMethodName()Ljava/lang/String;
.end method

.method public abstract getPpapiName()I
.end method
