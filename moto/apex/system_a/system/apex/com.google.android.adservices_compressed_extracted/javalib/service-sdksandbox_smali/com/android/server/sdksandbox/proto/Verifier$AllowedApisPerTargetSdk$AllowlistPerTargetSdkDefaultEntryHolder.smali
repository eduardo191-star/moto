.class abstract Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk$AllowlistPerTargetSdkDefaultEntryHolder;
.super Ljava/lang/Object;
.source "Verifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "AllowlistPerTargetSdkDefaultEntryHolder"
.end annotation


# static fields
.field static final defaultEntry:Lcom/android/sdksandbox/protobuf/MapEntryLite;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 85
    sget-object v0, Lcom/android/sdksandbox/protobuf/WireFormat$FieldType;->INT64:Lcom/android/sdksandbox/protobuf/WireFormat$FieldType;

    const-wide/16 v1, 0x0

    .line 89
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    sget-object v2, Lcom/android/sdksandbox/protobuf/WireFormat$FieldType;->MESSAGE:Lcom/android/sdksandbox/protobuf/WireFormat$FieldType;

    .line 91
    invoke-static {}, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisList;->getDefaultInstance()Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisList;

    move-result-object v3

    .line 87
    invoke-static {v0, v1, v2, v3}, Lcom/android/sdksandbox/protobuf/MapEntryLite;->newDefaultInstance(Lcom/android/sdksandbox/protobuf/WireFormat$FieldType;Ljava/lang/Object;Lcom/android/sdksandbox/protobuf/WireFormat$FieldType;Ljava/lang/Object;)Lcom/android/sdksandbox/protobuf/MapEntryLite;

    move-result-object v0

    sput-object v0, Lcom/android/server/sdksandbox/proto/Verifier$AllowedApisPerTargetSdk$AllowlistPerTargetSdkDefaultEntryHolder;->defaultEntry:Lcom/android/sdksandbox/protobuf/MapEntryLite;

    return-void
.end method
