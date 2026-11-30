.class interface abstract Lcom/android/server/sdksandbox/SdkSandboxManagerService$SandboxBindingCallback;
.super Ljava/lang/Object;
.source "SdkSandboxManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sdksandbox/SdkSandboxManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "SandboxBindingCallback"
.end annotation


# virtual methods
.method public abstract onBindingFailed(Landroid/app/sdksandbox/LoadSdkException;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
.end method

.method public abstract onBindingSuccessful(Lcom/android/sdksandbox/ISdkSandboxService;Landroid/app/sdksandbox/SandboxLatencyInfo;)V
.end method
