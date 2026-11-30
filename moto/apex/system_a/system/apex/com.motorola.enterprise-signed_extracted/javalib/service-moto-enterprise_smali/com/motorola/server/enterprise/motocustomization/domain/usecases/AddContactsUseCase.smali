.class public Lcom/motorola/server/enterprise/motocustomization/domain/usecases/AddContactsUseCase;
.super Ljava/lang/Object;
.source "AddContactsUseCase.java"


# instance fields
.field private final mAddContactsGateway:Lcom/motorola/server/enterprise/customization/contacts/domain/interfaces/AddContactsGateway;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;)V
    .registers 4

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Lcom/motorola/server/enterprise/customization/contacts/gateways/AddContactsGatewayImpl;

    invoke-direct {v0, p1, p2}, Lcom/motorola/server/enterprise/customization/contacts/gateways/AddContactsGatewayImpl;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/AddContactsUseCase;->mAddContactsGateway:Lcom/motorola/server/enterprise/customization/contacts/domain/interfaces/AddContactsGateway;

    return-void
.end method


# virtual methods
.method public execute([Landroid/os/Bundle;)V
    .registers 2

    .line 23
    iget-object p0, p0, Lcom/motorola/server/enterprise/motocustomization/domain/usecases/AddContactsUseCase;->mAddContactsGateway:Lcom/motorola/server/enterprise/customization/contacts/domain/interfaces/AddContactsGateway;

    invoke-interface {p0, p1}, Lcom/motorola/server/enterprise/customization/contacts/domain/interfaces/AddContactsGateway;->execute([Landroid/os/Bundle;)Z

    return-void
.end method
