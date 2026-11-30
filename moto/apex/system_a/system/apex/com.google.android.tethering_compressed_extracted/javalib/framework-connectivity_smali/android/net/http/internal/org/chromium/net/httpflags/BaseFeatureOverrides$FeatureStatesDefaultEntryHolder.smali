.class final Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureStatesDefaultEntryHolder;
.super Ljava/lang/Object;
.source "BaseFeatureOverrides.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FeatureStatesDefaultEntryHolder"
.end annotation


# static fields
.field static final blacklist defaultEntry:Landroid/net/http/internal/com/google/protobuf/MapEntryLite;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/com/google/protobuf/MapEntryLite<",
            "Ljava/lang/String;",
            "Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 4

    .line 1167
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->STRING:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    sget-object v1, Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;->MESSAGE:Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;

    .line 1173
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;->getDefaultInstance()Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureState;

    move-result-object v2

    .line 1169
    const-string v3, ""

    invoke-static {v0, v3, v1, v2}, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->newDefaultInstance(Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Object;Landroid/net/http/internal/com/google/protobuf/WireFormat$FieldType;Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/MapEntryLite;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides$FeatureStatesDefaultEntryHolder;->defaultEntry:Landroid/net/http/internal/com/google/protobuf/MapEntryLite;

    .line 1167
    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 1165
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
