.class public final Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;
.super Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;
.source "FlagValue.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValueOrBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder<",
        "Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;",
        "Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;",
        ">;",
        "Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValueOrBuilder;"
    }
.end annotation


# direct methods
.method private constructor blacklist <init>()V
    .registers 2

    .line 963
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->-$$Nest$sfgetDEFAULT_INSTANCE()Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite$Builder;-><init>(Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;)V

    .line 964
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue-IA;)V
    .registers 2

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist clearAppId()Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;
    .registers 2

    .line 1050
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->copyOnWrite()V

    .line 1051
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->-$$Nest$mclearAppId(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)V

    .line 1052
    return-object p0
.end method

.method public blacklist clearApplyEvenIfCronetTelemetryDisabled()Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;
    .registers 2

    .line 1324
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->copyOnWrite()V

    .line 1325
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->-$$Nest$mclearApplyEvenIfCronetTelemetryDisabled(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)V

    .line 1326
    return-object p0
.end method

.method public blacklist clearBoolValue()Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;
    .registers 2

    .line 1360
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->copyOnWrite()V

    .line 1361
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->-$$Nest$mclearBoolValue(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)V

    .line 1362
    return-object p0
.end method

.method public blacklist clearBytesValue()Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;
    .registers 2

    .line 1525
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->copyOnWrite()V

    .line 1526
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->-$$Nest$mclearBytesValue(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)V

    .line 1527
    return-object p0
.end method

.method public blacklist clearFloatValue()Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;
    .registers 2

    .line 1432
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->copyOnWrite()V

    .line 1433
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->-$$Nest$mclearFloatValue(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)V

    .line 1434
    return-object p0
.end method

.method public blacklist clearIntValue()Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;
    .registers 2

    .line 1396
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->copyOnWrite()V

    .line 1397
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->-$$Nest$mclearIntValue(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)V

    .line 1398
    return-object p0
.end method

.method public blacklist clearMinVersion()Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;
    .registers 2

    .line 1193
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->copyOnWrite()V

    .line 1194
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->-$$Nest$mclearMinVersion(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)V

    .line 1195
    return-object p0
.end method

.method public blacklist clearStringValue()Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;
    .registers 2

    .line 1478
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->copyOnWrite()V

    .line 1479
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->-$$Nest$mclearStringValue(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)V

    .line 1480
    return-object p0
.end method

.method public blacklist clearValue()Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;
    .registers 2

    .line 973
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->copyOnWrite()V

    .line 974
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->-$$Nest$mclearValue(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;)V

    .line 975
    return-object p0
.end method

.method public blacklist getAppId()Ljava/lang/String;
    .registers 2

    .line 1005
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->getAppId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getAppIdBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 2

    .line 1020
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->getAppIdBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getApplyEvenIfCronetTelemetryDisabled()Z
    .registers 2

    .line 1273
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->getApplyEvenIfCronetTelemetryDisabled()Z

    move-result v0

    return v0
.end method

.method public blacklist getBoolValue()Z
    .registers 2

    .line 1343
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->getBoolValue()Z

    move-result v0

    return v0
.end method

.method public blacklist getBytesValue()Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 2

    .line 1508
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->getBytesValue()Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getFloatValue()F
    .registers 2

    .line 1415
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->getFloatValue()F

    move-result v0

    return v0
.end method

.method public blacklist getIntValue()J
    .registers 3

    .line 1379
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->getIntValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist getMinVersion()Ljava/lang/String;
    .registers 2

    .line 1118
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->getMinVersion()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getMinVersionBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 2

    .line 1143
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->getMinVersionBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getStringValue()Ljava/lang/String;
    .registers 2

    .line 1451
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->getStringValue()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getStringValueBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 2

    .line 1460
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->getStringValueBytes()Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v0

    return-object v0
.end method

.method public blacklist getValueCase()Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$ValueCase;
    .registers 2

    .line 969
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->getValueCase()Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$ValueCase;

    move-result-object v0

    return-object v0
.end method

.method public blacklist hasAppId()Z
    .registers 2

    .line 991
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->hasAppId()Z

    move-result v0

    return v0
.end method

