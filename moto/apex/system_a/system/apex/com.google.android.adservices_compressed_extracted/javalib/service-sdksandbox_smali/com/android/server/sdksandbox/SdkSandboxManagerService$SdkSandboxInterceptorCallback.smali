.class Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback;
.super Ljava/lang/Object;
.source "SdkSandboxManagerService.java"

# interfaces
.implements Lcom/android/server/wm/ActivityInterceptorCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sdksandbox/SdkSandboxManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SdkSandboxInterceptorCallback"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;


# direct methods
.method private constructor <init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)V
    .registers 2

    .line 2097
    iput-object p1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/SdkSandboxManagerService-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback;-><init>(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)V

    return-void
.end method

.method private getInterceptCase(Lcom/android/server/wm/ActivityInterceptorCallback$ActivityInterceptorInfo;)Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;
    .registers 5

    .line 2106
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityInterceptorCallback$ActivityInterceptorInfo;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-nez v0, :cond_9

    .line 2108
    sget-object p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;->NO_INTERCEPT:Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;

    return-object p0

    .line 2112
    :cond_9
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {v1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$fgetmContext(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Landroid/content/Context;

    move-result-object v1

    .line 2113
    invoke-static {v1, v0}, Landroid/app/sdksandbox/sandboxactivity/SdkSandboxActivityAuthority;->isSdkSandboxActivityIntent(Landroid/content/Context;Landroid/content/Intent;)Z

    move-result v1

    if-eqz v1, :cond_63

    .line 2115
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$fgetmContext(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Landroid/content/Context;

    move-result-object p0

    .line 2116
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/pm/PackageManager;->getSdkSandboxPackageName()Ljava/lang/String;

    move-result-object p0

    .line 2119
    invoke-virtual {v0}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_60

    .line 2120
    invoke-virtual {v0}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_60

    .line 2121
    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_60

    .line 2122
    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v1, "android.app.sdksandbox.action.START_SANDBOXED_ACTIVITY"

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_46

    goto :goto_60

    .line 2127
    :cond_46
    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object p1

    if-eqz p1, :cond_5d

    .line 2128
    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5d

    .line 2129
    sget-object p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;->NO_INTERCEPT:Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;

    return-object p0

    .line 2132
    :cond_5d
    sget-object p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;->SANDBOXED_ACTIVITY:Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;

    return-object p0

    .line 2123
    :cond_60
    :goto_60
    sget-object p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;->NO_INTERCEPT:Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;

    return-object p0

    .line 2136
    :cond_63
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityInterceptorCallback$ActivityInterceptorInfo;->getActivityInfo()Landroid/content/pm/ActivityInfo;

    move-result-object v0

    if-eqz v0, :cond_b9

    .line 2137
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityInterceptorCallback$ActivityInterceptorInfo;->getActivityInfo()Landroid/content/pm/ActivityInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v0, :cond_b9

    .line 2138
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityInterceptorCallback$ActivityInterceptorInfo;->getActivityInfo()Landroid/content/pm/ActivityInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    if-eqz v0, :cond_b9

    .line 2139
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityInterceptorCallback$ActivityInterceptorInfo;->getCallingUid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->isSdkSandboxUid(I)Z

    move-result v0

    if-eqz v0, :cond_b9

    .line 2140
    invoke-static {}, Lcom/android/sdksandbox/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-nez v0, :cond_8c

    goto :goto_b9

    .line 2143
    :cond_8c
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityInterceptorCallback$ActivityInterceptorInfo;->getActivityInfo()Landroid/content/pm/ActivityInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 2144
    iget-object v1, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-virtual {p1}, Lcom/android/server/wm/ActivityInterceptorCallback$ActivityInterceptorInfo;->getCallingPid()I

    move-result v2

    invoke-virtual {p1}, Lcom/android/server/wm/ActivityInterceptorCallback$ActivityInterceptorInfo;->getCallingUid()I

    move-result p1

    invoke-static {v1, v2, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$misSdkSandboxAllowedToStartActivities(Lcom/android/server/sdksandbox/SdkSandboxManagerService;II)Z

    move-result p1

    if-eqz p1, :cond_b6

    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    new-instance p1, Lcom/android/server/sdksandbox/CallingInfo;

    iget v1, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-direct {p1, v1, v0}, Lcom/android/server/sdksandbox/CallingInfo;-><init>(ILjava/lang/String;)V

    .line 2145
    invoke-static {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$misInstrumentationRunning(Lcom/android/server/sdksandbox/SdkSandboxManagerService;Lcom/android/server/sdksandbox/CallingInfo;)Z

    move-result p0

    if-eqz p0, :cond_b6

    .line 2147
    sget-object p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;->INSTRUMENTATION_ACTIVITY:Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;

    return-object p0

    .line 2150
    :cond_b6
    sget-object p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;->NO_INTERCEPT:Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;

    return-object p0

    .line 2141
    :cond_b9
    :goto_b9
    sget-object p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;->NO_INTERCEPT:Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;

    return-object p0
.end method


# virtual methods
.method public onInterceptActivityLaunch(Lcom/android/server/wm/ActivityInterceptorCallback$ActivityInterceptorInfo;)Lcom/android/server/wm/ActivityInterceptorCallback$ActivityInterceptResult;
    .registers 11

    .line 2159
    invoke-direct {p0, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback;->getInterceptCase(Lcom/android/server/wm/ActivityInterceptorCallback$ActivityInterceptorInfo;)Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback$InterceptCase;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    const-string v1, "onInterceptActivityLaunch failed for: "

    const-string v2, "SdkSandboxManager"

    const/4 v3, 0x1

    if-eqz v0, :cond_73

    if-eq v0, v3, :cond_13

    const/4 p0, 0x0

    return-object p0

    .line 2198
    :cond_13
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityInterceptorCallback$ActivityInterceptorInfo;->getActivityInfo()Landroid/content/pm/ActivityInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {p1}, Lcom/android/server/wm/ActivityInterceptorCallback$ActivityInterceptorInfo;->getCallingUid()I

    move-result v4

    iput v4, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 2199
    new-instance v0, Lcom/android/server/sdksandbox/CallingInfo;

    .line 2201
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityInterceptorCallback$ActivityInterceptorInfo;->getCallingUid()I

    move-result v4

    .line 2202
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityInterceptorCallback$ActivityInterceptorInfo;->getActivityInfo()Landroid/content/pm/ActivityInfo;

    move-result-object v5

    iget-object v5, v5, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v5, v5, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-direct {v0, v4, v5}, Lcom/android/server/sdksandbox/CallingInfo;-><init>(ILjava/lang/String;)V

    .line 2204
    :try_start_30
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityInterceptorCallback$ActivityInterceptorInfo;->getActivityInfo()Landroid/content/pm/ActivityInfo;

    move-result-object v4

    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$fgetmInjector(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    move-result-object p0

    .line 2206
    invoke-virtual {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->getSdkSandboxServiceProvider()Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;

    move-result-object p0

    .line 2207
    invoke-interface {p0, v0}, Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;->toSandboxProcessNameForInstrumentation(Lcom/android/server/sdksandbox/CallingInfo;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v4, Landroid/content/pm/ActivityInfo;->processName:Ljava/lang/String;
    :try_end_44
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_30 .. :try_end_44} :catch_52

    .line 2215
    new-instance p0, Lcom/android/server/wm/ActivityInterceptorCallback$ActivityInterceptResult;

    .line 2216
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityInterceptorCallback$ActivityInterceptorInfo;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/server/wm/ActivityInterceptorCallback$ActivityInterceptorInfo;->getCheckedOptions()Landroid/app/ActivityOptions;

    move-result-object p1

    invoke-direct {p0, v0, p1, v3}, Lcom/android/server/wm/ActivityInterceptorCallback$ActivityInterceptResult;-><init>(Landroid/content/Intent;Landroid/app/ActivityOptions;Z)V

    return-object p0

    :catch_52
    move-exception p0

    .line 2209
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2211
    invoke-virtual {v0}, Lcom/android/server/sdksandbox/CallingInfo;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2209
    invoke-static {v2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2213
    new-instance p1, Ljava/lang/SecurityException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 2161
    :cond_73
    iget-object v0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$fgetmInjector(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v4

    .line 2163
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityInterceptorCallback$ActivityInterceptorInfo;->getActivityInfo()Landroid/content/pm/ActivityInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    .line 2164
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityInterceptorCallback$ActivityInterceptorInfo;->getCallingUid()I

    move-result v6

    invoke-static {v6}, Landroid/os/Process;->toSdkSandboxUid(I)I

    move-result v6

    iput v6, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 2165
    new-instance v0, Lcom/android/server/sdksandbox/CallingInfo;

    .line 2166
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityInterceptorCallback$ActivityInterceptorInfo;->getCallingUid()I

    move-result v6

    invoke-virtual {p1}, Lcom/android/server/wm/ActivityInterceptorCallback$ActivityInterceptorInfo;->getCallingPackage()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0, v6, v7}, Lcom/android/server/sdksandbox/CallingInfo;-><init>(ILjava/lang/String;)V

    const/4 v6, 0x7

    .line 2168
    :try_start_9b
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityInterceptorCallback$ActivityInterceptorInfo;->getActivityInfo()Landroid/content/pm/ActivityInfo;

    move-result-object v7

    iget-object v8, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {v8}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$fgetmInjector(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    move-result-object v8

    .line 2170
    invoke-virtual {v8}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->getSdkSandboxServiceProvider()Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;

    move-result-object v8

    .line 2171
    invoke-interface {v8, v0}, Lcom/android/server/sdksandbox/SdkSandboxServiceProvider;->toSandboxProcessName(Lcom/android/server/sdksandbox/CallingInfo;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v7, Landroid/content/pm/ActivityInfo;->processName:Ljava/lang/String;
    :try_end_af
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_9b .. :try_end_af} :catch_d0

    .line 2185
    new-instance v0, Lcom/android/server/wm/ActivityInterceptorCallback$ActivityInterceptResult;

    .line 2187
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityInterceptorCallback$ActivityInterceptorInfo;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {p1}, Lcom/android/server/wm/ActivityInterceptorCallback$ActivityInterceptorInfo;->getCheckedOptions()Landroid/app/ActivityOptions;

    move-result-object v2

    invoke-direct {v0, v1, v2, v3}, Lcom/android/server/wm/ActivityInterceptorCallback$ActivityInterceptResult;-><init>(Landroid/content/Intent;Landroid/app/ActivityOptions;Z)V

    .line 2188
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$fgetmInjector(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    move-result-object v1

    .line 2193
    invoke-virtual {v1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v1

    sub-long/2addr v1, v4

    long-to-int v1, v1

    .line 2194
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityInterceptorCallback$ActivityInterceptorInfo;->getCallingUid()I

    move-result p1

    .line 2188
    invoke-static {p0, v6, v3, v1, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$mlogSandboxActivityApiLatency(Lcom/android/server/sdksandbox/SdkSandboxManagerService;IIII)V

    return-object v0

    :catch_d0
    move-exception v3

    .line 2173
    iget-object p0, p0, Lcom/android/server/sdksandbox/SdkSandboxManagerService$SdkSandboxInterceptorCallback;->this$0:Lcom/android/server/sdksandbox/SdkSandboxManagerService;

    invoke-static {p0}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$fgetmInjector(Lcom/android/server/sdksandbox/SdkSandboxManagerService;)Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;

    move-result-object v7

    .line 2177
    invoke-virtual {v7}, Lcom/android/server/sdksandbox/SdkSandboxManagerService$Injector;->elapsedRealtime()J

    move-result-wide v7

    sub-long/2addr v7, v4

    long-to-int v4, v7

    .line 2178
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityInterceptorCallback$ActivityInterceptorInfo;->getCallingUid()I

    move-result p1

    const/4 v5, 0x3

    .line 2173
    invoke-static {p0, v6, v5, v4, p1}, Lcom/android/server/sdksandbox/SdkSandboxManagerService;->-$$Nest$mlogSandboxActivityApiLatency(Lcom/android/server/sdksandbox/SdkSandboxManagerService;IIII)V

    .line 2179
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2181
    invoke-virtual {v0}, Lcom/android/server/sdksandbox/CallingInfo;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 2179
    invoke-static {v2, p0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2183
    new-instance p0, Ljava/lang/SecurityException;

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
