.class public abstract Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseServiceInfo;
.super Ljava/lang/Object;
.source "LicenseServiceInfo.java"


# static fields
.field public static final EAS_LICENSE_PROVIDER_CONTENT_URI:Landroid/net/Uri;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 15
    const-string v0, "content://com.motorola.enterprise.adapter.service.motoenterpriselicenseprovider/"

    .line 16
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/license/manager/domain/model/LicenseServiceInfo;->EAS_LICENSE_PROVIDER_CONTENT_URI:Landroid/net/Uri;

    return-void
.end method
