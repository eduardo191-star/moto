.class public final Lcom/android/server/art/ArtFileManager$ProfileLists;
.super Ljava/lang/Record;
.source "ArtFileManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/ArtFileManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ProfileLists"
.end annotation

.annotation system Ldalvik/annotation/Record;
    componentAnnotationVisibilities = {
        {},
        {}
    }
    componentAnnotations = {
        {},
        {}
    }
    componentNames = {
        "refProfiles",
        "curProfiles"
    }
    componentSignatures = {
        .subannotation Ldalvik/annotation/Signature;
            value = {
                "Ljava/util/List<",
                "Lcom/android/server/art/ProfilePath;",
                ">;"
            }
        .end subannotation,
        .subannotation Ldalvik/annotation/Signature;
            value = {
                "Ljava/util/List<",
                "Lcom/android/server/art/ProfilePath;",
                ">;"
            }
        .end subannotation
    }
    componentTypes = {
        Ljava/util/List;,
        Ljava/util/List;
    }
.end annotation


# instance fields
.field private final curProfiles:Ljava/util/List;

.field private final refProfiles:Ljava/util/List;


# direct methods
.method public constructor <init>(Ljava/util/List;Ljava/util/List;)V
    .registers 3

    .line 269
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/ArtFileManager$ProfileLists;->refProfiles:Ljava/util/List;

    iput-object p2, p0, Lcom/android/server/art/ArtFileManager$ProfileLists;->curProfiles:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public allProfiles()Ljava/util/List;
    .registers 3

    .line 272
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 273
    invoke-virtual {p0}, Lcom/android/server/art/ArtFileManager$ProfileLists;->refProfiles()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 274
    invoke-virtual {p0}, Lcom/android/server/art/ArtFileManager$ProfileLists;->curProfiles()Ljava/util/List;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object v0
.end method

.method public curProfiles()Ljava/util/List;
    .registers 1

    .line 269
    iget-object p0, p0, Lcom/android/server/art/ArtFileManager$ProfileLists;->curProfiles:Ljava/util/List;

    return-object p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    .line 269
    invoke-custom {p0, p1}, call_site_0("equals", (Lcom/android/server/art/ArtFileManager$ProfileLists;Ljava/lang/Object;)Z, Lcom/android/server/art/ArtFileManager$ProfileLists;, "refProfiles;curProfiles", instance-get@Lcom/android/server/art/ArtFileManager$ProfileLists;->refProfiles:Ljava/util/List;, instance-get@Lcom/android/server/art/ArtFileManager$ProfileLists;->curProfiles:Ljava/util/List;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result p0

    return p0
.end method

.method public final hashCode()I
    .registers 1

    .line 269
    invoke-custom {p0}, call_site_1("hashCode", (Lcom/android/server/art/ArtFileManager$ProfileLists;)I, Lcom/android/server/art/ArtFileManager$ProfileLists;, "refProfiles;curProfiles", instance-get@Lcom/android/server/art/ArtFileManager$ProfileLists;->refProfiles:Ljava/util/List;, instance-get@Lcom/android/server/art/ArtFileManager$ProfileLists;->curProfiles:Ljava/util/List;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result p0

    return p0
.end method

.method public refProfiles()Ljava/util/List;
    .registers 1

    .line 269
    iget-object p0, p0, Lcom/android/server/art/ArtFileManager$ProfileLists;->refProfiles:Ljava/util/List;

    return-object p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 1

    .line 269
    invoke-custom {p0}, call_site_2("toString", (Lcom/android/server/art/ArtFileManager$ProfileLists;)Ljava/lang/String;, Lcom/android/server/art/ArtFileManager$ProfileLists;, "refProfiles;curProfiles", instance-get@Lcom/android/server/art/ArtFileManager$ProfileLists;->refProfiles:Ljava/util/List;, instance-get@Lcom/android/server/art/ArtFileManager$ProfileLists;->curProfiles:Ljava/util/List;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
