.class public final synthetic Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;


# direct methods
.method public synthetic constructor <init>(Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy$$ExternalSyntheticLambda9;->f$0:Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy$$ExternalSyntheticLambda9;->f$0:Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;

    check-cast p1, Landroid/os/Bundle;

    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;->$r8$lambda$E-UiJ0mcBh5Hl47LrHjYpFxwSCM(Lcom/motorola/server/enterprise/connectivity/ApnSettingsPolicy;Landroid/os/Bundle;)Z

    move-result p0

    return p0
.end method
