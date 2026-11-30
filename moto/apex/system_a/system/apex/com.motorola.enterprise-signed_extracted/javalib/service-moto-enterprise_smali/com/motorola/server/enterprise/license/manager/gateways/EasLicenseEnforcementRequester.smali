.class public Lcom/motorola/server/enterprise/license/manager/gateways/EasLicenseEnforcementRequester;
.super Ljava/lang/Object;
.source "EasLicenseEnforcementRequester.java"

# interfaces
.implements Lcom/motorola/server/enterprise/license/manager/domain/interfaces/LicenseEnforcementRequester;


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/motorola/server/enterprise/license/manager/gateways/EasLicenseEnforcementRequester;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public start(Landroid/os/Bundle;)V
    .registers 7

    .line 25
    const-string v0, "EasLicenseEnforcementRequester - start"

    invoke-static {v0}, Lcom/motorola/server/enterprise/license/manager/gateways/util/LicenseLogger;->i(Ljava/lang/String;)V

    .line 26
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 28
    :try_start_9
    iget-object p0, p0, Lcom/motorola/server/enterprise/license/manager/gateways/EasLicenseEnforcementRequester;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v2, Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseServiceInfo;->EAS_LICENSE_PROVIDER_CONTENT_URI:Landroid/net/Uri;

    const-string v3, "request_enforcement"

    const/4 v4, 0x0

    invoke-virtual {p0, v2, v3, v4, p1}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_17} :catch_1d
    .catchall {:try_start_9 .. :try_end_17} :catchall_1b

    .line 34
    :goto_17
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_24

    :catchall_1b
    move-exception p0

    goto :goto_25

    :catch_1d
    move-exception p0

    .line 32
    :try_start_1e
    const-string p1, "Error on provider call to REQUEST_ENFORCEMENT"

    invoke-static {p1, p0}, Lcom/motorola/server/enterprise/license/manager/gateways/util/LicenseLogger;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_23
    .catchall {:try_start_1e .. :try_end_23} :catchall_1b

    goto :goto_17

    :goto_24
    return-void

    .line 34
    :goto_25
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 35
    throw p0
.end method
