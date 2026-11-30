.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiPredicate;


# instance fields
.field public final synthetic f$0:Ljava/util/function/BiPredicate;

.field public final synthetic f$1:Landroid/net/nsd/NsdServiceInfo;

.field public final synthetic f$2:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;


# direct methods
.method public synthetic constructor <init>(Ljava/util/function/BiPredicate;Landroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$$ExternalSyntheticLambda5;->f$0:Ljava/util/function/BiPredicate;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$$ExternalSyntheticLambda5;->f$1:Landroid/net/nsd/NsdServiceInfo;

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$$ExternalSyntheticLambda5;->f$2:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 5

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$$ExternalSyntheticLambda5;->f$0:Ljava/util/function/BiPredicate;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$$ExternalSyntheticLambda5;->f$1:Landroid/net/nsd/NsdServiceInfo;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$$ExternalSyntheticLambda5;->f$2:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;

    check-cast p1, Landroid/net/Network;

    check-cast p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;

    invoke-static {v0, v1, p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->$r8$lambda$IpVvq7LALYrfQ83VC_YOf1lW5qk(Ljava/util/function/BiPredicate;Landroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;)Z

    move-result p0

    return p0
.end method
