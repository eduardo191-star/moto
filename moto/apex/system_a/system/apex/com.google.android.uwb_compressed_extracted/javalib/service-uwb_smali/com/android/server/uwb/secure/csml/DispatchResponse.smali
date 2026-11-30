.class public Lcom/android/server/uwb/secure/csml/DispatchResponse;
.super Lcom/android/server/uwb/secure/csml/FiRaResponse;
.source "DispatchResponse.java"


# static fields
.field static final DATA_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

.field static final NOTIFICATION_DATA_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

.field static final NOTIFICATION_EVENT_ID_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

.field static final NOTIFICATION_FORMAT_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

.field static final NOTIFICATION_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

.field static final STATUS_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;


# instance fields
.field private mOutboundData:Ljava/util/Optional;

.field private mTransactionStatus:I

.field public final notifications:Ljava/util/List;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 45
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    const/16 v1, -0x80

    invoke-direct {v0, v1}, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;-><init>(B)V

    sput-object v0, Lcom/android/server/uwb/secure/csml/DispatchResponse;->STATUS_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    .line 47
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    const/16 v2, -0x7f

    invoke-direct {v0, v2}, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;-><init>(B)V

    sput-object v0, Lcom/android/server/uwb/secure/csml/DispatchResponse;->DATA_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    .line 49
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    const/16 v3, -0x1f

    invoke-direct {v0, v3}, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;-><init>(B)V

    sput-object v0, Lcom/android/server/uwb/secure/csml/DispatchResponse;->NOTIFICATION_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    .line 51
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    invoke-direct {v0, v1}, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;-><init>(B)V

    sput-object v0, Lcom/android/server/uwb/secure/csml/DispatchResponse;->NOTIFICATION_FORMAT_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    .line 53
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    invoke-direct {v0, v2}, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;-><init>(B)V

    sput-object v0, Lcom/android/server/uwb/secure/csml/DispatchResponse;->NOTIFICATION_EVENT_ID_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    .line 55
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    const/16 v1, -0x7e

    invoke-direct {v0, v1}, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;-><init>(B)V

    sput-object v0, Lcom/android/server/uwb/secure/csml/DispatchResponse;->NOTIFICATION_DATA_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    return-void
.end method

