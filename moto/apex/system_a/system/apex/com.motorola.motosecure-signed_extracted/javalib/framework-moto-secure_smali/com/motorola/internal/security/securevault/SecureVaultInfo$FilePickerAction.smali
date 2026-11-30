.class public interface abstract annotation Lcom/motorola/internal/security/securevault/SecureVaultInfo$FilePickerAction;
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
    name = "FilePickerAction"
.end annotation

.annotation runtime Ljava/lang/annotation/Retention;
    value = .enum Ljava/lang/annotation/RetentionPolicy;->SOURCE:Ljava/lang/annotation/RetentionPolicy;
.end annotation


# static fields
.field public static final whitelist DO_NOTHING:I = 0x0

.field public static final whitelist EXCLUDE_VAULT_PROFILE:I = 0x1

.field public static final whitelist ONLY_VAULT_PROFILE:I = 0x2
