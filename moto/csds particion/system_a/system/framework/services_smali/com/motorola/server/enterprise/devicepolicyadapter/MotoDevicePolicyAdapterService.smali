.class public Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterService;
.super Lcom/android/server/SystemService;
.source "MotoDevicePolicyAdapterService.java"


# annotations
.annotation build Lcom/android/internal/annotations/Keep;
.end annotation


# instance fields
.field private final mService:Landroid/os/IBinder;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 24
    invoke-direct {p0, p1}, Lcom/android/server/SystemService;-><init>(Landroid/content/Context;)V

    .line 25
    new-instance v0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;

    invoke-direct {v0, p1}, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterManagerImpl;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterService;->mService:Landroid/os/IBinder;

    .line 26
    return-void
.end method

.method private getMotoDevicePolicyAdapterServiceName()Ljava/lang/String;
    .registers 5

    .line 35
    :try_start_0
    const-class v0, Landroid/content/Context;

    .line 36
    .local v0, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<Landroid/content/Context;>;"
    const-string v1, "MOTO_DEVICE_POLICY_ADAPTER_SERVICE"

    .line 37
    .local v1, "MOTO_DEVICE_POLICY_ADAPTER_SERVICE_NAME":Ljava/lang/String;
    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_f} :catch_10

    return-object v2

    .line 38
    .end local v0    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<Landroid/content/Context;>;"
    .end local v1    # "MOTO_DEVICE_POLICY_ADAPTER_SERVICE_NAME":Ljava/lang/String;
    :catch_10
    move-exception v0

    .line 39
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, ""

    return-object v1
.end method


# virtual methods
.method public onStart()V
    .registers 3

    .line 30
    invoke-direct {p0}, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterService;->getMotoDevicePolicyAdapterServiceName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/motorola/server/enterprise/devicepolicyadapter/MotoDevicePolicyAdapterService;->mService:Landroid/os/IBinder;

    invoke-virtual {p0, v0, v1}, Lcom/android/server/SystemService;->publishBinderService(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 31
    return-void
.end method
