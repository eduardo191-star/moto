.class public abstract Lcom/android/adservices/shared/system/SystemContextSingleton;
.super Ljava/lang/Object;
.source "SystemContextSingleton.java"


# static fields
.field public static final ERROR_MESSAGE_SET_NOT_CALLED:Ljava/lang/String; = "set() not called yet"

.field private static sContext:Landroid/content/Context;


# direct methods
.method public static get()Landroid/content/Context;
    .registers 2

    .line 56
    sget-object v0, Lcom/android/adservices/shared/system/SystemContextSingleton;->sContext:Landroid/content/Context;

    if-eqz v0, :cond_5

    return-object v0

    .line 57
    :cond_5
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "set() not called yet"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static getForTests()Landroid/content/Context;
    .registers 2

    .line 97
    sget-object v0, Lcom/android/adservices/shared/system/SystemContextSingleton;->sContext:Landroid/content/Context;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "getForTests(): returning %s"

    invoke-static {v1, v0}, Lcom/android/adservices/shared/system/SystemContextSingleton;->logI(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 98
    sget-object v0, Lcom/android/adservices/shared/system/SystemContextSingleton;->sContext:Landroid/content/Context;

    return-object v0
.end method

.method private static varargs logI(Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 3

    .line 122
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-static {v0, p0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 123
    const-string p1, "SystemCtxSingleton"

    invoke-static {p1, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static set(Landroid/content/Context;)Landroid/content/Context;
    .registers 4

    .line 70
    const-string v0, "context cannot be null"

    invoke-static {p0, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 73
    sget-object v0, Lcom/android/adservices/shared/system/SystemContextSingleton;->sContext:Landroid/content/Context;

    if-nez v0, :cond_17

    .line 74
    sput-object p0, Lcom/android/adservices/shared/system/SystemContextSingleton;->sContext:Landroid/content/Context;

    .line 75
    const-string v0, "Set singleton context as %s"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/adservices/shared/system/SystemContextSingleton;->logI(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 76
    sget-object p0, Lcom/android/adservices/shared/system/SystemContextSingleton;->sContext:Landroid/content/Context;

    return-object p0

    :cond_17
    if-ne v0, p0, :cond_1a

    return-object v0

    .line 82
    :cond_1a
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Trying to set context as "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ", but it was already set as "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Lcom/android/adservices/shared/system/SystemContextSingleton;->sContext:Landroid/content/Context;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static setForTests(Landroid/content/Context;)Landroid/content/Context;
    .registers 4

    .line 113
    sget-object v0, Lcom/android/adservices/shared/system/SystemContextSingleton;->sContext:Landroid/content/Context;

    .line 114
    const-string v1, "setForTests(): from %s to %s."

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/android/adservices/shared/system/SystemContextSingleton;->logI(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 115
    sput-object p0, Lcom/android/adservices/shared/system/SystemContextSingleton;->sContext:Landroid/content/Context;

    return-object v0
.end method