.method private constructor <init>(Lcom/android/server/uwb/secure/iso7816/ResponseApdu;)V
    .registers 8

    .line 191
    invoke-virtual {p1}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->getStatusWord()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/server/uwb/secure/csml/FiRaResponse;-><init>(I)V

    const/4 v0, -0x1

    .line 171
    iput v0, p0, Lcom/android/server/uwb/secure/csml/DispatchResponse;->mTransactionStatus:I

    .line 178
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/DispatchResponse;->mOutboundData:Ljava/util/Optional;

    .line 192
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/uwb/secure/csml/DispatchResponse;->notifications:Ljava/util/List;

    .line 193
    invoke-virtual {p0}, Lcom/android/server/uwb/secure/csml/FiRaResponse;->isSuccess()Z

    move-result v1

    if-nez v1, :cond_1f

    goto/16 :goto_a5

    .line 196
    :cond_1f
    invoke-static {p1}, Lcom/android/server/uwb/secure/iso7816/TlvParser;->parseTlvs(Lcom/android/server/uwb/secure/iso7816/ResponseApdu;)Ljava/util/Map;

    move-result-object p1

    .line 197
    sget-object v1, Lcom/android/server/uwb/secure/csml/FiRaResponse;->PROPRIETARY_RESPONSE_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    if-eqz p1, :cond_d8

    .line 198
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_35

    goto/16 :goto_d8

    :cond_35
    const/4 v1, 0x0

    .line 203
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    iget-object p1, p1, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->value:[B

    invoke-static {p1}, Lcom/android/server/uwb/secure/iso7816/TlvParser;->parseTlvs([B)Ljava/util/Map;

    move-result-object p1

    .line 205
    sget-object v2, Lcom/android/server/uwb/secure/csml/DispatchResponse;->NOTIFICATION_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-direct {p0, v2}, Lcom/android/server/uwb/secure/csml/DispatchResponse;->parseNotification(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 207
    sget-object v2, Lcom/android/server/uwb/secure/csml/DispatchResponse;->STATUS_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    if-eqz v2, :cond_d2

    .line 208
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-nez v3, :cond_62

    goto :goto_d2

    .line 212
    :cond_62
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    iget-object v2, v2, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->value:[B

    invoke-direct {p0, v2}, Lcom/android/server/uwb/secure/csml/DispatchResponse;->parseTransactionStatus([B)I

    move-result v2

    iput v2, p0, Lcom/android/server/uwb/secure/csml/DispatchResponse;->mTransactionStatus:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eq v2, v4, :cond_97

    if-eq v2, v3, :cond_97

    const/4 p1, 0x3

    if-eq v2, p1, :cond_8e

    .line 239
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Dispatch response: transaction status: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/android/server/uwb/secure/csml/DispatchResponse;->mTransactionStatus:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/csml/DispatchResponse;->logd(Ljava/lang/String;)V

    return-void

    .line 215
    :cond_8e
    new-instance p0, Lcom/android/server/uwb/secure/csml/DispatchResponse$SecureSessionAbortedNotification;

    invoke-direct {p0, v5}, Lcom/android/server/uwb/secure/csml/DispatchResponse$SecureSessionAbortedNotification;-><init>(Lcom/android/server/uwb/secure/csml/DispatchResponse-IA;)V

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    .line 220
    :cond_97
    sget-object v0, Lcom/android/server/uwb/secure/csml/DispatchResponse;->DATA_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 221
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_a6

    :goto_a5
    return-void

    .line 224
    :cond_a6
    iget v0, p0, Lcom/android/server/uwb/secure/csml/DispatchResponse;->mTransactionStatus:I

    if-ne v0, v3, :cond_be

    .line 225
    new-instance v0, Lcom/android/server/uwb/secure/csml/DispatchResponse$OutboundData;

    .line 227
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    iget-object p1, p1, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->value:[B

    invoke-direct {v0, v1, p1, v5}, Lcom/android/server/uwb/secure/csml/DispatchResponse$OutboundData;-><init>(I[BLcom/android/server/uwb/secure/csml/DispatchResponse-IA;)V

    .line 225
    invoke-static {v0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/DispatchResponse;->mOutboundData:Ljava/util/Optional;

    return-void

    .line 229
    :cond_be
    new-instance v0, Lcom/android/server/uwb/secure/csml/DispatchResponse$OutboundData;

    .line 231
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    iget-object p1, p1, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->value:[B

    invoke-direct {v0, v4, p1, v5}, Lcom/android/server/uwb/secure/csml/DispatchResponse$OutboundData;-><init>(I[BLcom/android/server/uwb/secure/csml/DispatchResponse-IA;)V

    .line 229
    invoke-static {v0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/DispatchResponse;->mOutboundData:Ljava/util/Optional;

    return-void

    .line 209
    :cond_d2
    :goto_d2
    const-string p1, "no status tag is attached, required by FiRa"

    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/csml/DispatchResponse;->logw(Ljava/lang/String;)V

    return-void

    .line 199
    :cond_d8
    :goto_d8
    const-string p1, "no valid dispatch response, root tag is empty."

    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/csml/DispatchResponse;->logw(Ljava/lang/String;)V

    return-void
.end method

.method public static fromResponseApdu(Lcom/android/server/uwb/secure/iso7816/ResponseApdu;)Lcom/android/server/uwb/secure/csml/DispatchResponse;
    .registers 2

    .line 377
    new-instance v0, Lcom/android/server/uwb/secure/csml/DispatchResponse;

    invoke-direct {v0, p0}, Lcom/android/server/uwb/secure/csml/DispatchResponse;-><init>(Lcom/android/server/uwb/secure/iso7816/ResponseApdu;)V

    return-object v0
.end method

.method private logd(Ljava/lang/String;)V
    .registers 2

    .line 408
    const-string p0, "DispatchResponse"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private logw(Ljava/lang/String;)V
    .registers 2

    .line 405
    const-string p0, "DispatchResponse"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private parseNotification(Ljava/util/List;)Ljava/util/List;
    .registers 12

    .line 267
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p1, :cond_167

    .line 268
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_f

    goto/16 :goto_167

    .line 272
    :cond_f
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_13
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_167

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    .line 273
    iget-object v1, v1, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->value:[B

    invoke-static {v1}, Lcom/android/server/uwb/secure/iso7816/TlvParser;->parseTlvs([B)Ljava/util/Map;

    move-result-object v1

    .line 274
    sget-object v2, Lcom/android/server/uwb/secure/csml/DispatchResponse;->NOTIFICATION_EVENT_ID_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    if-eqz v2, :cond_160

    .line 275
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-eqz v3, :cond_160

    const/4 v3, 0x0

    .line 278
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    iget-object v2, v2, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->value:[B

    if-eqz v2, :cond_159

    .line 279
    array-length v4, v2

    if-eqz v4, :cond_159

    .line 282
    aget-byte v2, v2, v3

    const/4 v4, 0x0

    if-eqz v2, :cond_12c

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eq v2, v6, :cond_e2

    if-eq v2, v5, :cond_89

    const/4 v5, 0x3

    if-eq v2, v5, :cond_52

    goto :goto_13

    .line 352
    :cond_52
    sget-object v2, Lcom/android/server/uwb/secure/csml/DispatchResponse;->NOTIFICATION_DATA_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 353
    new-array v2, v3, [B

    if-eqz v1, :cond_80

    .line 354
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    if-eqz v5, :cond_80

    .line 355
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    iget-object v1, v1, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->value:[B

    if-eqz v1, :cond_79

    .line 356
    array-length v2, v1

    if-eqz v2, :cond_79

    .line 360
    array-length v2, v1

    new-array v2, v2, [B

    .line 361
    array-length v5, v1

    invoke-static {v1, v3, v2, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_80

    .line 357
    :cond_79
    const-string p0, "payload of controlee info available notification is bad."

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_7e
    const/4 p0, 0x0

    return-object p0

    .line 363
    :cond_80
    :goto_80
    new-instance v1, Lcom/android/server/uwb/secure/csml/DispatchResponse$ControleeInfoAvailableNotification;

    invoke-direct {v1, v2, v4}, Lcom/android/server/uwb/secure/csml/DispatchResponse$ControleeInfoAvailableNotification;-><init>([BLcom/android/server/uwb/secure/csml/DispatchResponse-IA;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_13

    .line 319
    :cond_89
    sget-object v2, Lcom/android/server/uwb/secure/csml/DispatchResponse;->NOTIFICATION_DATA_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-eqz v1, :cond_dc

    .line 320
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-eqz v2, :cond_dc

    .line 324
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    iget-object v1, v1, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->value:[B

    if-eqz v1, :cond_d6

    .line 325
    array-length v2, v1

    if-lt v2, v5, :cond_d6

    array-length v2, v1

    aget-byte v5, v1, v3

    add-int/lit8 v7, v5, 0x1

    if-lt v2, v7, :cond_d6

    .line 330
    new-array v2, v5, [B

    .line 331
    invoke-static {v1, v6, v2, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 333
    new-array v6, v3, [B

    add-int/lit8 v7, v5, 0x1

    .line 335
    array-length v8, v1

    if-le v8, v7, :cond_c8

    .line 336
    aget-byte v7, v1, v7

    .line 337
    array-length v8, v1

    add-int/lit8 v9, v5, 0x2

    add-int/2addr v9, v7

    if-ne v8, v9, :cond_c8

    .line 338
    new-array v6, v7, [B

    add-int/lit8 v5, v5, 0x2

    .line 339
    invoke-static {v1, v5, v6, v3, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 344
    :cond_c8
    new-instance v1, Lcom/android/server/uwb/secure/csml/DispatchResponse$RdsAvailableNotification;

    .line 346
    invoke-static {v2}, Lcom/android/server/uwb/util/DataTypeConversionUtil;->arbitraryByteArrayToI32([B)I

    move-result v2

    invoke-direct {v1, v2, v6, v4}, Lcom/android/server/uwb/secure/csml/DispatchResponse$RdsAvailableNotification;-><init>(I[BLcom/android/server/uwb/secure/csml/DispatchResponse-IA;)V

    .line 344
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_13

    .line 326
    :cond_d6
    const-string p0, "RDS Notification data - bad payload"

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_7e

    .line 321
    :cond_dc
    const-string p0, "RDS Notification data - sessionId is not available"

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_7e

    .line 298
    :cond_e2
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v2

    .line 299
    sget-object v7, Lcom/android/server/uwb/secure/csml/DispatchResponse;->NOTIFICATION_DATA_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    invoke-interface {v1, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-eqz v1, :cond_122

    .line 300
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v7

    if-eqz v7, :cond_122

    .line 302
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    iget-object v1, v1, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->value:[B

    if-eqz v1, :cond_11d

    .line 303
    array-length v7, v1

    if-lt v7, v5, :cond_11d

    array-length v5, v1

    aget-byte v7, v1, v3

    add-int/lit8 v8, v7, 0x1

    if-ge v5, v8, :cond_10b

    goto :goto_11d

    .line 308
    :cond_10b
    new-array v2, v7, [B

    .line 309
    invoke-static {v1, v6, v2, v3, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 311
    invoke-static {v2}, Lcom/android/server/uwb/util/DataTypeConversionUtil;->arbitraryByteArrayToI32([B)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 310
    invoke-static {v1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v2

    goto :goto_122

    .line 305
    :cond_11d
    :goto_11d
    const-string v1, "not valid session id in sc established notification."

    invoke-direct {p0, v1}, Lcom/android/server/uwb/secure/csml/DispatchResponse;->logd(Ljava/lang/String;)V

    .line 314
    :cond_122
    :goto_122
    new-instance v1, Lcom/android/server/uwb/secure/csml/DispatchResponse$SecureChannelEstablishedNotification;

    invoke-direct {v1, v2, v4}, Lcom/android/server/uwb/secure/csml/DispatchResponse$SecureChannelEstablishedNotification;-><init>(Ljava/util/Optional;Lcom/android/server/uwb/secure/csml/DispatchResponse-IA;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_13

    .line 285
    :cond_12c
    sget-object v2, Lcom/android/server/uwb/secure/csml/DispatchResponse;->NOTIFICATION_DATA_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-eqz v1, :cond_152

    .line 286
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-eqz v2, :cond_152

    .line 290
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/uwb/secure/iso7816/TlvDatum;

    iget-object v1, v1, Lcom/android/server/uwb/secure/iso7816/TlvDatum;->value:[B

    .line 292
    invoke-static {v1}, Lcom/android/server/uwb/util/ObjectIdentifier;->fromBytes([B)Lcom/android/server/uwb/util/ObjectIdentifier;

    move-result-object v1

    .line 294
    new-instance v2, Lcom/android/server/uwb/secure/csml/DispatchResponse$AdfSelectedNotification;

    invoke-direct {v2, v1, v4}, Lcom/android/server/uwb/secure/csml/DispatchResponse$AdfSelectedNotification;-><init>(Lcom/android/server/uwb/util/ObjectIdentifier;Lcom/android/server/uwb/secure/csml/DispatchResponse-IA;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_13

    .line 287
    :cond_152
    const-string p0, "Notification data - OID is not available"

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto/16 :goto_7e

    .line 280
    :cond_159
    const-string p0, "Notification event ID value is not available."

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto/16 :goto_7e

    .line 276
    :cond_160
    const-string p0, "Notification event ID is not available."

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto/16 :goto_7e

    :cond_167
    :goto_167
    return-object v0
.end method

.method private parseTransactionStatus([B)I
    .registers 5

    const/4 p0, -0x1

    if-eqz p1, :cond_1e

    .line 246
    array-length v0, p1

    const/4 v1, 0x1

    if-ge v0, v1, :cond_8

    goto :goto_1e

    :cond_8
    const/4 v0, 0x0

    .line 249
    aget-byte p1, p1, v0

    const/16 v2, -0x80

    if-eq p1, v2, :cond_1d

    const/16 v1, -0x7f

    if-eq p1, v1, :cond_1b

    if-eq p1, p0, :cond_19

    if-eqz p1, :cond_18

    return p0

    :cond_18
    return v0

    :cond_19
    const/4 p0, 0x3

    return p0

    :cond_1b
    const/4 p0, 0x2

    return p0

    :cond_1d
    return v1

    :cond_1e
    :goto_1e
    return p0
.end method


# virtual methods
.method public getOutboundData()Ljava/util/Optional;
    .registers 1

    .line 181
    iget-object p0, p0, Lcom/android/server/uwb/secure/csml/DispatchResponse;->mOutboundData:Ljava/util/Optional;

    return-object p0
.end method
