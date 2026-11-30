.class public Lcom/android/server/uwb/secure/SecureElementChannel;
.super Ljava/lang/Object;
.source "SecureElementChannel.java"


# static fields
.field private static final SW_TEMPORARILY_UNAVAILABLE:Lcom/android/server/uwb/secure/iso7816/StatusWord;


# instance fields
.field private mIsOpened:Z

.field private final mOmapiConnection:Lcom/android/server/uwb/secure/omapi/OmapiConnection;

.field private final mRemoveDelayBetweenRetriesForTest:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 45
    sget-object v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_CONDITIONS_NOT_SATISFIED:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    sput-object v0, Lcom/android/server/uwb/secure/SecureElementChannel;->SW_TEMPORARILY_UNAVAILABLE:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    return-void
.end method

.method public constructor <init>(Lcom/android/server/uwb/secure/omapi/OmapiConnection;)V
    .registers 3

    const/4 v0, 0x0

    .line 57
    invoke-direct {p0, p1, v0}, Lcom/android/server/uwb/secure/SecureElementChannel;-><init>(Lcom/android/server/uwb/secure/omapi/OmapiConnection;Z)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/uwb/secure/omapi/OmapiConnection;Z)V
    .registers 4

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 51
    iput-boolean v0, p0, Lcom/android/server/uwb/secure/SecureElementChannel;->mIsOpened:Z

    .line 66
    iput-object p1, p0, Lcom/android/server/uwb/secure/SecureElementChannel;->mOmapiConnection:Lcom/android/server/uwb/secure/omapi/OmapiConnection;

    .line 67
    iput-boolean p2, p0, Lcom/android/server/uwb/secure/SecureElementChannel;->mRemoveDelayBetweenRetriesForTest:Z

    return-void
.end method

.method private logw(Ljava/lang/String;)V
    .registers 2

    .line 194
    const-string p0, "SecureElementChannel"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private shouldRetryOpenChannel(Lcom/android/server/uwb/secure/iso7816/ResponseApdu;)Z
    .registers 3

    .line 131
    sget-object p0, Lcom/android/server/uwb/secure/SecureElementChannel;->SW_TEMPORARILY_UNAVAILABLE:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    sget-object v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_NO_SPECIFIC_DIAGNOSTIC:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    filled-new-array {p0, v0}, [Lcom/android/server/uwb/secure/iso7816/StatusWord;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    .line 132
    invoke-virtual {p1}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->getStatusWord()I

    move-result p1

    invoke-static {p1}, Lcom/android/server/uwb/secure/iso7816/StatusWord;->fromInt(I)Lcom/android/server/uwb/secure/iso7816/StatusWord;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private threadSleep(J)V
    .registers 4

    .line 184
    iget-boolean v0, p0, Lcom/android/server/uwb/secure/SecureElementChannel;->mRemoveDelayBetweenRetriesForTest:Z

    if-nez v0, :cond_d

    .line 186
    :try_start_4
    invoke-static {p1, p2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_7
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_7} :catch_8

    return-void

    .line 188
    :catch_8
    const-string p1, "Thread sleep interrupted."

    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/SecureElementChannel;->logw(Ljava/lang/String;)V

    :cond_d
    return-void
.end method


# virtual methods
.method public closeChannel()Z
    .registers 5

    const/4 v0, 0x0

    .line 141
    :try_start_1
    iget-object v1, p0, Lcom/android/server/uwb/secure/SecureElementChannel;->mOmapiConnection:Lcom/android/server/uwb/secure/omapi/OmapiConnection;

    invoke-interface {v1}, Lcom/android/server/uwb/secure/omapi/OmapiConnection;->closeChannel()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_6} :catch_a

    .line 146
    iput-boolean v0, p0, Lcom/android/server/uwb/secure/SecureElementChannel;->mIsOpened:Z

    const/4 p0, 0x1

    return p0

    :catch_a
    move-exception v1

    .line 143
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Encountered exception while closing channel"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/server/uwb/secure/SecureElementChannel;->logw(Ljava/lang/String;)V

    return v0
.end method

.method public init(Lcom/android/server/uwb/secure/omapi/OmapiConnection$InitCompletionCallback;)V
    .registers 3

    .line 74
    iget-object p0, p0, Lcom/android/server/uwb/secure/SecureElementChannel;->mOmapiConnection:Lcom/android/server/uwb/secure/omapi/OmapiConnection;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/android/server/uwb/secure/SecureElementChannel$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/android/server/uwb/secure/SecureElementChannel$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/uwb/secure/omapi/OmapiConnection$InitCompletionCallback;)V

    invoke-interface {p0, v0}, Lcom/android/server/uwb/secure/omapi/OmapiConnection;->init(Lcom/android/server/uwb/secure/omapi/OmapiConnection$InitCompletionCallback;)V

    return-void
.end method

.method public isOpened()Z
    .registers 1

    .line 127
    iget-boolean p0, p0, Lcom/android/server/uwb/secure/SecureElementChannel;->mIsOpened:Z

    return p0
.end method

