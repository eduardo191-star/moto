.class final enum Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;
.super Ljava/lang/Enum;
.source "SdkSandboxManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "InterceptCase"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;

.field public static final enum INSTRUMENTATION_ACTIVITY:Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;

.field public static final enum NO_INTERCEPT:Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;

.field public static final enum SANDBOXED_ACTIVITY:Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;


# direct methods
.method private static synthetic $values()[Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;
    .registers 3

    .line 2099
    sget-object v0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;->SANDBOXED_ACTIVITY:Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;

    sget-object v1, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;->INSTRUMENTATION_ACTIVITY:Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;

    sget-object v2, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;->NO_INTERCEPT:Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;

    filled-new-array {v0, v1, v2}, [Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 2100
    new-instance v0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;

    const-string v1, "SANDBOXED_ACTIVITY"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;->SANDBOXED_ACTIVITY:Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;

    .line 2101
    new-instance v0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;

    const-string v1, "INSTRUMENTATION_ACTIVITY"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;->INSTRUMENTATION_ACTIVITY:Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;

    .line 2102
    new-instance v0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;

    const-string v1, "NO_INTERCEPT"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;->NO_INTERCEPT:Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;

    .line 2099
    invoke-static {}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;->$values()[Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;

    move-result-object v0

    sput-object v0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;->$VALUES:[Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 2099
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;
    .registers 2

    .line 2099
    const-class v0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;

    return-object p0
.end method

.method public static values()[Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;
    .registers 1

    .line 2099
    sget-object v0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;->$VALUES:[Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;

    invoke-virtual {v0}, [Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;

    return-object v0
.end method
