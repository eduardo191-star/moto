.class public final Landroid/health/connect/MatchmakingRequest$Builder;
.super Ljava/lang/Object;
.source "MatchmakingRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/health/connect/MatchmakingRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mCallingPackageName:Ljava/lang/String;

.field private final blacklist mRecordTypes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/datatypes/Record;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor whitelist <init>()V
    .registers 2

    .line 159
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 160
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Landroid/health/connect/MatchmakingRequest$Builder;->mRecordTypes:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public whitelist addRecordType(Ljava/lang/Class;)Landroid/health/connect/MatchmakingRequest$Builder;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/datatypes/Record;",
            ">;)",
            "Landroid/health/connect/MatchmakingRequest$Builder;"
        }
    .end annotation

    .line 171
    .local p1, "recordType":Ljava/lang/Class;, "Ljava/lang/Class<+Landroid/health/connect/datatypes/Record;>;"
    iget-object v0, p0, Landroid/health/connect/MatchmakingRequest$Builder;->mRecordTypes:Ljava/util/Set;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Class;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 172
    return-object p0
.end method

.method public whitelist addRecordTypes(Ljava/util/Set;)Landroid/health/connect/MatchmakingRequest$Builder;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/datatypes/Record;",
            ">;>;)",
            "Landroid/health/connect/MatchmakingRequest$Builder;"
        }
    .end annotation

    .line 183
    .local p1, "recordTypes":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Class<+Landroid/health/connect/datatypes/Record;>;>;"
    iget-object v0, p0, Landroid/health/connect/MatchmakingRequest$Builder;->mRecordTypes:Ljava/util/Set;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 184
    return-object p0
.end method

.method public whitelist build()Landroid/health/connect/MatchmakingRequest;
    .registers 5

    .line 212
    new-instance v0, Landroid/health/connect/MatchmakingRequest;

    iget-object v1, p0, Landroid/health/connect/MatchmakingRequest$Builder;->mRecordTypes:Ljava/util/Set;

    iget-object v2, p0, Landroid/health/connect/MatchmakingRequest$Builder;->mCallingPackageName:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Landroid/health/connect/MatchmakingRequest;-><init>(Ljava/util/Set;Ljava/lang/String;Landroid/health/connect/MatchmakingRequest-IA;)V

    return-object v0
.end method

.method public blacklist setCallingPackageName(Ljava/lang/String;)Landroid/health/connect/MatchmakingRequest$Builder;
    .registers 3
    .param p1, "callingPackageName"    # Ljava/lang/String;

    .line 197
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Landroid/health/connect/MatchmakingRequest$Builder;->mCallingPackageName:Ljava/lang/String;

    .line 198
    return-object p0
.end method
