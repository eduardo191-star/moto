.class Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;
.super Ljava/lang/Object;
.source "VcnManagementService.java"

# interfaces
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/VcnManagementService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "VcnStatusCallbackInfo"
.end annotation


# instance fields
.field final mCallback:Landroid/net/vcn/IVcnStatusCallback;

.field final mPkgName:Ljava/lang/String;

.field final mSubGroup:Landroid/os/ParcelUuid;

.field final mUid:I

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;


# direct methods
.method private constructor <init>(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/os/ParcelUuid;Landroid/net/vcn/IVcnStatusCallback;Ljava/lang/String;I)V
    .registers 6

    .line 1167
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1168
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;->mSubGroup:Landroid/os/ParcelUuid;

    .line 1169
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;->mCallback:Landroid/net/vcn/IVcnStatusCallback;

    .line 1170
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;->mPkgName:Ljava/lang/String;

    .line 1171
    iput p5, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;->mUid:I

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/os/ParcelUuid;Landroid/net/vcn/IVcnStatusCallback;Ljava/lang/String;ILandroid/net/connectivity/com/android/server/VcnManagementService-IA;)V
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p5}, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;-><init>(Landroid/net/connectivity/com/android/server/VcnManagementService;Landroid/os/ParcelUuid;Landroid/net/vcn/IVcnStatusCallback;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public binderDied()V
    .registers 3

    .line 1176
    invoke-static {}, Landroid/net/connectivity/com/android/server/VcnManagementService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "app died without unregistering VcnStatusCallback"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1177
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;->this$0:Landroid/net/connectivity/com/android/server/VcnManagementService;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/VcnManagementService$VcnStatusCallbackInfo;->mCallback:Landroid/net/vcn/IVcnStatusCallback;

    invoke-virtual {v0, p0}, Landroid/net/connectivity/com/android/server/VcnManagementService;->unregisterVcnStatusCallback(Landroid/net/vcn/IVcnStatusCallback;)V

    return-void
.end method
