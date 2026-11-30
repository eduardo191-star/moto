.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiPredicate;


# instance fields
.field public final synthetic f$0:Ljava/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>(Ljava/util/function/Consumer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$$ExternalSyntheticLambda7;->f$0:Ljava/util/function/Consumer;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 3

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$$ExternalSyntheticLambda7;->f$0:Ljava/util/function/Consumer;

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    check-cast p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;

    invoke-static {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->$r8$lambda$bDw49CkCr_vOLpX-zReK43Se97w(Ljava/util/function/Consumer;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;)Z

    move-result p0

    return p0
.end method
