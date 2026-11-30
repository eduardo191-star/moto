.class public final Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;
.super Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field private static final DEFAULT_INSTANCE:Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;

.field public static final NOT_PLATFORM_SURFACEABLE_FIELD_NUMBER:I = 0x1

.field private static volatile PARSER:Lcom/android/server/appsearch/protobuf/Parser; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Parser;"
        }
    .end annotation
.end field

.field public static final PUBLICLY_VISIBLE_TARGET_PACKAGE_FIELD_NUMBER:I = 0x4

.field public static final VISIBLE_TO_PACKAGES_FIELD_NUMBER:I = 0x2

.field public static final VISIBLE_TO_PERMISSIONS_FIELD_NUMBER:I = 0x3


# instance fields
.field private bitField0_:I

.field private notPlatformSurfaceable_:Z

.field private publiclyVisibleTargetPackage_:Lcom/android/server/appsearch/appsearch/proto/PackageIdentifierProto;

.field private visibleToPackages_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field

.field private visibleToPermissions_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;"
        }
    .end annotation
.end field


# direct methods
.method public static -$$Nest$maddVisibleToPackages(Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;Lcom/android/server/appsearch/appsearch/proto/PackageIdentifierProto;)V
    .registers 4

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->visibleToPackages_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 5
    .line 6
    move-object v1, v0

    .line 7
    check-cast v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;

    .line 8
    .line 9
    iget-boolean v1, v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->isMutable:Z

    .line 10
    .line 11
    if-nez v1, :cond_13

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    invoke-static {v0, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;I)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    iput-object v0, p0, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->visibleToPackages_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 19
    .line 20
    :cond_13
    iget-object p0, p0, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->visibleToPackages_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 21
    .line 22
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public static -$$Nest$maddVisibleToPermissions(Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;Lcom/android/server/appsearch/appsearch/proto/VisibleToPermissionProto;)V
    .registers 4

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->visibleToPermissions_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 5
    .line 6
    move-object v1, v0

    .line 7
    check-cast v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;

    .line 8
    .line 9
    iget-boolean v1, v1, Lcom/android/server/appsearch/protobuf/AbstractProtobufList;->isMutable:Z

    .line 10
    .line 11
    if-nez v1, :cond_13

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    invoke-static {v0, v1}, Lcom/android/server/appsearch/AppSearchManagerService$Stub$$ExternalSyntheticOutline0;->m(Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;I)Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    iput-object v0, p0, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->visibleToPermissions_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 19
    .line 20
    :cond_13
    iget-object p0, p0, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->visibleToPermissions_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 21
    .line 22
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public static -$$Nest$msetPubliclyVisibleTargetPackage(Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;Lcom/android/server/appsearch/appsearch/proto/PackageIdentifierProto;)V
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->publiclyVisibleTargetPackage_:Lcom/android/server/appsearch/appsearch/proto/PackageIdentifierProto;

    .line 5
    .line 6
    iget p1, p0, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->bitField0_:I

    .line 7
    .line 8
    or-int/lit8 p1, p1, 0x2

    .line 9
    .line 10
    iput p1, p0, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->bitField0_:I

    .line 11
    .line 12
    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 1
    new-instance v0, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;

    .line 7
    .line 8
    const-class v1, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;

    .line 9
    .line 10
    invoke-static {v1, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->registerDefaultInstance(Ljava/lang/Class;Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;-><init>()V

    .line 2
    .line 3
    .line 4
    sget-object v0, Lcom/android/server/appsearch/protobuf/ProtobufArrayList;->EMPTY_LIST:Lcom/android/server/appsearch/protobuf/ProtobufArrayList;

    .line 5
    .line 6
    iput-object v0, p0, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->visibleToPackages_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 7
    .line 8
    iput-object v0, p0, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->visibleToPermissions_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 9
    .line 10
    return-void
.end method

.method public static getDefaultInstance()Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;

    .line 2
    .line 3
    return-object v0
.end method

.method public static newBuilder()Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto$Builder;
    .registers 1

    .line 1
    sget-object v0, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->createBuilder()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto$Builder;

    .line 8
    .line 9
    return-object v0
.end method


# virtual methods
.method public final dynamicMethod(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;
    .registers 9

    .line 1
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-eqz p0, :cond_60

    .line 6
    .line 7
    const/4 p1, 0x2

    .line 8
    if-eq p0, p1, :cond_45

    .line 9
    .line 10
    const/4 p1, 0x3

    .line 11
    if-eq p0, p1, :cond_3f

    .line 12
    .line 13
    const/4 p1, 0x4

    .line 14
    if-eq p0, p1, :cond_37

    .line 15
    .line 16
    const/4 p1, 0x5

    .line 17
    if-eq p0, p1, :cond_34

    .line 18
    .line 19
    const/4 p1, 0x6

    .line 20
    if-ne p0, p1, :cond_32

    .line 21
    .line 22
    sget-object p0, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 23
    .line 24
    if-nez p0, :cond_31

    .line 25
    .line 26
    const-class p1, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;

    .line 27
    .line 28
    monitor-enter p1

    .line 29
    :try_start_1c
    sget-object p0, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 30
    .line 31
    if-nez p0, :cond_2d

    .line 32
    .line 33
    new-instance p0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;

    .line 34
    .line 35
    sget-object v0, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;

    .line 36
    .line 37
    invoke-direct {p0, v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$DefaultInstanceBasedParser;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 38
    .line 39
    .line 40
    sput-object p0, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->PARSER:Lcom/android/server/appsearch/protobuf/Parser;

    .line 41
    .line 42
    goto :goto_2d

    .line 43
    :catchall_2a
    move-exception v0

    .line 44
    move-object p0, v0

    .line 45
    goto :goto_2f

    .line 46
    :cond_2d
    :goto_2d
    monitor-exit p1

    .line 47
    return-object p0

    .line 48
    :goto_2f
    monitor-exit p1
    :try_end_30
    .catchall {:try_start_1c .. :try_end_30} :catchall_2a

    .line 49
    throw p0

    .line 50
    :cond_31
    return-object p0

    .line 51
    :cond_32
    const/4 p0, 0x0

    .line 52
    throw p0

    .line 53
    :cond_34
    sget-object p0, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;

    .line 54
    .line 55
    return-object p0

    .line 56
    :cond_37
    new-instance p0, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto$Builder;

    .line 57
    .line 58
    sget-object p1, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;

    .line 59
    .line 60
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;-><init>(Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;)V

    .line 61
    .line 62
    .line 63
    return-object p0

    .line 64
    :cond_3f
    new-instance p0, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;

    .line 65
    .line 66
    invoke-direct {p0}, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;-><init>()V

    .line 67
    .line 68
    .line 69
    return-object p0

    .line 70
    :cond_45
    const-string v0, "bitField0_"

    .line 71
    .line 72
    const-string v1, "notPlatformSurfaceable_"

    .line 73
    .line 74
    const-string v2, "visibleToPackages_"

    .line 75
    .line 76
    const-class v3, Lcom/android/server/appsearch/appsearch/proto/PackageIdentifierProto;

    .line 77
    .line 78
    const-string v4, "visibleToPermissions_"

    .line 79
    .line 80
    const-class v5, Lcom/android/server/appsearch/appsearch/proto/VisibleToPermissionProto;

    .line 81
    .line 82
    const-string v6, "publiclyVisibleTargetPackage_"

    .line 83
    .line 84
    filled-new-array/range {v0 .. v6}, [Ljava/lang/Object;

    .line 85
    .line 86
    .line 87
    move-result-object p0

    .line 88
    const-string p1, "\u0001\u0004\u0000\u0001\u0001\u0004\u0004\u0000\u0002\u0000\u0001\u1007\u0000\u0002\u001b\u0003\u001b\u0004\u1009\u0001"

    .line 89
    .line 90
    sget-object v0, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->DEFAULT_INSTANCE:Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;

    .line 91
    .line 92
    invoke-static {v0, p1, p0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;->newMessageInfo(Lcom/android/server/appsearch/protobuf/MessageLite;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/server/appsearch/protobuf/RawMessageInfo;

    .line 93
    .line 94
    .line 95
    move-result-object p0

    .line 96
    return-object p0

    .line 97
    :cond_60
    const/4 p0, 0x1

    .line 98
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 99
    .line 100
    .line 101
    move-result-object p0

    .line 102
    return-object p0
.end method

.method public final getPubliclyVisibleTargetPackage()Lcom/android/server/appsearch/appsearch/proto/PackageIdentifierProto;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->publiclyVisibleTargetPackage_:Lcom/android/server/appsearch/appsearch/proto/PackageIdentifierProto;

    .line 2
    .line 3
    if-nez p0, :cond_8

    .line 4
    .line 5
    invoke-static {}, Lcom/android/server/appsearch/appsearch/proto/PackageIdentifierProto;->getDefaultInstance()Lcom/android/server/appsearch/appsearch/proto/PackageIdentifierProto;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_8
    return-object p0
.end method

.method public final getVisibleToPackages(I)Lcom/android/server/appsearch/appsearch/proto/PackageIdentifierProto;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->visibleToPackages_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lcom/android/server/appsearch/appsearch/proto/PackageIdentifierProto;

    .line 8
    .line 9
    return-object p0
.end method

.method public final getVisibleToPackagesList()Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->visibleToPackages_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public final getVisibleToPermissionsList()Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->visibleToPermissions_:Lcom/android/server/appsearch/protobuf/Internal$ProtobufList;

    .line 2
    .line 3
    return-object p0
.end method

.method public final hasPubliclyVisibleTargetPackage()Z
    .registers 1

    .line 1
    iget p0, p0, Lcom/android/server/appsearch/appsearch/proto/VisibilityConfigProto;->bitField0_:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x2

    .line 4
    .line 5
    if-eqz p0, :cond_8

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_8
    const/4 p0, 0x0

    .line 10
    return p0
.end method
