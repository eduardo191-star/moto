.class abstract Lcom/android/x/ranging/com/google/common/base/Platform;
.super Ljava/lang/Object;
.source "Platform.java"


# static fields
.field private static final patternCompiler:Lcom/android/x/ranging/com/google/common/base/PatternCompiler;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 31
    invoke-static {}, Lcom/android/x/ranging/com/google/common/base/Platform;->loadPatternCompiler()Lcom/android/x/ranging/com/google/common/base/PatternCompiler;

    move-result-object v0

    sput-object v0, Lcom/android/x/ranging/com/google/common/base/Platform;->patternCompiler:Lcom/android/x/ranging/com/google/common/base/PatternCompiler;

    return-void
.end method

.method static emptyToNull(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 80
    invoke-static {p0}, Lcom/android/x/ranging/com/google/common/base/Platform;->stringIsNullOrEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 p0, 0x0

    :cond_7
    return-object p0
.end method

.method private static loadPatternCompiler()Lcom/android/x/ranging/com/google/common/base/PatternCompiler;
    .registers 2

    .line 98
    new-instance v0, Lcom/android/x/ranging/com/google/common/base/Platform$JdkPatternCompiler;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/x/ranging/com/google/common/base/Platform$JdkPatternCompiler;-><init>(Lcom/android/x/ranging/com/google/common/base/Platform$1;)V

    return-object v0
.end method

.method static stringIsNullOrEmpty(Ljava/lang/String;)Z
    .registers 1

    if-eqz p0, :cond_b

    .line 59
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_9

    goto :goto_b

    :cond_9
    const/4 p0, 0x0

    return p0

    :cond_b
    :goto_b
    const/4 p0, 0x1

    return p0
.end method
