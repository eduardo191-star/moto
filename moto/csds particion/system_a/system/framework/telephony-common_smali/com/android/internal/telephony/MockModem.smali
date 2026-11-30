.class public Lcom/android/internal/telephony/MockModem;
.super Ljava/lang/Object;
.source "MockModem.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/MockModem$MockModemConnection;
    }
.end annotation


# instance fields
.field private blacklist mConfigBinder:Landroid/os/IBinder;

.field private blacklist mConfigServiceConnection:Landroid/content/ServiceConnection;

.field private blacklist mContext:Landroid/content/Context;

.field private blacklist mDataBinder:Landroid/os/IBinder;

.field private blacklist mDataServiceConnection:Landroid/content/ServiceConnection;

.field private blacklist mImsBinder:Landroid/os/IBinder;

.field private blacklist mImsServiceConnection:Landroid/content/ServiceConnection;

.field private blacklist mMessagingBinder:Landroid/os/IBinder;

.field private blacklist mMessagingServiceConnection:Landroid/content/ServiceConnection;

.field private blacklist mModemBinder:Landroid/os/IBinder;

.field private blacklist mModemServiceConnection:Landroid/content/ServiceConnection;

.field private blacklist mNetworkBinder:Landroid/os/IBinder;

.field private blacklist mNetworkServiceConnection:Landroid/content/ServiceConnection;

.field private blacklist mPackageName:Ljava/lang/String;

.field private blacklist mPhoneId:B

.field private blacklist mServiceName:Ljava/lang/String;

.field private blacklist mSimBinder:Landroid/os/IBinder;

.field private blacklist mSimServiceConnection:Landroid/content/ServiceConnection;

.field private blacklist mTag:Ljava/lang/String;

.field private blacklist mVoiceBinder:Landroid/os/IBinder;

