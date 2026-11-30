.class final Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats$Builder;
.super Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;
.source "AutoValue_AdServicesErrorStats.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Builder"
.end annotation


# instance fields
.field private className:Ljava/lang/String;

.field private errorCode:I

.field private lastObservedExceptionName:Ljava/lang/String;

.field private lineNumber:I

.field private methodName:Ljava/lang/String;

.field private ppapiName:I

.field private set$0:B


# direct methods
.method constructor <init>()V
    .registers 1

    .line 120
    invoke-direct {p0}, Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats;
    .registers 11

    .line 166
    iget-byte v0, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats$Builder;->set$0:B

    const/4 v1, 0x7

    if-ne v0, v1, :cond_1f

    iget-object v5, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats$Builder;->className:Ljava/lang/String;

    if-eqz v5, :cond_1f

    iget-object v6, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats$Builder;->methodName:Ljava/lang/String;

    if-eqz v6, :cond_1f

    iget-object v8, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats$Builder;->lastObservedExceptionName:Ljava/lang/String;

    if-nez v8, :cond_12

    goto :goto_1f

    .line 191
    :cond_12
    new-instance v2, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats;

    iget v3, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats$Builder;->errorCode:I

    iget v4, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats$Builder;->ppapiName:I

    iget v7, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats$Builder;->lineNumber:I

    const/4 v9, 0x0

    invoke-direct/range {v2 .. v9}, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats;-><init>(IILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats-IA;)V

    return-object v2

    .line 170
    :cond_1f
    :goto_1f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 171
    iget-byte v1, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats$Builder;->set$0:B

    and-int/lit8 v1, v1, 0x1

    if-nez v1, :cond_2f

    .line 172
    const-string v1, " errorCode"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 174
    :cond_2f
    iget-byte v1, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats$Builder;->set$0:B

    and-int/lit8 v1, v1, 0x2

    if-nez v1, :cond_3a

    .line 175
    const-string v1, " ppapiName"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 177
    :cond_3a
    iget-object v1, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats$Builder;->className:Ljava/lang/String;

    if-nez v1, :cond_43

    .line 178
    const-string v1, " className"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 180
    :cond_43
    iget-object v1, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats$Builder;->methodName:Ljava/lang/String;

    if-nez v1, :cond_4c

    .line 181
    const-string v1, " methodName"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 183
    :cond_4c
    iget-byte v1, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats$Builder;->set$0:B

    and-int/lit8 v1, v1, 0x4

    if-nez v1, :cond_57

    .line 184
    const-string v1, " lineNumber"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 186
    :cond_57
    iget-object p0, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats$Builder;->lastObservedExceptionName:Ljava/lang/String;

    if-nez p0, :cond_60

    .line 187
    const-string p0, " lastObservedExceptionName"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 189
    :cond_60
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Missing required properties:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setClassName(Ljava/lang/String;)Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;
    .registers 2

    if-eqz p1, :cond_5

    .line 139
    iput-object p1, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats$Builder;->className:Ljava/lang/String;

    return-object p0

    .line 137
    :cond_5
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null className"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setErrorCode(I)Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;
    .registers 2

    .line 124
    iput p1, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats$Builder;->errorCode:I

    .line 125
    iget-byte p1, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats$Builder;->set$0:B

    or-int/lit8 p1, p1, 0x1

    int-to-byte p1, p1

    iput-byte p1, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats$Builder;->set$0:B

    return-object p0
.end method

.method public setLastObservedExceptionName(Ljava/lang/String;)Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;
    .registers 2

    if-eqz p1, :cond_5

    .line 161
    iput-object p1, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats$Builder;->lastObservedExceptionName:Ljava/lang/String;

    return-object p0

    .line 159
    :cond_5
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null lastObservedExceptionName"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setLineNumber(I)Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;
    .registers 2

    .line 152
    iput p1, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats$Builder;->lineNumber:I

    .line 153
    iget-byte p1, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats$Builder;->set$0:B

    or-int/lit8 p1, p1, 0x4

    int-to-byte p1, p1

    iput-byte p1, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats$Builder;->set$0:B

    return-object p0
.end method

.method public setMethodName(Ljava/lang/String;)Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;
    .registers 2

    if-eqz p1, :cond_5

    .line 147
    iput-object p1, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats$Builder;->methodName:Ljava/lang/String;

    return-object p0

    .line 145
    :cond_5
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "Null methodName"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setPpapiName(I)Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;
    .registers 2

    .line 130
    iput p1, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats$Builder;->ppapiName:I

    .line 131
    iget-byte p1, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats$Builder;->set$0:B

    or-int/lit8 p1, p1, 0x2

    int-to-byte p1, p1

    iput-byte p1, p0, Lcom/android/adservices/shared/errorlogging/AutoValue_AdServicesErrorStats$Builder;->set$0:B

    return-object p0
.end method
