.class Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventSetupCompletedInfo;
.super Ljava/lang/Object;
.source "VcnGatewayConnection.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventInfo;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "EventSetupCompletedInfo"
.end annotation


# instance fields
.field public final childSessionConfig:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;)V
    .registers 2

    .line 401
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 402
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventSetupCompletedInfo;->childSessionConfig:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 3

    .line 412
    instance-of v0, p1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventSetupCompletedInfo;

    if-nez v0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 416
    :cond_6
    check-cast p1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventSetupCompletedInfo;

    .line 417
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventSetupCompletedInfo;->childSessionConfig:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventSetupCompletedInfo;->childSessionConfig:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public hashCode()I
    .registers 1

    .line 407
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventSetupCompletedInfo;->childSessionConfig:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnChildSessionConfiguration;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method
