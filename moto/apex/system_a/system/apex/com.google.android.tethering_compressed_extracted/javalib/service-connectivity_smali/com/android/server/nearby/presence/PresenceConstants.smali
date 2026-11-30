.class public abstract Lcom/android/server/nearby/presence/PresenceConstants;
.super Ljava/lang/Object;
.source "PresenceConstants.java"


# static fields
.field public static final PRESENCE_UUID:Landroid/os/ParcelUuid;

.field public static final PRESENCE_UUID_BYTES:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const v0, 0xfcf1

    .line 28
    invoke-static {v0}, Lcom/android/server/nearby/util/ArrayUtils;->intToByteArray(I)[B

    move-result-object v0

    sput-object v0, Lcom/android/server/nearby/presence/PresenceConstants;->PRESENCE_UUID_BYTES:[B

    .line 31
    const-string v0, "0000fcf1-0000-1000-8000-00805f9b34fb"

    .line 32
    invoke-static {v0}, Landroid/os/ParcelUuid;->fromString(Ljava/lang/String;)Landroid/os/ParcelUuid;

    move-result-object v0

    sput-object v0, Lcom/android/server/nearby/presence/PresenceConstants;->PRESENCE_UUID:Landroid/os/ParcelUuid;

    return-void
.end method
