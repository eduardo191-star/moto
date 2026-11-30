.class public Lcom/android/server/ondevicepersonalization/OnDevicePersonalizationSystemService$Lifecycle;
.super Lcom/android/server/SystemService;
.source "OnDevicePersonalizationSystemService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/ondevicepersonalization/OnDevicePersonalizationSystemService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Lifecycle"
.end annotation


# instance fields
.field private mService:Lcom/android/server/ondevicepersonalization/OnDevicePersonalizationSystemService;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    .line 58
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 59
    invoke-static {p1}, Lcom/android/server/ondevicepersonalization/OnDevicePersonalizationSystemService$Lifecycle;->isOdpSupported(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 60
    return-void

    .line 62
    :cond_a
    new-instance v0, Lcom/android/server/ondevicepersonalization/OnDevicePersonalizationSystemService;

    invoke-virtual {p0}, Lcom/android/server/ondevicepersonalization/OnDevicePersonalizationSystemService$Lifecycle;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/server/ondevicepersonalization/OnDevicePersonalizationSystemService;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/server/ondevicepersonalization/OnDevicePersonalizationSystemService$Lifecycle;->mService:Lcom/android/server/ondevicepersonalization/OnDevicePersonalizationSystemService;

    .line 63
    return-void
.end method

.method private static isOdpSupported(Landroid/content/Context;)Z
    .registers 5
    .param p0, "context"    # Landroid/content/Context;

    .line 78
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 79
    .local v0, "pm":Landroid/content/pm/PackageManager;
    const/4 v1, 0x0

    if-nez v0, :cond_f

    .line 80
    const-string v2, "ondevicepersonalization"

    const-string v3, "PackageManager not found."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 81
    return v1

    .line 83
    :cond_f
    const-string v2, "android.hardware.type.watch"

    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_31

    .line 84
    const-string v2, "android.hardware.type.automotive"

    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_31

    .line 86
    const-string v2, "android.software.leanback"

    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_31

    .line 88
    const-string v2, "android.hardware.ram.low"

    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_31

    const/4 v1, 0x1

    goto :goto_32

    :cond_31
    nop

    .line 83
    :goto_32
    return v1
.end method


# virtual methods
.method public onStart()V
    .registers 4

    .line 68
    iget-object v0, p0, Lcom/android/server/ondevicepersonalization/OnDevicePersonalizationSystemService$Lifecycle;->mService:Lcom/android/server/ondevicepersonalization/OnDevicePersonalizationSystemService;

    const-string v1, "ondevicepersonalization"

    if-nez v0, :cond_c

    .line 69
    const-string v0, "OnDevicePersonalizationSystemService not started!"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    return-void

    .line 72
    :cond_c
    const-string v0, "ondevicepersonalization_system_service"

    iget-object v2, p0, Lcom/android/server/ondevicepersonalization/OnDevicePersonalizationSystemService$Lifecycle;->mService:Lcom/android/server/ondevicepersonalization/OnDevicePersonalizationSystemService;

    invoke-virtual {p0, v0, v2}, Lcom/android/server/ondevicepersonalization/OnDevicePersonalizationSystemService$Lifecycle;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 73
    const-string v0, "OnDevicePersonalizationSystemService started!"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    return-void
.end method
