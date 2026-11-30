.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic f$0:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$$ExternalSyntheticLambda11;->f$0:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$$ExternalSyntheticLambda11;->f$0:Ljava/util/List;

    check-cast p1, Ljava/lang/Integer;

    check-cast p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;

    invoke-static {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->$r8$lambda$Lur5K1V6tFm5RcCTu7XBYt6dL-Y(Ljava/util/List;Ljava/lang/Integer;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)V

    return-void
.end method
