.class public Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicyConfig;
.super Ljava/lang/Object;
.source "DisallowSettingsActionsBarPolicyConfig.java"

# interfaces
.implements Lcom/motorola/server/enterprise/policytemplate/PolicyConfig;


# instance fields
.field private final mDisallowSettingsActionsBar:Z


# direct methods
.method private constructor <init>(Z)V
    .registers 2

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-boolean p1, p0, Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicyConfig;->mDisallowSettingsActionsBar:Z

    return-void
.end method

.method public static fromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicyConfig;
    .registers 2

    .line 33
    invoke-static {p0}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;->fromPolicyArgs(Landroid/os/Bundle;)Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;

    move-result-object p0

    .line 34
    invoke-virtual {p0}, Lcom/motorola/internal/enterprise/policyparam/argshandle/PolicyArgsHandle$Extractor;->dequeue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    .line 35
    new-instance v0, Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicyConfig;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicyConfig;-><init>(Z)V

    return-object v0
.end method

.method public static fromSerializedConfig(Ljava/lang/String;)Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicyConfig;
    .registers 2

    .line 23
    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    .line 24
    new-instance v0, Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicyConfig;

    invoke-direct {v0, p0}, Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicyConfig;-><init>(Z)V

    return-object v0
.end method


# virtual methods
.method public state()Z
    .registers 1

    .line 28
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicyConfig;->mDisallowSettingsActionsBar:Z

    return p0
.end method
