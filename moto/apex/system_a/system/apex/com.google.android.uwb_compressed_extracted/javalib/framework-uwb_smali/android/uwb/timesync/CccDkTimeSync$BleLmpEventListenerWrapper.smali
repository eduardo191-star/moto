.class Landroid/uwb/timesync/CccDkTimeSync$BleLmpEventListenerWrapper;
.super Landroid/uwb/timesync/IBleLmpEventListener$Stub;
.source "CccDkTimeSync.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/uwb/timesync/CccDkTimeSync;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "BleLmpEventListenerWrapper"
.end annotation


# instance fields
.field private final blacklist mContext:Landroid/content/Context;

.field private final blacklist mListener:Landroid/uwb/timesync/CccDkTimeSync$BleLmpEventListener;

.field private final blacklist mPermissionManager:Landroid/permission/PermissionManager;


# direct methods
.method constructor blacklist <init>(Landroid/content/Context;Landroid/uwb/timesync/CccDkTimeSync$BleLmpEventListener;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "listener"    # Landroid/uwb/timesync/CccDkTimeSync$BleLmpEventListener;

    .line 239
    invoke-direct {p0}, Landroid/uwb/timesync/IBleLmpEventListener$Stub;-><init>()V

    .line 240
    iput-object p1, p0, Landroid/uwb/timesync/CccDkTimeSync$BleLmpEventListenerWrapper;->mContext:Landroid/content/Context;

    .line 241
    iput-object p2, p0, Landroid/uwb/timesync/CccDkTimeSync$BleLmpEventListenerWrapper;->mListener:Landroid/uwb/timesync/CccDkTimeSync$BleLmpEventListener;

    .line 242
    const-class v0, Landroid/permission/PermissionManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/permission/PermissionManager;

    iput-object v0, p0, Landroid/uwb/timesync/CccDkTimeSync$BleLmpEventListenerWrapper;->mPermissionManager:Landroid/permission/PermissionManager;

    .line 243
    return-void
.end method


# virtual methods
.method public blacklist onTimestamp([BLandroid/uwb/timesync/BleTimestamp;III)V
    .registers 15
    .param p1, "address"    # [B
    .param p2, "timestamp"    # Landroid/uwb/timesync/BleTimestamp;
    .param p3, "direction"    # I
    .param p4, "event"    # I
    .param p5, "eventCounter"    # I

    .line 253
    iget-object v0, p0, Landroid/uwb/timesync/CccDkTimeSync$BleLmpEventListenerWrapper;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/uwb/timesync/CccDkTimeSync;->-$$Nest$smenforceUwbPrivilegedPermission(Landroid/content/Context;)V

    .line 254
    iget-object v0, p0, Landroid/uwb/timesync/CccDkTimeSync$BleLmpEventListenerWrapper;->mPermissionManager:Landroid/permission/PermissionManager;

    iget-object v1, p0, Landroid/uwb/timesync/CccDkTimeSync$BleLmpEventListenerWrapper;->mContext:Landroid/content/Context;

    .line 255
    invoke-virtual {v1}, Landroid/content/Context;->getAttributionSource()Landroid/content/AttributionSource;

    move-result-object v1

    .line 254
    const-string v2, "android.permission.BLUETOOTH_CONNECT"

    const-string v3, "BLE Timestamp"

    invoke-virtual {v0, v2, v1, v3}, Landroid/permission/PermissionManager;->checkPermissionForStartDataDelivery(Ljava/lang/String;Landroid/content/AttributionSource;Ljava/lang/String;)I

    move-result v0

    .line 256
    .local v0, "permissionCheckResult":I
    if-eqz v0, :cond_1f

    .line 257
    const-string v1, "CccDkTimeSync"

    const-string v2, "Not delivering BLE timestamp because of permission denial"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 258
    return-void

    .line 261
    :cond_1f
    iget-object v3, p0, Landroid/uwb/timesync/CccDkTimeSync$BleLmpEventListenerWrapper;->mListener:Landroid/uwb/timesync/CccDkTimeSync$BleLmpEventListener;

    .line 264
    invoke-static {}, Landroid/uwb/timesync/CccDkTimeSync$Direction;->values()[Landroid/uwb/timesync/CccDkTimeSync$Direction;

    move-result-object v1

    aget-object v6, v1, p3

    .line 265
    invoke-static {}, Landroid/uwb/timesync/CccDkTimeSync$BleLmpEvent;->values()[Landroid/uwb/timesync/CccDkTimeSync$BleLmpEvent;

    move-result-object v1

    aget-object v7, v1, p4

    .line 261
    move-object v4, p1

    move-object v5, p2

    move v8, p5

    .end local p1    # "address":[B
    .end local p2    # "timestamp":Landroid/uwb/timesync/BleTimestamp;
    .end local p5    # "eventCounter":I
    .local v4, "address":[B
    .local v5, "timestamp":Landroid/uwb/timesync/BleTimestamp;
    .local v8, "eventCounter":I
    invoke-interface/range {v3 .. v8}, Landroid/uwb/timesync/CccDkTimeSync$BleLmpEventListener;->onTimestamp([BLandroid/uwb/timesync/BleTimestamp;Landroid/uwb/timesync/CccDkTimeSync$Direction;Landroid/uwb/timesync/CccDkTimeSync$BleLmpEvent;I)V

    .line 267
    return-void
.end method
