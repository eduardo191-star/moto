.class final Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;
.super Ljava/lang/Object;
.source "UwbSessionManager.java"


# instance fields
.field public data:[B

.field public params:Landroid/os/PersistableBundle;

.field public remoteDeviceAddress:Landroid/uwb/UwbAddress;

.field public sessionHandle:Landroid/uwb/SessionHandle;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 1772
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/uwb/UwbSessionManager-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/uwb/UwbSessionManager$SendDataInfo;-><init>()V

    return-void
.end method
