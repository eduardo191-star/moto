.class public interface abstract annotation Lcom/motorola/internal/security/securevault/SecureVaultInfo$SecureVaultProviderFields;
.super Ljava/lang/Object;
.source "SecureVaultInfo.java"

# interfaces
.implements Ljava/lang/annotation/Annotation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/internal/security/securevault/SecureVaultInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2609
    name = "SecureVaultProviderFields"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final whitelist FIELD_CAN_MOVE_PACKAGE:Ljava/lang/String; = "field_can_move_package"

.field public static final whitelist FIELD_PACKAGE_TO_MOVE:Ljava/lang/String; = "field_package_to_move"

.field public static final whitelist FIELD_PACKAGE_USER:Ljava/lang/String; = "field_package_user"
