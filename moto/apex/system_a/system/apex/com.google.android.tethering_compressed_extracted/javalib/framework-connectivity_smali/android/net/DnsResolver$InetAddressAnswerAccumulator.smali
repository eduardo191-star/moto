.class Landroid/net/DnsResolver$InetAddressAnswerAccumulator;
.super Ljava/lang/Object;
.source "DnsResolver.java"

# interfaces
.implements Landroid/net/DnsResolver$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/DnsResolver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "InetAddressAnswerAccumulator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/net/DnsResolver$Callback<",
        "[B>;"
    }
.end annotation


# instance fields
.field private final blacklist mAllAnswers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/net/InetAddress;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mDnsException:Landroid/net/DnsResolver$DnsException;

.field private final blacklist mNetwork:Landroid/net/Network;

.field private blacklist mRcode:I

.field private blacklist mReceivedAnswerCount:I

.field private final blacklist mTargetAnswerCount:I

.field private final blacklist mUserCallback:Landroid/net/DnsResolver$Callback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/DnsResolver$Callback<",
            "-",
            "Ljava/util/List<",
            "Ljava/net/InetAddress;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor blacklist <init>(Landroid/net/DnsResolver;Landroid/net/Network;ILandroid/net/DnsResolver$Callback;)V
    .registers 5
    .param p2, "network"    # Landroid/net/Network;
    .param p3, "size"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Network;",
            "I",
            "Landroid/net/DnsResolver$Callback<",
            "-",
            "Ljava/util/List<",
            "Ljava/net/InetAddress;",
            ">;>;)V"
        }
    .end annotation

    .line 312
    .local p4, "callback":Landroid/net/DnsResolver$Callback;, "Landroid/net/DnsResolver$Callback<-Ljava/util/List<Ljava/net/InetAddress;>;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 309
    const/4 p1, 0x0

    iput p1, p0, Landroid/net/DnsResolver$InetAddressAnswerAccumulator;->mReceivedAnswerCount:I

    .line 313
    iput-object p2, p0, Landroid/net/DnsResolver$InetAddressAnswerAccumulator;->mNetwork:Landroid/net/Network;

    .line 314
    iput p3, p0, Landroid/net/DnsResolver$InetAddressAnswerAccumulator;->mTargetAnswerCount:I

    .line 315
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroid/net/DnsResolver$InetAddressAnswerAccumulator;->mAllAnswers:Ljava/util/List;

    .line 316
    iput-object p4, p0, Landroid/net/DnsResolver$InetAddressAnswerAccumulator;->mUserCallback:Landroid/net/DnsResolver$Callback;

    .line 317
    return-void
.end method

