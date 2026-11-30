.class public abstract Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;
.super Ljava/lang/Object;
.source "MotoDevicePolicyDataHandle.java"


# static fields
.field private static final mHalReturnTypes:[Z


# direct methods
.method public static synthetic $r8$lambda$8c9KCCjHK0Jx6vSNXBPavxCtkJk(Ljava/lang/String;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->lambda$transformListToString$0(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$gMu5BTKU_IvOQPvdobhnuBDthd4(Ljava/lang/String;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->lambda$transformStringToList$1(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$ucX-FesHgGwHh84OEH7VBIbqMBs(Ljava/lang/String;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->lambda$transformSSIDStringToList$2(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x2

    .line 16
    new-array v0, v0, [Z

    fill-array-data v0, :array_a

    sput-object v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->mHalReturnTypes:[Z

    return-void

    nop

    :array_a
    .array-data 1
        0x1t
        0x0t
    .end array-data
.end method

.method public static isListEquals(Ljava/util/List;Ljava/util/List;)Z
    .registers 3

    .line 19
    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->isListSizeEquals(Ljava/util/List;Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-interface {p0, p1}, Ljava/util/List;->containsAll(Ljava/util/Collection;)Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    goto :goto_f

    :cond_e
    const/4 p0, 0x0

    :goto_f
    return p0
.end method

.method private static isListSizeEquals(Ljava/util/List;Ljava/util/List;)Z
    .registers 2

    .line 24
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-ne p0, p1, :cond_c

    const/4 p0, 0x1

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    return p0
.end method

.method private static synthetic lambda$transformListToString$0(Ljava/lang/String;)Z
    .registers 1

    .line 34
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private static synthetic lambda$transformSSIDStringToList$2(Ljava/lang/String;)Z
    .registers 1

    .line 53
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private static synthetic lambda$transformStringToList$1(Ljava/lang/String;)Z
    .registers 1

    .line 41
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static transformListToString(Ljava/util/List;)Ljava/lang/String;
    .registers 2

    .line 33
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle$$ExternalSyntheticLambda1;-><init>()V

    .line 34
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    const-string v0, ","

    .line 35
    invoke-static {v0}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public static transformSSIDStringToList(Ljava/lang/String;)Ljava/util/List;
    .registers 2

    .line 52
    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle$$ExternalSyntheticLambda2;-><init>()V

    .line 53
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle$$ExternalSyntheticLambda3;-><init>()V

    .line 54
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 55
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public static transformStringToList(Ljava/lang/String;)Ljava/util/List;
    .registers 2

    .line 40
    const-string v0, ",|[ ]+"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle$$ExternalSyntheticLambda0;-><init>()V

    .line 41
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 42
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public static transformStringWithBracketsToList(Ljava/lang/String;)Ljava/util/List;
    .registers 3

    .line 47
    const-string v0, "[\\[\\]]"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->transformStringToList(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
