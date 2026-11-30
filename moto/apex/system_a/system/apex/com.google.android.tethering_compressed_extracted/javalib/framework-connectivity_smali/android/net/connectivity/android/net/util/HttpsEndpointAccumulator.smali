.class public Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;
.super Ljava/lang/Object;
.source "HttpsEndpointAccumulator.java"

# interfaces
.implements Landroid/net/DnsResolver$Callback;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/net/DnsResolver$Callback<",
        "[B>;"
    }
.end annotation


# instance fields
.field private blacklist mAddresses:Ljava/util/LinkedHashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashSet<",
            "Ljava/net/InetAddress;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mDnsException:Landroid/net/DnsResolver$DnsException;

.field private final blacklist mHasIpv4:Z

.field private final blacklist mHasIpv6:Z

.field private blacklist mHttpsRecords:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/net/dns/HttpsRecord;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mHttpsTimeoutMillis:I

.field private final blacklist mNetwork:Landroid/net/Network;

.field private final blacklist mReceivedAnswerTypes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mTargetQueryCount:I

.field private final blacklist mUserCallback:Landroid/net/DnsResolver$Callback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/DnsResolver$Callback<",
            "Landroid/net/dns/HttpsEndpoint;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor blacklist <init>(Landroid/net/Network;Landroid/net/DnsResolver$Callback;IIZZ)V
    .registers 8
    .param p1, "network"    # Landroid/net/Network;
    .param p3, "queryCount"    # I
    .param p4, "timeoutMillis"    # I
    .param p5, "hasIpv4"    # Z
    .param p6, "hasIpv6"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Network;",
            "Landroid/net/DnsResolver$Callback<",
            "Landroid/net/dns/HttpsEndpoint;",
            ">;IIZZ)V"
        }
    .end annotation

    .line 76
    .local p2, "callback":Landroid/net/DnsResolver$Callback;, "Landroid/net/DnsResolver$Callback<Landroid/net/dns/HttpsEndpoint;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->mReceivedAnswerTypes:Ljava/util/Set;

    .line 70
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->mAddresses:Ljava/util/LinkedHashSet;

    .line 71
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->mHttpsRecords:Ljava/util/List;

    .line 77
    iput-object p1, p0, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->mNetwork:Landroid/net/Network;

    .line 78
    iput-object p2, p0, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->mUserCallback:Landroid/net/DnsResolver$Callback;

    .line 79
    iput p3, p0, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->mTargetQueryCount:I

    .line 80
    iput p4, p0, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->mHttpsTimeoutMillis:I

    .line 81
    iput-boolean p5, p0, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->mHasIpv4:Z

    .line 82
    iput-boolean p6, p0, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->mHasIpv6:Z

    .line 83
    return-void
.end method

.method private blacklist reportAnswer(I)V
    .registers 8
    .param p1, "rcode"    # I

    .line 175
    iget-object v0, p0, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->mHttpsRecords:Ljava/util/List;

    new-instance v1, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v1}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 176
    iget-object v0, p0, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->mUserCallback:Landroid/net/DnsResolver$Callback;

    new-instance v1, Landroid/net/dns/HttpsEndpoint;

    iget-object v2, p0, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->mNetwork:Landroid/net/Network;

    iget-object v3, p0, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->mHttpsRecords:Ljava/util/List;

    new-instance v4, Ljava/util/ArrayList;

    iget-object v5, p0, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->mAddresses:Ljava/util/LinkedHashSet;

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct {v1, v2, v3, v4}, Landroid/net/dns/HttpsEndpoint;-><init>(Landroid/net/Network;Ljava/util/List;Ljava/util/List;)V

    invoke-interface {v0, v1, p1}, Landroid/net/DnsResolver$Callback;->onAnswer(Ljava/lang/Object;I)V

    .line 181
    return-void
.end method

