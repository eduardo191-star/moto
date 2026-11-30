.class public interface abstract Landroid/app/appsearch/ast/FunctionNode;
.super Ljava/lang/Object;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"

# interfaces
.implements Landroid/app/appsearch/ast/Node;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/app/appsearch/ast/FunctionNode$FunctionName;
    }
.end annotation


# static fields
.field public static final blacklist FUNCTION_NAME_GET_SEARCH_STRING_PARAMETER:Ljava/lang/String; = "getSearchStringParameter"

.field public static final blacklist FUNCTION_NAME_HAS_PROPERTY:Ljava/lang/String; = "hasProperty"

.field public static final blacklist FUNCTION_NAME_PROPERTY_DEFINED:Ljava/lang/String; = "propertyDefined"

.field public static final blacklist FUNCTION_NAME_SEARCH:Ljava/lang/String; = "search"

.field public static final blacklist FUNCTION_NAME_SEMANTIC_SEARCH:Ljava/lang/String; = "semanticSearch"


# virtual methods
.method public abstract blacklist getFunctionName()Ljava/lang/String;
.end method
