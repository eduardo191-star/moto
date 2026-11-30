.class public final Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;
.super Ljava/lang/Object;
.source "OtDaemonConfiguration.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/thread/openthread/OtDaemonConfiguration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private borderRouterAutoJoinEnabled:Z

.field private borderRouterEnabled:Z

.field private countryCodeEnabled:Z

.field private dhcpv6PdEnabled:Z

.field private modelName:Ljava/lang/String;

.field private nat64Enabled:Z

.field private srpServerWaitForBorderRoutingEnabled:Z

.field private vendorName:Ljava/lang/String;

.field private vendorSwVersion:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 37
    iput-boolean v0, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->borderRouterEnabled:Z

    const/4 v1, 0x0

    .line 42
    iput-boolean v1, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->nat64Enabled:Z

    .line 47
    iput-boolean v1, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->dhcpv6PdEnabled:Z

    .line 52
    iput-boolean v0, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->srpServerWaitForBorderRoutingEnabled:Z

    .line 57
    iput-boolean v0, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->borderRouterAutoJoinEnabled:Z

    .line 62
    iput-boolean v0, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->countryCodeEnabled:Z

    return-void
.end method


# virtual methods
.method public build()Lcom/android/server/thread/openthread/OtDaemonConfiguration;
    .registers 11

    .line 83
    new-instance v0, Lcom/android/server/thread/openthread/OtDaemonConfiguration;

    iget-boolean v1, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->borderRouterEnabled:Z

    iget-boolean v2, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->nat64Enabled:Z

    iget-boolean v3, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->dhcpv6PdEnabled:Z

    iget-boolean v4, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->srpServerWaitForBorderRoutingEnabled:Z

    iget-boolean v5, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->borderRouterAutoJoinEnabled:Z

    iget-boolean v6, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->countryCodeEnabled:Z

    iget-object v7, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->vendorName:Ljava/lang/String;

    iget-object v8, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->vendorSwVersion:Ljava/lang/String;

    iget-object v9, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->modelName:Ljava/lang/String;

    invoke-direct/range {v0 .. v9}, Lcom/android/server/thread/openthread/OtDaemonConfiguration;-><init>(ZZZZZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public setBorderRouterAutoJoinEnabled(Z)Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;
    .registers 2

    .line 59
    iput-boolean p1, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->borderRouterAutoJoinEnabled:Z

    return-object p0
.end method

.method public setBorderRouterEnabled(Z)Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;
    .registers 2

    .line 39
    iput-boolean p1, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->borderRouterEnabled:Z

    return-object p0
.end method

.method public setCountryCodeEnabled(Z)Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;
    .registers 2

    .line 64
    iput-boolean p1, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->countryCodeEnabled:Z

    return-object p0
.end method

.method public setDhcpv6PdEnabled(Z)Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;
    .registers 2

    .line 49
    iput-boolean p1, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->dhcpv6PdEnabled:Z

    return-object p0
.end method

.method public setModelName(Ljava/lang/String;)Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;
    .registers 2

    .line 79
    iput-object p1, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->modelName:Ljava/lang/String;

    return-object p0
.end method

.method public setNat64Enabled(Z)Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;
    .registers 2

    .line 44
    iput-boolean p1, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->nat64Enabled:Z

    return-object p0
.end method

.method public setSrpServerWaitForBorderRoutingEnabled(Z)Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;
    .registers 2

    .line 54
    iput-boolean p1, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->srpServerWaitForBorderRoutingEnabled:Z

    return-object p0
.end method

.method public setVendorName(Ljava/lang/String;)Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;
    .registers 2

    .line 69
    iput-object p1, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->vendorName:Ljava/lang/String;

    return-object p0
.end method

.method public setVendorSwVersion(Ljava/lang/String;)Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;
    .registers 2

    .line 74
    iput-object p1, p0, Lcom/android/server/thread/openthread/OtDaemonConfiguration$Builder;->vendorSwVersion:Ljava/lang/String;

    return-object p0
.end method
