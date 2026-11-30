.class public final enum Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;
.super Ljava/lang/Enum;
.source "DataSourceConfigOuterClass.java"

# interfaces
.implements Lcom/google/protobuf/Internal$EnumLite;


# static fields
.field private static final synthetic $VALUES:[Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;

.field public static final enum SESSION_INITIATOR_TRUSTED_SYSTEM:Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;

.field public static final enum SESSION_INITIATOR_UNSPECIFIED:Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;

.field private static final internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;


# instance fields
.field private final value:I


# direct methods
.method private static synthetic $values()[Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;
    .registers 2

    .line 878
    sget-object v0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;->SESSION_INITIATOR_UNSPECIFIED:Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;

    sget-object v1, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;->SESSION_INITIATOR_TRUSTED_SYSTEM:Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;

    filled-new-array {v0, v1}, [Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 883
    new-instance v0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;

    const-string v1, "SESSION_INITIATOR_UNSPECIFIED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;->SESSION_INITIATOR_UNSPECIFIED:Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;

    .line 894
    new-instance v0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;

    const-string v1, "SESSION_INITIATOR_TRUSTED_SYSTEM"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;->SESSION_INITIATOR_TRUSTED_SYSTEM:Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;

    .line 878
    invoke-static {}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;->$values()[Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;

    move-result-object v0

    sput-object v0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;->$VALUES:[Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;

    .line 942
    new-instance v0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator$1;

    invoke-direct {v0}, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator$1;-><init>()V

    sput-object v0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;->internalValueMap:Lcom/google/protobuf/Internal$EnumLiteMap;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    .line 966
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 967
    iput p3, p0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;->value:I

    return-void
.end method

.method public static forNumber(I)Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;
    .registers 2

    if-eqz p0, :cond_a

    const/4 v0, 0x1

    if-eq p0, v0, :cond_7

    const/4 p0, 0x0

    return-object p0

    .line 932
    :cond_7
    sget-object p0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;->SESSION_INITIATOR_TRUSTED_SYSTEM:Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;

    return-object p0

    .line 931
    :cond_a
    sget-object p0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;->SESSION_INITIATOR_UNSPECIFIED:Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;

    return-object p0
.end method

.method public static internalGetVerifier()Lcom/google/protobuf/Internal$EnumVerifier;
    .registers 1

    .line 952
    sget-object v0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator$SessionInitiatorVerifier;->INSTANCE:Lcom/google/protobuf/Internal$EnumVerifier;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;
    .registers 2

    .line 878
    const-class v0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;

    return-object p0
.end method

.method public static values()[Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;
    .registers 1

    .line 878
    sget-object v0, Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;->$VALUES:[Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;

    invoke-virtual {v0}, [Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lperfetto/protos/DataSourceConfigOuterClass$DataSourceConfig$SessionInitiator;

    return-object v0
.end method
