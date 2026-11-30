.class public Lmediatek/telecom/MtkConnection$ConnectionEventHelper;
.super Ljava/lang/Object;
.source "MtkConnection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmediatek/telecom/MtkConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ConnectionEventHelper"
.end annotation


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 313
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist buildParamsFor3GVtStatusChanged(I)Landroid/os/Bundle;
    .registers 3
    .param p0, "status"    # I

    .line 338
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 339
    .local v0, "bundle":Landroid/os/Bundle;
    const-string v1, "mediatek.telecom.extra.3G_VT_STATUS"

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 340
    return-object v0
.end method

.method public static blacklist buildParamsForIncomingInfoUpdated(ILjava/lang/String;I)Landroid/os/Bundle;
    .registers 5
    .param p0, "type"    # I
    .param p1, "alphaid"    # Ljava/lang/String;
    .param p2, "cliValidity"    # I

    .line 331
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 332
    .local v0, "bundle":Landroid/os/Bundle;
    const-string v1, "mediatek.telecom.extra.UPDATED_INCOMING_INFO_TYPE"

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 333
    const-string v1, "mediatek.telecom.extra.UPDATED_INCOMING_INFO_ALPHAID"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 334
    const-string v1, "mediatek.telecom.extra.UPDATED_INCOMING_INFO_CLI_VALIDITY"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 335
    return-object v0
.end method

.method public static blacklist buildParamsForNumberUpdated(Ljava/lang/String;)Landroid/os/Bundle;
    .registers 3
    .param p0, "number"    # Ljava/lang/String;

    .line 325
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 326
    .local v0, "bundle":Landroid/os/Bundle;
    const-string v1, "mediatek.telecom.extra.NEW_NUMBER"

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 327
    return-object v0
.end method

.method public static blacklist buildParamsForOperationFailed(I)Landroid/os/Bundle;
    .registers 3
    .param p0, "operation"    # I

    .line 320
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 321
    .local v0, "bundle":Landroid/os/Bundle;
    const-string v1, "mediatek.telecom.extra.FAILED_OPERATION"

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 322
    return-object v0
.end method

.method public static blacklist buildParamsForPhoneAccountChanged(Landroid/telecom/PhoneAccountHandle;)Landroid/os/Bundle;
    .registers 3
    .param p0, "handle"    # Landroid/telecom/PhoneAccountHandle;

    .line 315
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 316
    .local v0, "bundle":Landroid/os/Bundle;
    const-string v1, "mediatek.telecom.extra.PHONE_ACCOUNT_HANDLE"

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 317
    return-object v0
.end method

.method public static blacklist buildParamsForSsNotification(IIILjava/lang/String;I)Landroid/os/Bundle;
    .registers 7
    .param p0, "notiType"    # I
    .param p1, "type"    # I
    .param p2, "code"    # I
    .param p3, "number"    # Ljava/lang/String;
    .param p4, "index"    # I

    .line 344
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 345
    .local v0, "bundle":Landroid/os/Bundle;
    const-string v1, "mediatek.telecom.extra.SS_NOTIFICATION_NOTITYPE"

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 346
    const-string v1, "mediatek.telecom.extra.SS_NOTIFICATION_TYPE"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 347
    const-string v1, "mediatek.telecom.extra.SS_NOTIFICATION_CODE"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 348
    const-string v1, "mediatek.telecom.extra.SS_NOTIFICATION_NUMBER"

    invoke-virtual {v0, v1, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 349
    const-string v1, "mediatek.telecom.extra.SS_NOTIFICATION_INDEX"

    invoke-virtual {v0, v1, p4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 350
    return-object v0
.end method
