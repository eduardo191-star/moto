.class public interface abstract annotation Lcom/android/safetycenter/UserProfileGroup$ProfileType;
.super Ljava/lang/Object;
.source "UserProfileGroup.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/safetycenter/UserProfileGroup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "ProfileType"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final ALL_PROFILE_TYPES:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/4 v0, 0x1

    const/4 v1, 0x2

    const/4 v2, 0x0

    .line 69
    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/android/safetycenter/UserProfileGroup$ProfileType;->ALL_PROFILE_TYPES:[I

    return-void
.end method
