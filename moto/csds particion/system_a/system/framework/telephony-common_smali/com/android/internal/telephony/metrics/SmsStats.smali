.class public Lcom/android/internal/telephony/metrics/SmsStats;
.super Ljava/lang/Object;
.source "SmsStats.java"


# static fields
.field private static final blacklist RANDOM:Ljava/util/Random;

.field private static final blacklist TAG:Ljava/lang/String; = "SmsStats"


# instance fields
.field private final blacklist mAtomsStorage:Lcom/android/internal/telephony/metrics/PersistAtomsStorage;

.field private final blacklist mPhone:Lcom/android/internal/telephony/Phone;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 85
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    sput-object v0, Lcom/android/internal/telephony/metrics/SmsStats;->RANDOM:Ljava/util/Random;

    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/Phone;)V
    .registers 3

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getMetricsCollector()Lcom/android/internal/telephony/metrics/MetricsCollector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/metrics/MetricsCollector;->getAtomsStorage()Lcom/android/internal/telephony/metrics/PersistAtomsStorage;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/telephony/metrics/SmsStats;->mAtomsStorage:Lcom/android/internal/telephony/metrics/PersistAtomsStorage;

    .line 88
    iput-object p1, p0, Lcom/android/internal/telephony/metrics/SmsStats;->mPhone:Lcom/android/internal/telephony/Phone;

    return-void
.end method

.method private blacklist getCarrierId()I
    .registers 4

    .line 403
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/SmsStats;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 404
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v1

    const/4 v2, 0x5

    if-ne v1, v2, :cond_f

    .line 405
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/SmsStats;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 407
    :cond_f
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getCarrierId()I

    move-result p0

    return p0
.end method

.method private blacklist getIncomingDefaultProto(ZIZ)Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;
    .registers 7

    .line 224
    new-instance v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;

    invoke-direct {v0}, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;-><init>()V

    .line 225
    invoke-static {p1}, Lcom/android/internal/telephony/metrics/SmsStats;->getSmsFormat(Z)I

    move-result v1

    iput v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->smsFormat:I

    .line 226
    invoke-direct {p0, p2, p1}, Lcom/android/internal/telephony/metrics/SmsStats;->getSmsTech(IZ)I

    move-result p1

    iput p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->smsTech:I

    .line 227
    invoke-direct {p0, p2}, Lcom/android/internal/telephony/metrics/SmsStats;->getRat(I)I

    move-result p1

    iput p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->rat:I

    const/4 p1, 0x0

    .line 228
    iput p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->smsType:I

    const/4 p2, 0x1

    .line 229
    iput p2, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->totalParts:I

    .line 230
    iput p2, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->receivedParts:I

    .line 231
    iput-boolean p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->blocked:Z

    .line 232
    iput p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->error:I

    .line 233
    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/SmsStats;->getIsRoaming()Z

    move-result p1

    iput-boolean p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->isRoaming:Z

    .line 234
    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/SmsStats;->getPhoneId()I

    move-result p1

    iput p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->simSlotIndex:I

    .line 235
    invoke-static {}, Lcom/android/internal/telephony/metrics/SimSlotState;->isMultiSim()Z

    move-result p1

    iput-boolean p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->isMultiSim:Z

    .line 236
    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/SmsStats;->getPhoneId()I

    move-result p1

    invoke-static {p1}, Lcom/android/internal/telephony/metrics/SimSlotState;->isEsim(I)Z

    move-result p1

    iput-boolean p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->isEsim:Z

    .line 237
    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/SmsStats;->getCarrierId()I

    move-result p1

    iput p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->carrierId:I

    .line 240
    sget-object p1, Lcom/android/internal/telephony/metrics/SmsStats;->RANDOM:Ljava/util/Random;

    invoke-virtual {p1}, Ljava/util/Random;->nextLong()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->messageId:J

    .line 241
    iput p2, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->count:I

    .line 242
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/SmsStats;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->isManagedProfile()Z

    move-result p1

    iput-boolean p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->isManagedProfile:Z

    .line 243
    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/SmsStats;->isNonTerrestrialNetwork()Z

    move-result p0

    iput-boolean p0, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->isNtn:Z

    .line 244
    iput-boolean p3, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->isEmergency:Z

    return-object v0
.end method

