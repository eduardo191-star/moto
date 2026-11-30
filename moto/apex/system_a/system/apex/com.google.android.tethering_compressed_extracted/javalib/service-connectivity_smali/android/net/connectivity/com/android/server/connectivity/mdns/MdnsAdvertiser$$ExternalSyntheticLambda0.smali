.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiPredicate;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 3

    .line 0
    check-cast p1, Landroid/net/Network;

    check-cast p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;

    invoke-static {p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->$r8$lambda$gloARaiU0yls3yISsxkpnUTanPY(Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;)Z

    move-result p0

    return p0
.end method
