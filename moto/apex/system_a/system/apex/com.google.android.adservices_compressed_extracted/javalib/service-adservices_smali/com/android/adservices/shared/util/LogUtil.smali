.class public abstract Lcom/android/adservices/shared/util/LogUtil;
.super Ljava/lang/Object;
.source "LogUtil.java"


# static fields
.field public static final DEBUG:Z

.field public static final VERBOSE:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/4 v0, 0x2

    .line 35
    const-string v1, "adservices-shared"

    invoke-static {v1, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    sput-boolean v0, Lcom/android/adservices/shared/util/LogUtil;->VERBOSE:Z

    const/4 v0, 0x3

    .line 36
    invoke-static {v1, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    sput-boolean v0, Lcom/android/adservices/shared/util/LogUtil;->DEBUG:Z

    return-void
.end method

.method public static varargs d(Ljava/lang/String;[Ljava/lang/Object;)I
    .registers 3

    .line 67
    sget-boolean v0, Lcom/android/adservices/shared/util/LogUtil;->DEBUG:Z

    if-eqz v0, :cond_f

    .line 68
    invoke-static {p0, p1}, Lcom/android/adservices/shared/util/LogUtil;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 69
    const-string p1, "adservices-shared"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0

    :cond_f
    const/4 p0, 0x0

    return p0
.end method

.method private static varargs format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 3

    .line 139
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v0, p0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static v(Ljava/lang/String;)I
    .registers 2

    .line 40
    sget-boolean v0, Lcom/android/adservices/shared/util/LogUtil;->VERBOSE:Z

    if-eqz v0, :cond_b

    .line 41
    const-string v0, "adservices-shared"

    invoke-static {v0, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0

    :cond_b
    const/4 p0, 0x0

    return p0
.end method

.method public static varargs v(Ljava/lang/String;[Ljava/lang/Object;)I
    .registers 3

    .line 49
    sget-boolean v0, Lcom/android/adservices/shared/util/LogUtil;->VERBOSE:Z

    if-eqz v0, :cond_f

    .line 50
    invoke-static {p0, p1}, Lcom/android/adservices/shared/util/LogUtil;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 51
    const-string p1, "adservices-shared"

    invoke-static {p1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0

    :cond_f
    const/4 p0, 0x0

    return p0
.end method

.method public static w(Ljava/lang/String;)I
    .registers 2

    .line 98
    const-string v0, "adservices-shared"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method
