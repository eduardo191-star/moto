.class public abstract Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataHandle;
.super Ljava/lang/Object;
.source "MotoCustomizationDataHandle.java"


# static fields
.field private static final mHalReturnTypes:[Z


# direct methods
.method public static synthetic $r8$lambda$gfh6Uq12r2Nd2vBXqseBm7z7oAQ(Ljava/lang/String;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataHandle;->lambda$transformStringToList$1(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$jxrLVvhLL3nvg6Y5ADknLHAnk9Q(Ljava/lang/String;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataHandle;->lambda$transformListToString$0(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x2

    .line 16
    new-array v0, v0, [Z

    fill-array-data v0, :array_a

    sput-object v0, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataHandle;->mHalReturnTypes:[Z

    return-void

    nop

    :array_a
    .array-data 1
        0x1t
        0x0t
    .end array-data
.end method

.method private static synthetic lambda$transformListToString$0(Ljava/lang/String;)Z
    .registers 1

    .line 22
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private static synthetic lambda$transformStringToList$1(Ljava/lang/String;)Z
    .registers 1

    .line 29
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static transformListToString(Ljava/util/List;)Ljava/lang/String;
    .registers 2

    .line 21
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataHandle$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataHandle$$ExternalSyntheticLambda1;-><init>()V

    .line 22
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    const-string v0, ","

    .line 23
    invoke-static {v0}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public static transformStringToList(Ljava/lang/String;)Ljava/util/List;
    .registers 2

    .line 28
    const-string v0, ",|[ ]+"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v0, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataHandle$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/motocustomization/gateways/data/MotoCustomizationDataHandle$$ExternalSyntheticLambda0;-><init>()V

    .line 29
    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 30
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method
