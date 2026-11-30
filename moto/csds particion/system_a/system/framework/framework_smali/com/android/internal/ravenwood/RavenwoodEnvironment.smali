.class public final Lcom/android/internal/ravenwood/RavenwoodEnvironment;
.super Ljava/lang/Object;
.source "RavenwoodEnvironment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/ravenwood/RavenwoodEnvironment$Workaround;
    }
.end annotation


# static fields
.field public static final blacklist TAG:Ljava/lang/String; = "RavenwoodEnvironment"

.field private static blacklist sInstance:Lcom/android/internal/ravenwood/RavenwoodEnvironment;

.field private static blacklist sWorkaround:Lcom/android/internal/ravenwood/RavenwoodEnvironment$Workaround;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 29
    new-instance v0, Lcom/android/internal/ravenwood/RavenwoodEnvironment;

    invoke-direct {v0}, Lcom/android/internal/ravenwood/RavenwoodEnvironment;-><init>()V

    sput-object v0, Lcom/android/internal/ravenwood/RavenwoodEnvironment;->sInstance:Lcom/android/internal/ravenwood/RavenwoodEnvironment;

    .line 30
    new-instance v0, Lcom/android/internal/ravenwood/RavenwoodEnvironment$Workaround;

    invoke-direct {v0}, Lcom/android/internal/ravenwood/RavenwoodEnvironment$Workaround;-><init>()V

    sput-object v0, Lcom/android/internal/ravenwood/RavenwoodEnvironment;->sWorkaround:Lcom/android/internal/ravenwood/RavenwoodEnvironment$Workaround;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    invoke-virtual {p0}, Lcom/android/internal/ravenwood/RavenwoodEnvironment;->isRunningOnRavenwood()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 34
    invoke-static {}, Lcom/android/internal/ravenwood/RavenwoodEnvironment;->ensureRavenwoodInitializedInternal()V

    .line 36
    :cond_c
    return-void
.end method

.method public static blacklist ensureRavenwoodInitialized()V
    .registers 0

    .line 51
    return-void
.end method

.method private static blacklist ensureRavenwoodInitialized$ravenwood()V
    .registers 0

    .line 54
    invoke-static {}, Lcom/android/internal/ravenwood/RavenwoodEnvironment;->getInstance()Lcom/android/internal/ravenwood/RavenwoodEnvironment;

    .line 55
    return-void
.end method

.method private static native blacklist ensureRavenwoodInitializedInternal()V
.end method

.method public static blacklist getInstance()Lcom/android/internal/ravenwood/RavenwoodEnvironment;
    .registers 1

    .line 42
    sget-object v0, Lcom/android/internal/ravenwood/RavenwoodEnvironment;->sInstance:Lcom/android/internal/ravenwood/RavenwoodEnvironment;

    return-object v0
.end method

.method private blacklist isRunningOnRavenwood$ravenwood()Z
    .registers 2

    .line 78
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist workaround()Lcom/android/internal/ravenwood/RavenwoodEnvironment$Workaround;
    .registers 2

    .line 85
    invoke-static {}, Lcom/android/internal/ravenwood/RavenwoodEnvironment;->getInstance()Lcom/android/internal/ravenwood/RavenwoodEnvironment;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/ravenwood/RavenwoodEnvironment;->isRunningOnRavenwood()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 86
    sget-object v0, Lcom/android/internal/ravenwood/RavenwoodEnvironment;->sWorkaround:Lcom/android/internal/ravenwood/RavenwoodEnvironment$Workaround;

    return-object v0

    .line 88
    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Workaround can only be used on Ravenwood"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public blacklist isRunningOnRavenwood()Z
    .registers 2

    .line 74
    const/4 v0, 0x0

    return v0
.end method
