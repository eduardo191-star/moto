.class Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1;
.super Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdPickerConnector$Stub;
.source "NsdService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/NsdService$PickerListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Landroid/net/connectivity/com/android/server/NsdService$PickerListener;


# direct methods
.method public static synthetic $r8$lambda$IW1YLcF8x4Mx0tr2ssJIq_Cc-IM(Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1;Landroid/net/nsd/NsdServiceInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1;->lambda$notifyServiceSelected$1(Landroid/net/nsd/NsdServiceInfo;)V

    return-void
.end method

.method public static synthetic $r8$lambda$nTPdfVOiYpiJaKhZ92c5hDpx-Sk(Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1;Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1;->lambda$setServiceReceiver$0(Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver;)V

    return-void
.end method

.method constructor <init>(Landroid/net/connectivity/com/android/server/NsdService$PickerListener;)V
    .registers 2

    .line 438
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1;->this$1:Landroid/net/connectivity/com/android/server/NsdService$PickerListener;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdPickerConnector$Stub;-><init>()V

    return-void
.end method

.method private synthetic lambda$notifyServiceSelected$1(Landroid/net/nsd/NsdServiceInfo;)V
    .registers 2

    .line 450
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1;->this$1:Landroid/net/connectivity/com/android/server/NsdService$PickerListener;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->-$$Nest$mhandleServiceSelected(Landroid/net/connectivity/com/android/server/NsdService$PickerListener;Landroid/net/nsd/NsdServiceInfo;)V

    return-void
.end method

.method private synthetic lambda$setServiceReceiver$0(Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver;)V
    .registers 2

    .line 444
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1;->this$1:Landroid/net/connectivity/com/android/server/NsdService$PickerListener;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->-$$Nest$mhandleSetServiceReceiver(Landroid/net/connectivity/com/android/server/NsdService$PickerListener;Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver;)V

    return-void
.end method


# virtual methods
.method public notifyServiceSelected(Landroid/net/nsd/NsdServiceInfo;)V
    .registers 4

    .line 450
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1;->this$1:Landroid/net/connectivity/com/android/server/NsdService$PickerListener;

    iget-object v0, v0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    move-result-object v0

    new-instance v1, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1;Landroid/net/nsd/NsdServiceInfo;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setServiceReceiver(Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver;)V
    .registers 4

    .line 444
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1;->this$1:Landroid/net/connectivity/com/android/server/NsdService$PickerListener;

    iget-object v0, v0, Landroid/net/connectivity/com/android/server/NsdService$PickerListener;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/NsdService$NsdHandler;

    move-result-object v0

    new-instance v1, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/server/NsdService$PickerListener$1;Landroid/net/connectivity/com/android/connectivity/resources/aidl/NsdServiceReceiver;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