.method private static blacklist getIncomingSmsError(I)I
    .registers 4

    .line 0
    const/4 v0, -0x1

    if-eq p0, v0, :cond_10

    const/4 v0, 0x1

    if-eq p0, v0, :cond_10

    const/4 v1, 0x3

    if-eq p0, v1, :cond_e

    const/4 v2, 0x4

    if-eq p0, v2, :cond_d

    return v0

    :cond_d
    return v1

    :cond_e
    const/4 p0, 0x2

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method private static blacklist getIncomingSmsError(Z)I
    .registers 1

    .line 0
    if-eqz p0, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_4
    const/4 p0, 0x1

    return p0
.end method

.method private blacklist getIsRoaming()Z
    .registers 1

    .line 398
    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/SmsStats;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object p0

    .line 399
    invoke-static {p0}, Lcom/android/internal/telephony/metrics/ServiceStateStats;->isNetworkRoaming(Landroid/telephony/ServiceState;)Z

    move-result p0

    return p0
.end method

.method private blacklist getOutgoingDefaultProto(ZZJZJZ)Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;
    .registers 13

    .line 251
    new-instance v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;

    invoke-direct {v0}, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;-><init>()V

    .line 252
    invoke-static {p1}, Lcom/android/internal/telephony/metrics/SmsStats;->getSmsFormat(Z)I

    move-result v1

    iput v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->smsFormat:I

    .line 253
    invoke-direct {p0, p2, p1}, Lcom/android/internal/telephony/metrics/SmsStats;->getSmsTech(ZZ)I

    move-result p1

    iput p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->smsTech:I

    .line 254
    invoke-direct {p0, p2}, Lcom/android/internal/telephony/metrics/SmsStats;->getRat(Z)I

    move-result p1

    iput p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->rat:I

    const/4 p1, 0x1

    .line 255
    iput p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->sendResult:I

    const/4 v1, 0x0

    if-eqz p2, :cond_1f

    move p2, v1

    goto :goto_20

    :cond_1f
    const/4 p2, -0x1

    .line 256
    :goto_20
    iput p2, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->errorCode:I

    .line 257
    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/SmsStats;->getIsRoaming()Z

    move-result p2

    iput-boolean p2, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->isRoaming:Z

    .line 258
    iput-boolean p5, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->isFromDefaultApp:Z

    .line 259
    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/SmsStats;->getPhoneId()I

    move-result p2

    iput p2, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->simSlotIndex:I

    .line 260
    invoke-static {}, Lcom/android/internal/telephony/metrics/SimSlotState;->isMultiSim()Z

    move-result p2

    iput-boolean p2, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->isMultiSim:Z

    .line 261
    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/SmsStats;->getPhoneId()I

    move-result p2

    invoke-static {p2}, Lcom/android/internal/telephony/metrics/SimSlotState;->isEsim(I)Z

    move-result p2

    iput-boolean p2, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->isEsim:Z

    .line 262
    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/SmsStats;->getCarrierId()I

    move-result p2

    iput p2, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->carrierId:I

    const-wide/16 v2, 0x0

    cmp-long p2, p3, v2

    if-eqz p2, :cond_4d

    goto :goto_53

    .line 264
    :cond_4d
    sget-object p2, Lcom/android/internal/telephony/metrics/SmsStats;->RANDOM:Ljava/util/Random;

    invoke-virtual {p2}, Ljava/util/Random;->nextLong()J

    move-result-wide p3

    :goto_53
    iput-wide p3, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->messageId:J

    .line 267
    iput v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->retryId:I

    .line 268
    iput-wide p6, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->intervalMillis:J

    .line 269
    iput p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->count:I

    .line 270
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/SmsStats;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->isManagedProfile()Z

    move-result p1

    iput-boolean p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->isManagedProfile:Z

    .line 271
    iput-boolean p8, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->isEmergency:Z

    .line 272
    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/SmsStats;->isNonTerrestrialNetwork()Z

    move-result p0

    iput-boolean p0, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->isNtn:Z

    return-object v0
.end method

.method private blacklist getPhoneId()I
    .registers 4

    .line 360
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/SmsStats;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 361
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v1

    const/4 v2, 0x5

    if-ne v1, v2, :cond_f

    .line 362
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/SmsStats;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 364
    :cond_f
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result p0

    return p0
.end method

.method private blacklist getRat(I)I
    .registers 4

    const/4 v0, 0x2

    const/4 v1, 0x0

    if-ne p1, v0, :cond_5

    return v1

    :cond_5
    const/4 v0, 0x1

    if-ne p1, v0, :cond_9

    move v1, v0

    .line 381
    :cond_9
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/metrics/SmsStats;->getRat(Z)I

    move-result p0

    return p0
.end method

