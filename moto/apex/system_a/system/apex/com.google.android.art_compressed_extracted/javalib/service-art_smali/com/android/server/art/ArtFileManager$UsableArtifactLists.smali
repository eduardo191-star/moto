.class public final Lcom/android/server/art/ArtFileManager$UsableArtifactLists;
.super Ljava/lang/Record;
.source "ArtFileManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/ArtFileManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "UsableArtifactLists"
.end annotation

.annotation system Ldalvik/annotation/Record;
    componentAnnotationVisibilities = {
        {},
        {},
        {},
        {}
    }
    componentAnnotations = {
        {},
        {},
        {},
        {}
    }
    componentNames = {
        "artifacts",
        "vdexFiles",
        "sdmFiles",
        "runtimeArtifacts"
    }
    componentSignatures = {
        .subannotation Ldalvik/annotation/Signature;
            value = {
                "Ljava/util/List<",
                "Lcom/android/server/art/ArtifactsPath;",
                ">;"
            }
        .end subannotation,
        .subannotation Ldalvik/annotation/Signature;
            value = {
                "Ljava/util/List<",
                "Lcom/android/server/art/VdexPath;",
                ">;"
            }
        .end subannotation,
        .subannotation Ldalvik/annotation/Signature;
            value = {
                "Ljava/util/List<",
                "Lcom/android/server/art/SecureDexMetadataWithCompanionPaths;",
                ">;"
            }
        .end subannotation,
        .subannotation Ldalvik/annotation/Signature;
            value = {
                "Ljava/util/List<",
                "Lcom/android/server/art/RuntimeArtifactsPath;",
                ">;"
            }
        .end subannotation
    }
    componentTypes = {
        Ljava/util/List;,
        Ljava/util/List;,
        Ljava/util/List;,
        Ljava/util/List;
    }
.end annotation


# instance fields
.field private final artifacts:Ljava/util/List;

.field private final runtimeArtifacts:Ljava/util/List;

.field private final sdmFiles:Ljava/util/List;

.field private final vdexFiles:Ljava/util/List;


# direct methods
.method public constructor <init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
    .registers 5

    .line 264
    invoke-direct {p0}, Ljava/lang/Record;-><init>()V

    iput-object p1, p0, Lcom/android/server/art/ArtFileManager$UsableArtifactLists;->artifacts:Ljava/util/List;

    iput-object p2, p0, Lcom/android/server/art/ArtFileManager$UsableArtifactLists;->vdexFiles:Ljava/util/List;

    iput-object p3, p0, Lcom/android/server/art/ArtFileManager$UsableArtifactLists;->sdmFiles:Ljava/util/List;

    iput-object p4, p0, Lcom/android/server/art/ArtFileManager$UsableArtifactLists;->runtimeArtifacts:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public artifacts()Ljava/util/List;
    .registers 1

    .line 264
    iget-object p0, p0, Lcom/android/server/art/ArtFileManager$UsableArtifactLists;->artifacts:Ljava/util/List;

    return-object p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    .line 264
    invoke-custom {p0, p1}, call_site_3("equals", (Lcom/android/server/art/ArtFileManager$UsableArtifactLists;Ljava/lang/Object;)Z, Lcom/android/server/art/ArtFileManager$UsableArtifactLists;, "artifacts;vdexFiles;sdmFiles;runtimeArtifacts", instance-get@Lcom/android/server/art/ArtFileManager$UsableArtifactLists;->artifacts:Ljava/util/List;, instance-get@Lcom/android/server/art/ArtFileManager$UsableArtifactLists;->vdexFiles:Ljava/util/List;, instance-get@Lcom/android/server/art/ArtFileManager$UsableArtifactLists;->sdmFiles:Ljava/util/List;, instance-get@Lcom/android/server/art/ArtFileManager$UsableArtifactLists;->runtimeArtifacts:Ljava/util/List;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result p0

    return p0
.end method

.method public final hashCode()I
    .registers 1

    .line 264
    invoke-custom {p0}, call_site_4("hashCode", (Lcom/android/server/art/ArtFileManager$UsableArtifactLists;)I, Lcom/android/server/art/ArtFileManager$UsableArtifactLists;, "artifacts;vdexFiles;sdmFiles;runtimeArtifacts", instance-get@Lcom/android/server/art/ArtFileManager$UsableArtifactLists;->artifacts:Ljava/util/List;, instance-get@Lcom/android/server/art/ArtFileManager$UsableArtifactLists;->vdexFiles:Ljava/util/List;, instance-get@Lcom/android/server/art/ArtFileManager$UsableArtifactLists;->sdmFiles:Ljava/util/List;, instance-get@Lcom/android/server/art/ArtFileManager$UsableArtifactLists;->runtimeArtifacts:Ljava/util/List;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result p0

    return p0
.end method

.method public runtimeArtifacts()Ljava/util/List;
    .registers 1

    .line 264
    iget-object p0, p0, Lcom/android/server/art/ArtFileManager$UsableArtifactLists;->runtimeArtifacts:Ljava/util/List;

    return-object p0
.end method

.method public sdmFiles()Ljava/util/List;
    .registers 1

    .line 264
    iget-object p0, p0, Lcom/android/server/art/ArtFileManager$UsableArtifactLists;->sdmFiles:Ljava/util/List;

    return-object p0
.end method

.method public final toString()Ljava/lang/String;
    .registers 1

    .line 264
    invoke-custom {p0}, call_site_5("toString", (Lcom/android/server/art/ArtFileManager$UsableArtifactLists;)Ljava/lang/String;, Lcom/android/server/art/ArtFileManager$UsableArtifactLists;, "artifacts;vdexFiles;sdmFiles;runtimeArtifacts", instance-get@Lcom/android/server/art/ArtFileManager$UsableArtifactLists;->artifacts:Ljava/util/List;, instance-get@Lcom/android/server/art/ArtFileManager$UsableArtifactLists;->vdexFiles:Ljava/util/List;, instance-get@Lcom/android/server/art/ArtFileManager$UsableArtifactLists;->sdmFiles:Ljava/util/List;, instance-get@Lcom/android/server/art/ArtFileManager$UsableArtifactLists;->runtimeArtifacts:Ljava/util/List;)@Ljava/lang/runtime/ObjectMethods;->bootstrap(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/invoke/TypeDescriptor;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/invoke/MethodHandle;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public vdexFiles()Ljava/util/List;
    .registers 1

    .line 264
    iget-object p0, p0, Lcom/android/server/art/ArtFileManager$UsableArtifactLists;->vdexFiles:Ljava/util/List;

    return-object p0
.end method
