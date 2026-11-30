.class public abstract Lcom/android/server/uwb/discovery/ble/UuidConstants;
.super Ljava/lang/Object;
.source "UuidConstants.java"


# static fields
.field public static final CCCD_UUID:Landroid/os/ParcelUuid;

.field public static final CP_FIRA_CONNECTOR_CAPABILITIES_UUID:Landroid/os/ParcelUuid;

.field public static final CP_IN_CONTROL_POINT_UUID:Landroid/os/ParcelUuid;

.field public static final CP_OUT_CONTROL_POINT_UUID:Landroid/os/ParcelUuid;

.field public static final FIRA_CP_PARCEL_UUID:Landroid/os/ParcelUuid;

.field public static final FIRA_CP_UUID:[B

.field public static final FIRA_CS_PARCEL_UUID:Landroid/os/ParcelUuid;

.field public static final FIRA_CS_UUID:[B


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/4 v0, 0x2

    .line 27
    new-array v1, v0, [B

    fill-array-data v1, :array_40

    sput-object v1, Lcom/android/server/uwb/discovery/ble/UuidConstants;->FIRA_CP_UUID:[B

    .line 28
    new-array v2, v0, [B

    fill-array-data v2, :array_46

    sput-object v2, Lcom/android/server/uwb/discovery/ble/UuidConstants;->FIRA_CS_UUID:[B

    .line 30
    invoke-static {v1}, Landroid/bluetooth/BluetoothUuid;->parseUuidFrom([B)Landroid/os/ParcelUuid;

    move-result-object v1

    sput-object v1, Lcom/android/server/uwb/discovery/ble/UuidConstants;->FIRA_CP_PARCEL_UUID:Landroid/os/ParcelUuid;

    .line 31
    invoke-static {v2}, Landroid/bluetooth/BluetoothUuid;->parseUuidFrom([B)Landroid/os/ParcelUuid;

    move-result-object v1

    sput-object v1, Lcom/android/server/uwb/discovery/ble/UuidConstants;->FIRA_CS_PARCEL_UUID:Landroid/os/ParcelUuid;

    .line 36
    const-string v1, "00002A00-0000-1000-8000-D09200000001"

    .line 37
    invoke-static {v1}, Landroid/os/ParcelUuid;->fromString(Ljava/lang/String;)Landroid/os/ParcelUuid;

    move-result-object v1

    sput-object v1, Lcom/android/server/uwb/discovery/ble/UuidConstants;->CP_IN_CONTROL_POINT_UUID:Landroid/os/ParcelUuid;

    .line 38
    const-string v1, "00002A01-0000-1000-8000-D09200000001"

    .line 39
    invoke-static {v1}, Landroid/os/ParcelUuid;->fromString(Ljava/lang/String;)Landroid/os/ParcelUuid;

    move-result-object v1

    sput-object v1, Lcom/android/server/uwb/discovery/ble/UuidConstants;->CP_OUT_CONTROL_POINT_UUID:Landroid/os/ParcelUuid;

    .line 40
    const-string v1, "00002A02-0000-1000-8000-D09200000001"

    .line 41
    invoke-static {v1}, Landroid/os/ParcelUuid;->fromString(Ljava/lang/String;)Landroid/os/ParcelUuid;

    move-result-object v1

    sput-object v1, Lcom/android/server/uwb/discovery/ble/UuidConstants;->CP_FIRA_CONNECTOR_CAPABILITIES_UUID:Landroid/os/ParcelUuid;

    .line 45
    new-array v0, v0, [B

    fill-array-data v0, :array_4c

    invoke-static {v0}, Landroid/bluetooth/BluetoothUuid;->parseUuidFrom([B)Landroid/os/ParcelUuid;

    move-result-object v0

    sput-object v0, Lcom/android/server/uwb/discovery/ble/UuidConstants;->CCCD_UUID:Landroid/os/ParcelUuid;

    return-void

    nop

    :array_40
    .array-data 1
        -0xdt
        -0x1t
    .end array-data

    nop

    :array_46
    .array-data 1
        -0xct
        -0x1t
    .end array-data

    nop

    :array_4c
    .array-data 1
        0x29t
        0x2t
    .end array-data
.end method