.method public openChannelWithResponse()Lcom/android/server/uwb/secure/iso7816/ResponseApdu;
    .registers 5

    .line 99
    sget-object v0, Lcom/android/server/uwb/secure/SecureElementChannel;->SW_TEMPORARILY_UNAVAILABLE:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    invoke-static {v0}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->fromStatusWord(Lcom/android/server/uwb/secure/iso7816/StatusWord;)Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    move-result-object v0

    const/4 v1, 0x0

    :goto_7
    const/4 v2, 0x3

    if-ge v1, v2, :cond_30

    .line 101
    iget-object v0, p0, Lcom/android/server/uwb/secure/SecureElementChannel;->mOmapiConnection:Lcom/android/server/uwb/secure/omapi/OmapiConnection;

    invoke-interface {v0}, Lcom/android/server/uwb/secure/omapi/OmapiConnection;->openChannel()Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    move-result-object v0

    .line 103
    invoke-direct {p0, v0}, Lcom/android/server/uwb/secure/SecureElementChannel;->shouldRetryOpenChannel(Lcom/android/server/uwb/secure/iso7816/ResponseApdu;)Z

    move-result v2

    if-nez v2, :cond_17

    goto :goto_30

    .line 107
    :cond_17
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Open channel failed because SE is temporarily unavailable. Total attempts so far: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/server/uwb/secure/SecureElementChannel;->logw(Ljava/lang/String;)V

    const-wide/16 v2, 0xa

    .line 112
    invoke-direct {p0, v2, v3}, Lcom/android/server/uwb/secure/SecureElementChannel;->threadSleep(J)V

    goto :goto_7

    .line 115
    :cond_30
    :goto_30
    invoke-virtual {v0}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->getStatusWord()I

    move-result v1

    sget-object v2, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_NO_ERROR:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    invoke-virtual {v2}, Lcom/android/server/uwb/secure/iso7816/StatusWord;->toInt()I

    move-result v2

    if-ne v1, v2, :cond_40

    const/4 v1, 0x1

    .line 116
    iput-boolean v1, p0, Lcom/android/server/uwb/secure/SecureElementChannel;->mIsOpened:Z

    return-object v0

    .line 118
    :cond_40
    const-string v1, "All open channel attempts failed!"

    invoke-direct {p0, v1}, Lcom/android/server/uwb/secure/SecureElementChannel;->logw(Ljava/lang/String;)V

    return-object v0
.end method

.method public transmit(Lcom/android/server/uwb/secure/csml/FiRaCommand;)Lcom/android/server/uwb/secure/iso7816/ResponseApdu;
    .registers 2

    .line 155
    invoke-virtual {p1}, Lcom/android/server/uwb/secure/csml/FiRaCommand;->getCommandApdu()Lcom/android/server/uwb/secure/iso7816/CommandApdu;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/secure/SecureElementChannel;->transmit(Lcom/android/server/uwb/secure/iso7816/CommandApdu;)Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    move-result-object p0

    return-object p0
.end method

.method public transmit(Lcom/android/server/uwb/secure/iso7816/CommandApdu;)Lcom/android/server/uwb/secure/iso7816/ResponseApdu;
    .registers 6

    .line 163
    sget-object v0, Lcom/android/server/uwb/secure/SecureElementChannel;->SW_TEMPORARILY_UNAVAILABLE:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    invoke-static {v0}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->fromStatusWord(Lcom/android/server/uwb/secure/iso7816/StatusWord;)Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    move-result-object v0

    .line 165
    iget-boolean v1, p0, Lcom/android/server/uwb/secure/SecureElementChannel;->mIsOpened:Z

    if-nez v1, :cond_b

    return-object v0

    :cond_b
    const/4 v1, 0x0

    :goto_c
    const/4 v2, 0x3

    if-ge v1, v2, :cond_3b

    .line 169
    iget-object v0, p0, Lcom/android/server/uwb/secure/SecureElementChannel;->mOmapiConnection:Lcom/android/server/uwb/secure/omapi/OmapiConnection;

    invoke-interface {v0, p1}, Lcom/android/server/uwb/secure/omapi/OmapiConnection;->transmit(Lcom/android/server/uwb/secure/iso7816/CommandApdu;)Lcom/android/server/uwb/secure/iso7816/ResponseApdu;

    move-result-object v0

    .line 170
    invoke-virtual {v0}, Lcom/android/server/uwb/secure/iso7816/ResponseApdu;->getStatusWord()I

    move-result v2

    sget-object v3, Lcom/android/server/uwb/secure/SecureElementChannel;->SW_TEMPORARILY_UNAVAILABLE:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    invoke-virtual {v3}, Lcom/android/server/uwb/secure/iso7816/StatusWord;->toInt()I

    move-result v3

    if-eq v2, v3, :cond_22

    return-object v0

    .line 173
    :cond_22
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Transmit failed because SE is temporarily unavailable. Total attempts so far: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/server/uwb/secure/SecureElementChannel;->logw(Ljava/lang/String;)V

    const-wide/16 v2, 0xa

    .line 177
    invoke-direct {p0, v2, v3}, Lcom/android/server/uwb/secure/SecureElementChannel;->threadSleep(J)V

    goto :goto_c

    .line 179
    :cond_3b
    const-string p1, "All transmit attempts for SE failed!"

    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/SecureElementChannel;->logw(Ljava/lang/String;)V

    return-object v0
.end method
