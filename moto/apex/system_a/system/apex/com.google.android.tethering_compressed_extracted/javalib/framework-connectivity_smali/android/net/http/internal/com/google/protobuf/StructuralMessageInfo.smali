.class final Landroid/net/http/internal/com/google/protobuf/StructuralMessageInfo;
.super Ljava/lang/Object;
.source "StructuralMessageInfo.java"

# interfaces
.implements Landroid/net/http/internal/com/google/protobuf/MessageInfo;


# annotations
.annotation runtime Landroid/net/http/internal/com/google/protobuf/CheckReturnValue;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/com/google/protobuf/StructuralMessageInfo$Builder;
    }
.end annotation


# instance fields
.field private final blacklist checkInitialized:[I

.field private final blacklist defaultInstance:Landroid/net/http/internal/com/google/protobuf/MessageLite;

.field private final blacklist fields:[Landroid/net/http/internal/com/google/protobuf/FieldInfo;

.field private final blacklist messageSetWireFormat:Z

.field private final blacklist syntax:Landroid/net/http/internal/com/google/protobuf/ProtoSyntax;


# direct methods
.method constructor blacklist <init>(Landroid/net/http/internal/com/google/protobuf/ProtoSyntax;Z[I[Landroid/net/http/internal/com/google/protobuf/FieldInfo;Ljava/lang/Object;)V
    .registers 7
    .param p1, "syntax"    # Landroid/net/http/internal/com/google/protobuf/ProtoSyntax;
    .param p2, "messageSetWireFormat"    # Z
    .param p3, "checkInitialized"    # [I
    .param p4, "fields"    # [Landroid/net/http/internal/com/google/protobuf/FieldInfo;
    .param p5, "defaultInstance"    # Ljava/lang/Object;

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/StructuralMessageInfo;->syntax:Landroid/net/http/internal/com/google/protobuf/ProtoSyntax;

    .line 42
    iput-boolean p2, p0, Landroid/net/http/internal/com/google/protobuf/StructuralMessageInfo;->messageSetWireFormat:Z

    .line 43
    iput-object p3, p0, Landroid/net/http/internal/com/google/protobuf/StructuralMessageInfo;->checkInitialized:[I

    .line 44
    iput-object p4, p0, Landroid/net/http/internal/com/google/protobuf/StructuralMessageInfo;->fields:[Landroid/net/http/internal/com/google/protobuf/FieldInfo;

    .line 45
    const-string v0, "defaultInstance"

    invoke-static {p5, v0}, Landroid/net/http/internal/com/google/protobuf/Internal;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/MessageLite;

    iput-object v0, p0, Landroid/net/http/internal/com/google/protobuf/StructuralMessageInfo;->defaultInstance:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    .line 46
    return-void
.end method

.method public static blacklist newBuilder()Landroid/net/http/internal/com/google/protobuf/StructuralMessageInfo$Builder;
    .registers 1

    .line 80
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/StructuralMessageInfo$Builder;

    invoke-direct {v0}, Landroid/net/http/internal/com/google/protobuf/StructuralMessageInfo$Builder;-><init>()V

    return-object v0
.end method

.method public static blacklist newBuilder(I)Landroid/net/http/internal/com/google/protobuf/StructuralMessageInfo$Builder;
    .registers 2
    .param p0, "numFields"    # I

    .line 85
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/StructuralMessageInfo$Builder;

    invoke-direct {v0, p0}, Landroid/net/http/internal/com/google/protobuf/StructuralMessageInfo$Builder;-><init>(I)V

    return-object v0
.end method


# virtual methods
.method public blacklist getCheckInitialized()[I
    .registers 2

    .line 62
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/StructuralMessageInfo;->checkInitialized:[I

    return-object v0
.end method

.method public blacklist getDefaultInstance()Landroid/net/http/internal/com/google/protobuf/MessageLite;
    .registers 2

    .line 75
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/StructuralMessageInfo;->defaultInstance:Landroid/net/http/internal/com/google/protobuf/MessageLite;

    return-object v0
.end method

.method public blacklist getFields()[Landroid/net/http/internal/com/google/protobuf/FieldInfo;
    .registers 2

    .line 70
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/StructuralMessageInfo;->fields:[Landroid/net/http/internal/com/google/protobuf/FieldInfo;

    return-object v0
.end method

.method public blacklist getSyntax()Landroid/net/http/internal/com/google/protobuf/ProtoSyntax;
    .registers 2

    .line 51
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/StructuralMessageInfo;->syntax:Landroid/net/http/internal/com/google/protobuf/ProtoSyntax;

    return-object v0
.end method

.method public blacklist isMessageSetWireFormat()Z
    .registers 2

    .line 57
    iget-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/StructuralMessageInfo;->messageSetWireFormat:Z

    return v0
.end method
