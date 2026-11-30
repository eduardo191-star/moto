.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;->$r8$lambda$7TiQUBtHcb_kRWUB_bvb_QLTC9g(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    move-result-object p0

    return-object p0
.end method
