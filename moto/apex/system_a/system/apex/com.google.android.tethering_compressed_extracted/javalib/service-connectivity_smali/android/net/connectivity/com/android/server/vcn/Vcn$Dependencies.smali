.class public Landroid/net/connectivity/com/android/server/vcn/Vcn$Dependencies;
.super Ljava/lang/Object;
.source "Vcn.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/vcn/Vcn;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 752
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public newVcnContentResolver(Landroid/net/connectivity/com/android/server/vcn/VcnContext;)Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnContentResolver;
    .registers 2

    .line 772
    new-instance p0, Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnContentResolver;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnContentResolver;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnContext;)V

    return-object p0
.end method

.method public newVcnGatewayConnection(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/vcn/VcnGatewayConnectionConfig;Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnGatewayStatusCallback;Z)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;
    .registers 7

    .line 761
    new-instance p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-direct/range {p0 .. p6}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnContext;Landroid/os/ParcelUuid;Landroid/net/connectivity/com/android/server/vcn/TelephonySubscriptionTracker$TelephonySubscriptionSnapshot;Landroid/net/vcn/VcnGatewayConnectionConfig;Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnGatewayStatusCallback;Z)V

    return-object p0
.end method
