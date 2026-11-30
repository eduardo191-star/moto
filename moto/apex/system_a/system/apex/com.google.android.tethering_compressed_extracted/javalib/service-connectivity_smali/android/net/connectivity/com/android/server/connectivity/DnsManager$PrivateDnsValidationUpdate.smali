.class public Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationUpdate;
.super Ljava/lang/Object;
.source "DnsManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/DnsManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PrivateDnsValidationUpdate"
.end annotation


# instance fields
.field public final hostname:Ljava/lang/String;

.field public final ipAddress:Ljava/net/InetAddress;

.field public final netId:I

.field public final validationResult:I


# direct methods
.method public constructor <init>(ILjava/net/InetAddress;Ljava/lang/String;I)V
    .registers 5

    .line 167
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 168
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationUpdate;->netId:I

    .line 169
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationUpdate;->ipAddress:Ljava/net/InetAddress;

    .line 170
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationUpdate;->hostname:Ljava/lang/String;

    .line 171
    iput p4, p0, Landroid/net/connectivity/com/android/server/connectivity/DnsManager$PrivateDnsValidationUpdate;->validationResult:I

    return-void
.end method
