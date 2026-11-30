.class Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;
.super Ljava/lang/Object;
.source "MdnsAdvertiser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Registration"
.end annotation


# instance fields
.field private final mAdvertisingOptions:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;

.field final mClientUid:I

.field mConflictAfterProbingCount:I

.field mConflictDuringProbingCount:I

.field private mHostnameConflictCount:I

.field mNotifiedRegistrationSuccess:Z

.field final mOriginalHostname:Ljava/lang/String;

.field final mOriginalServiceName:Ljava/lang/String;

.field private mServiceInfo:Landroid/net/nsd/NsdServiceInfo;

.field private mServiceNameConflictCount:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmAdvertisingOptions(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mAdvertisingOptions:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mupdateForHostConflict(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;Landroid/net/nsd/NsdServiceInfo;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->updateForHostConflict(Landroid/net/nsd/NsdServiceInfo;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateForServiceConflict(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;Landroid/net/nsd/NsdServiceInfo;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->updateForServiceConflict(Landroid/net/nsd/NsdServiceInfo;I)V

    return-void
.end method

.method private constructor <init>(Landroid/net/nsd/NsdServiceInfo;ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;)V
    .registers 5

    .line 730
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 731
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mOriginalServiceName:Ljava/lang/String;

    .line 732
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getHostname()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mOriginalHostname:Ljava/lang/String;

    .line 733
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mServiceInfo:Landroid/net/nsd/NsdServiceInfo;

    .line 734
    iput p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mClientUid:I

    .line 735
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mAdvertisingOptions:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/nsd/NsdServiceInfo;ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser-IA;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;-><init>(Landroid/net/nsd/NsdServiceInfo;ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;)V

    return-void
.end method

.method private getUpdatedHostname(I)Ljava/lang/String;
    .registers 4

    .line 826
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mHostnameConflictCount:I

    add-int/2addr v1, p1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 827
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mOriginalHostname:Ljava/lang/String;

    .line 829
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    rsub-int/lit8 v0, v0, 0x3f

    .line 828
    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->truncateServiceName(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    .line 830
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getUpdatedServiceName(I)Ljava/lang/String;
    .registers 4

    .line 819
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mServiceNameConflictCount:I

    add-int/2addr v1, p1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 820
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mOriginalServiceName:Ljava/lang/String;

    .line 821
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    rsub-int/lit8 v0, v0, 0x3f

    .line 820
    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->truncateServiceName(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    .line 822
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private updateForHostConflict(Landroid/net/nsd/NsdServiceInfo;I)V
    .registers 4

    .line 774
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mHostnameConflictCount:I

    add-int/2addr v0, p2

    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mHostnameConflictCount:I

    .line 775
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mServiceInfo:Landroid/net/nsd/NsdServiceInfo;

    return-void
.end method

.method private updateForServiceConflict(Landroid/net/nsd/NsdServiceInfo;I)V
    .registers 4

    .line 763
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mServiceNameConflictCount:I

    add-int/2addr v0, p2

    iput v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mServiceNameConflictCount:I

    .line 764
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mServiceInfo:Landroid/net/nsd/NsdServiceInfo;

    return-void
.end method


# virtual methods
.method public getAdvertisingOptions()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;
    .registers 1

    .line 840
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mAdvertisingOptions:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;

    return-object p0
.end method

.method public getServiceInfo()Landroid/net/nsd/NsdServiceInfo;
    .registers 1

    .line 835
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mServiceInfo:Landroid/net/nsd/NsdServiceInfo;

    return-object p0
.end method

.method public isSubtypeOnlyUpdate(Landroid/net/nsd/NsdServiceInfo;)Z
    .registers 4

    .line 740
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mOriginalServiceName:Ljava/lang/String;

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_56

    .line 741
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getServiceType()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mServiceInfo:Landroid/net/nsd/NsdServiceInfo;

    invoke-virtual {v1}, Landroid/net/nsd/NsdServiceInfo;->getServiceType()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_56

    .line 742
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getPort()I

    move-result v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mServiceInfo:Landroid/net/nsd/NsdServiceInfo;

    invoke-virtual {v1}, Landroid/net/nsd/NsdServiceInfo;->getPort()I

    move-result v1

    if-ne v0, v1, :cond_56

    .line 743
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getHostname()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mOriginalHostname:Ljava/lang/String;

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_56

    .line 744
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getHostAddresses()Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mServiceInfo:Landroid/net/nsd/NsdServiceInfo;

    invoke-virtual {v1}, Landroid/net/nsd/NsdServiceInfo;->getHostAddresses()Ljava/util/List;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_56

    .line 745
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getNetwork()Landroid/net/Network;

    move-result-object p1

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mServiceInfo:Landroid/net/nsd/NsdServiceInfo;

    invoke-virtual {p0}, Landroid/net/nsd/NsdServiceInfo;->getNetwork()Landroid/net/Network;

    move-result-object p0

    invoke-static {p1, p0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_56

    const/4 p0, 0x1

    return p0

    :cond_56
    const/4 p0, 0x0

    return p0
.end method

.method public makeNewServiceInfoForHostConflict(I)Landroid/net/nsd/NsdServiceInfo;
    .registers 4

    .line 813
    new-instance v0, Landroid/net/nsd/NsdServiceInfo;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mServiceInfo:Landroid/net/nsd/NsdServiceInfo;

    invoke-direct {v0, v1}, Landroid/net/nsd/NsdServiceInfo;-><init>(Landroid/net/nsd/NsdServiceInfo;)V

    .line 814
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->getUpdatedHostname(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/nsd/NsdServiceInfo;->setHostname(Ljava/lang/String;)V

    return-object v0
.end method

.method public makeNewServiceInfoForServiceConflict(I)Landroid/net/nsd/NsdServiceInfo;
    .registers 4

    .line 794
    new-instance v0, Landroid/net/nsd/NsdServiceInfo;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mServiceInfo:Landroid/net/nsd/NsdServiceInfo;

    invoke-direct {v0, v1}, Landroid/net/nsd/NsdServiceInfo;-><init>(Landroid/net/nsd/NsdServiceInfo;)V

    .line 795
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->getUpdatedServiceName(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/nsd/NsdServiceInfo;->setServiceName(Ljava/lang/String;)V

    return-object v0
.end method

.method public updateSubtypes(Ljava/util/Set;)V
    .registers 4

    .line 752
    new-instance v0, Landroid/net/nsd/NsdServiceInfo;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mServiceInfo:Landroid/net/nsd/NsdServiceInfo;

    invoke-direct {v0, v1}, Landroid/net/nsd/NsdServiceInfo;-><init>(Landroid/net/nsd/NsdServiceInfo;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mServiceInfo:Landroid/net/nsd/NsdServiceInfo;

    .line 753
    invoke-virtual {v0, p1}, Landroid/net/nsd/NsdServiceInfo;->setSubtypes(Ljava/util/Set;)V

    return-void
.end method