.method public blacklist hasApplyEvenIfCronetTelemetryDisabled()Z
    .registers 2

    .line 1248
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->hasApplyEvenIfCronetTelemetryDisabled()Z

    move-result v0

    return v0
.end method

.method public blacklist hasBoolValue()Z
    .registers 2

    .line 1335
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->hasBoolValue()Z

    move-result v0

    return v0
.end method

.method public blacklist hasBytesValue()Z
    .registers 2

    .line 1500
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->hasBytesValue()Z

    move-result v0

    return v0
.end method

.method public blacklist hasFloatValue()Z
    .registers 2

    .line 1407
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->hasFloatValue()Z

    move-result v0

    return v0
.end method

.method public blacklist hasIntValue()Z
    .registers 2

    .line 1371
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->hasIntValue()Z

    move-result v0

    return v0
.end method

.method public blacklist hasMinVersion()Z
    .registers 2

    .line 1094
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->hasMinVersion()Z

    move-result v0

    return v0
.end method

.method public blacklist hasStringValue()Z
    .registers 2

    .line 1443
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->hasStringValue()Z

    move-result v0

    return v0
.end method

.method public blacklist setAppId(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;
    .registers 3
    .param p1, "value"    # Ljava/lang/String;

    .line 1035
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->copyOnWrite()V

    .line 1036
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->-$$Nest$msetAppId(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;Ljava/lang/String;)V

    .line 1037
    return-object p0
.end method

.method public blacklist setAppIdBytes(Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;
    .registers 3
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 1067
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->copyOnWrite()V

    .line 1068
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->-$$Nest$msetAppIdBytes(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 1069
    return-object p0
.end method

.method public blacklist setApplyEvenIfCronetTelemetryDisabled(Z)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;
    .registers 3
    .param p1, "value"    # Z

    .line 1298
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->copyOnWrite()V

    .line 1299
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->-$$Nest$msetApplyEvenIfCronetTelemetryDisabled(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;Z)V

    .line 1300
    return-object p0
.end method

.method public blacklist setBoolValue(Z)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;
    .registers 3
    .param p1, "value"    # Z

    .line 1351
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->copyOnWrite()V

    .line 1352
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->-$$Nest$msetBoolValue(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;Z)V

    .line 1353
    return-object p0
.end method

.method public blacklist setBytesValue(Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;
    .registers 3
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 1516
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->copyOnWrite()V

    .line 1517
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->-$$Nest$msetBytesValue(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 1518
    return-object p0
.end method

.method public blacklist setFloatValue(F)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;
    .registers 3
    .param p1, "value"    # F

    .line 1423
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->copyOnWrite()V

    .line 1424
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->-$$Nest$msetFloatValue(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;F)V

    .line 1425
    return-object p0
.end method

.method public blacklist setIntValue(J)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;
    .registers 4
    .param p1, "value"    # J

    .line 1387
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->copyOnWrite()V

    .line 1388
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-static {v0, p1, p2}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->-$$Nest$msetIntValue(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;J)V

    .line 1389
    return-object p0
.end method

.method public blacklist setMinVersion(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;
    .registers 3
    .param p1, "value"    # Ljava/lang/String;

    .line 1168
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->copyOnWrite()V

    .line 1169
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->-$$Nest$msetMinVersion(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;Ljava/lang/String;)V

    .line 1170
    return-object p0
.end method

.method public blacklist setMinVersionBytes(Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;
    .registers 3
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 1220
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->copyOnWrite()V

    .line 1221
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->-$$Nest$msetMinVersionBytes(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 1222
    return-object p0
.end method

.method public blacklist setStringValue(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;
    .registers 3
    .param p1, "value"    # Ljava/lang/String;

    .line 1469
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->copyOnWrite()V

    .line 1470
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->-$$Nest$msetStringValue(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;Ljava/lang/String;)V

    .line 1471
    return-object p0
.end method

.method public blacklist setStringValueBytes(Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;
    .registers 3
    .param p1, "value"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 1489
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->copyOnWrite()V

    .line 1490
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue$Builder;->instance:Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    check-cast v0, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;

    invoke-static {v0, p1}, Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;->-$$Nest$msetStringValueBytes(Landroid/net/http/internal/org/chromium/net/httpflags/FlagValue$ConstrainedValue;Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 1491
    return-object p0
.end method
