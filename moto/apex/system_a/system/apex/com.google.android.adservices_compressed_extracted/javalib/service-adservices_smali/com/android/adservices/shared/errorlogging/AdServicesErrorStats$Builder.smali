.class public abstract Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;
.super Ljava/lang/Object;
.source "AdServicesErrorStats.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Builder"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract build()Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats;
.end method

.method public abstract setClassName(Ljava/lang/String;)Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;
.end method

.method public abstract setErrorCode(I)Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;
.end method

.method public abstract setLastObservedExceptionName(Ljava/lang/String;)Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;
.end method

.method public abstract setLineNumber(I)Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;
.end method

.method public abstract setMethodName(Ljava/lang/String;)Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;
.end method

.method public abstract setPpapiName(I)Lcom/android/adservices/shared/errorlogging/AdServicesErrorStats$Builder;
.end method
