.class public final synthetic Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic f$0:Lorg/xmlpull/v1/XmlSerializer;


# direct methods
.method public synthetic constructor <init>(Lorg/xmlpull/v1/XmlSerializer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO$$ExternalSyntheticLambda0;->f$0:Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO$$ExternalSyntheticLambda0;->f$0:Lorg/xmlpull/v1/XmlSerializer;

    check-cast p1, Ljava/lang/String;

    check-cast p2, Lcom/motorola/server/enterprise/connectivity/FirewallRuleData;

    invoke-static {p0, p1, p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->$r8$lambda$UQNjCx3FPSE75UMGU8mVOpTzbeI(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Lcom/motorola/server/enterprise/connectivity/FirewallRuleData;)V

    return-void
.end method
