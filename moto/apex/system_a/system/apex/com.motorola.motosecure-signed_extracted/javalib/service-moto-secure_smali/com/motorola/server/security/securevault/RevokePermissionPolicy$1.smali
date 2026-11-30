.class Lcom/motorola/server/security/securevault/RevokePermissionPolicy$1;
.super Ljava/util/ArrayList;
.source "RevokePermissionPolicy.java"


# instance fields
.field final synthetic this$0:Lcom/motorola/server/security/securevault/RevokePermissionPolicy;


# direct methods
.method constructor <init>(Lcom/motorola/server/security/securevault/RevokePermissionPolicy;)V
    .registers 2

    .line 36
    iput-object p1, p0, Lcom/motorola/server/security/securevault/RevokePermissionPolicy$1;->this$0:Lcom/motorola/server/security/securevault/RevokePermissionPolicy;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 37
    const-string p1, "android.permission.NEARBY_WIFI_DEVICES"

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 38
    const-string p1, "android.permission.BLUETOOTH_CONNECT"

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 39
    const-string p1, "android.permission.BLUETOOTH_ADVERTISE"

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 40
    const-string p1, "android.permission.UWB_RANGING"

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 41
    const-string p1, "android.permission.BLUETOOTH_SCAN"

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method