.method private blacklist reportError(ILjava/lang/Throwable;)V
    .registers 5
    .param p1, "errorType"    # I
    .param p2, "cause"    # Ljava/lang/Throwable;

    .line 184
    new-instance v0, Landroid/net/DnsResolver$DnsException;

    invoke-direct {v0, p1, p2}, Landroid/net/DnsResolver$DnsException;-><init>(ILjava/lang/Throwable;)V

    iput-object v0, p0, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->mDnsException:Landroid/net/DnsResolver$DnsException;

    .line 185
    iget-object v0, p0, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->mUserCallback:Landroid/net/DnsResolver$Callback;

    iget-object v1, p0, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->mDnsException:Landroid/net/DnsResolver$DnsException;

    invoke-interface {v0, v1}, Landroid/net/DnsResolver$Callback;->onError(Landroid/net/DnsResolver$DnsException;)V

    .line 186
    return-void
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

    .line 60
    check-cast p1, [B

    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->onAnswer([BI)V

    return-void
.end method

.method public blacklist onAnswer([BI)V
    .registers 19
    .param p1, "answer"    # [B
    .param p2, "rcode"    # I

    .line 87
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    const-string v0, "Raw byte response for query cannot be null"

    invoke-static {v2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 89
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket;

    invoke-direct {v0, v2}, Landroid/net/connectivity/com/android/net/module/util/DnsPacket;-><init>([B)V

    move-object v4, v0

    .line 90
    .local v4, "dnsPacket":Landroid/net/connectivity/com/android/net/module/util/DnsPacket;
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/net/connectivity/com/android/net/module/util/DnsPacket;->getRecords(I)Ljava/util/List;

    move-result-object v6

    .line 91
    .local v6, "questionRecords":Ljava/util/List;, "Ljava/util/List<Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;>;"
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    .line 92
    .local v7, "questionCount":I
    const/4 v8, 0x1

    if-eq v7, v8, :cond_39

    .line 93
    new-instance v0, Landroid/net/ParseException;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Unexpected question count: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v0, v8}, Landroid/net/ParseException;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v5, v0}, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->reportError(ILjava/lang/Throwable;)V

    .line 95
    return-void

    .line 98
    :cond_39
    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;

    iget v9, v0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->nsType:I

    .line 100
    .local v9, "queryType":I
    if-eq v9, v8, :cond_67

    const/16 v0, 0x1c

    if-eq v9, v0, :cond_67

    const/16 v0, 0x41

    if-eq v9, v0, :cond_67

    .line 101
    new-instance v0, Landroid/net/ParseException;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Unsupported query type: "

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v0, v8}, Landroid/net/ParseException;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v5, v0}, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->reportError(ILjava/lang/Throwable;)V

    .line 102
    return-void

    .line 105
    :cond_67
    invoke-virtual {v4, v8}, Landroid/net/connectivity/com/android/net/module/util/DnsPacket;->getRecords(I)Ljava/util/List;

    move-result-object v10

    .line 108
    .local v10, "answerRecords":Ljava/util/List;, "Ljava/util/List<Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;>;"
    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7a

    .line 109
    iget-object v0, v1, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->mReceivedAnswerTypes:Ljava/util/Set;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v0, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 112
    :cond_7a
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_7e
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_11b

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;

    .line 113
    .local v12, "record":Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;
    iget v13, v12, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->nsType:I

    .line 115
    .local v13, "answerType":I
    if-eq v9, v13, :cond_90

    .line 117
    goto :goto_7e

    .line 121
    :cond_90
    sparse-switch v13, :sswitch_data_13e

    .line 140
    :try_start_93
    new-instance v0, Landroid/net/ParseException;

    goto :goto_e7

    .line 127
    :sswitch_96
    new-instance v0, Landroid/net/dns/HttpsRecord;

    iget-object v14, v1, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->mNetwork:Landroid/net/Network;

    move-object v15, v12

    check-cast v15, Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;

    invoke-direct {v0, v14, v15}, Landroid/net/dns/HttpsRecord;-><init>(Landroid/net/Network;Landroid/net/connectivity/com/android/net/module/util/DnsHttpsRecord;)V

    .line 129
    .local v0, "httpsRecord":Landroid/net/dns/HttpsRecord;
    iget-object v14, v1, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->mHttpsRecords:Ljava/util/List;

    invoke-interface {v14, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 132
    iget-boolean v14, v1, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->mHasIpv4:Z

    if-eqz v14, :cond_b2

    iget-object v14, v1, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->mAddresses:Ljava/util/LinkedHashSet;

    invoke-virtual {v0}, Landroid/net/dns/HttpsRecord;->getIpv4Hints()Ljava/util/List;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/util/LinkedHashSet;->addAll(Ljava/util/Collection;)Z

    .line 133
    :cond_b2
    iget-boolean v14, v1, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->mHasIpv6:Z

    if-eqz v14, :cond_bf

    iget-object v14, v1, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->mAddresses:Ljava/util/LinkedHashSet;

    invoke-virtual {v0}, Landroid/net/dns/HttpsRecord;->getIpv6Hints()Ljava/util/List;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/util/LinkedHashSet;->addAll(Ljava/util/Collection;)Z

    .line 135
    :cond_bf
    iget-object v14, v1, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->mReceivedAnswerTypes:Ljava/util/Set;

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-interface {v14, v15}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 136
    nop

    .end local v0    # "httpsRecord":Landroid/net/dns/HttpsRecord;
    goto :goto_117

    .line 123
    :sswitch_ca
    iget-object v0, v1, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->mAddresses:Ljava/util/LinkedHashSet;

    invoke-virtual {v12}, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;->getRR()[B

    move-result-object v14

    invoke-static {v14}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object v14

    invoke-virtual {v0, v14}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 124
    iget-object v0, v1, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->mReceivedAnswerTypes:Ljava/util/Set;

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-interface {v0, v14}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 125
    goto :goto_117

    .line 148
    :catch_e1
    move-exception v0

    goto :goto_101

    .line 146
    :catch_e3
    move-exception v0

    goto :goto_105

    .line 144
    :catch_e5
    move-exception v0

    goto :goto_109

    .line 140
    :goto_e7
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Unexpected answer type: "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-direct {v0, v14}, Landroid/net/ParseException;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v5, v0}, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->reportError(ILjava/lang/Throwable;)V
    :try_end_100
    .catch Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException; {:try_start_93 .. :try_end_100} :catch_e5
    .catch Ljava/lang/ClassCastException; {:try_start_93 .. :try_end_100} :catch_e3
    .catch Ljava/net/UnknownHostException; {:try_start_93 .. :try_end_100} :catch_e1

    goto :goto_117

    .line 149
    .local v0, "e":Ljava/net/UnknownHostException;
    :goto_101
    invoke-direct {v1, v8, v0}, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->reportError(ILjava/lang/Throwable;)V

    goto :goto_118

    .line 147
    .local v0, "e":Ljava/lang/ClassCastException;
    :goto_105
    invoke-direct {v1, v5, v0}, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->reportError(ILjava/lang/Throwable;)V

    .end local v0    # "e":Ljava/lang/ClassCastException;
    goto :goto_117

    .line 145
    .local v0, "e":Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;
    :goto_109
    new-instance v14, Landroid/net/ParseException;

    iget-object v15, v0, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;->reason:Ljava/lang/String;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;->getCause()Ljava/lang/Throwable;

    move-result-object v8

    invoke-direct {v14, v15, v8}, Landroid/net/ParseException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-direct {v1, v5, v14}, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->reportError(ILjava/lang/Throwable;)V

    .line 150
    .end local v0    # "e":Landroid/net/connectivity/com/android/net/module/util/DnsPacket$ParseException;
    :goto_117
    nop

    .line 151
    .end local v12    # "record":Landroid/net/connectivity/com/android/net/module/util/DnsPacket$DnsRecord;
    .end local v13    # "answerType":I
    :goto_118
    const/4 v8, 0x1

    goto/16 :goto_7e

    .line 153
    :cond_11b
    iget-object v0, v1, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->mHttpsRecords:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_12f

    iget-object v0, v1, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->mAddresses:Ljava/util/LinkedHashSet;

    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_12f

    .line 155
    invoke-direct {v1, v3}, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->reportAnswer(I)V

    goto :goto_13c

    .line 156
    :cond_12f
    iget v0, v1, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->mTargetQueryCount:I

    iget-object v5, v1, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->mReceivedAnswerTypes:Ljava/util/Set;

    invoke-interface {v5}, Ljava/util/Set;->size()I

    move-result v5

    if-ne v0, v5, :cond_13c

    .line 158
    invoke-direct {v1, v3}, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->reportAnswer(I)V

    .line 166
    :cond_13c
    :goto_13c
    return-void

    nop

    :sswitch_data_13e
    .sparse-switch
        0x1 -> :sswitch_ca
        0x1c -> :sswitch_ca
        0x41 -> :sswitch_96
    .end sparse-switch
.end method

.method public whitelist onError(Landroid/net/DnsResolver$DnsException;)V
    .registers 4
    .param p1, "error"    # Landroid/net/DnsResolver$DnsException;

    .line 170
    iput-object p1, p0, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->mDnsException:Landroid/net/DnsResolver$DnsException;

    .line 171
    iget-object v0, p0, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->mUserCallback:Landroid/net/DnsResolver$Callback;

    iget-object v1, p0, Landroid/net/connectivity/android/net/util/HttpsEndpointAccumulator;->mDnsException:Landroid/net/DnsResolver$DnsException;

    invoke-interface {v0, v1}, Landroid/net/DnsResolver$Callback;->onError(Landroid/net/DnsResolver$DnsException;)V

    .line 172
    return-void
.end method
