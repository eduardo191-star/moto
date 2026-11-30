.class public final synthetic Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/android/server/adservices/consent/ConsentManager;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/adservices/consent/ConsentManager;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda7;->f$0:Lcom/android/server/adservices/consent/ConsentManager;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/adservices/consent/ConsentManager$$ExternalSyntheticLambda7;->f$0:Lcom/android/server/adservices/consent/ConsentManager;

    check-cast p1, Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;

    invoke-static {p0, p1}, Lcom/android/server/adservices/consent/ConsentManager;->$r8$lambda$A6E6f7l3s8EEItFr3sMGIR9rzao(Lcom/android/server/adservices/consent/ConsentManager;Lcom/android/server/adservices/feature/PrivacySandboxEnrollmentChannelCollection;)Z

    move-result p0

    return p0
.end method
