.class public Lcom/android/sdksandbox/protobuf/MapEntryLite;
.super Ljava/lang/Object;
.source "MapEntryLite.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/sdksandbox/protobuf/MapEntryLite$Metadata;
    }
.end annotation


# instance fields
.field private final key:Ljava/lang/Object;

.field private final metadata:Lcom/android/sdksandbox/protobuf/MapEntryLite$Metadata;

.field private final value:Ljava/lang/Object;


# direct methods
.method private constructor <init>(Lcom/android/sdksandbox/protobuf/WireFormat$FieldType;Ljava/lang/Object;Lcom/android/sdksandbox/protobuf/WireFormat$FieldType;Ljava/lang/Object;)V
    .registers 6

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    new-instance v0, Lcom/android/sdksandbox/protobuf/MapEntryLite$Metadata;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/android/sdksandbox/protobuf/MapEntryLite$Metadata;-><init>(Lcom/android/sdksandbox/protobuf/WireFormat$FieldType;Ljava/lang/Object;Lcom/android/sdksandbox/protobuf/WireFormat$FieldType;Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/android/sdksandbox/protobuf/MapEntryLite;->metadata:Lcom/android/sdksandbox/protobuf/MapEntryLite$Metadata;

    .line 53
    iput-object p2, p0, Lcom/android/sdksandbox/protobuf/MapEntryLite;->key:Ljava/lang/Object;

    .line 54
    iput-object p4, p0, Lcom/android/sdksandbox/protobuf/MapEntryLite;->value:Ljava/lang/Object;

    return-void
.end method

.method public static newDefaultInstance(Lcom/android/sdksandbox/protobuf/WireFormat$FieldType;Ljava/lang/Object;Lcom/android/sdksandbox/protobuf/WireFormat$FieldType;Ljava/lang/Object;)Lcom/android/sdksandbox/protobuf/MapEntryLite;
    .registers 5

    .line 81
    new-instance v0, Lcom/android/sdksandbox/protobuf/MapEntryLite;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/android/sdksandbox/protobuf/MapEntryLite;-><init>(Lcom/android/sdksandbox/protobuf/WireFormat$FieldType;Ljava/lang/Object;Lcom/android/sdksandbox/protobuf/WireFormat$FieldType;Ljava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method getMetadata()Lcom/android/sdksandbox/protobuf/MapEntryLite$Metadata;
    .registers 1

    .line 206
    iget-object p0, p0, Lcom/android/sdksandbox/protobuf/MapEntryLite;->metadata:Lcom/android/sdksandbox/protobuf/MapEntryLite$Metadata;

    return-object p0
.end method
