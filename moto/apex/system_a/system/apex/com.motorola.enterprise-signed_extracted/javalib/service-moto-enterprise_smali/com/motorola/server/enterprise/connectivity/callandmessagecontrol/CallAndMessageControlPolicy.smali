.class public Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/CallAndMessageControlPolicy;
.super Ljava/lang/Object;
.source "CallAndMessageControlPolicy.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "CallAndMessageControlPolicy"


# instance fields
.field private mPolicyFactory:Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;


# direct methods
.method public static synthetic $r8$lambda$paOqXzQNqYNyxP1fx2EzClKhTX0(Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/CallAndMessageControlPolicy;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/CallAndMessageControlPolicy;->matchRegex(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;)V
    .registers 2

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/CallAndMessageControlPolicy;->mPolicyFactory:Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;

    return-void
.end method

.method private checkIfItsUnderPolicy([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)[Z
    .registers 7

    .line 77
    array-length v0, p1

    new-array v0, v0, [Z

    const/4 v1, 0x0

    .line 79
    :goto_4
    array-length v2, p1

    if-ge v1, v2, :cond_12

    .line 80
    aget-object v2, p1, v1

    invoke-direct {p0, v2, p2, p3}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/CallAndMessageControlPolicy;->checkIfItsUnderPolicyInternal(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v2

    aput-boolean v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_12
    return-object v0
.end method

.method private checkIfItsUnderPolicyInternal(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)Z
    .registers 5

    if-nez p2, :cond_4

    const/4 p0, 0x0

    return p0

    .line 91
    :cond_4
    invoke-static {p1}, Landroid/telephony/PhoneNumberUtils;->normalizeNumber(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/CallAndMessageControlPolicy$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/CallAndMessageControlPolicy$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/CallAndMessageControlPolicy;)V

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/CallAndMessageControlPolicy;->match(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/CallAndMessageControlPolicy$MatchInterface;)Z

    move-result p0

    return p0
.end method

.method private match(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/CallAndMessageControlPolicy$MatchInterface;)Z
    .registers 8

    .line 96
    array-length p0, p2

    const/4 v0, 0x0

    move v1, v0

    :goto_3
    if-ge v1, p0, :cond_24

    aget-object v2, p2, v1

    .line 97
    invoke-interface {p4, v2, p1}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/CallAndMessageControlPolicy$MatchInterface;->isMatch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_21

    if-eqz p3, :cond_1f

    .line 99
    array-length p0, p3

    move p2, v0

    :goto_11
    if-ge p2, p0, :cond_1f

    aget-object v1, p3, p2

    .line 100
    invoke-interface {p4, v1, p1}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/CallAndMessageControlPolicy$MatchInterface;->isMatch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1c

    return v0

    :cond_1c
    add-int/lit8 p2, p2, 0x1

    goto :goto_11

    :cond_1f
    const/4 p0, 0x1

    return p0

    :cond_21
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_24
    return v0
.end method

.method private matchRegex(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    .line 116
    :try_start_0
    invoke-static {p1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p0

    .line 117
    invoke-virtual {p0, p2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 118
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0
    :try_end_c
    .catch Ljava/util/regex/PatternSyntaxException; {:try_start_0 .. :try_end_c} :catch_d

    return p0

    .line 120
    :catch_d
    sget-object p0, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/CallAndMessageControlPolicy;->LOG_TAG:Ljava/lang/String;

    const-string p1, "Bad regex syntax"

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public isUnderCallAndMessagePolicy([Ljava/lang/String;I)[Z
    .registers 6

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eq p2, v0, :cond_72

    const/4 v0, 0x2

    if-eq p2, v0, :cond_51

    const/4 v0, 0x3

    if-eq p2, v0, :cond_30

    const/4 v0, 0x4

    if-eq p2, v0, :cond_f

    const/4 p0, 0x0

    return-object p0

    .line 66
    :cond_f
    iget-object p2, p0, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/CallAndMessageControlPolicy;->mPolicyFactory:Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;

    const-string v0, "outgoing_sms_block_list"

    invoke-virtual {p2, v0}, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->getStatefulPolicy(Ljava/lang/String;)Lcom/motorola/server/enterprise/common/domain/interfaces/Stateful;

    move-result-object p2

    .line 67
    const-string v0, "OutgoingSMSBlockListType"

    new-array v2, v1, [Ljava/lang/String;

    .line 69
    invoke-interface {p2, v0, v2}, Lcom/motorola/server/enterprise/common/domain/interfaces/Stateful;->getFeatureField(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    const-string v2, "OutgoingSMSBlockExceptionListType"

    new-array v1, v1, [Ljava/lang/String;

    .line 70
    invoke-interface {p2, v2, v1}, Lcom/motorola/server/enterprise/common/domain/interfaces/Stateful;->getFeatureField(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Ljava/lang/String;

    .line 67
    invoke-direct {p0, p1, v0, p2}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/CallAndMessageControlPolicy;->checkIfItsUnderPolicy([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)[Z

    move-result-object p0

    return-object p0

    .line 60
    :cond_30
    iget-object p2, p0, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/CallAndMessageControlPolicy;->mPolicyFactory:Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;

    const-string v0, "incoming_sms_block_list"

    invoke-virtual {p2, v0}, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->getStatefulPolicy(Ljava/lang/String;)Lcom/motorola/server/enterprise/common/domain/interfaces/Stateful;

    move-result-object p2

    .line 61
    const-string v0, "IncomingSMSBlockListType"

    new-array v2, v1, [Ljava/lang/String;

    .line 63
    invoke-interface {p2, v0, v2}, Lcom/motorola/server/enterprise/common/domain/interfaces/Stateful;->getFeatureField(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    const-string v2, "IncomingSMSBlockExceptionListType"

    new-array v1, v1, [Ljava/lang/String;

    .line 64
    invoke-interface {p2, v2, v1}, Lcom/motorola/server/enterprise/common/domain/interfaces/Stateful;->getFeatureField(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Ljava/lang/String;

    .line 61
    invoke-direct {p0, p1, v0, p2}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/CallAndMessageControlPolicy;->checkIfItsUnderPolicy([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)[Z

    move-result-object p0

    return-object p0

    .line 54
    :cond_51
    iget-object p2, p0, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/CallAndMessageControlPolicy;->mPolicyFactory:Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;

    const-string v0, "outgoing_call_block_list"

    invoke-virtual {p2, v0}, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->getStatefulPolicy(Ljava/lang/String;)Lcom/motorola/server/enterprise/common/domain/interfaces/Stateful;

    move-result-object p2

    .line 55
    const-string v0, "OutgoingCallBlockListType"

    new-array v2, v1, [Ljava/lang/String;

    .line 57
    invoke-interface {p2, v0, v2}, Lcom/motorola/server/enterprise/common/domain/interfaces/Stateful;->getFeatureField(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    const-string v2, "OutgoingCallBlockExceptionListType"

    new-array v1, v1, [Ljava/lang/String;

    .line 58
    invoke-interface {p2, v2, v1}, Lcom/motorola/server/enterprise/common/domain/interfaces/Stateful;->getFeatureField(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Ljava/lang/String;

    .line 55
    invoke-direct {p0, p1, v0, p2}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/CallAndMessageControlPolicy;->checkIfItsUnderPolicy([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)[Z

    move-result-object p0

    return-object p0

    .line 48
    :cond_72
    iget-object p2, p0, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/CallAndMessageControlPolicy;->mPolicyFactory:Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;

    const-string v0, "incoming_call_block_list"

    invoke-virtual {p2, v0}, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->getStatefulPolicy(Ljava/lang/String;)Lcom/motorola/server/enterprise/common/domain/interfaces/Stateful;

    move-result-object p2

    .line 49
    const-string v0, "IncomingCallBlockListType"

    new-array v2, v1, [Ljava/lang/String;

    .line 51
    invoke-interface {p2, v0, v2}, Lcom/motorola/server/enterprise/common/domain/interfaces/Stateful;->getFeatureField(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    const-string v2, "IncomingCallBlockExceptionListType"

    new-array v1, v1, [Ljava/lang/String;

    .line 52
    invoke-interface {p2, v2, v1}, Lcom/motorola/server/enterprise/common/domain/interfaces/Stateful;->getFeatureField(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Ljava/lang/String;

    .line 49
    invoke-direct {p0, p1, v0, p2}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/CallAndMessageControlPolicy;->checkIfItsUnderPolicy([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)[Z

    move-result-object p0

    return-object p0
.end method
