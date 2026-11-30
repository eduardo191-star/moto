.class Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;
.super Ljava/lang/Object;
.source "NavigationModePolicyConfig.java"

# interfaces
.implements Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;


# instance fields
.field private final mNavigationMode:I


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method private constructor <init>(I)V
    .registers 2

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput p1, p0, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;->mNavigationMode:I

    return-void
.end method

.method static fromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;
    .registers 2

    .line 27
    invoke-static {p0}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;->fromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;

    move-result-object p0

    .line 28
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;->dequeue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    .line 30
    new-instance v0, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;-><init>(I)V

    return-object v0
.end method

.method static fromSerializedConfig(Ljava/lang/String;)Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;
    .registers 2

    .line 34
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 35
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    goto :goto_c

    :cond_b
    const/4 p0, 0x3

    .line 36
    :goto_c
    new-instance v0, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;-><init>(I)V

    return-object v0
.end method


# virtual methods
.method getNavigationMode()I
    .registers 1

    .line 40
    iget p0, p0, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;->mNavigationMode:I

    return p0
.end method

.method serialize()Ljava/lang/String;
    .registers 1

    .line 44
    iget p0, p0, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicyConfig;->mNavigationMode:I

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
