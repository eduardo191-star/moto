.class public final synthetic Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda18;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/server/uwb/secure/csml/ConfigurationParams;

.field public final synthetic f$1:Lcom/android/server/uwb/params/TlvBuffer$Builder;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/uwb/secure/csml/ConfigurationParams;Lcom/android/server/uwb/params/TlvBuffer$Builder;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda18;->f$0:Lcom/android/server/uwb/secure/csml/ConfigurationParams;

    iput-object p2, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda18;->f$1:Lcom/android/server/uwb/params/TlvBuffer$Builder;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda18;->f$0:Lcom/android/server/uwb/secure/csml/ConfigurationParams;

    iget-object p0, p0, Lcom/android/server/uwb/secure/csml/ConfigurationParams$$ExternalSyntheticLambda18;->f$1:Lcom/android/server/uwb/params/TlvBuffer$Builder;

    check-cast p1, Ljava/lang/Integer;

    invoke-static {v0, p0, p1}, Lcom/android/server/uwb/secure/csml/ConfigurationParams;->$r8$lambda$1rpOgRG-UUZ65s6Opr11PxRDJmk(Lcom/android/server/uwb/secure/csml/ConfigurationParams;Lcom/android/server/uwb/params/TlvBuffer$Builder;Ljava/lang/Integer;)V

    return-void
.end method
