.class public Lcom/motorola/server/enterprise/customization/contacts/domain/usecases/AddContacts;
.super Ljava/lang/Object;
.source "AddContacts.java"


# instance fields
.field private final mAddContactsGateway:Lcom/motorola/server/enterprise/customization/contacts/domain/interfaces/AddContactsGateway;


# direct methods
.method public constructor <init>(Lcom/motorola/server/enterprise/customization/contacts/domain/interfaces/AddContactsGateway;)V
    .registers 2

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/contacts/domain/usecases/AddContacts;->mAddContactsGateway:Lcom/motorola/server/enterprise/customization/contacts/domain/interfaces/AddContactsGateway;

    return-void
.end method


# virtual methods
.method public execute([Landroid/os/Bundle;)Z
    .registers 2

    .line 18
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/contacts/domain/usecases/AddContacts;->mAddContactsGateway:Lcom/motorola/server/enterprise/customization/contacts/domain/interfaces/AddContactsGateway;

    invoke-interface {p0, p1}, Lcom/motorola/server/enterprise/customization/contacts/domain/interfaces/AddContactsGateway;->execute([Landroid/os/Bundle;)Z

    move-result p0

    return p0
.end method
