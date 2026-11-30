.class public Landroid/net/connectivity/android/net/shared/InitialConfiguration;
.super Ljava/lang/Object;
.source "InitialConfiguration.java"


# static fields
.field public static final INET6_ANY:Ljava/net/InetAddress;


# instance fields
.field public final directlyConnectedRoutes:Ljava/util/Set;

.field public final dnsServers:Ljava/util/Set;

.field public final ipAddresses:Ljava/util/Set;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 46
    const-string v0, "::"

    invoke-static {v0}, Landroid/net/InetAddresses;->parseNumericAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/android/net/shared/InitialConfiguration;->INET6_ANY:Ljava/net/InetAddress;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/android/net/shared/InitialConfiguration;->ipAddresses:Ljava/util/Set;

    .line 40
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/android/net/shared/InitialConfiguration;->directlyConnectedRoutes:Ljava/util/Set;

    .line 41
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/android/net/shared/InitialConfiguration;->dnsServers:Ljava/util/Set;

    return-void
.end method

.method public static copy(Landroid/net/connectivity/android/net/shared/InitialConfiguration;)Landroid/net/connectivity/android/net/shared/InitialConfiguration;
    .registers 4

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 55
    :cond_4
    new-instance v0, Landroid/net/connectivity/android/net/shared/InitialConfiguration;

    invoke-direct {v0}, Landroid/net/connectivity/android/net/shared/InitialConfiguration;-><init>()V

    .line 56
    iget-object v1, v0, Landroid/net/connectivity/android/net/shared/InitialConfiguration;->ipAddresses:Ljava/util/Set;

    iget-object v2, p0, Landroid/net/connectivity/android/net/shared/InitialConfiguration;->ipAddresses:Ljava/util/Set;

    invoke-interface {v1, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 57
    iget-object v1, v0, Landroid/net/connectivity/android/net/shared/InitialConfiguration;->directlyConnectedRoutes:Ljava/util/Set;

    iget-object v2, p0, Landroid/net/connectivity/android/net/shared/InitialConfiguration;->directlyConnectedRoutes:Ljava/util/Set;

    invoke-interface {v1, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 58
    iget-object v1, v0, Landroid/net/connectivity/android/net/shared/InitialConfiguration;->dnsServers:Ljava/util/Set;

    iget-object p0, p0, Landroid/net/connectivity/android/net/shared/InitialConfiguration;->dnsServers:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 173
    instance-of v0, p1, Landroid/net/connectivity/android/net/shared/InitialConfiguration;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 174
    :cond_6
    check-cast p1, Landroid/net/connectivity/android/net/shared/InitialConfiguration;

    .line 175
    iget-object v0, p0, Landroid/net/connectivity/android/net/shared/InitialConfiguration;->ipAddresses:Ljava/util/Set;

    iget-object v2, p1, Landroid/net/connectivity/android/net/shared/InitialConfiguration;->ipAddresses:Ljava/util/Set;

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28

    iget-object v0, p0, Landroid/net/connectivity/android/net/shared/InitialConfiguration;->directlyConnectedRoutes:Ljava/util/Set;

    iget-object v2, p1, Landroid/net/connectivity/android/net/shared/InitialConfiguration;->directlyConnectedRoutes:Ljava/util/Set;

    .line 176
    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28

    iget-object p0, p0, Landroid/net/connectivity/android/net/shared/InitialConfiguration;->dnsServers:Ljava/util/Set;

    iget-object p1, p1, Landroid/net/connectivity/android/net/shared/InitialConfiguration;->dnsServers:Ljava/util/Set;

    .line 177
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_28

    const/4 p0, 0x1

    return p0

    :cond_28
    return v1
.end method

.method public toStableParcelable()Landroid/net/connectivity/android/net/InitialConfigurationParcelable;
    .registers 5

    .line 149
    new-instance v0, Landroid/net/connectivity/android/net/InitialConfigurationParcelable;

    invoke-direct {v0}, Landroid/net/connectivity/android/net/InitialConfigurationParcelable;-><init>()V

    .line 150
    iget-object v1, p0, Landroid/net/connectivity/android/net/shared/InitialConfiguration;->ipAddresses:Ljava/util/Set;

    const/4 v2, 0x0

    new-array v3, v2, [Landroid/net/LinkAddress;

    invoke-interface {v1, v3}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/net/LinkAddress;

    iput-object v1, v0, Landroid/net/connectivity/android/net/InitialConfigurationParcelable;->ipAddresses:[Landroid/net/LinkAddress;

    .line 151
    iget-object v1, p0, Landroid/net/connectivity/android/net/shared/InitialConfiguration;->directlyConnectedRoutes:Ljava/util/Set;

    new-array v2, v2, [Landroid/net/IpPrefix;

    invoke-interface {v1, v2}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/net/IpPrefix;

    iput-object v1, v0, Landroid/net/connectivity/android/net/InitialConfigurationParcelable;->directlyConnectedRoutes:[Landroid/net/IpPrefix;

    .line 152
    iget-object p0, p0, Landroid/net/connectivity/android/net/shared/InitialConfiguration;->dnsServers:Ljava/util/Set;

    new-instance v1, Landroid/net/connectivity/android/net/shared/InitialConfiguration$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Landroid/net/connectivity/android/net/shared/InitialConfiguration$$ExternalSyntheticLambda0;-><init>()V

    const-class v2, Ljava/lang/String;

    invoke-static {p0, v1, v2}, Landroid/net/connectivity/android/net/shared/ParcelableUtil;->toParcelableArray(Ljava/util/Collection;Ljava/util/function/Function;Ljava/lang/Class;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    iput-object p0, v0, Landroid/net/connectivity/android/net/InitialConfigurationParcelable;->dnsServers:[Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 64
    iget-object v0, p0, Landroid/net/connectivity/android/net/shared/InitialConfiguration;->ipAddresses:Ljava/util/Set;

    .line 66
    const-string v1, ", "

    invoke-static {v1, v0}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Landroid/net/connectivity/android/net/shared/InitialConfiguration;->directlyConnectedRoutes:Ljava/util/Set;

    invoke-static {v1, v2}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v2

    iget-object p0, p0, Landroid/net/connectivity/android/net/shared/InitialConfiguration;->dnsServers:Ljava/util/Set;

    .line 67
    invoke-static {v1, p0}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    filled-new-array {v0, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 64
    const-string v0, "InitialConfiguration(IPs: {%s}, prefixes: {%s}, DNS: {%s})"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