.method private blacklist getRat(Z)I
    .registers 3

    if-eqz p1, :cond_e

    .line 386
    iget-object p1, p0, Lcom/android/internal/telephony/metrics/SmsStats;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getImsRegistrationTech()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_e

    const/16 p0, 0x12

    return p0

    .line 392
    :cond_e
    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/SmsStats;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object p0

    if-eqz p0, :cond_19

    .line 394
    invoke-virtual {p0}, Landroid/telephony/ServiceState;->getVoiceNetworkType()I

    move-result p0

    goto :goto_1a

    :cond_19
    const/4 p0, 0x0

    :goto_1a
    return p0
.end method

.method private blacklist getServiceState()Landroid/telephony/ServiceState;
    .registers 4
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 369
    iget-object v0, p0, Lcom/android/internal/telephony/metrics/SmsStats;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 370
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v1

    const/4 v2, 0x5

    if-ne v1, v2, :cond_f

    .line 371
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/SmsStats;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 373
    :cond_f
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object p0

    if-eqz p0, :cond_1a

    .line 374
    invoke-virtual {p0}, Lcom/android/internal/telephony/ServiceStateTracker;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object p0

    goto :goto_1b

    :cond_1a
    const/4 p0, 0x0

    :goto_1b
    return-object p0
.end method

.method private static blacklist getSmsFormat(Z)I
    .registers 1

    .line 0
    if-eqz p0, :cond_4

    const/4 p0, 0x2

    return p0

    :cond_4
    const/4 p0, 0x1

    return p0
.end method

