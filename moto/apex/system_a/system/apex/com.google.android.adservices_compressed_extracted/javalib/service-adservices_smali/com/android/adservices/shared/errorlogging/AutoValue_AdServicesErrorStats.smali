.class final Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats;
.super Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats;
.source "AutoValue_AdServicesErrorStats.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats$Builder;
    }
.end annotation


# instance fields
.field private final className:Ljava/lang/String;

.field private final errorCode:I

.field private final lastObservedExceptionName:Ljava/lang/String;

.field private final lineNumber:I

.field private final methodName:Ljava/lang/String;

.field private final ppapiName:I


# direct methods
.method private constructor <init>(IILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .registers 7

    .line 26
    invoke-direct {p0}, Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats;-><init>()V

    .line 27
    iput p1, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats;->errorCode:I

    .line 28
    iput p2, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats;->ppapiName:I

    .line 29
    iput-object p3, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats;->className:Ljava/lang/String;

    .line 30
    iput-object p4, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats;->methodName:Ljava/lang/String;

    .line 31
    iput p5, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats;->lineNumber:I

    .line 32
    iput-object p6, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats;->lastObservedExceptionName:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(IILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats-IA;)V
    .registers 8

    .line 0
    invoke-direct/range {p0 .. p6}, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats;-><init>(IILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 82
    :cond_4
    instance-of v1, p1, Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats;

    const/4 v2, 0x0

    if-eqz v1, :cond_48

    .line 83
    check-cast p1, Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats;

    .line 84
    iget v1, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats;->errorCode:I

    invoke-virtual {p1}, Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats;->getErrorCode()I

    move-result v3

    if-ne v1, v3, :cond_48

    iget v1, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats;->ppapiName:I

    .line 85
    invoke-virtual {p1}, Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats;->getPpapiName()I

    move-result v3

    if-ne v1, v3, :cond_48

    iget-object v1, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats;->className:Ljava/lang/String;

    .line 86
    invoke-virtual {p1}, Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats;->getClassName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_48

    iget-object v1, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats;->methodName:Ljava/lang/String;

    .line 87
    invoke-virtual {p1}, Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats;->getMethodName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_48

    iget v1, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats;->lineNumber:I

    .line 88
    invoke-virtual {p1}, Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats;->getLineNumber()I

    move-result v3

    if-ne v1, v3, :cond_48

    iget-object p0, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats;->lastObservedExceptionName:Ljava/lang/String;

    .line 89
    invoke-virtual {p1}, Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats;->getLastObservedExceptionName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_48

    return v0

    :cond_48
    return v2
.end method

.method public getClassName()Ljava/lang/String;
    .registers 1

    .line 47
    iget-object p0, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats;->className:Ljava/lang/String;

    return-object p0
.end method

.method public getErrorCode()I
    .registers 1

    .line 37
    iget p0, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats;->errorCode:I

    return p0
.end method

.method public getLastObservedExceptionName()Ljava/lang/String;
    .registers 1

    .line 62
    iget-object p0, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats;->lastObservedExceptionName:Ljava/lang/String;

    return-object p0
.end method

.method public getLineNumber()I
    .registers 1

    .line 57
    iget p0, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats;->lineNumber:I

    return p0
.end method

.method public getMethodName()Ljava/lang/String;
    .registers 1

    .line 52
    iget-object p0, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats;->methodName:Ljava/lang/String;

    return-object p0
.end method

.method public getPpapiName()I
    .registers 1

    .line 42
    iget p0, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats;->ppapiName:I

    return p0
.end method

.method public hashCode()I
    .registers 4

    .line 98
    iget v0, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats;->errorCode:I

    const v1, 0xf4243

    xor-int/2addr v0, v1

    mul-int/2addr v0, v1

    .line 100
    iget v2, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats;->ppapiName:I

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 102
    iget-object v2, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats;->className:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 104
    iget-object v2, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats;->methodName:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 106
    iget v2, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats;->lineNumber:I

    xor-int/2addr v0, v2

    mul-int/2addr v0, v1

    .line 108
    iget-object p0, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats;->lastObservedExceptionName:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    xor-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 67
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AdServicesErrorStats{errorCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats;->errorCode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", ppapiName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats;->ppapiName:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", className="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats;->className:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", methodName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats;->methodName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", lineNumber="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats;->lineNumber:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", lastObservedExceptionName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats;->lastObservedExceptionName:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
