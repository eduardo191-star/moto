.class public final Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig$Builder;
.super Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# virtual methods
.method public final putAllowedFieldNamesToConfig(Ljava/lang/String;Lcom/android/server/healthconnect/proto/FhirFieldConfig;)V
    .registers 3

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 5
    .line 6
    check-cast p0, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;

    .line 7
    .line 8
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;->-$$Nest$mgetMutableAllowedFieldNamesToConfigMap(Lcom/android/server/healthconnect/proto/FhirComplexTypeConfig;)Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    invoke-virtual {p0, p1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/MapFieldLite;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    return-void
.end method
