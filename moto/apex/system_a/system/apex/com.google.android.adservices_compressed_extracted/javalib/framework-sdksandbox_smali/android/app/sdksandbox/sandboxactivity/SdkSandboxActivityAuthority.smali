.class public abstract Landroid/app/sdksandbox/sandboxactivity/SdkSandboxActivityAuthority;
.super Ljava/lang/Object;
.source "SdkSandboxActivityAuthority.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/app/sdksandbox/sandboxactivity/SdkSandboxActivityAuthority$InstanceHolder;,
        Landroid/app/sdksandbox/sandboxactivity/SdkSandboxActivityAuthority$SdkSandboxActivityAuthorityImpl;
    }
.end annotation


# static fields
.field private static blacklist sCachedSdkSandboxPackageName:Ljava/lang/String;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 41
    const/4 v0, 0x0

    sput-object v0, Landroid/app/sdksandbox/sandboxactivity/SdkSandboxActivityAuthority;->sCachedSdkSandboxPackageName:Ljava/lang/String;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/app/sdksandbox/sandboxactivity/SdkSandboxActivityAuthority-IA;)V
    .registers 2

    invoke-direct {p0}, Landroid/app/sdksandbox/sandboxactivity/SdkSandboxActivityAuthority;-><init>()V

    return-void
.end method

.method private static blacklist getCachedSdkSandboxPackageName(Landroid/content/Context;)Ljava/lang/String;
    .registers 2
    .param p0, "context"    # Landroid/content/Context;

    .line 107
    sget-object v0, Landroid/app/sdksandbox/sandboxactivity/SdkSandboxActivityAuthority;->sCachedSdkSandboxPackageName:Ljava/lang/String;

    if-nez v0, :cond_e

    .line 108
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/pm/PackageManager;->getSdkSandboxPackageName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/app/sdksandbox/sandboxactivity/SdkSandboxActivityAuthority;->sCachedSdkSandboxPackageName:Ljava/lang/String;

    .line 110
    :cond_e
    sget-object v0, Landroid/app/sdksandbox/sandboxactivity/SdkSandboxActivityAuthority;->sCachedSdkSandboxPackageName:Ljava/lang/String;

    return-object v0
.end method

.method public static blacklist getInstance()Landroid/app/sdksandbox/sandboxactivity/SdkSandboxActivityAuthority;
    .registers 1

    .line 46
    invoke-static {}, Landroid/app/sdksandbox/sandboxactivity/SdkSandboxActivityAuthority$InstanceHolder;->-$$Nest$sfgetINSTANCE()Landroid/app/sdksandbox/sandboxactivity/SdkSandboxActivityAuthority;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist isSdkSandboxActivityIntent(Landroid/content/Context;Landroid/content/Intent;)Z
    .registers 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "intent"    # Landroid/content/Intent;
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 63
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 64
    return v0

    .line 66
    :cond_4
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_18

    .line 67
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    const-string v3, "android.app.sdksandbox.action.START_SANDBOXED_ACTIVITY"

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    .line 68
    return v2

    .line 70
    :cond_18
    invoke-static {p0}, Landroid/app/sdksandbox/sandboxactivity/SdkSandboxActivityAuthority;->getCachedSdkSandboxPackageName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 71
    .local v1, "sandboxPackageName":Ljava/lang/String;
    invoke-virtual {p1}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2d

    invoke-virtual {p1}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2d

    .line 72
    return v2

    .line 74
    :cond_2d
    invoke-virtual {p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v3

    if-eqz v3, :cond_42

    .line 75
    invoke-virtual {p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_42

    .line 76
    return v2

    .line 78
    :cond_42
    return v0
.end method


# virtual methods
.method public blacklist getActivityContextInfo(Landroid/content/Intent;)Landroid/app/sdksandbox/sandboxactivity/ActivityContextInfo;
    .registers 7
    .param p1, "intent"    # Landroid/content/Intent;

    .line 95
    invoke-static {}, Landroid/app/sdksandbox/sdkprovider/SdkSandboxActivityRegistry;->getInstance()Landroid/app/sdksandbox/sdkprovider/SdkSandboxActivityRegistry;

    move-result-object v0

    .line 96
    .local v0, "registry":Landroid/app/sdksandbox/sdkprovider/SdkSandboxActivityRegistry;
    invoke-virtual {v0, p1}, Landroid/app/sdksandbox/sdkprovider/SdkSandboxActivityRegistry;->getContextInfo(Landroid/content/Intent;)Landroid/app/sdksandbox/sandboxactivity/ActivityContextInfo;

    move-result-object v1

    .line 97
    .local v1, "contextInfo":Landroid/app/sdksandbox/sandboxactivity/ActivityContextInfo;
    if-eqz v1, :cond_b

    .line 103
    return-object v1

    .line 98
    :cond_b
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "There is no registered SdkSandboxActivityHandler for the passed intent, "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method
