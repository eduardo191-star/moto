.class public final synthetic Lcom/motorola/server/enterprise/resetter/reflector/FeaturesAnnotationReflector$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    check-cast p1, Ljava/lang/reflect/Field;

    invoke-static {p1}, Lcom/motorola/server/enterprise/resetter/reflector/FeaturesAnnotationReflector;->$r8$lambda$ikyDpmOKXiMwh9dx7ljGRQbKoS0(Ljava/lang/reflect/Field;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
