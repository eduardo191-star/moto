.class Lcom/android/sdksandbox/protobuf/MapEntryLite$Metadata;
.super Ljava/lang/Object;
.source "MapEntryLite.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/sdksandbox/protobuf/MapEntryLite;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Metadata"
.end annotation


# instance fields
.field public final defaultKey:Ljava/lang/Object;

.field public final defaultValue:Ljava/lang/Object;

.field public final keyType:Lcom/android/sdksandbox/protobuf/WireFormat$FieldType;

.field public final valueType:Lcom/android/sdksandbox/protobuf/WireFormat$FieldType;


# direct methods
.method public constructor <init>(Lcom/android/sdksandbox/protobuf/WireFormat$FieldType;Ljava/lang/Object;Lcom/android/sdksandbox/protobuf/WireFormat$FieldType;Ljava/lang/Object;)V
    .registers 5

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/android/sdksandbox/protobuf/MapEntryLite$Metadata;->keyType:Lcom/android/sdksandbox/protobuf/WireFormat$FieldType;

    .line 36
    iput-object p2, p0, Lcom/android/sdksandbox/protobuf/MapEntryLite$Metadata;->defaultKey:Ljava/lang/Object;

    .line 37
    iput-object p3, p0, Lcom/android/sdksandbox/protobuf/MapEntryLite$Metadata;->valueType:Lcom/android/sdksandbox/protobuf/WireFormat$FieldType;

    .line 38
    iput-object p4, p0, Lcom/android/sdksandbox/protobuf/MapEntryLite$Metadata;->defaultValue:Ljava/lang/Object;

    return-void
.end method
