.class Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;
.super Ljava/lang/Object;
.source "MdnsRecordRepository.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RecordInfo"
.end annotation


# instance fields
.field public final isSharedName:Z

.field public lastAdvertisedOnIpv4TimeMs:J

.field public lastAdvertisedOnIpv6TimeMs:J

.field public lastSentTimeMs:J

.field public final record:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

.field public final serviceInfo:Landroid/net/nsd/NsdServiceInfo;


# direct methods
.method constructor <init>(Landroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;Z)V
    .registers 4

    .line 178
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 179
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->serviceInfo:Landroid/net/nsd/NsdServiceInfo;

    .line 180
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->record:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;

    .line 181
    iput-boolean p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecordRepository$RecordInfo;->isSharedName:Z

    return-void
.end method
