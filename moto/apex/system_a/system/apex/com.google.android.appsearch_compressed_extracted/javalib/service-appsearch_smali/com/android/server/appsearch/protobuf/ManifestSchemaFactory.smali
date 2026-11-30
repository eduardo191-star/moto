.class public final Lcom/android/server/appsearch/protobuf/ManifestSchemaFactory;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static final EMPTY_FACTORY:Lcom/android/server/appsearch/protobuf/ManifestSchemaFactory$1;


# instance fields
.field public messageInfoFactory:Lcom/android/server/appsearch/protobuf/ManifestSchemaFactory$CompositeMessageInfoFactory;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    new-instance v0, Lcom/android/server/appsearch/protobuf/ManifestSchemaFactory$1;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/android/server/appsearch/protobuf/ManifestSchemaFactory;->EMPTY_FACTORY:Lcom/android/server/appsearch/protobuf/ManifestSchemaFactory$1;

    .line 7
    .line 8
    return-void
.end method
