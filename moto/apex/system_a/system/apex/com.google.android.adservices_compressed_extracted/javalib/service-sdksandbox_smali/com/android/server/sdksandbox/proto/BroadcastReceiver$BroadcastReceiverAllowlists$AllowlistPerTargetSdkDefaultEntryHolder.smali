.class abstract Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists$AllowlistPerTargetSdkDefaultEntryHolder;
.super Ljava/lang/Object;
.source "BroadcastReceiver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists;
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

    .line 65
    sget-object v0, Lcom/android/sdksandbox/protobuf/WireFormat$FieldType;->INT32:Lcom/android/sdksandbox/protobuf/WireFormat$FieldType;

    const/4 v1, 0x0

    .line 69
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lcom/android/sdksandbox/protobuf/WireFormat$FieldType;->MESSAGE:Lcom/android/sdksandbox/protobuf/WireFormat$FieldType;

    .line 71
    invoke-static {}, Lcom/android/server/sdksandbox/proto/BroadcastReceiver$AllowedBroadcastReceivers;->getDefaultInstance()Lcom/android/server/sdksandbox/proto/BroadcastReceiver$AllowedBroadcastReceivers;

    move-result-object v3

    .line 67
    invoke-static {v0, v1, v2, v3}, Lcom/android/sdksandbox/protobuf/MapEntryLite;->newDefaultInstance(Lcom/android/sdksandbox/protobuf/WireFormat$FieldType;Ljava/lang/Object;Lcom/android/sdksandbox/protobuf/WireFormat$FieldType;Ljava/lang/Object;)Lcom/android/sdksandbox/protobuf/MapEntryLite;

    move-result-object v0

    sput-object v0, Lcom/android/server/sdksandbox/proto/BroadcastReceiver$BroadcastReceiverAllowlists$AllowlistPerTargetSdkDefaultEntryHolder;->defaultEntry:Lcom/android/sdksandbox/protobuf/MapEntryLite;

    return-void
.end method