.method private blacklist maybeReportAnswer()V
    .registers 4

    .line 332
    iget v0, p0, Landroid/net/DnsResolver$InetAddressAnswerAccumulator;->mReceivedAnswerCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/DnsResolver$InetAddressAnswerAccumulator;->mReceivedAnswerCount:I

    iget v1, p0, Landroid/net/DnsResolver$InetAddressAnswerAccumulator;->mTargetAnswerCount:I

    if-eq v0, v1, :cond_b

    return-void

    .line 333
    :cond_b
    iget-object v0, p0, Landroid/net/DnsResolver$InetAddressAnswerAccumulator;->mAllAnswers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-direct {p0}, Landroid/net/DnsResolver$InetAddressAnswerAccumulator;->maybeReportError()Z

    move-result v0

    if-eqz v0, :cond_1a

    return-void

    .line 334
    :cond_1a
    iget-object v0, p0, Landroid/net/DnsResolver$InetAddressAnswerAccumulator;->mUserCallback:Landroid/net/DnsResolver$Callback;

    iget-object v1, p0, Landroid/net/DnsResolver$InetAddressAnswerAccumulator;->mNetwork:Landroid/net/Network;

    iget-object v2, p0, Landroid/net/DnsResolver$InetAddressAnswerAccumulator;->mAllAnswers:Ljava/util/List;

    invoke-static {v1, v2}, Landroid/net/connectivity/android/net/util/DnsUtils;->rfc6724Sort(Landroid/net/Network;Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    iget v2, p0, Landroid/net/DnsResolver$InetAddressAnswerAccumulator;->mRcode:I

    invoke-interface {v0, v1, v2}, Landroid/net/DnsResolver$Callback;->onAnswer(Ljava/lang/Object;I)V

    .line 335
    return-void
.end method

.method private blacklist maybeReportError()Z
    .registers 5

    .line 320
    iget v0, p0, Landroid/net/DnsResolver$InetAddressAnswerAccumulator;->mRcode:I

    const/4 v1, 0x1

    if-eqz v0, :cond_f

    .line 321
    iget-object v0, p0, Landroid/net/DnsResolver$InetAddressAnswerAccumulator;->mUserCallback:Landroid/net/DnsResolver$Callback;

    iget-object v2, p0, Landroid/net/DnsResolver$InetAddressAnswerAccumulator;->mAllAnswers:Ljava/util/List;

    iget v3, p0, Landroid/net/DnsResolver$InetAddressAnswerAccumulator;->mRcode:I

    invoke-interface {v0, v2, v3}, Landroid/net/DnsResolver$Callback;->onAnswer(Ljava/lang/Object;I)V

    .line 322
    return v1

    .line 324
    :cond_f
    iget-object v0, p0, Landroid/net/DnsResolver$InetAddressAnswerAccumulator;->mDnsException:Landroid/net/DnsResolver$DnsException;

    if-eqz v0, :cond_1b

    .line 325
    iget-object v0, p0, Landroid/net/DnsResolver$InetAddressAnswerAccumulator;->mUserCallback:Landroid/net/DnsResolver$Callback;

    iget-object v2, p0, Landroid/net/DnsResolver$InetAddressAnswerAccumulator;->mDnsException:Landroid/net/DnsResolver$DnsException;

    invoke-interface {v0, v2}, Landroid/net/DnsResolver$Callback;->onError(Landroid/net/DnsResolver$DnsException;)V

    .line 326
    return v1

    .line 328
    :cond_1b
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public bridge synthetic whitelist onAnswer(Ljava/lang/Object;I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 302
    check-cast p1, [B

    invoke-virtual {p0, p1, p2}, Landroid/net/DnsResolver$InetAddressAnswerAccumulator;->onAnswer([BI)V

    return-void
.end method

.method public blacklist onAnswer([BI)V
    .registers 7
    .param p1, "answer"    # [B
    .param p2, "rcode"    # I

    .line 341
    iget v0, p0, Landroid/net/DnsResolver$InetAddressAnswerAccumulator;->mReceivedAnswerCount:I

    if-eqz v0, :cond_6

    if-nez p2, :cond_8

    .line 342
    :cond_6
    iput p2, p0, Landroid/net/DnsResolver$InetAddressAnswerAccumulator;->mRcode:I

    .line 345
    :cond_8
    :try_start_8
    iget-object v0, p0, Landroid/net/DnsResolver$InetAddressAnswerAccumulator;->mAllAnswers:Ljava/util/List;

    new-instance v1, Landroid/net/DnsResolver$DnsAddressAnswer;

    invoke-direct {v1, p1}, Landroid/net/DnsResolver$DnsAddressAnswer;-><init>([B)V

    invoke-virtual {v1}, Landroid/net/DnsResolver$DnsAddressAnswer;->getAddresses()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_16
    .catch Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException; {:try_start_8 .. :try_end_16} :catch_17

    .line 355
    goto :goto_32

    .line 346
    :catch_17
    move-exception v0

    .line 352
    .local v0, "e":Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;
    new-instance v1, Landroid/net/ParseException;

    iget-object v2, v0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;->reason:Ljava/lang/String;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;->getCause()Ljava/lang/Throwable;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/net/ParseException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 353
    .local v1, "pe":Landroid/net/ParseException;
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/net/ParseException;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 354
    new-instance v2, Landroid/net/DnsResolver$DnsException;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v1}, Landroid/net/DnsResolver$DnsException;-><init>(ILjava/lang/Throwable;)V

    iput-object v2, p0, Landroid/net/DnsResolver$InetAddressAnswerAccumulator;->mDnsException:Landroid/net/DnsResolver$DnsException;

    .line 356
    .end local v0    # "e":Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;
    .end local v1    # "pe":Landroid/net/ParseException;
    :goto_32
    invoke-direct {p0}, Landroid/net/DnsResolver$InetAddressAnswerAccumulator;->maybeReportAnswer()V

    .line 357
    return-void
.end method

.method public whitelist onError(Landroid/net/DnsResolver$DnsException;)V
    .registers 2
    .param p1, "error"    # Landroid/net/DnsResolver$DnsException;

    .line 361
    iput-object p1, p0, Landroid/net/DnsResolver$InetAddressAnswerAccumulator;->mDnsException:Landroid/net/DnsResolver$DnsException;

    .line 362
    invoke-direct {p0}, Landroid/net/DnsResolver$InetAddressAnswerAccumulator;->maybeReportAnswer()V

    .line 363
    return-void
.end method
