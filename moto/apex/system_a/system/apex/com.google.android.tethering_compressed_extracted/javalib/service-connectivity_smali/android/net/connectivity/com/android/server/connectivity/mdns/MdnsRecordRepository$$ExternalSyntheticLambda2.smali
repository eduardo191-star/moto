.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

.field public final synthetic f$1:Ljava/util/ArrayList;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;Ljava/util/ArrayList;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$$ExternalSyntheticLambda2;->f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$$ExternalSyntheticLambda2;->f$1:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    .line 0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$$ExternalSyntheticLambda2;->f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$$ExternalSyntheticLambda2;->f$1:Ljava/util/ArrayList;

    check-cast p1, Ljava/lang/Integer;

    check-cast p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;

    invoke-static {v0, p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->$r8$lambda$6QfPABSeRfnTBB0V9brLA_2qn9U(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;Ljava/util/ArrayList;Ljava/lang/Integer;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)V

    return-void
.end method
