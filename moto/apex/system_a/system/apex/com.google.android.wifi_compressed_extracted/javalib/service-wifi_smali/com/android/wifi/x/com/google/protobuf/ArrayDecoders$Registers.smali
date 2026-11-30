.class final Lcom/android/wifi/x/com/google/protobuf/ArrayDecoders$Registers;
.super Ljava/lang/Object;
.source "ArrayDecoders.java"


# instance fields
.field public final extensionRegistry:Lcom/android/wifi/x/com/google/protobuf/ExtensionRegistryLite;

.field public int1:I

.field public long1:J

.field public object1:Ljava/lang/Object;

.field public recursionDepth:I


# direct methods
.method constructor <init>(Lcom/android/wifi/x/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 2

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 54
    iput-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/ArrayDecoders$Registers;->extensionRegistry:Lcom/android/wifi/x/com/google/protobuf/ExtensionRegistryLite;

    return-void
.end method
