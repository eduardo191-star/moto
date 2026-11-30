.class public final synthetic Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;

    .line 2
    .line 3
    check-cast p1, Ljava/lang/Integer;

    .line 4
    .line 5
    check-cast p2, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;

    .line 6
    .line 7
    sget-object v0, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;->FHIR_VERSION_R4B:Landroid/health/connect/datatypes/FhirVersion;

    .line 8
    .line 9
    invoke-virtual {p0, p1, p2}, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider;->lambda$new$0(Ljava/lang/Integer;Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;)V

    .line 10
    .line 11
    .line 12
    return-void
.end method
