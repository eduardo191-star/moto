.class public Lcom/motorola/server/enterprise/customization/contacts/SetContactsPolicy;
.super Ljava/lang/Object;
.source "SetContactsPolicy.java"


# instance fields
.field private final mAddContactsGateway:Lcom/motorola/server/enterprise/customization/contacts/domain/interfaces/AddContactsGateway;

.field private final mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 4

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/contacts/SetContactsPolicy;->mContext:Landroid/content/Context;

    .line 36
    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/contacts/SetContactsPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    .line 37
    iput-object p3, p0, Lcom/motorola/server/enterprise/customization/contacts/SetContactsPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 38
    new-instance p3, Lcom/motorola/server/enterprise/customization/contacts/gateways/AddContactsGatewayImpl;

    invoke-direct {p3, p1, p2}, Lcom/motorola/server/enterprise/customization/contacts/gateways/AddContactsGatewayImpl;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;)V

    iput-object p3, p0, Lcom/motorola/server/enterprise/customization/contacts/SetContactsPolicy;->mAddContactsGateway:Lcom/motorola/server/enterprise/customization/contacts/domain/interfaces/AddContactsGateway;

    return-void
.end method

.method private bundleArrayContactsToString([Landroid/os/Bundle;)Ljava/lang/String;
    .registers 10

    .line 64
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 66
    array-length v0, p1

    const/4 v1, 0x0

    :goto_7
    if-ge v1, v0, :cond_52

    aget-object v2, p1, v1

    .line 67
    const-string v3, "display_name"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 68
    const-string v4, "phone_number"

    invoke-virtual {v2, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 69
    const-string v5, "email"

    invoke-virtual {v2, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 70
    const-string v6, "phone_type"

    invoke-virtual {v2, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v6

    .line 71
    const-string v7, "is_starred"

    invoke-virtual {v2, v7}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 73
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ","

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 74
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ";"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 78
    :cond_52
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private logIfDebuggable(Ljava/lang/String;)V
    .registers 2

    .line 82
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_9

    .line 83
    sget-object p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method


# virtual methods
.method public setPolicy([Landroid/os/Bundle;)V
    .registers 6

    .line 44
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/contacts/SetContactsPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 46
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/contacts/SetContactsPolicy;->bundleArrayContactsToString([Landroid/os/Bundle;)Ljava/lang/String;

    move-result-object v1

    .line 47
    iget-object v2, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mContacts:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_20

    .line 48
    iget-object v2, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mContacts:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_20

    .line 49
    const-string p1, "Contacts new value is equals to old one"

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/contacts/SetContactsPolicy;->logIfDebuggable(Ljava/lang/String;)V

    return-void

    .line 54
    :cond_20
    new-instance v2, Lcom/motorola/server/enterprise/customization/contacts/domain/usecases/AddContacts;

    iget-object v3, p0, Lcom/motorola/server/enterprise/customization/contacts/SetContactsPolicy;->mAddContactsGateway:Lcom/motorola/server/enterprise/customization/contacts/domain/interfaces/AddContactsGateway;

    invoke-direct {v2, v3}, Lcom/motorola/server/enterprise/customization/contacts/domain/usecases/AddContacts;-><init>(Lcom/motorola/server/enterprise/customization/contacts/domain/interfaces/AddContactsGateway;)V

    invoke-virtual {v2, p1}, Lcom/motorola/server/enterprise/customization/contacts/domain/usecases/AddContacts;->execute([Landroid/os/Bundle;)Z

    move-result p1

    if-eqz p1, :cond_34

    .line 57
    iput-object v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mContacts:Ljava/lang/String;

    .line 58
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/contacts/SetContactsPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    :cond_34
    return-void
.end method
