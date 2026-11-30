.class final Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchemaLite;
.super Ljava/lang/Object;
.source "NewInstanceSchemaLite.java"

# interfaces
.implements Lcom/android/server/deviceconfig/internal/protobuf/NewInstanceSchema;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public newInstance(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 16
    check-cast p1, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    invoke-virtual {p1}, Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;->newMutableInstance()Lcom/android/server/deviceconfig/internal/protobuf/GeneratedMessageLite;

    move-result-object p0

    return-object p0
.end method