.method static blacklist getSmsHashCode(Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;)I
    .registers 15

    .line 354
    iget v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->smsFormat:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->smsTech:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->rat:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->smsType:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->totalParts:I

    .line 355
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->receivedParts:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget-boolean v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->blocked:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    iget v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->error:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget-boolean v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->isRoaming:Z

    .line 356
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    iget v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->simSlotIndex:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    iget-boolean v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->isMultiSim:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    iget-boolean v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->isEsim:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v12

    iget p0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->carrierId:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    filled-new-array/range {v1 .. v13}, [Ljava/lang/Object;

    move-result-object p0

    .line 354
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method static blacklist getSmsHashCode(Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;)I
    .registers 13

    .line 344
    iget v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->smsFormat:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->smsTech:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->rat:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->sendResult:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->errorCode:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-boolean v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->isRoaming:Z

    .line 345
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    iget-boolean v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->isFromDefaultApp:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    iget v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->simSlotIndex:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget-boolean v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->isMultiSim:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    iget-boolean v0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->isEsim:Z

    .line 346
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    iget p0, p0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->carrierId:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array/range {v1 .. v11}, [Ljava/lang/Object;

    move-result-object p0

    .line 344
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method private blacklist getSmsTech(IZ)I
    .registers 5

    const/4 v0, 0x2

    const/4 v1, 0x0

    if-ne p1, v0, :cond_5

    return v1

    :cond_5
    const/4 v0, 0x1

    if-ne p1, v0, :cond_9

    move v1, v0

    .line 288
    :cond_9
    invoke-direct {p0, v1, p2}, Lcom/android/internal/telephony/metrics/SmsStats;->getSmsTech(ZZ)I

    move-result p0

    return p0
.end method

.method private blacklist getSmsTech(ZZ)I
    .registers 3

    .line 0
    if-eqz p1, :cond_4

    const/4 p0, 0x3

    return p0

    :cond_4
    if-eqz p2, :cond_8

    const/4 p0, 0x2

    return p0

    :cond_8
    const/4 p0, 0x1

    return p0
.end method

.method private blacklist isNonTerrestrialNetwork()Z
    .registers 3

    .line 411
    invoke-static {}, Lcom/android/internal/telephony/flags/Flags;->carrierEnabledSatelliteFlag()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 415
    :cond_8
    invoke-direct {p0}, Lcom/android/internal/telephony/metrics/SmsStats;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object p0

    if-eqz p0, :cond_13

    .line 417
    invoke-virtual {p0}, Landroid/telephony/ServiceState;->isUsingNonTerrestrialNetwork()Z

    move-result p0

    return p0

    .line 419
    :cond_13
    sget-object p0, Lcom/android/internal/telephony/metrics/SmsStats;->TAG:Ljava/lang/String;

    const-string v0, "isNonTerrestrialNetwork(), ServiceState is null"

    invoke-static {p0, v0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method


# virtual methods
.method public blacklist onDroppedIncomingMultipartSms(ZIIZ)V
    .registers 6

    const/4 v0, 0x0

    .line 94
    invoke-direct {p0, p1, v0, p4}, Lcom/android/internal/telephony/metrics/SmsStats;->getIncomingDefaultProto(ZIZ)Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;

    move-result-object p1

    .line 97
    iput v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->smsTech:I

    .line 98
    iput v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->rat:I

    const/4 p4, 0x1

    .line 99
    iput p4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->error:I

    .line 100
    iput p3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->totalParts:I

    .line 101
    iput p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->receivedParts:I

    .line 102
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/SmsStats;->mAtomsStorage:Lcom/android/internal/telephony/metrics/PersistAtomsStorage;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->addIncomingSms(Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;)V

    return-void
.end method

.method public blacklist onIncomingSmsError(ZIIZ)V
    .registers 5

    .line 143
    invoke-direct {p0, p1, p2, p4}, Lcom/android/internal/telephony/metrics/SmsStats;->getIncomingDefaultProto(ZIZ)Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;

    move-result-object p1

    .line 144
    invoke-static {p3}, Lcom/android/internal/telephony/metrics/SmsStats;->getIncomingSmsError(I)I

    move-result p2

    iput p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->error:I

    .line 145
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/SmsStats;->mAtomsStorage:Lcom/android/internal/telephony/metrics/PersistAtomsStorage;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->addIncomingSms(Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;)V

    return-void
.end method

.method public blacklist onIncomingSmsPP(IZ)V
    .registers 4

    const/4 v0, 0x0

    .line 122
    invoke-direct {p0, v0, p1, v0}, Lcom/android/internal/telephony/metrics/SmsStats;->getIncomingDefaultProto(ZIZ)Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;

    move-result-object p1

    const/4 v0, 0x1

    .line 123
    iput v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->smsType:I

    .line 124
    invoke-static {p2}, Lcom/android/internal/telephony/metrics/SmsStats;->getIncomingSmsError(Z)I

    move-result p2

    iput p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->error:I

    .line 125
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/SmsStats;->mAtomsStorage:Lcom/android/internal/telephony/metrics/PersistAtomsStorage;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->addIncomingSms(Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;)V

    return-void
.end method

.method public blacklist onIncomingSmsSuccess(ZIIZJZ)V
    .registers 8

    .line 132
    invoke-direct {p0, p1, p2, p7}, Lcom/android/internal/telephony/metrics/SmsStats;->getIncomingDefaultProto(ZIZ)Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;

    move-result-object p1

    .line 133
    iput p3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->totalParts:I

    .line 134
    iput p3, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->receivedParts:I

    .line 135
    iput-boolean p4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->blocked:Z

    .line 136
    iput-wide p5, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->messageId:J

    .line 137
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/SmsStats;->mAtomsStorage:Lcom/android/internal/telephony/metrics/PersistAtomsStorage;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->addIncomingSms(Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;)V

    return-void
.end method

.method public blacklist onIncomingSmsTypeZero(I)V
    .registers 3

    const/4 v0, 0x0

    .line 115
    invoke-direct {p0, v0, p1, v0}, Lcom/android/internal/telephony/metrics/SmsStats;->getIncomingDefaultProto(ZIZ)Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;

    move-result-object p1

    const/4 v0, 0x3

    .line 116
    iput v0, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->smsType:I

    .line 117
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/SmsStats;->mAtomsStorage:Lcom/android/internal/telephony/metrics/PersistAtomsStorage;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->addIncomingSms(Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;)V

    return-void
.end method

.method public blacklist onIncomingSmsVoicemail(ZI)V
    .registers 4

    const/4 v0, 0x0

    .line 108
    invoke-direct {p0, p1, p2, v0}, Lcom/android/internal/telephony/metrics/SmsStats;->getIncomingDefaultProto(ZIZ)Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;

    move-result-object p1

    const/4 p2, 0x2

    .line 109
    iput p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->smsType:I

    .line 110
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/SmsStats;->mAtomsStorage:Lcom/android/internal/telephony/metrics/PersistAtomsStorage;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->addIncomingSms(Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;)V

    return-void
.end method

.method public blacklist onIncomingSmsWapPush(IIIJZ)V
    .registers 8

    const/4 v0, 0x0

    .line 151
    invoke-direct {p0, v0, p1, p6}, Lcom/android/internal/telephony/metrics/SmsStats;->getIncomingDefaultProto(ZIZ)Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;

    move-result-object p1

    const/4 p6, 0x4

    .line 152
    iput p6, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->smsType:I

    .line 153
    iput p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->totalParts:I

    .line 154
    iput p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->receivedParts:I

    .line 155
    invoke-static {p3}, Lcom/android/internal/telephony/metrics/SmsStats;->getIncomingSmsError(I)I

    move-result p2

    iput p2, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->error:I

    .line 156
    iput-wide p4, p1, Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;->messageId:J

    .line 157
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/SmsStats;->mAtomsStorage:Lcom/android/internal/telephony/metrics/PersistAtomsStorage;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->addIncomingSms(Lcom/android/internal/telephony/nano/PersistAtomsProto$IncomingSms;)V

    return-void
.end method

.method public blacklist onOutgoingShortCodeSms(II)V
    .registers 4

    .line 214
    new-instance v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingShortCodeSms;

    invoke-direct {v0}, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingShortCodeSms;-><init>()V

    .line 215
    iput p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingShortCodeSms;->category:I

    .line 216
    iput p2, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingShortCodeSms;->xmlVersion:I

    const/4 p1, 0x1

    .line 217
    iput p1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingShortCodeSms;->shortCodeSmsCount:I

    .line 218
    iget-object p0, p0, Lcom/android/internal/telephony/metrics/SmsStats;->mAtomsStorage:Lcom/android/internal/telephony/metrics/PersistAtomsStorage;

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->addOutgoingShortCodeSms(Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingShortCodeSms;)V

    return-void
.end method

.method public blacklist onOutgoingSms(ZZZIIJZJZ)V
    .registers 24

    move-object v9, p0

    move/from16 v10, p4

    move/from16 v11, p5

    move-object v0, p0

    move v1, p2

    move v2, p1

    move-wide/from16 v3, p6

    move/from16 v5, p8

    move-wide/from16 v6, p9

    move/from16 v8, p11

    .line 173
    invoke-direct/range {v0 .. v8}, Lcom/android/internal/telephony/metrics/SmsStats;->getOutgoingDefaultProto(ZZJZJZ)Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;

    move-result-object v0

    const/4 v1, 0x2

    const/4 v2, 0x3

    const/16 v3, 0x65

    if-eqz p1, :cond_2c

    .line 181
    iput v10, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->errorCode:I

    if-eqz p3, :cond_22

    const/4 v1, 0x4

    .line 183
    iput v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->sendResult:I

    goto :goto_47

    :cond_22
    if-ne v10, v3, :cond_27

    .line 185
    iput v2, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->sendResult:I

    goto :goto_47

    :cond_27
    if-eqz v10, :cond_47

    .line 187
    iput v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->sendResult:I

    goto :goto_47

    :cond_2c
    if-ne v10, v3, :cond_31

    .line 192
    iput v2, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->sendResult:I

    goto :goto_35

    :cond_31
    if-eqz v10, :cond_35

    .line 194
    iput v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->sendResult:I

    .line 196
    :cond_35
    :goto_35
    iput v11, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->errorCode:I

    const/16 v1, 0x64

    if-ne v10, v1, :cond_47

    const/4 v1, -0x1

    if-ne v11, v1, :cond_47

    if-eqz p2, :cond_43

    const/16 v1, 0x42

    goto :goto_45

    :cond_43
    const/16 v1, 0x14b

    .line 199
    :goto_45
    iput v1, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->errorCode:I

    .line 203
    :cond_47
    :goto_47
    iput v10, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->sendErrorCode:I

    .line 204
    iput v11, v0, Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;->networkErrorCode:I

    .line 206
    iget-object v1, v9, Lcom/android/internal/telephony/metrics/SmsStats;->mAtomsStorage:Lcom/android/internal/telephony/metrics/PersistAtomsStorage;

    invoke-virtual {v1, v0}, Lcom/android/internal/telephony/metrics/PersistAtomsStorage;->addOutgoingSms(Lcom/android/internal/telephony/nano/PersistAtomsProto$OutgoingSms;)V

    .line 207
    iget-object v0, v9, Lcom/android/internal/telephony/metrics/SmsStats;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 208
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v0

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteSessionStats;->getInstance(I)Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteSessionStats;

    move-result-object v0

    .line 209
    iget-object v1, v9, Lcom/android/internal/telephony/metrics/SmsStats;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/satellite/metrics/CarrierRoamingSatelliteSessionStats;->onOutgoingSms(I)V

    return-void
.end method

.method public blacklist onOutgoingSms(ZZZIJZJZ)V
    .registers 23

    const/4 v5, -0x1

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move/from16 v4, p4

    move-wide/from16 v6, p5

    move/from16 v8, p7

    move-wide/from16 v9, p8

    move/from16 v11, p10

    .line 164
    invoke-virtual/range {v0 .. v11}, Lcom/android/internal/telephony/metrics/SmsStats;->onOutgoingSms(ZZZIIJZJZ)V

    return-void
.end method
