.class public Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/WifiSecurityAdapter;
.super Ljava/lang/Object;
.source "WifiSecurityAdapter.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getSecurePropertyName()Ljava/lang/String;
    .registers 2

    .line 12
    const-string v0, "net_pro_wifi_security"

    return-object v0
.end method
