.class public Lcom/motorola/server/enterprise/devicepolicyadapter/adapters/DisallowBluetoothSharingAdapter;
.super Ljava/lang/Object;
.source "DisallowBluetoothSharingAdapter.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCustomPropertyName()Ljava/lang/String;
    .registers 2

    .line 13
    const-string v0, "disallow_ble_sharing_motorola"

    return-object v0
.end method

.method public getGooglePropertyName()Ljava/lang/String;
    .registers 2

    .line 17
    const-string v0, "disallow_ble_sharing_google"

    return-object v0
.end method
