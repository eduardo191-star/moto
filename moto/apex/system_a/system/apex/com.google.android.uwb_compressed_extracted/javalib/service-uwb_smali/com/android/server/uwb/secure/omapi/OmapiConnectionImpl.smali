.class public Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;
.super Ljava/lang/Object;
.source "OmapiConnectionImpl.java"

# interfaces
.implements Lcom/android/server/uwb/secure/omapi/OmapiConnection;


# instance fields
.field private mChannel:Landroid/se/omapi/Channel;

.field private final mContext:Landroid/content/Context;

.field private mReader:Landroid/se/omapi/Reader;

.field mSeService:Landroid/se/omapi/SEService;

.field private mSession:Landroid/se/omapi/Session;

.field private final mSyncExecutor:Ljava/util/concurrent/Executor;


# direct methods
.method public static synthetic $r8$lambda$XrPVrtjqsAjPIjriHznydI1FF94(Ljava/lang/Runnable;)V
    .registers 1

    .line 50
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method public static synthetic $r8$lambda$ZNdichJsNijOuyy-lQyVC28clKY(Lcom/android/server/uwb/secure/omapi/OmapiConnection$InitCompletionCallback;)V
    .registers 1

    .line 74
    invoke-interface {p0}, Lcom/android/server/uwb/secure/omapi/OmapiConnection$InitCompletionCallback;->onInitCompletion()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    new-instance v0, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl$$ExternalSyntheticLambda0;-><init>()V

    iput-object v0, p0, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->mSyncExecutor:Ljava/util/concurrent/Executor;

    .line 60
    iput-object p1, p0, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->mContext:Landroid/content/Context;

    return-void
.end method