.field private blacklist mVoiceServiceConnection:Landroid/content/ServiceConnection;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmTag(Lcom/android/internal/telephony/MockModem;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/MockModem;->mTag:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmConfigBinder(Lcom/android/internal/telephony/MockModem;Landroid/os/IBinder;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/internal/telephony/MockModem;->mConfigBinder:Landroid/os/IBinder;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmDataBinder(Lcom/android/internal/telephony/MockModem;Landroid/os/IBinder;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/internal/telephony/MockModem;->mDataBinder:Landroid/os/IBinder;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmImsBinder(Lcom/android/internal/telephony/MockModem;Landroid/os/IBinder;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/internal/telephony/MockModem;->mImsBinder:Landroid/os/IBinder;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmMessagingBinder(Lcom/android/internal/telephony/MockModem;Landroid/os/IBinder;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/internal/telephony/MockModem;->mMessagingBinder:Landroid/os/IBinder;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmModemBinder(Lcom/android/internal/telephony/MockModem;Landroid/os/IBinder;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/internal/telephony/MockModem;->mModemBinder:Landroid/os/IBinder;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmNetworkBinder(Lcom/android/internal/telephony/MockModem;Landroid/os/IBinder;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/internal/telephony/MockModem;->mNetworkBinder:Landroid/os/IBinder;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmSimBinder(Lcom/android/internal/telephony/MockModem;Landroid/os/IBinder;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/internal/telephony/MockModem;->mSimBinder:Landroid/os/IBinder;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmVoiceBinder(Lcom/android/internal/telephony/MockModem;Landroid/os/IBinder;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/internal/telephony/MockModem;->mVoiceBinder:Landroid/os/IBinder;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mgetModuleName(Lcom/android/internal/telephony/MockModem;I)Ljava/lang/String;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/MockModem;->getModuleName(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method constructor blacklist <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    const/4 v0, 0x0

    .line 81
    invoke-direct {p0, p1, p2, v0}, Lcom/android/internal/telephony/MockModem;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    return-void
.end method

.method constructor blacklist <init>(Landroid/content/Context;Ljava/lang/String;I)V
    .registers 5

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    int-to-byte p3, p3

    .line 85
    iput-byte p3, p0, Lcom/android/internal/telephony/MockModem;->mPhoneId:B

    .line 86
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "MockModem-"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte v0, p0, Lcom/android/internal/telephony/MockModem;->mPhoneId:B

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/android/internal/telephony/MockModem;->mTag:Ljava/lang/String;

    .line 87
    iput-object p1, p0, Lcom/android/internal/telephony/MockModem;->mContext:Landroid/content/Context;

    .line 88
    const-string p1, "/"

    const/4 p3, 0x2

    invoke-virtual {p2, p1, p3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    .line 89
    aget-object p2, p1, p2

    iput-object p2, p0, Lcom/android/internal/telephony/MockModem;->mPackageName:Ljava/lang/String;

    const/4 p2, 0x1

    .line 90
    aget-object p1, p1, p2

    iput-object p1, p0, Lcom/android/internal/telephony/MockModem;->mServiceName:Ljava/lang/String;

    return-void
.end method

.method private blacklist bindModuleToMockModemService(BLjava/lang/String;Landroid/content/ServiceConnection;)Z
    .registers 8

    .line 156
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 157
    new-instance v1, Landroid/content/ComponentName;

    iget-object v2, p0, Lcom/android/internal/telephony/MockModem;->mPackageName:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/internal/telephony/MockModem;->mServiceName:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 158
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 159
    const-string p2, "phone_id"

    invoke-virtual {v0, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;B)Landroid/content/Intent;

    .line 161
    iget-object p0, p0, Lcom/android/internal/telephony/MockModem;->mContext:Landroid/content/Context;

    const/4 p1, 0x1

    invoke-virtual {p0, v0, p3, p1}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result p0

    return p0
.end method

.method private blacklist bindModuleToMockModemService(Ljava/lang/String;Landroid/content/ServiceConnection;)Z
    .registers 4

    const/4 v0, 0x0

    .line 149
    invoke-direct {p0, v0, p1, p2}, Lcom/android/internal/telephony/MockModem;->bindModuleToMockModemService(BLjava/lang/String;Landroid/content/ServiceConnection;)Z

    move-result p0

    return p0
.end method

.method private blacklist getModuleName(I)Ljava/lang/String;
    .registers 2

    packed-switch p1, :pswitch_data_1e

    .line 397
    const-string p0, "none"

    return-object p0

    .line 395
    :pswitch_6
    const-string p0, "config"

    return-object p0

    .line 393
    :pswitch_9
    const-string p0, "ims"

    return-object p0

    .line 391
    :pswitch_c
    const-string p0, "voice"

    return-object p0

    .line 383
    :pswitch_f
    const-string p0, "sim"

    return-object p0

    .line 389
    :pswitch_12
    const-string p0, "network"

    return-object p0

    .line 381
    :pswitch_15
    const-string p0, "modem"

    return-object p0

    .line 385
    :pswitch_18
    const-string p0, "messaging"

    return-object p0

    .line 387
    :pswitch_1b
    const-string p0, "data"

    return-object p0

    :pswitch_data_1e
    .packed-switch 0x1
        :pswitch_1b
        :pswitch_18
        :pswitch_15
        :pswitch_12
        :pswitch_f
        :pswitch_c
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method


# virtual methods
.method public blacklist bindAllMockModemService()V
    .registers 3

    const/4 v0, 0x0

    :goto_1
    const/4 v1, 0x7

    if-gt v0, v1, :cond_a

    .line 192
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/MockModem;->bindToMockModemService(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_a
    return-void
.end method

.method public blacklist bindToMockModemService(I)V
    .registers 6

    const/4 v0, 0x0

    const/16 v1, 0x8

    if-ne p1, v1, :cond_2c

    .line 199
    iget-object p1, p0, Lcom/android/internal/telephony/MockModem;->mConfigBinder:Landroid/os/IBinder;

    if-nez p1, :cond_23

    .line 200
    new-instance p1, Lcom/android/internal/telephony/MockModem$MockModemConnection;

    invoke-direct {p1, p0, v1}, Lcom/android/internal/telephony/MockModem$MockModemConnection;-><init>(Lcom/android/internal/telephony/MockModem;I)V

    iput-object p1, p0, Lcom/android/internal/telephony/MockModem;->mConfigServiceConnection:Landroid/content/ServiceConnection;

    .line 202
    const-string v1, "android.telephony.mockmodem.iradioconfig"

    .line 203
    invoke-direct {p0, v1, p1}, Lcom/android/internal/telephony/MockModem;->bindModuleToMockModemService(Ljava/lang/String;Landroid/content/ServiceConnection;)Z

    move-result p1

    if-nez p1, :cond_157

    .line 205
    iget-object p1, p0, Lcom/android/internal/telephony/MockModem;->mTag:Ljava/lang/String;

    const-string v1, "IRadio Config bind fail"

    invoke-static {p1, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 206
    iput-object v0, p0, Lcom/android/internal/telephony/MockModem;->mConfigServiceConnection:Landroid/content/ServiceConnection;

    goto/16 :goto_157

    .line 209
    :cond_23
    iget-object p0, p0, Lcom/android/internal/telephony/MockModem;->mTag:Ljava/lang/String;

    const-string p1, "IRadio Config is bound"

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_157

    :cond_2c
    const/4 v1, 0x3

    if-ne p1, v1, :cond_58

    .line 212
    iget-object p1, p0, Lcom/android/internal/telephony/MockModem;->mModemBinder:Landroid/os/IBinder;

    if-nez p1, :cond_4f

    .line 213
    new-instance p1, Lcom/android/internal/telephony/MockModem$MockModemConnection;

    invoke-direct {p1, p0, v1}, Lcom/android/internal/telephony/MockModem$MockModemConnection;-><init>(Lcom/android/internal/telephony/MockModem;I)V

    iput-object p1, p0, Lcom/android/internal/telephony/MockModem;->mModemServiceConnection:Landroid/content/ServiceConnection;

    .line 215
    iget-byte v1, p0, Lcom/android/internal/telephony/MockModem;->mPhoneId:B

    const-string v2, "android.telephony.mockmodem.iradiomodem"

    .line 216
    invoke-direct {p0, v1, v2, p1}, Lcom/android/internal/telephony/MockModem;->bindModuleToMockModemService(BLjava/lang/String;Landroid/content/ServiceConnection;)Z

    move-result p1

    if-nez p1, :cond_157

    .line 219
    iget-object p1, p0, Lcom/android/internal/telephony/MockModem;->mTag:Ljava/lang/String;

    const-string v1, "IRadio Modem bind fail"

    invoke-static {p1, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    iput-object v0, p0, Lcom/android/internal/telephony/MockModem;->mModemServiceConnection:Landroid/content/ServiceConnection;

    goto/16 :goto_157

    .line 223
    :cond_4f
    iget-object p0, p0, Lcom/android/internal/telephony/MockModem;->mTag:Ljava/lang/String;

    const-string p1, "IRadio Modem is bound"

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_157

    :cond_58
    const/4 v1, 0x5

    if-ne p1, v1, :cond_84

    .line 226
    iget-object p1, p0, Lcom/android/internal/telephony/MockModem;->mSimBinder:Landroid/os/IBinder;

    if-nez p1, :cond_7b

    .line 227
    new-instance p1, Lcom/android/internal/telephony/MockModem$MockModemConnection;

    invoke-direct {p1, p0, v1}, Lcom/android/internal/telephony/MockModem$MockModemConnection;-><init>(Lcom/android/internal/telephony/MockModem;I)V

    iput-object p1, p0, Lcom/android/internal/telephony/MockModem;->mSimServiceConnection:Landroid/content/ServiceConnection;

    .line 229
    iget-byte v1, p0, Lcom/android/internal/telephony/MockModem;->mPhoneId:B

    const-string v2, "android.telephony.mockmodem.iradiosim"

    .line 230
    invoke-direct {p0, v1, v2, p1}, Lcom/android/internal/telephony/MockModem;->bindModuleToMockModemService(BLjava/lang/String;Landroid/content/ServiceConnection;)Z

    move-result p1

    if-nez p1, :cond_157

    .line 233
    iget-object p1, p0, Lcom/android/internal/telephony/MockModem;->mTag:Ljava/lang/String;

    const-string v1, "IRadio Sim bind fail"

    invoke-static {p1, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 234
    iput-object v0, p0, Lcom/android/internal/telephony/MockModem;->mSimServiceConnection:Landroid/content/ServiceConnection;

    goto/16 :goto_157

    .line 237
    :cond_7b
    iget-object p0, p0, Lcom/android/internal/telephony/MockModem;->mTag:Ljava/lang/String;

    const-string p1, "IRadio Sim is bound"

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_157

    :cond_84
    const/4 v1, 0x2

    if-ne p1, v1, :cond_b0

    .line 240
    iget-object p1, p0, Lcom/android/internal/telephony/MockModem;->mMessagingBinder:Landroid/os/IBinder;

    if-nez p1, :cond_a7

    .line 241
    new-instance p1, Lcom/android/internal/telephony/MockModem$MockModemConnection;

    invoke-direct {p1, p0, v1}, Lcom/android/internal/telephony/MockModem$MockModemConnection;-><init>(Lcom/android/internal/telephony/MockModem;I)V

    iput-object p1, p0, Lcom/android/internal/telephony/MockModem;->mMessagingServiceConnection:Landroid/content/ServiceConnection;

    .line 243
    iget-byte v1, p0, Lcom/android/internal/telephony/MockModem;->mPhoneId:B

    const-string v2, "android.telephony.mockmodem.iradiomessaging"

    .line 244
    invoke-direct {p0, v1, v2, p1}, Lcom/android/internal/telephony/MockModem;->bindModuleToMockModemService(BLjava/lang/String;Landroid/content/ServiceConnection;)Z

    move-result p1

    if-nez p1, :cond_157

    .line 247
    iget-object p1, p0, Lcom/android/internal/telephony/MockModem;->mTag:Ljava/lang/String;

    const-string v1, "IRadio Messaging bind fail"

    invoke-static {p1, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 248
    iput-object v0, p0, Lcom/android/internal/telephony/MockModem;->mMessagingServiceConnection:Landroid/content/ServiceConnection;

    goto/16 :goto_157

    .line 251
    :cond_a7
    iget-object p0, p0, Lcom/android/internal/telephony/MockModem;->mTag:Ljava/lang/String;

    const-string p1, "IRadio Messaging is bound"

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_157

    :cond_b0
    const/4 v1, 0x1

    if-ne p1, v1, :cond_dc

    .line 254
    iget-object p1, p0, Lcom/android/internal/telephony/MockModem;->mDataBinder:Landroid/os/IBinder;

    if-nez p1, :cond_d3

    .line 255
    new-instance p1, Lcom/android/internal/telephony/MockModem$MockModemConnection;

    invoke-direct {p1, p0, v1}, Lcom/android/internal/telephony/MockModem$MockModemConnection;-><init>(Lcom/android/internal/telephony/MockModem;I)V

    iput-object p1, p0, Lcom/android/internal/telephony/MockModem;->mDataServiceConnection:Landroid/content/ServiceConnection;

    .line 257
    iget-byte v1, p0, Lcom/android/internal/telephony/MockModem;->mPhoneId:B

    const-string v2, "android.telephony.mockmodem.iradiodata"

    .line 258
    invoke-direct {p0, v1, v2, p1}, Lcom/android/internal/telephony/MockModem;->bindModuleToMockModemService(BLjava/lang/String;Landroid/content/ServiceConnection;)Z

    move-result p1

    if-nez p1, :cond_157

    .line 261
    iget-object p1, p0, Lcom/android/internal/telephony/MockModem;->mTag:Ljava/lang/String;

    const-string v1, "IRadio Data bind fail"

    invoke-static {p1, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 262
    iput-object v0, p0, Lcom/android/internal/telephony/MockModem;->mDataServiceConnection:Landroid/content/ServiceConnection;

    goto/16 :goto_157

    .line 265
    :cond_d3
    iget-object p0, p0, Lcom/android/internal/telephony/MockModem;->mTag:Ljava/lang/String;

    const-string p1, "IRadio Data is bound"

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_157

    :cond_dc
    const/4 v1, 0x4

    if-ne p1, v1, :cond_106

    .line 268
    iget-object p1, p0, Lcom/android/internal/telephony/MockModem;->mNetworkBinder:Landroid/os/IBinder;

    if-nez p1, :cond_fe

    .line 269
    new-instance p1, Lcom/android/internal/telephony/MockModem$MockModemConnection;

    invoke-direct {p1, p0, v1}, Lcom/android/internal/telephony/MockModem$MockModemConnection;-><init>(Lcom/android/internal/telephony/MockModem;I)V

    iput-object p1, p0, Lcom/android/internal/telephony/MockModem;->mNetworkServiceConnection:Landroid/content/ServiceConnection;

    .line 271
    iget-byte v1, p0, Lcom/android/internal/telephony/MockModem;->mPhoneId:B

    const-string v2, "android.telephony.mockmodem.iradionetwork"

    .line 272
    invoke-direct {p0, v1, v2, p1}, Lcom/android/internal/telephony/MockModem;->bindModuleToMockModemService(BLjava/lang/String;Landroid/content/ServiceConnection;)Z

    move-result p1

    if-nez p1, :cond_157

    .line 275
    iget-object p1, p0, Lcom/android/internal/telephony/MockModem;->mTag:Ljava/lang/String;

    const-string v1, "IRadio Network bind fail"

    invoke-static {p1, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 276
    iput-object v0, p0, Lcom/android/internal/telephony/MockModem;->mNetworkServiceConnection:Landroid/content/ServiceConnection;

    goto :goto_157

    .line 279
    :cond_fe
    iget-object p0, p0, Lcom/android/internal/telephony/MockModem;->mTag:Ljava/lang/String;

    const-string p1, "IRadio Network is bound"

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_157

    :cond_106
    const/4 v1, 0x6

    if-ne p1, v1, :cond_130

    .line 282
    iget-object p1, p0, Lcom/android/internal/telephony/MockModem;->mVoiceBinder:Landroid/os/IBinder;

    if-nez p1, :cond_128

    .line 283
    new-instance p1, Lcom/android/internal/telephony/MockModem$MockModemConnection;

    invoke-direct {p1, p0, v1}, Lcom/android/internal/telephony/MockModem$MockModemConnection;-><init>(Lcom/android/internal/telephony/MockModem;I)V

    iput-object p1, p0, Lcom/android/internal/telephony/MockModem;->mVoiceServiceConnection:Landroid/content/ServiceConnection;

    .line 285
    iget-byte v1, p0, Lcom/android/internal/telephony/MockModem;->mPhoneId:B

    const-string v2, "android.telephony.mockmodem.iradiovoice"

    .line 286
    invoke-direct {p0, v1, v2, p1}, Lcom/android/internal/telephony/MockModem;->bindModuleToMockModemService(BLjava/lang/String;Landroid/content/ServiceConnection;)Z

    move-result p1

    if-nez p1, :cond_157

    .line 289
    iget-object p1, p0, Lcom/android/internal/telephony/MockModem;->mTag:Ljava/lang/String;

    const-string v1, "IRadio Voice bind fail"

    invoke-static {p1, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 290
    iput-object v0, p0, Lcom/android/internal/telephony/MockModem;->mVoiceServiceConnection:Landroid/content/ServiceConnection;

    goto :goto_157

    .line 293
    :cond_128
    iget-object p0, p0, Lcom/android/internal/telephony/MockModem;->mTag:Ljava/lang/String;

    const-string p1, "IRadio Voice is bound"

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_157

    :cond_130
    const/4 v1, 0x7

    if-ne p1, v1, :cond_157

    .line 296
    iget-object p1, p0, Lcom/android/internal/telephony/MockModem;->mImsBinder:Landroid/os/IBinder;

    const-string v2, "MockModem"

    if-nez p1, :cond_152

    .line 297
    new-instance p1, Lcom/android/internal/telephony/MockModem$MockModemConnection;

    invoke-direct {p1, p0, v1}, Lcom/android/internal/telephony/MockModem$MockModemConnection;-><init>(Lcom/android/internal/telephony/MockModem;I)V

    iput-object p1, p0, Lcom/android/internal/telephony/MockModem;->mImsServiceConnection:Landroid/content/ServiceConnection;

    .line 299
    iget-byte v1, p0, Lcom/android/internal/telephony/MockModem;->mPhoneId:B

    const-string v3, "android.telephony.mockmodem.iradioims"

    .line 300
    invoke-direct {p0, v1, v3, p1}, Lcom/android/internal/telephony/MockModem;->bindModuleToMockModemService(BLjava/lang/String;Landroid/content/ServiceConnection;)Z

    move-result p1

    if-nez p1, :cond_157

    .line 303
    const-string p1, "IRadio Ims bind fail"

    invoke-static {v2, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 304
    iput-object v0, p0, Lcom/android/internal/telephony/MockModem;->mImsServiceConnection:Landroid/content/ServiceConnection;

    goto :goto_157

    .line 307
    :cond_152
    const-string p0, "IRadio Ims is bound"

    invoke-static {v2, p0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_157
    :goto_157
    return-void
.end method

.method public blacklist getServiceBinder(I)Landroid/os/IBinder;
    .registers 2

    packed-switch p1, :pswitch_data_1e

    const/4 p0, 0x0

    return-object p0

    .line 183
    :pswitch_5
    iget-object p0, p0, Lcom/android/internal/telephony/MockModem;->mConfigBinder:Landroid/os/IBinder;

    return-object p0

    .line 181
    :pswitch_8
    iget-object p0, p0, Lcom/android/internal/telephony/MockModem;->mImsBinder:Landroid/os/IBinder;

    return-object p0

    .line 179
    :pswitch_b
    iget-object p0, p0, Lcom/android/internal/telephony/MockModem;->mVoiceBinder:Landroid/os/IBinder;

    return-object p0

    .line 171
    :pswitch_e
    iget-object p0, p0, Lcom/android/internal/telephony/MockModem;->mSimBinder:Landroid/os/IBinder;

    return-object p0

    .line 177
    :pswitch_11
    iget-object p0, p0, Lcom/android/internal/telephony/MockModem;->mNetworkBinder:Landroid/os/IBinder;

    return-object p0

    .line 169
    :pswitch_14
    iget-object p0, p0, Lcom/android/internal/telephony/MockModem;->mModemBinder:Landroid/os/IBinder;

    return-object p0

    .line 173
    :pswitch_17
    iget-object p0, p0, Lcom/android/internal/telephony/MockModem;->mMessagingBinder:Landroid/os/IBinder;

    return-object p0

    .line 175
    :pswitch_1a
    iget-object p0, p0, Lcom/android/internal/telephony/MockModem;->mDataBinder:Landroid/os/IBinder;

    return-object p0

    nop

    :pswitch_data_1e
    .packed-switch 0x1
        :pswitch_1a
        :pswitch_17
        :pswitch_14
        :pswitch_11
        :pswitch_e
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method

.method public blacklist getServiceName()Ljava/lang/String;
    .registers 1

    .line 375
    iget-object p0, p0, Lcom/android/internal/telephony/MockModem;->mServiceName:Ljava/lang/String;

    return-object p0
.end method

.method public blacklist unbindMockModemService(I)V
    .registers 4

    const/16 v0, 0x8

    const/4 v1, 0x0

    if-ne p1, v0, :cond_1b

    .line 316
    iget-object p1, p0, Lcom/android/internal/telephony/MockModem;->mConfigServiceConnection:Landroid/content/ServiceConnection;

    if-eqz p1, :cond_c4

    .line 317
    iget-object v0, p0, Lcom/android/internal/telephony/MockModem;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 318
    iput-object v1, p0, Lcom/android/internal/telephony/MockModem;->mConfigServiceConnection:Landroid/content/ServiceConnection;

    .line 319
    iput-object v1, p0, Lcom/android/internal/telephony/MockModem;->mConfigBinder:Landroid/os/IBinder;

    .line 320
    iget-object p0, p0, Lcom/android/internal/telephony/MockModem;->mTag:Ljava/lang/String;

    const-string p1, "unbind IRadio Config"

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_c4

    :cond_1b
    const/4 v0, 0x3

    if-ne p1, v0, :cond_34

    .line 323
    iget-object p1, p0, Lcom/android/internal/telephony/MockModem;->mModemServiceConnection:Landroid/content/ServiceConnection;

    if-eqz p1, :cond_c4

    .line 324
    iget-object v0, p0, Lcom/android/internal/telephony/MockModem;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 325
    iput-object v1, p0, Lcom/android/internal/telephony/MockModem;->mModemServiceConnection:Landroid/content/ServiceConnection;

    .line 326
    iput-object v1, p0, Lcom/android/internal/telephony/MockModem;->mModemBinder:Landroid/os/IBinder;

    .line 327
    iget-object p0, p0, Lcom/android/internal/telephony/MockModem;->mTag:Ljava/lang/String;

    const-string p1, "unbind IRadio Modem"

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_c4

    :cond_34
    const/4 v0, 0x5

    if-ne p1, v0, :cond_4d

    .line 330
    iget-object p1, p0, Lcom/android/internal/telephony/MockModem;->mSimServiceConnection:Landroid/content/ServiceConnection;

    if-eqz p1, :cond_c4

    .line 331
    iget-object v0, p0, Lcom/android/internal/telephony/MockModem;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 332
    iput-object v1, p0, Lcom/android/internal/telephony/MockModem;->mSimServiceConnection:Landroid/content/ServiceConnection;

    .line 333
    iput-object v1, p0, Lcom/android/internal/telephony/MockModem;->mSimBinder:Landroid/os/IBinder;

    .line 334
    iget-object p0, p0, Lcom/android/internal/telephony/MockModem;->mTag:Ljava/lang/String;

    const-string p1, "unbind IRadio Sim"

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_c4

    :cond_4d
    const/4 v0, 0x2

    if-ne p1, v0, :cond_65

    .line 337
    iget-object p1, p0, Lcom/android/internal/telephony/MockModem;->mMessagingServiceConnection:Landroid/content/ServiceConnection;

    if-eqz p1, :cond_c4

    .line 338
    iget-object v0, p0, Lcom/android/internal/telephony/MockModem;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 339
    iput-object v1, p0, Lcom/android/internal/telephony/MockModem;->mMessagingServiceConnection:Landroid/content/ServiceConnection;

    .line 340
    iput-object v1, p0, Lcom/android/internal/telephony/MockModem;->mMessagingBinder:Landroid/os/IBinder;

    .line 341
    iget-object p0, p0, Lcom/android/internal/telephony/MockModem;->mTag:Ljava/lang/String;

    const-string p1, "unbind IRadio Messaging"

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_c4

    :cond_65
    const/4 v0, 0x1

    if-ne p1, v0, :cond_7d

    .line 344
    iget-object p1, p0, Lcom/android/internal/telephony/MockModem;->mDataServiceConnection:Landroid/content/ServiceConnection;

    if-eqz p1, :cond_c4

    .line 345
    iget-object v0, p0, Lcom/android/internal/telephony/MockModem;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 346
    iput-object v1, p0, Lcom/android/internal/telephony/MockModem;->mDataServiceConnection:Landroid/content/ServiceConnection;

    .line 347
    iput-object v1, p0, Lcom/android/internal/telephony/MockModem;->mDataBinder:Landroid/os/IBinder;

    .line 348
    iget-object p0, p0, Lcom/android/internal/telephony/MockModem;->mTag:Ljava/lang/String;

    const-string p1, "unbind IRadio Data"

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_c4

    :cond_7d
    const/4 v0, 0x4

    if-ne p1, v0, :cond_95

    .line 351
    iget-object p1, p0, Lcom/android/internal/telephony/MockModem;->mNetworkServiceConnection:Landroid/content/ServiceConnection;

    if-eqz p1, :cond_c4

    .line 352
    iget-object v0, p0, Lcom/android/internal/telephony/MockModem;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 353
    iput-object v1, p0, Lcom/android/internal/telephony/MockModem;->mNetworkServiceConnection:Landroid/content/ServiceConnection;

    .line 354
    iput-object v1, p0, Lcom/android/internal/telephony/MockModem;->mNetworkBinder:Landroid/os/IBinder;

    .line 355
    iget-object p0, p0, Lcom/android/internal/telephony/MockModem;->mTag:Ljava/lang/String;

    const-string p1, "unbind IRadio Network"

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_c4

    :cond_95
    const/4 v0, 0x6

    if-ne p1, v0, :cond_ad

    .line 358
    iget-object p1, p0, Lcom/android/internal/telephony/MockModem;->mVoiceServiceConnection:Landroid/content/ServiceConnection;

    if-eqz p1, :cond_c4

    .line 359
    iget-object v0, p0, Lcom/android/internal/telephony/MockModem;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 360
    iput-object v1, p0, Lcom/android/internal/telephony/MockModem;->mVoiceServiceConnection:Landroid/content/ServiceConnection;

    .line 361
    iput-object v1, p0, Lcom/android/internal/telephony/MockModem;->mVoiceBinder:Landroid/os/IBinder;

    .line 362
    iget-object p0, p0, Lcom/android/internal/telephony/MockModem;->mTag:Ljava/lang/String;

    const-string p1, "unbind IRadio Voice"

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_c4

    :cond_ad
    const/4 v0, 0x7

    if-ne p1, v0, :cond_c4

    .line 365
    iget-object p1, p0, Lcom/android/internal/telephony/MockModem;->mImsServiceConnection:Landroid/content/ServiceConnection;

    if-eqz p1, :cond_c4

    .line 366
    iget-object v0, p0, Lcom/android/internal/telephony/MockModem;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 367
    iput-object v1, p0, Lcom/android/internal/telephony/MockModem;->mImsServiceConnection:Landroid/content/ServiceConnection;

    .line 368
    iput-object v1, p0, Lcom/android/internal/telephony/MockModem;->mImsBinder:Landroid/os/IBinder;

    .line 369
    const-string p0, "MockModem"

    const-string p1, "unbind IRadio Ims"

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_c4
    :goto_c4
    return-void
.end method
