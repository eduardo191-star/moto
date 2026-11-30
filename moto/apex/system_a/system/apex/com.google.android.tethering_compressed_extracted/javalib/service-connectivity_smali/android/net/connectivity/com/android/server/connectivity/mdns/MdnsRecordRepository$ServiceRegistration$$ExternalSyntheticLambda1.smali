.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration$$ExternalSyntheticLambda1;->f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration$$ExternalSyntheticLambda1;->f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;->$r8$lambda$rwqAB-N2kXjdSnCoNwcgnEHHdWc(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$ServiceRegistration;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;)Z

    move-result p0

    return p0
.end method
