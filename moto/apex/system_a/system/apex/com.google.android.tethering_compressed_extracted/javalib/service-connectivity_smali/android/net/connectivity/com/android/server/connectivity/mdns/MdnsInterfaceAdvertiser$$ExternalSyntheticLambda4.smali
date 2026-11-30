.class public final synthetic Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;


# direct methods
.method public synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$$ExternalSyntheticLambda4;->f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$$ExternalSyntheticLambda4;->f$0:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$AnnouncementInfo;

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->$r8$lambda$rOCZM3hE41qQsbsYAQgzOE-np1U(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsProber$ProbingInfo;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAnnouncer$AnnouncementInfo;)Z

    move-result p0

    return p0
.end method
