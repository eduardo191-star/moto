.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic f$0:J


# direct methods
.method public synthetic constructor <init>(J)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$$ExternalSyntheticLambda3;->f$0:J

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 5

    .line 0
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$$ExternalSyntheticLambda3;->f$0:J

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;

    check-cast p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;

    invoke-static {v0, v1, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->$r8$lambda$Aevt15BE8Mu-Asv7XD3jXipc0AY(JLandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CachedService;)I

    move-result p0

    return p0
.end method