.method private checkFiRaAppletPresence(Landroid/se/omapi/Reader;)Z
    .registers 7

    .line 236
    const-string v0, "Unable to select applet or applet not found with reader: "

    const-string v1, "FiRa applet found with reader: "

    iput-object p1, p0, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->mReader:Landroid/se/omapi/Reader;

    .line 238
    :try_start_6
    invoke-virtual {p0}, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->openChannel()Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    move-result-object v2

    .line 239
    invoke-virtual {p0}, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->closeChannel()V

    .line 240
    invoke-virtual {v2}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->getStatusWord()I

    move-result v3

    sget-object v4, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_NO_ERROR:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    invoke-virtual {v4}, Lcom/android/server/uwb/secure/iso7816/StatusWord;->toInt()I

    move-result v4

    if-ne v3, v4, :cond_2e

    .line 241
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/se/omapi/Reader;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->logi(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    .line 244
    :cond_2e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 245
    invoke-virtual {p1}, Landroid/se/omapi/Reader;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "Received response to SELECT: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 244
    invoke-direct {p0, v0}, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->logw(Ljava/lang/String;)V
    :try_end_49
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_49} :catch_4a

    goto :goto_5f

    .line 251
    :catch_4a
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "IOException happened with reader: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/se/omapi/Reader;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->logw(Ljava/lang/String;)V

    .line 254
    :goto_5f
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error selecting FiRa applet (or applet not present) on reader: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 255
    invoke-virtual {p1}, Landroid/se/omapi/Reader;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 254
    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->logw(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 257
    iput-object p1, p0, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->mReader:Landroid/se/omapi/Reader;

    .line 258
    iget-object v0, p0, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->mSession:Landroid/se/omapi/Session;

    if-eqz v0, :cond_7e

    .line 259
    invoke-virtual {v0}, Landroid/se/omapi/Session;->close()V

    .line 261
    :cond_7e
    iput-object p1, p0, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->mSession:Landroid/se/omapi/Session;

    const/4 p0, 0x0

    return p0
.end method

.method private getReader()Landroid/se/omapi/Reader;
    .registers 7

    .line 213
    iget-object v0, p0, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->mReader:Landroid/se/omapi/Reader;

    if-nez v0, :cond_44

    .line 214
    invoke-direct {p0}, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->getSecureElementService()Landroid/se/omapi/SEService;

    move-result-object v0

    if-nez v0, :cond_10

    .line 216
    const-string v0, "SEService not connected. Cannot get Reader without SEService."

    invoke-direct {p0, v0}, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->logw(Ljava/lang/String;)V

    goto :goto_44

    .line 218
    :cond_10
    invoke-virtual {v0}, Landroid/se/omapi/SEService;->getReaders()[Landroid/se/omapi/Reader;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_16
    if-ge v2, v1, :cond_32

    aget-object v3, v0, v2

    .line 219
    invoke-virtual {v3}, Landroid/se/omapi/Reader;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "eSE"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2f

    .line 220
    invoke-direct {p0, v3}, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->checkFiRaAppletPresence(Landroid/se/omapi/Reader;)Z

    move-result v4

    if-eqz v4, :cond_2f

    .line 221
    iput-object v3, p0, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->mReader:Landroid/se/omapi/Reader;

    goto :goto_32

    :cond_2f
    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    .line 226
    :cond_32
    :goto_32
    iget-object v0, p0, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->mReader:Landroid/se/omapi/Reader;

    if-eqz v0, :cond_37

    goto :goto_44

    .line 227
    :cond_37
    const-string v0, "Unable to find or select applet."

    invoke-direct {p0, v0}, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->logw(Ljava/lang/String;)V

    .line 228
    new-instance p0, Ljava/io/IOException;

    const-string v0, "FiRa applet not found"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 232
    :cond_44
    :goto_44
    iget-object p0, p0, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->mReader:Landroid/se/omapi/Reader;

    return-object p0
.end method

.method private getSecureElementService()Landroid/se/omapi/SEService;
    .registers 3

    .line 144
    iget-object v0, p0, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->mContext:Landroid/content/Context;

    const/4 v1, 0x0

    if-nez v0, :cond_b

    .line 145
    const-string v0, "The SEService is not initialized."

    invoke-direct {p0, v0}, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->logd(Ljava/lang/String;)V

    return-object v1

    .line 149
    :cond_b
    iget-object v0, p0, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->mSeService:Landroid/se/omapi/SEService;

    if-eqz v0, :cond_19

    invoke-virtual {v0}, Landroid/se/omapi/SEService;->isConnected()Z

    move-result v0

    if-nez v0, :cond_16

    goto :goto_19

    .line 154
    :cond_16
    iget-object p0, p0, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->mSeService:Landroid/se/omapi/SEService;

    return-object p0

    .line 150
    :cond_19
    :goto_19
    const-string v0, "OMAPI SEService is not connected."

    invoke-direct {p0, v0}, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->logd(Ljava/lang/String;)V

    return-object v1
.end method

.method private getSession()Landroid/se/omapi/Session;
    .registers 4

    .line 199
    iget-object v0, p0, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->mSession:Landroid/se/omapi/Session;

    if-nez v0, :cond_2b

    .line 200
    invoke-direct {p0}, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->getReader()Landroid/se/omapi/Reader;

    move-result-object v0

    if-nez v0, :cond_10

    .line 202
    const-string v0, "Cannot get Session without Reader."

    invoke-direct {p0, v0}, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->logw(Ljava/lang/String;)V

    goto :goto_2b

    .line 204
    :cond_10
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Opening session with reader: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/se/omapi/Reader;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->logi(Ljava/lang/String;)V

    .line 205
    invoke-virtual {v0}, Landroid/se/omapi/Reader;->openSession()Landroid/se/omapi/Session;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->mSession:Landroid/se/omapi/Session;

    .line 208
    :cond_2b
    :goto_2b
    iget-object p0, p0, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->mSession:Landroid/se/omapi/Session;

    return-object p0
.end method

.method private logd(Ljava/lang/String;)V
    .registers 2

    .line 266
    const-string p0, "OmapiConnectionImpl"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private logi(Ljava/lang/String;)V
    .registers 2

    .line 274
    const-string p0, "OmapiConnectionImpl"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private logw(Ljava/lang/String;)V
    .registers 2

    .line 270
    const-string p0, "OmapiConnectionImpl"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private transmit([B)[B
    .registers 2

    .line 98
    iget-object p0, p0, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->mChannel:Landroid/se/omapi/Channel;

    if-eqz p0, :cond_9

    .line 102
    invoke-virtual {p0, p1}, Landroid/se/omapi/Channel;->transmit([B)[B

    move-result-object p0

    return-object p0

    .line 99
    :cond_9
    new-instance p0, Ljava/io/IOException;

    const-string p1, "No active channel found."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public closeChannel()V
    .registers 2

    .line 111
    invoke-direct {p0}, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->getSession()Landroid/se/omapi/Session;

    move-result-object v0

    if-nez v0, :cond_c

    .line 113
    const-string v0, "Cannot close channel without a Session."

    invoke-direct {p0, v0}, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->logw(Ljava/lang/String;)V

    return-void

    .line 115
    :cond_c
    invoke-virtual {v0}, Landroid/se/omapi/Session;->closeChannels()V

    const/4 v0, 0x0

    .line 116
    iput-object v0, p0, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->mChannel:Landroid/se/omapi/Channel;

    return-void
.end method

.method public init(Lcom/android/server/uwb/secure/omapi/OmapiConnection$InitCompletionCallback;)V
    .registers 6

    .line 68
    iget-object v0, p0, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->mSeService:Landroid/se/omapi/SEService;

    if-nez v0, :cond_14

    .line 69
    new-instance v0, Landroid/se/omapi/SEService;

    iget-object v1, p0, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->mSyncExecutor:Ljava/util/concurrent/Executor;

    new-instance v3, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl$$ExternalSyntheticLambda1;

    invoke-direct {v3, p1}, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/uwb/secure/omapi/OmapiConnection$InitCompletionCallback;)V

    invoke-direct {v0, v1, v2, v3}, Landroid/se/omapi/SEService;-><init>(Landroid/content/Context;Ljava/util/concurrent/Executor;Landroid/se/omapi/SEService$OnConnectedListener;)V

    iput-object v0, p0, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->mSeService:Landroid/se/omapi/SEService;

    :cond_14
    return-void
.end method

.method public openChannel()Lcom/android/server/uwb/secure/iso7816/ResponseApdu;
    .registers 4

    .line 164
    iget-object v0, p0, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->mChannel:Landroid/se/omapi/Channel;

    if-eqz v0, :cond_10

    .line 166
    const-string v0, "Repeated SELECT operations are not supported."

    invoke-direct {p0, v0}, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->logw(Ljava/lang/String;)V

    .line 167
    sget-object p0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_NO_SPECIFIC_DIAGNOSTIC:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    invoke-static {p0}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->fromStatusWord(Lcom/android/server/uwb/secure/iso7816/StatusWord;)Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    move-result-object p0

    return-object p0

    .line 171
    :cond_10
    invoke-direct {p0}, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->getSession()Landroid/se/omapi/Session;

    move-result-object v0

    if-nez v0, :cond_1d

    .line 173
    const-string v0, "Cannot open a Channel without a Session."

    invoke-direct {p0, v0}, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->logw(Ljava/lang/String;)V

    const/4 p0, 0x0

    goto :goto_5b

    .line 176
    :cond_1d
    :try_start_1d
    sget-object v1, Lcom/android/server/uwb/util/Constants;->FIRA_APPLET_AID:[B

    invoke-virtual {v0, v1}, Landroid/se/omapi/Session;->openLogicalChannel([B)Landroid/se/omapi/Channel;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->mChannel:Landroid/se/omapi/Channel;
    :try_end_25
    .catch Ljava/lang/SecurityException; {:try_start_1d .. :try_end_25} :catch_6d
    .catch Ljava/util/NoSuchElementException; {:try_start_1d .. :try_end_25} :catch_6d
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_1d .. :try_end_25} :catch_6d

    .line 181
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Logical channel opened for AID: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 182
    invoke-static {v1}, Lcom/android/server/uwb/util/DataTypeConversionUtil;->byteArrayToHexString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 181
    invoke-direct {p0, v0}, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->logi(Ljava/lang/String;)V

    .line 183
    iget-object v0, p0, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->mChannel:Landroid/se/omapi/Channel;

    invoke-static {v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 184
    iget-object v0, p0, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->mChannel:Landroid/se/omapi/Channel;

    invoke-virtual {v0}, Landroid/se/omapi/Channel;->getSelectResponse()[B

    move-result-object v0

    .line 185
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Channel open response: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 186
    invoke-static {v0}, Lcom/android/server/uwb/util/DataTypeConversionUtil;->byteArrayToHexString([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 185
    invoke-direct {p0, v1}, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->logi(Ljava/lang/String;)V

    move-object p0, v0

    :goto_5b
    if-eqz p0, :cond_65

    .line 189
    array-length v0, p0

    if-eqz v0, :cond_65

    .line 193
    invoke-static {p0}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->fromResponse([B)Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    move-result-object p0

    return-object p0

    .line 190
    :cond_65
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Null response received from channel open."

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :catch_6d
    move-exception v0

    .line 178
    const-string v1, "Exception trying to talk to DCK Applet"

    invoke-direct {p0, v1}, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->logw(Ljava/lang/String;)V

    .line 179
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p0
.end method

.method public transmit(Lcom/android/server/uwb/secure/iso7816/CommandApdu;)Lcom/android/server/uwb/secure/iso7816/ResponseApdu;
    .registers 2

    .line 85
    invoke-virtual {p1}, Lcom/android/server/uwb/secure/iso7816/CommandApdu;->getEncoded()[B

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/omapi/OmapiConnectionImpl;->transmit([B)[B

    move-result-object p0

    .line 86
    invoke-static {p0}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->fromResponse([B)Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    move-result-object p0

    return-object p0
.end method
