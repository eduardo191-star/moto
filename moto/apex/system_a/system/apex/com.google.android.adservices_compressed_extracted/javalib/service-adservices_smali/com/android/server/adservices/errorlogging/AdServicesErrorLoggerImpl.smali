.class public final Lcom/android/server/adservices/errorlogging/AdServicesErrorLoggerImpl;
.super Lcom/android/adservices/shared/errorlogging/AbstractAdServicesErrorLogger;
.source "AdServicesErrorLoggerImpl.java"


# static fields
.field private static final INSTANCE:Lcom/android/adservices/shared/errorlogging/AdServicesErrorLogger;


# instance fields
.field private final mFlags:Lcom/android/server/adservices/Flags;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 33
    new-instance v0, Lcom/android/server/adservices/errorlogging/AdServicesErrorLoggerImpl;

    .line 35
    invoke-static {}, Lcom/android/server/adservices/FlagsFactory;->getFlags()Lcom/android/server/adservices/Flags;

    move-result-object v1

    invoke-static {}, Lcom/android/adservices/shared/errorlogging/StatsdAdServicesErrorLoggerImpl;->getInstance()Lcom/android/adservices/shared/errorlogging/StatsdAdServicesErrorLogger;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/android/server/adservices/errorlogging/AdServicesErrorLoggerImpl;-><init>(Lcom/android/server/adservices/Flags;Lcom/android/adservices/shared/errorlogging/StatsdAdServicesErrorLogger;)V

    sput-object v0, Lcom/android/server/adservices/errorlogging/AdServicesErrorLoggerImpl;->INSTANCE:Lcom/android/adservices/shared/errorlogging/AdServicesErrorLogger;

    return-void
.end method

.method constructor <init>(Lcom/android/server/adservices/Flags;Lcom/android/adservices/shared/errorlogging/StatsdAdServicesErrorLogger;)V
    .registers 3

    .line 42
    invoke-direct {p0, p2}, Lcom/android/adservices/shared/errorlogging/AbstractAdServicesErrorLogger;-><init>(Lcom/android/adservices/shared/errorlogging/StatsdAdServicesErrorLogger;)V

    .line 43
    iput-object p1, p0, Lcom/android/server/adservices/errorlogging/AdServicesErrorLoggerImpl;->mFlags:Lcom/android/server/adservices/Flags;

    return-void
.end method

.method public static getInstance()Lcom/android/adservices/shared/errorlogging/AdServicesErrorLogger;
    .registers 1

    .line 47
    sget-object v0, Lcom/android/server/adservices/errorlogging/AdServicesErrorLoggerImpl;->INSTANCE:Lcom/android/adservices/shared/errorlogging/AdServicesErrorLogger;

    return-object v0
.end method


# virtual methods
.method protected isEnabled(I)Z
    .registers 2

    .line 52
    iget-object p0, p0, Lcom/android/server/adservices/errorlogging/AdServicesErrorLoggerImpl;->mFlags:Lcom/android/server/adservices/Flags;

    invoke-interface {p0}, Lcom/android/server/adservices/Flags;->getEnableCelForSystemServer()Z

    move-result p0

    return p0
.end method
