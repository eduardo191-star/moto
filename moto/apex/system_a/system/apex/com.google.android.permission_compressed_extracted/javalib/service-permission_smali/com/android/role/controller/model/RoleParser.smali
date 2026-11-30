.class public Lcom/android/role/controller/model/RoleParser;
.super Ljava/lang/Object;
.source "RoleParser.java"


# static fields
.field private static final BEHAVIOR_PACKAGE_NAME:Ljava/lang/String;

.field private static final LOG_TAG:Ljava/lang/String; = "RoleParser"

.field private static final sFeatureFlagFallback:Ljava/util/function/Supplier;

.field public static volatile sGetRolesXml:Ljava/util/function/Function;

.field private static final sModeNameToMode:Landroid/util/ArrayMap;

.field private static final sPrimitiveToWrapperClass:Landroid/util/ArrayMap;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mThrowOnError:Z


# direct methods
.method public static synthetic $r8$lambda$EhICYg8f2V33K7edCVWlJeXk-YQ(Ljava/util/function/Supplier;Ljava/util/function/Supplier;)Ljava/lang/Boolean;
    .registers 2

    .line 1284
    invoke-interface {p0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_1a

    invoke-interface {p1}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_1a

    const/4 p0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 p0, 0x0

    :goto_1b
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$OMgjyV8WpcDYBdwOVcIMnggU7Pw()Ljava/lang/Boolean;
    .registers 1

    .line 146
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$mthrowOrLogMessage(Lcom/android/role/controller/model/RoleParser;Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 125
    const-class v0, Lcom/android/role/controller/behavior/BrowserRoleBehavior;

    invoke-virtual {v0}, Ljava/lang/Class;->getPackage()Ljava/lang/Package;

    move-result-object v0

    .line 126
    invoke-virtual {v0}, Ljava/lang/Package;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/role/controller/model/RoleParser;->BEHAVIOR_PACKAGE_NAME:Ljava/lang/String;

    .line 133
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    sput-object v0, Lcom/android/role/controller/model/RoleParser;->sModeNameToMode:Landroid/util/ArrayMap;

    const/4 v1, 0x0

    .line 135
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "allowed"

    invoke-virtual {v0, v2, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x1

    .line 136
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "ignored"

    invoke-virtual {v0, v2, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x2

    .line 137
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "errored"

    invoke-virtual {v0, v2, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x3

    .line 138
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "default"

    invoke-virtual {v0, v2, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x4

    .line 139
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "foreground"

    invoke-virtual {v0, v2, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    new-instance v0, Lcom/android/role/controller/model/RoleParser$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/android/role/controller/model/RoleParser$$ExternalSyntheticLambda1;-><init>()V

    sput-object v0, Lcom/android/role/controller/model/RoleParser;->sFeatureFlagFallback:Ljava/util/function/Supplier;

    .line 148
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    sput-object v0, Lcom/android/role/controller/model/RoleParser;->sPrimitiveToWrapperClass:Landroid/util/ArrayMap;

    .line 150
    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-class v2, Ljava/lang/Boolean;

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 151
    sget-object v1, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    const-class v2, Ljava/lang/Byte;

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 152
    sget-object v1, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    const-class v2, Ljava/lang/Character;

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 153
    sget-object v1, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    const-class v2, Ljava/lang/Short;

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 154
    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-class v2, Ljava/lang/Integer;

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 155
    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-class v2, Ljava/lang/Long;

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 156
    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const-class v2, Ljava/lang/Float;

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 157
    sget-object v1, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    const-class v2, Ljava/lang/Double;

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 158
    sget-object v1, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const-class v2, Ljava/lang/Void;

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    .line 167
    invoke-direct {p0, p1, v0}, Lcom/android/role/controller/model/RoleParser;-><init>(Landroid/content/Context;Z)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Z)V
    .registers 3

    .line 171
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 172
    iput-object p1, p0, Lcom/android/role/controller/model/RoleParser;->mContext:Landroid/content/Context;

    .line 173
    iput-boolean p2, p0, Lcom/android/role/controller/model/RoleParser;->mThrowOnError:Z

    return-void
.end method

.method private applyJarjarTransform(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 1254
    const-string v0, ".Flags"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 1255
    iget-object p0, p0, Lcom/android/role/controller/model/RoleParser;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "android"

    invoke-static {p0, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_19

    .line 1256
    const-string p0, "com.android.permission.jarjar."

    goto :goto_1b

    :cond_19
    const-string p0, "com.android.permissioncontroller.jarjar."

    .line 1257
    :goto_1b
    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_20
    return-object p1
.end method

.method private getAttributeBooleanValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;Z)Z
    .registers 4

    const/4 p0, 0x0

    .line 1142
    invoke-interface {p1, p0, p2, p3}, Landroid/content/res/XmlResourceParser;->getAttributeBooleanValue(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private getAttributeIntValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;I)I
    .registers 4

    const/4 p0, 0x0

    .line 1157
    invoke-interface {p1, p0, p2, p3}, Landroid/content/res/XmlResourceParser;->getAttributeIntValue(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method private getAttributeMethodValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;Ljava/lang/Class;Ljava/util/function/Supplier;Ljava/lang/String;)Ljava/util/function/Supplier;
    .registers 16

    const/4 v0, 0x0

    .line 1179
    invoke-interface {p1, v0, p2}, Landroid/content/res/XmlResourceParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_8

    return-object v0

    .line 1183
    :cond_8
    const-string p1, "!"

    invoke-virtual {v9, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    const/4 p1, 0x1

    if-eqz v4, :cond_17

    .line 1184
    invoke-virtual {v9, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    move-object v5, v1

    goto :goto_18

    :cond_17
    move-object v5, v9

    .line 1185
    :goto_18
    const-string v1, ">"

    const-string v2, "\" on <"

    const-string v3, "\" for \""

    if-eqz v4, :cond_4c

    invoke-direct {p0, p3}, Lcom/android/role/controller/model/RoleParser;->primitiveToWrapperClass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v6

    const-class v7, Ljava/lang/Boolean;

    invoke-static {v6, v7}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4c

    .line 1186
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Unexpected negation on method \""

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;)V

    :cond_4c
    const/16 v6, 0x2e

    .line 1189
    invoke-virtual {v5, v6}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v6

    const/4 v7, -0x1

    if-ne v6, v7, :cond_76

    .line 1191
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Invalid method \""

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;)V

    return-object p4

    :cond_76
    const/4 v7, 0x0

    .line 1195
    invoke-virtual {v5, v7, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-direct {p0, v8}, Lcom/android/role/controller/model/RoleParser;->applyJarjarTransform(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    add-int/2addr v6, p1

    .line 1196
    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    .line 1199
    :try_start_84
    invoke-static {v8}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v8

    .line 1200
    new-array v7, v7, [Ljava/lang/Class;

    invoke-virtual {v8, v6, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0
    :try_end_8e
    .catch Ljava/lang/Exception; {:try_start_84 .. :try_end_8e} :catch_130

    .line 1206
    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v6

    and-int/lit8 v7, v6, 0x1

    if-eq v7, p1, :cond_b7

    .line 1208
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Non-public method \""

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;)V

    return-object p4

    :cond_b7
    const/16 p1, 0x8

    and-int/2addr v6, p1

    if-eq v6, p1, :cond_dd

    .line 1213
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Non-static method \""

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;)V

    return-object p4

    .line 1217
    :cond_dd
    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object p1

    .line 1218
    invoke-direct {p0, p3}, Lcom/android/role/controller/model/RoleParser;->primitiveToWrapperClass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v1

    .line 1219
    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->primitiveToWrapperClass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v6

    .line 1218
    invoke-virtual {v1, v6}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-nez v1, :cond_125

    .line 1220
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected return type for method \""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ">, expected:"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1221
    invoke-virtual {p3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ", found: "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1222
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1220
    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;)V

    return-object p4

    .line 1225
    :cond_125
    new-instance v1, Lcom/android/role/controller/model/RoleParser$1;

    move-object v2, p0

    move-object v6, p2

    move-object v8, p4

    move-object v7, p5

    move-object v3, v0

    invoke-direct/range {v1 .. v9}, Lcom/android/role/controller/model/RoleParser$1;-><init>(Lcom/android/role/controller/model/RoleParser;Ljava/lang/reflect/Method;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/function/Supplier;Ljava/lang/String;)V

    return-object v1

    :catch_130
    move-exception v0

    move-object v6, p2

    move-object v8, p4

    move-object v7, p5

    move-object p1, v0

    .line 1202
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Cannot find method \""

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2, p1}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v8
.end method

.method private getAttributeResourceValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;I)I
    .registers 4

    const/4 p0, 0x0

    .line 1162
    invoke-interface {p1, p0, p2, p3}, Landroid/content/res/XmlResourceParser;->getAttributeResourceValue(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method private getAttributeValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const/4 p0, 0x0

    .line 1127
    invoke-interface {p1, p0, p2}, Landroid/content/res/XmlResourceParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getRolesXml()Landroid/content/res/XmlResourceParser;
    .registers 4

    .line 205
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_21

    invoke-static {}, Lcom/android/permission/jarjar/android/permission/flags/Flags;->systemServerRoleControllerEnabled()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 206
    iget-object p0, p0, Lcom/android/role/controller/model/RoleParser;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lcom/android/role/controller/util/ResourceUtils;->getPermissionControllerResources(Landroid/content/Context;)Landroid/content/res/Resources;

    move-result-object p0

    .line 207
    const-string v0, "xml"

    sget-object v1, Lcom/android/role/controller/util/ResourceUtils;->RESOURCE_PACKAGE_NAME_PERMISSION_CONTROLLER:Ljava/lang/String;

    const-string v2, "roles"

    invoke-virtual {p0, v2, v0, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 209
    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object p0

    return-object p0

    .line 211
    :cond_21
    sget-object v0, Lcom/android/role/controller/model/RoleParser;->sGetRolesXml:Ljava/util/function/Function;

    iget-object p0, p0, Lcom/android/role/controller/model/RoleParser;->mContext:Landroid/content/Context;

    invoke-interface {v0, p0}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/res/XmlResourceParser;

    return-object p0
.end method

.method private mergeFeatureFlags(Ljava/util/function/Supplier;Ljava/util/function/Supplier;)Ljava/util/function/Supplier;
    .registers 3

    if-nez p1, :cond_3

    return-object p2

    :cond_3
    if-nez p2, :cond_6

    return-object p1

    .line 1284
    :cond_6
    new-instance p0, Lcom/android/role/controller/model/RoleParser$$ExternalSyntheticLambda0;

    invoke-direct {p0, p1, p2}, Lcom/android/role/controller/model/RoleParser$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/Supplier;Ljava/util/function/Supplier;)V

    return-object p0
.end method

.method private parseAppOpPermissions(Landroid/content/res/XmlResourceParser;)Ljava/util/List;
    .registers 8

    .line 941
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 945
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    .line 946
    :cond_b
    :goto_b
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v3

    if-eq v3, v2, :cond_43

    .line 947
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v4

    if-ge v4, v1, :cond_1a

    const/4 v5, 0x3

    if-eq v3, v5, :cond_43

    :cond_1a
    if-gt v4, v1, :cond_b

    const/4 v4, 0x2

    if-eq v3, v4, :cond_20

    goto :goto_b

    .line 953
    :cond_20
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "app-op-permission"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3c

    .line 954
    invoke-direct {p0, p1, v4}, Lcom/android/role/controller/model/RoleParser;->parsePermission(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Lcom/android/role/controller/model/Permission;

    move-result-object v3

    if-nez v3, :cond_33

    goto :goto_b

    .line 958
    :cond_33
    const-string v4, "app op permission"

    invoke-direct {p0, v3, v0, v4}, Lcom/android/role/controller/model/RoleParser;->validateNoDuplicateElement(Ljava/lang/Object;Ljava/util/Collection;Ljava/lang/String;)V

    .line 959
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 961
    :cond_3c
    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->throwOrLogForUnknownTag(Landroid/content/res/XmlResourceParser;)V

    .line 962
    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    goto :goto_b

    :cond_43
    return-object v0
.end method

.method private parseAppOps(Landroid/content/res/XmlResourceParser;)Ljava/util/List;
    .registers 16

    .line 972
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 973
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 977
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v2

    const/4 v3, 0x1

    add-int/2addr v2, v3

    .line 978
    :cond_10
    :goto_10
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v4

    if-eq v4, v3, :cond_ba

    .line 979
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v5

    if-ge v5, v2, :cond_1f

    const/4 v6, 0x3

    if-eq v4, v6, :cond_ba

    :cond_1f
    if-gt v5, v2, :cond_10

    const/4 v5, 0x2

    if-eq v4, v5, :cond_25

    goto :goto_10

    .line 985
    :cond_25
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "app-op"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b1

    .line 986
    const-string v4, "name"

    invoke-direct {p0, p1, v4, v5}, Lcom/android/role/controller/model/RoleParser;->requireAttributeValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_3a

    goto :goto_10

    .line 990
    :cond_3a
    const-string v4, "app op"

    invoke-direct {p0, v7, v0, v4}, Lcom/android/role/controller/model/RoleParser;->validateNoDuplicateElement(Ljava/lang/Object;Ljava/util/Collection;Ljava/lang/String;)V

    .line 991
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 992
    sget-object v11, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v12, Lcom/android/role/controller/model/RoleParser;->sFeatureFlagFallback:Ljava/util/function/Supplier;

    const-string v13, "app-op"

    const-string v10, "featureFlag"

    move-object v8, p0

    move-object v9, p1

    invoke-direct/range {v8 .. v13}, Lcom/android/role/controller/model/RoleParser;->getAttributeMethodValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;Ljava/lang/Class;Ljava/util/function/Supplier;Ljava/lang/String;)Ljava/util/function/Supplier;

    move-result-object p0

    move-object p1, v8

    move-object v4, v9

    .line 994
    const-string v6, "maxTargetSdkVersion"

    const/high16 v8, -0x80000000

    invoke-direct {p1, v4, v6, v8}, Lcom/android/role/controller/model/RoleParser;->getAttributeIntValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;I)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    if-ne v6, v8, :cond_61

    const/4 v9, 0x0

    :cond_61
    if-eqz v9, :cond_7a

    .line 999
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-ge v6, v3, :cond_7a

    .line 1000
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v8, "Invalid value for \"maxTargetSdkVersion\": "

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p1, v6}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;)V

    .line 1003
    :cond_7a
    const-string v6, "minSdkVersion"

    invoke-direct {p1, v4, v6, v3}, Lcom/android/role/controller/model/RoleParser;->getAttributeIntValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;I)I

    move-result v10

    .line 1005
    const-string v6, "mode"

    invoke-direct {p1, v4, v6, v5}, Lcom/android/role/controller/model/RoleParser;->requireAttributeValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_8b

    :goto_88
    move-object p0, p1

    :goto_89
    move-object p1, v4

    goto :goto_10

    .line 1009
    :cond_8b
    sget-object v6, Lcom/android/role/controller/model/RoleParser;->sModeNameToMode:Landroid/util/ArrayMap;

    invoke-virtual {v6, v5}, Landroid/util/ArrayMap;->indexOfKey(Ljava/lang/Object;)I

    move-result v8

    if-gez v8, :cond_9d

    .line 1011
    const-string p0, "Unknown value for \"mode\" on <app-op>: "

    invoke-virtual {p0, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;)V

    goto :goto_88

    .line 1014
    :cond_9d
    invoke-virtual {v6, v8}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v11

    .line 1015
    new-instance v6, Lcom/android/role/controller/model/AppOp;

    move-object v8, p0

    invoke-direct/range {v6 .. v11}, Lcom/android/role/controller/model/AppOp;-><init>(Ljava/lang/String;Ljava/util/function/Supplier;Ljava/lang/Integer;II)V

    .line 1017
    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_88

    :cond_b1
    move-object v4, p1

    move-object p1, p0

    .line 1019
    invoke-direct {p1, v4}, Lcom/android/role/controller/model/RoleParser;->throwOrLogForUnknownTag(Landroid/content/res/XmlResourceParser;)V

    .line 1020
    invoke-direct {p1, v4}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    goto :goto_89

    :cond_ba
    return-object v1
.end method

.method private parseIntentFilterData(Landroid/content/res/XmlResourceParser;)Lcom/android/role/controller/model/IntentFilterData;
    .registers 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 788
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 795
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v3

    const/4 v4, 0x1

    add-int/2addr v3, v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v7, v5

    move-object v8, v7

    move-object v9, v8

    move v10, v6

    .line 796
    :cond_15
    :goto_15
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v11

    if-eq v11, v4, :cond_a9

    .line 797
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v12

    if-ge v12, v3, :cond_24

    const/4 v13, 0x3

    if-eq v11, v13, :cond_a9

    :cond_24
    if-gt v12, v3, :cond_15

    const/4 v12, 0x2

    if-eq v11, v12, :cond_2a

    goto :goto_15

    .line 803
    :cond_2a
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v11}, Ljava/lang/String;->hashCode()I

    move-result v13

    const-string v14, "action"

    const-string v15, "category"

    const/16 v16, -0x1

    sparse-switch v13, :sswitch_data_b8

    :goto_3e
    move/from16 v12, v16

    goto :goto_5b

    :sswitch_41
    invoke-virtual {v11, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_5b

    goto :goto_3e

    :sswitch_48
    const-string v12, "data"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_51

    goto :goto_3e

    :cond_51
    move v12, v4

    goto :goto_5b

    :sswitch_53
    invoke-virtual {v11, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_5a

    goto :goto_3e

    :cond_5a
    move v12, v6

    .line 837
    :cond_5b
    :goto_5b
    const-string v11, "name"

    packed-switch v12, :pswitch_data_c6

    invoke-direct/range {p0 .. p1}, Lcom/android/role/controller/model/RoleParser;->throwOrLogForUnknownTag(Landroid/content/res/XmlResourceParser;)V

    .line 838
    invoke-direct/range {p0 .. p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    goto :goto_15

    .line 813
    :pswitch_67
    invoke-direct {v0, v1, v11, v15}, Lcom/android/role/controller/model/RoleParser;->requireAttributeValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-nez v11, :cond_6e

    goto :goto_15

    .line 817
    :cond_6e
    invoke-direct {v0, v11}, Lcom/android/role/controller/model/RoleParser;->validateIntentFilterCategory(Ljava/lang/String;)V

    .line 818
    invoke-direct {v0, v11, v2, v15}, Lcom/android/role/controller/model/RoleParser;->validateNoDuplicateElement(Ljava/lang/Object;Ljava/util/Collection;Ljava/lang/String;)V

    .line 819
    invoke-interface {v2, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_15

    :pswitch_78
    if-nez v10, :cond_8d

    .line 830
    const-string v8, "scheme"

    invoke-direct {v0, v1, v8}, Lcom/android/role/controller/model/RoleParser;->getAttributeValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 831
    const-string v9, "mimeType"

    invoke-direct {v0, v1, v9}, Lcom/android/role/controller/model/RoleParser;->getAttributeValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_8b

    .line 833
    invoke-direct {v0, v9}, Lcom/android/role/controller/model/RoleParser;->validateIntentFilterDataType(Ljava/lang/String;)V

    :cond_8b
    move v10, v4

    goto :goto_15

    .line 826
    :cond_8d
    const-string v11, "Duplicate <data> in <intent-filter>"

    invoke-direct {v0, v11}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;)V

    .line 827
    invoke-direct/range {p0 .. p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    goto/16 :goto_15

    :pswitch_97
    if-eqz v7, :cond_a3

    .line 806
    const-string v11, "Duplicate <action> in <intent-filter>"

    invoke-direct {v0, v11}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;)V

    .line 807
    invoke-direct/range {p0 .. p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    goto/16 :goto_15

    .line 810
    :cond_a3
    invoke-direct {v0, v1, v11, v14}, Lcom/android/role/controller/model/RoleParser;->requireAttributeValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    goto/16 :goto_15

    :cond_a9
    if-nez v7, :cond_b1

    .line 843
    const-string v1, "Missing <action> in <intent-filter>"

    invoke-direct {v0, v1}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;)V

    return-object v5

    .line 846
    :cond_b1
    new-instance v0, Lcom/android/role/controller/model/IntentFilterData;

    invoke-direct {v0, v7, v2, v8, v9}, Lcom/android/role/controller/model/IntentFilterData;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    nop

    :sswitch_data_b8
    .sparse-switch
        -0x54d081ca -> :sswitch_53
        0x2eefaa -> :sswitch_48
        0x302bcfe -> :sswitch_41
    .end sparse-switch

    :pswitch_data_c6
    .packed-switch 0x0
        :pswitch_97
        :pswitch_78
        :pswitch_67
    .end packed-switch
.end method

.method private parsePermission(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Lcom/android/role/controller/model/Permission;
    .registers 9

    .line 349
    const-string v0, "name"

    invoke-direct {p0, p1, v0, p2}, Lcom/android/role/controller/model/RoleParser;->requireAttributeValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_d

    .line 351
    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    const/4 p0, 0x0

    return-object p0

    .line 355
    :cond_d
    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v4, Lcom/android/role/controller/model/RoleParser;->sFeatureFlagFallback:Ljava/util/function/Supplier;

    const-string v5, "permission"

    const-string v2, "featureFlag"

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/android/role/controller/model/RoleParser;->getAttributeMethodValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;Ljava/lang/Class;Ljava/util/function/Supplier;Ljava/lang/String;)Ljava/util/function/Supplier;

    move-result-object p0

    .line 358
    const-string p1, "minSdkVersion"

    const/4 v2, 0x1

    invoke-direct {v0, v1, p1, v2}, Lcom/android/role/controller/model/RoleParser;->getAttributeIntValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;I)I

    move-result p1

    .line 360
    const-string v2, "optionalMinSdkVersion"

    invoke-direct {v0, v1, v2, p1}, Lcom/android/role/controller/model/RoleParser;->getAttributeIntValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;I)I

    move-result v0

    .line 363
    new-instance v1, Lcom/android/role/controller/model/Permission;

    invoke-direct {v1, p2, p0, p1, v0}, Lcom/android/role/controller/model/Permission;-><init>(Ljava/lang/String;Ljava/util/function/Supplier;II)V

    return-object v1
.end method

.method private parsePermissionSet(Landroid/content/res/XmlResourceParser;)Lcom/android/role/controller/model/PermissionSet;
    .registers 14

    .line 297
    const-string v0, "name"

    const-string v1, "permission-set"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/role/controller/model/RoleParser;->requireAttributeValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_f

    .line 299
    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    const/4 p0, 0x0

    return-object p0

    .line 303
    :cond_f
    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v5, Lcom/android/role/controller/model/RoleParser;->sFeatureFlagFallback:Ljava/util/function/Supplier;

    const-string v6, "permission-set"

    const-string v3, "featureFlag"

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Lcom/android/role/controller/model/RoleParser;->getAttributeMethodValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;Ljava/lang/Class;Ljava/util/function/Supplier;Ljava/lang/String;)Ljava/util/function/Supplier;

    move-result-object p0

    .line 306
    const-string p1, "minSdkVersion"

    const/4 v3, 0x1

    invoke-direct {v1, v2, p1, v3}, Lcom/android/role/controller/model/RoleParser;->getAttributeIntValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;I)I

    move-result p1

    .line 308
    const-string v4, "optionalMinSdkVersion"

    invoke-direct {v1, v2, v4, p1}, Lcom/android/role/controller/model/RoleParser;->getAttributeIntValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;I)I

    move-result v4

    .line 311
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 315
    invoke-interface {v2}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v6

    add-int/2addr v6, v3

    .line 316
    :cond_34
    :goto_34
    invoke-interface {v2}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v7

    if-eq v7, v3, :cond_86

    .line 317
    invoke-interface {v2}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v8

    if-ge v8, v6, :cond_43

    const/4 v9, 0x3

    if-eq v7, v9, :cond_86

    :cond_43
    if-gt v8, v6, :cond_34

    const/4 v8, 0x2

    if-eq v7, v8, :cond_49

    goto :goto_34

    .line 323
    :cond_49
    invoke-interface {v2}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "permission"

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7f

    .line 324
    invoke-direct {v1, v2, v8}, Lcom/android/role/controller/model/RoleParser;->parsePermission(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Lcom/android/role/controller/model/Permission;

    move-result-object v7

    if-nez v7, :cond_5c

    goto :goto_34

    .line 329
    :cond_5c
    invoke-virtual {v7}, Lcom/android/role/controller/model/Permission;->getFeatureFlag()Ljava/util/function/Supplier;

    move-result-object v9

    invoke-direct {v1, v9, p0}, Lcom/android/role/controller/model/RoleParser;->mergeFeatureFlags(Ljava/util/function/Supplier;Ljava/util/function/Supplier;)Ljava/util/function/Supplier;

    move-result-object v9

    .line 330
    invoke-virtual {v7}, Lcom/android/role/controller/model/Permission;->getMinSdkVersion()I

    move-result v10

    invoke-static {v10, p1}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 331
    invoke-virtual {v7}, Lcom/android/role/controller/model/Permission;->getOptionalMinSdkVersion()I

    move-result v11

    invoke-static {v11, v4}, Ljava/lang/Math;->max(II)I

    move-result v11

    .line 333
    invoke-virtual {v7, v9, v10, v11}, Lcom/android/role/controller/model/Permission;->withFeatureFlagAndSdkVersions(Ljava/util/function/Supplier;II)Lcom/android/role/controller/model/Permission;

    move-result-object v7

    .line 335
    invoke-direct {v1, v7, v5, v8}, Lcom/android/role/controller/model/RoleParser;->validateNoDuplicateElement(Ljava/lang/Object;Ljava/util/Collection;Ljava/lang/String;)V

    .line 336
    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_34

    .line 338
    :cond_7f
    invoke-direct {v1, v2}, Lcom/android/role/controller/model/RoleParser;->throwOrLogForUnknownTag(Landroid/content/res/XmlResourceParser;)V

    .line 339
    invoke-direct {v1, v2}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    goto :goto_34

    .line 343
    :cond_86
    new-instance p0, Lcom/android/role/controller/model/PermissionSet;

    invoke-direct {p0, v0, v5}, Lcom/android/role/controller/model/PermissionSet;-><init>(Ljava/lang/String;Ljava/util/List;)V

    return-object p0
.end method

.method private parsePermissions(Landroid/content/res/XmlResourceParser;Landroid/util/ArrayMap;)Ljava/util/List;
    .registers 16

    .line 871
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 875
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    .line 876
    :cond_b
    :goto_b
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v3

    if-eq v3, v2, :cond_bb

    .line 877
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v4

    if-ge v4, v1, :cond_1a

    const/4 v5, 0x3

    if-eq v3, v5, :cond_bb

    :cond_1a
    if-gt v4, v1, :cond_b

    const/4 v4, 0x2

    if-eq v3, v4, :cond_20

    goto :goto_b

    .line 883
    :cond_20
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    const-string v4, "permission-set"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4f

    const-string v4, "permission"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_41

    .line 930
    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->throwOrLogForUnknownTag(Landroid/content/res/XmlResourceParser;)V

    .line 931
    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    :goto_3d
    move-object v5, p0

    move-object v6, p1

    goto/16 :goto_b7

    .line 921
    :cond_41
    invoke-direct {p0, p1, v4}, Lcom/android/role/controller/model/RoleParser;->parsePermission(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Lcom/android/role/controller/model/Permission;

    move-result-object v3

    if-nez v3, :cond_48

    goto :goto_b

    .line 925
    :cond_48
    invoke-direct {p0, v3, v0, v4}, Lcom/android/role/controller/model/RoleParser;->validateNoDuplicateElement(Ljava/lang/Object;Ljava/util/Collection;Ljava/lang/String;)V

    .line 926
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3d

    .line 885
    :cond_4f
    const-string v3, "name"

    invoke-direct {p0, p1, v3, v4}, Lcom/android/role/controller/model/RoleParser;->requireAttributeValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_58

    goto :goto_b

    .line 890
    :cond_58
    invoke-virtual {p2, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/role/controller/model/PermissionSet;

    if-nez v4, :cond_6a

    .line 892
    const-string v4, "Unknown permission set:"

    invoke-virtual {v4, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;)V

    goto :goto_b

    .line 895
    :cond_6a
    sget-object v8, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v9, Lcom/android/role/controller/model/RoleParser;->sFeatureFlagFallback:Ljava/util/function/Supplier;

    const-string v10, "permission-set"

    const-string v7, "featureFlag"

    move-object v5, p0

    move-object v6, p1

    invoke-direct/range {v5 .. v10}, Lcom/android/role/controller/model/RoleParser;->getAttributeMethodValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;Ljava/lang/Class;Ljava/util/function/Supplier;Ljava/lang/String;)Ljava/util/function/Supplier;

    move-result-object p0

    .line 898
    const-string p1, "minSdkVersion"

    invoke-direct {v5, v6, p1, v2}, Lcom/android/role/controller/model/RoleParser;->getAttributeIntValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;I)I

    move-result p1

    .line 900
    const-string v3, "optionalMinSdkVersion"

    invoke-direct {v5, v6, v3, p1}, Lcom/android/role/controller/model/RoleParser;->getAttributeIntValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;I)I

    move-result v3

    .line 902
    invoke-virtual {v4}, Lcom/android/role/controller/model/PermissionSet;->getPermissions()Ljava/util/List;

    move-result-object v4

    .line 903
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v7

    const/4 v8, 0x0

    :goto_8d
    if-ge v8, v7, :cond_b7

    .line 906
    invoke-interface {v4, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/android/role/controller/model/Permission;

    .line 908
    invoke-virtual {v9}, Lcom/android/role/controller/model/Permission;->getFeatureFlag()Ljava/util/function/Supplier;

    move-result-object v10

    invoke-direct {v5, v10, p0}, Lcom/android/role/controller/model/RoleParser;->mergeFeatureFlags(Ljava/util/function/Supplier;Ljava/util/function/Supplier;)Ljava/util/function/Supplier;

    move-result-object v10

    .line 910
    invoke-virtual {v9}, Lcom/android/role/controller/model/Permission;->getMinSdkVersion()I

    move-result v11

    invoke-static {v11, p1}, Ljava/lang/Math;->max(II)I

    move-result v11

    .line 912
    invoke-virtual {v9}, Lcom/android/role/controller/model/Permission;->getOptionalMinSdkVersion()I

    move-result v12

    .line 911
    invoke-static {v12, v3}, Ljava/lang/Math;->max(II)I

    move-result v12

    .line 913
    invoke-virtual {v9, v10, v11, v12}, Lcom/android/role/controller/model/Permission;->withFeatureFlagAndSdkVersions(Ljava/util/function/Supplier;II)Lcom/android/role/controller/model/Permission;

    move-result-object v9

    .line 916
    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    goto :goto_8d

    :cond_b7
    :goto_b7
    move-object p0, v5

    move-object p1, v6

    goto/16 :goto_b

    :cond_bb
    return-object v0
.end method

.method private parsePreferredActivities(Landroid/content/res/XmlResourceParser;)Ljava/util/List;
    .registers 8

    .line 1030
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1034
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    .line 1035
    :cond_b
    :goto_b
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v3

    if-eq v3, v2, :cond_43

    .line 1036
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v4

    if-ge v4, v1, :cond_1a

    const/4 v5, 0x3

    if-eq v3, v5, :cond_43

    :cond_1a
    if-gt v4, v1, :cond_b

    const/4 v4, 0x2

    if-eq v3, v4, :cond_20

    goto :goto_b

    .line 1042
    :cond_20
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "preferred-activity"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3c

    .line 1043
    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->parsePreferredActivity(Landroid/content/res/XmlResourceParser;)Lcom/android/role/controller/model/PreferredActivity;

    move-result-object v3

    if-nez v3, :cond_33

    goto :goto_b

    .line 1047
    :cond_33
    const-string v4, "preferred activity"

    invoke-direct {p0, v3, v0, v4}, Lcom/android/role/controller/model/RoleParser;->validateNoDuplicateElement(Ljava/lang/Object;Ljava/util/Collection;Ljava/lang/String;)V

    .line 1049
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 1051
    :cond_3c
    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->throwOrLogForUnknownTag(Landroid/content/res/XmlResourceParser;)V

    .line 1052
    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    goto :goto_b

    :cond_43
    return-object v0
.end method

.method private parsePreferredActivity(Landroid/content/res/XmlResourceParser;)Lcom/android/role/controller/model/PreferredActivity;
    .registers 10

    .line 1063
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1067
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    const/4 v3, 0x0

    move-object v4, v3

    .line 1068
    :cond_d
    :goto_d
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v5

    if-eq v5, v2, :cond_6d

    .line 1069
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v6

    if-ge v6, v1, :cond_1c

    const/4 v7, 0x3

    if-eq v5, v7, :cond_6d

    :cond_1c
    if-gt v6, v1, :cond_d

    const/4 v6, 0x2

    if-eq v5, v6, :cond_22

    goto :goto_d

    .line 1075
    :cond_22
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    const-string v6, "activity"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_5b

    const-string v6, "intent-filter"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_40

    .line 1098
    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->throwOrLogForUnknownTag(Landroid/content/res/XmlResourceParser;)V

    .line 1099
    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    goto :goto_d

    .line 1085
    :cond_40
    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->parseIntentFilterData(Landroid/content/res/XmlResourceParser;)Lcom/android/role/controller/model/IntentFilterData;

    move-result-object v5

    if-nez v5, :cond_47

    goto :goto_d

    .line 1089
    :cond_47
    const-string v6, "intent filter"

    invoke-direct {p0, v5, v0, v6}, Lcom/android/role/controller/model/RoleParser;->validateNoDuplicateElement(Ljava/lang/Object;Ljava/util/Collection;Ljava/lang/String;)V

    .line 1091
    invoke-virtual {v5}, Lcom/android/role/controller/model/IntentFilterData;->getDataType()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_57

    .line 1092
    const-string v6, "mimeType in <data> is not supported when setting a preferred activity"

    invoke-direct {p0, v6}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;)V

    .line 1095
    :cond_57
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_5b
    if-eqz v4, :cond_66

    .line 1078
    const-string v5, "Duplicate <activity> in <preferred-activity>"

    invoke-direct {p0, v5}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;)V

    .line 1079
    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    goto :goto_d

    .line 1082
    :cond_66
    invoke-direct {p0, p1, v6}, Lcom/android/role/controller/model/RoleParser;->parseRequiredComponent(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Lcom/android/role/controller/model/RequiredComponent;

    move-result-object v4

    check-cast v4, Lcom/android/role/controller/model/RequiredActivity;

    goto :goto_d

    :cond_6d
    if-nez v4, :cond_75

    .line 1104
    const-string p1, "Missing <activity> in <preferred-activity>"

    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;)V

    return-object v3

    .line 1107
    :cond_75
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_81

    .line 1108
    const-string p1, "Missing <intent-filter> in <preferred-activity>"

    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;)V

    return-object v3

    .line 1111
    :cond_81
    new-instance p0, Lcom/android/role/controller/model/PreferredActivity;

    invoke-direct {p0, v4, v0}, Lcom/android/role/controller/model/PreferredActivity;-><init>(Lcom/android/role/controller/model/RequiredActivity;Ljava/util/List;)V

    return-object p0
.end method

.method private parseRequiredComponent(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Lcom/android/role/controller/model/RequiredComponent;
    .registers 20

    .line 697
    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v4, Lcom/android/role/controller/model/RoleParser;->sFeatureFlagFallback:Ljava/util/function/Supplier;

    const-string v2, "featureFlag"

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/android/role/controller/model/RoleParser;->getAttributeMethodValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;Ljava/lang/Class;Ljava/util/function/Supplier;Ljava/lang/String;)Ljava/util/function/Supplier;

    move-result-object v6

    .line 699
    const-string v2, "flags"

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lcom/android/role/controller/model/RoleParser;->getAttributeIntValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;I)I

    move-result v7

    .line 700
    const-string v2, "minTargetSdkVersion"

    const/4 v4, 0x1

    invoke-direct {v0, v1, v2, v4}, Lcom/android/role/controller/model/RoleParser;->getAttributeIntValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;I)I

    move-result v10

    .line 702
    const-string v2, "permission"

    invoke-direct {v0, v1, v2}, Lcom/android/role/controller/model/RoleParser;->getAttributeValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 703
    const-string v2, "queryFlags"

    invoke-direct {v0, v1, v2, v3}, Lcom/android/role/controller/model/RoleParser;->getAttributeIntValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;I)I

    move-result v12

    .line 706
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 707
    iget-boolean v2, v0, Lcom/android/role/controller/model/RoleParser;->mThrowOnError:Z

    const/4 v8, 0x0

    if-eqz v2, :cond_3a

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    goto :goto_3b

    :cond_3a
    move-object v2, v8

    .line 711
    :goto_3b
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v13

    add-int/2addr v13, v4

    move-object v14, v8

    .line 712
    :goto_41
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v15

    move-object/from16 v16, v14

    const/4 v3, 0x3

    const-string v14, ">"

    if-eq v15, v4, :cond_55

    .line 713
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v4

    if-ge v4, v13, :cond_58

    if-eq v15, v3, :cond_55

    goto :goto_58

    :cond_55
    const/4 v4, 0x2

    goto/16 :goto_d4

    :cond_58
    :goto_58
    if-gt v4, v13, :cond_ce

    const/4 v4, 0x2

    if-eq v15, v4, :cond_5f

    goto/16 :goto_ce

    .line 719
    :cond_5f
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    const-string v4, "meta-data"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_9d

    const-string v4, "intent-filter"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7d

    .line 756
    invoke-direct/range {p0 .. p1}, Lcom/android/role/controller/model/RoleParser;->throwOrLogForUnknownTag(Landroid/content/res/XmlResourceParser;)V

    .line 757
    invoke-direct/range {p0 .. p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    goto :goto_ce

    :cond_7d
    if-eqz v8, :cond_97

    .line 722
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Duplicate <intent-filter> in <"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;)V

    .line 723
    invoke-direct/range {p0 .. p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    goto :goto_ce

    .line 726
    :cond_97
    invoke-direct/range {p0 .. p1}, Lcom/android/role/controller/model/RoleParser;->parseIntentFilterData(Landroid/content/res/XmlResourceParser;)Lcom/android/role/controller/model/IntentFilterData;

    move-result-object v3

    move-object v8, v3

    goto :goto_ce

    .line 729
    :cond_9d
    const-string v3, "name"

    invoke-direct {v0, v1, v3, v4}, Lcom/android/role/controller/model/RoleParser;->requireAttributeValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_a6

    goto :goto_ce

    .line 734
    :cond_a6
    iget-boolean v14, v0, Lcom/android/role/controller/model/RoleParser;->mThrowOnError:Z

    if-eqz v14, :cond_af

    .line 735
    const-string v14, "meta data"

    invoke-direct {v0, v3, v2, v14}, Lcom/android/role/controller/model/RoleParser;->validateNoDuplicateElement(Ljava/lang/Object;Ljava/util/Collection;Ljava/lang/String;)V

    .line 741
    :cond_af
    const-string v14, "value"

    const/4 v15, 0x0

    invoke-direct {v0, v1, v14, v15, v4}, Lcom/android/role/controller/model/RoleParser;->requireAttributeBooleanValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;ZLjava/lang/String;)Ljava/lang/Boolean;

    move-result-object v4

    if-nez v4, :cond_b9

    goto :goto_ce

    .line 746
    :cond_b9
    const-string v14, "prohibited"

    invoke-direct {v0, v1, v14, v15}, Lcom/android/role/controller/model/RoleParser;->getAttributeBooleanValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;Z)Z

    move-result v14

    .line 748
    new-instance v15, Lcom/android/role/controller/model/RequiredMetaData;

    invoke-direct {v15, v3, v4, v14}, Lcom/android/role/controller/model/RequiredMetaData;-><init>(Ljava/lang/String;Ljava/lang/Object;Z)V

    .line 750
    invoke-interface {v9, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 751
    iget-boolean v4, v0, Lcom/android/role/controller/model/RoleParser;->mThrowOnError:Z

    if-eqz v4, :cond_ce

    .line 752
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_ce
    :goto_ce
    move-object/from16 v14, v16

    const/4 v3, 0x0

    const/4 v4, 0x1

    goto/16 :goto_41

    :goto_d4
    if-nez v8, :cond_eb

    .line 762
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Missing <intent-filter> in <"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;)V

    return-object v16

    .line 765
    :cond_eb
    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, -0x1

    sparse-switch v1, :sswitch_data_152

    :goto_f6
    move v3, v2

    goto :goto_121

    :sswitch_f8
    const-string v1, "service"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_121

    goto :goto_f6

    :sswitch_101
    const-string v1, "receiver"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_10a

    goto :goto_f6

    :cond_10a
    move v3, v4

    goto :goto_121

    :sswitch_10c
    const-string v1, "provider"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_115

    goto :goto_f6

    :cond_115
    const/4 v3, 0x1

    goto :goto_121

    :sswitch_117
    const-string v1, "activity"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_120

    goto :goto_f6

    :cond_120
    const/4 v3, 0x0

    :cond_121
    :goto_121
    packed-switch v3, :pswitch_data_164

    .line 779
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unknown tag <"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;)V

    return-object v16

    .line 776
    :pswitch_139
    new-instance v5, Lcom/android/role/controller/model/RequiredService;

    invoke-direct/range {v5 .. v12}, Lcom/android/role/controller/model/RequiredService;-><init>(Ljava/util/function/Supplier;ILcom/android/role/controller/model/IntentFilterData;Ljava/util/List;ILjava/lang/String;I)V

    return-object v5

    .line 773
    :pswitch_13f
    new-instance v5, Lcom/android/role/controller/model/RequiredBroadcastReceiver;

    invoke-direct/range {v5 .. v12}, Lcom/android/role/controller/model/RequiredBroadcastReceiver;-><init>(Ljava/util/function/Supplier;ILcom/android/role/controller/model/IntentFilterData;Ljava/util/List;ILjava/lang/String;I)V

    return-object v5

    .line 770
    :pswitch_145
    new-instance v5, Lcom/android/role/controller/model/RequiredContentProvider;

    invoke-direct/range {v5 .. v12}, Lcom/android/role/controller/model/RequiredContentProvider;-><init>(Ljava/util/function/Supplier;ILcom/android/role/controller/model/IntentFilterData;Ljava/util/List;ILjava/lang/String;I)V

    return-object v5

    .line 767
    :pswitch_14b
    new-instance v5, Lcom/android/role/controller/model/RequiredActivity;

    invoke-direct/range {v5 .. v12}, Lcom/android/role/controller/model/RequiredActivity;-><init>(Ljava/util/function/Supplier;ILcom/android/role/controller/model/IntentFilterData;Ljava/util/List;ILjava/lang/String;I)V

    return-object v5

    nop

    :sswitch_data_152
    .sparse-switch
        -0x62b40cf1 -> :sswitch_117
        -0x3adbfa0f -> :sswitch_10c
        -0x30341611 -> :sswitch_101
        0x7643c6b5 -> :sswitch_f8
    .end sparse-switch

    :pswitch_data_164
    .packed-switch 0x0
        :pswitch_14b
        :pswitch_145
        :pswitch_13f
        :pswitch_139
    .end packed-switch
.end method

.method private parseRequiredUsesPermission(Landroid/content/res/XmlResourceParser;)Lcom/android/role/controller/model/RequiredUsesPermission;
    .registers 9

    .line 679
    const-string v0, "name"

    const-string v1, "uses-permission"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/role/controller/model/RoleParser;->requireAttributeValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_f

    .line 681
    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    const/4 p0, 0x0

    return-object p0

    .line 685
    :cond_f
    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v5, Lcom/android/role/controller/model/RoleParser;->sFeatureFlagFallback:Ljava/util/function/Supplier;

    const-string v6, "permission"

    const-string v3, "featureFlag"

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Lcom/android/role/controller/model/RoleParser;->getAttributeMethodValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;Ljava/lang/Class;Ljava/util/function/Supplier;Ljava/lang/String;)Ljava/util/function/Supplier;

    move-result-object p0

    .line 688
    const-string p1, "minTargetSdkVersion"

    const/4 v3, 0x1

    invoke-direct {v1, v2, p1, v3}, Lcom/android/role/controller/model/RoleParser;->getAttributeIntValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;I)I

    move-result p1

    .line 691
    new-instance v1, Lcom/android/role/controller/model/RequiredUsesPermission;

    invoke-direct {v1, v0, p0, p1}, Lcom/android/role/controller/model/RequiredUsesPermission;-><init>(Ljava/lang/String;Ljava/util/function/Supplier;I)V

    return-object v1
.end method

.method private parseRequirements(Landroid/content/res/XmlResourceParser;)Ljava/util/List;
    .registers 10

    .line 629
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 633
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    .line 634
    :cond_b
    :goto_b
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v3

    if-eq v3, v2, :cond_90

    .line 635
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v4

    const/4 v5, 0x3

    if-ge v4, v1, :cond_1a

    if-eq v3, v5, :cond_90

    :cond_1a
    if-gt v4, v1, :cond_b

    const/4 v4, 0x2

    if-eq v3, v4, :cond_20

    goto :goto_b

    .line 641
    :cond_20
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v3

    .line 642
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v6

    const/4 v7, -0x1

    sparse-switch v6, :sswitch_data_92

    :goto_2f
    move v5, v7

    goto :goto_65

    :sswitch_31
    const-string v4, "service"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3a

    goto :goto_2f

    :cond_3a
    const/4 v5, 0x4

    goto :goto_65

    :sswitch_3c
    const-string v4, "uses-permission"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_65

    goto :goto_2f

    :sswitch_45
    const-string v5, "receiver"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4e

    goto :goto_2f

    :cond_4e
    move v5, v4

    goto :goto_65

    :sswitch_50
    const-string v4, "provider"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_59

    goto :goto_2f

    :cond_59
    move v5, v2

    goto :goto_65

    :sswitch_5b
    const-string v4, "activity"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_64

    goto :goto_2f

    :cond_64
    const/4 v5, 0x0

    :cond_65
    :goto_65
    packed-switch v5, :pswitch_data_a8

    .line 668
    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->throwOrLogForUnknownTag(Landroid/content/res/XmlResourceParser;)V

    .line 669
    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    goto :goto_b

    .line 644
    :pswitch_6f
    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->parseRequiredUsesPermission(Landroid/content/res/XmlResourceParser;)Lcom/android/role/controller/model/RequiredUsesPermission;

    move-result-object v3

    if-nez v3, :cond_76

    goto :goto_b

    .line 649
    :cond_76
    const-string v4, "required uses-permission"

    invoke-direct {p0, v3, v0, v4}, Lcom/android/role/controller/model/RoleParser;->validateNoDuplicateElement(Ljava/lang/Object;Ljava/util/Collection;Ljava/lang/String;)V

    .line 651
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 658
    :pswitch_7f
    invoke-direct {p0, p1, v3}, Lcom/android/role/controller/model/RoleParser;->parseRequiredComponent(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Lcom/android/role/controller/model/RequiredComponent;

    move-result-object v3

    if-nez v3, :cond_86

    goto :goto_b

    .line 662
    :cond_86
    const-string v4, "required component"

    invoke-direct {p0, v3, v0, v4}, Lcom/android/role/controller/model/RoleParser;->validateNoDuplicateElement(Ljava/lang/Object;Ljava/util/Collection;Ljava/lang/String;)V

    .line 664
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_b

    :cond_90
    return-object v0

    nop

    :sswitch_data_92
    .sparse-switch
        -0x62b40cf1 -> :sswitch_5b
        -0x3adbfa0f -> :sswitch_50
        -0x30341611 -> :sswitch_45
        0x23c12e70 -> :sswitch_3c
        0x7643c6b5 -> :sswitch_31
    .end sparse-switch

    :pswitch_data_a8
    .packed-switch 0x0
        :pswitch_7f
        :pswitch_7f
        :pswitch_7f
        :pswitch_6f
        :pswitch_7f
    .end packed-switch
.end method

.method private parseRole(Landroid/content/res/XmlResourceParser;Landroid/util/ArrayMap;)Lcom/android/role/controller/model/Role;
    .registers 42

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const/4 v0, 0x0

    .line 423
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 370
    const-string v3, "name"

    const-string v8, "role"

    invoke-direct {v1, v2, v3, v8}, Lcom/android/role/controller/model/RoleParser;->requireAttributeValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const/4 v9, 0x0

    if-nez v10, :cond_18

    .line 372
    invoke-direct/range {p0 .. p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    return-object v9

    .line 376
    :cond_18
    const-string v3, "allowBypassingQualification"

    invoke-direct {v1, v2, v3, v0}, Lcom/android/role/controller/model/RoleParser;->getAttributeBooleanValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;Z)Z

    move-result v11

    .line 379
    const-string v3, "behavior"

    invoke-direct {v1, v2, v3}, Lcom/android/role/controller/model/RoleParser;->getAttributeValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_56

    .line 382
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lcom/android/role/controller/model/RoleParser;->BEHAVIOR_PACKAGE_NAME:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v5, 0x2e

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 384
    :try_start_3c
    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/role/controller/model/RoleBehavior;
    :try_end_46
    .catch Ljava/lang/ClassNotFoundException; {:try_start_3c .. :try_end_46} :catch_48
    .catch Ljava/lang/IllegalAccessException; {:try_start_3c .. :try_end_46} :catch_48
    .catch Ljava/lang/InstantiationException; {:try_start_3c .. :try_end_46} :catch_48

    move-object v12, v4

    goto :goto_57

    :catch_48
    move-exception v0

    .line 386
    const-string v4, "Unable to instantiate behavior: "

    invoke-virtual {v4, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3, v0}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 387
    invoke-direct/range {p0 .. p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    return-object v9

    :cond_56
    move-object v12, v9

    .line 394
    :goto_57
    const-string v3, "defaultHolders"

    invoke-direct {v1, v2, v3}, Lcom/android/role/controller/model/RoleParser;->getAttributeValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 396
    const-string v3, "description"

    invoke-direct {v1, v2, v3, v0}, Lcom/android/role/controller/model/RoleParser;->getAttributeResourceValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;I)I

    move-result v14

    .line 398
    const-string v3, "visible"

    const/4 v15, 0x1

    invoke-direct {v1, v2, v3, v15}, Lcom/android/role/controller/model/RoleParser;->getAttributeBooleanValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;Z)Z

    move-result v31

    .line 401
    const-string v3, "shortLabel"

    const-string v4, "label"

    if-eqz v31, :cond_8f

    if-nez v14, :cond_76

    .line 403
    invoke-direct/range {p0 .. p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    return-object v9

    .line 407
    :cond_76
    invoke-direct {v1, v2, v4, v0, v8}, Lcom/android/role/controller/model/RoleParser;->requireAttributeResourceValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    if-nez v4, :cond_80

    .line 409
    invoke-direct/range {p0 .. p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    return-object v9

    .line 413
    :cond_80
    invoke-direct {v1, v2, v3, v0, v8}, Lcom/android/role/controller/model/RoleParser;->requireAttributeResourceValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    if-nez v3, :cond_8a

    .line 416
    invoke-direct/range {p0 .. p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    return-object v9

    :cond_8a
    :goto_8a
    move-object/from16 v16, v3

    move-object/from16 v17, v4

    goto :goto_a6

    :cond_8f
    if-eqz v12, :cond_a2

    .line 420
    invoke-direct {v1, v2, v4, v0}, Lcom/android/role/controller/model/RoleParser;->getAttributeResourceValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 421
    invoke-direct {v1, v2, v3, v0}, Lcom/android/role/controller/model/RoleParser;->getAttributeResourceValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_8a

    :cond_a2
    move-object/from16 v16, v7

    move-object/from16 v17, v16

    .line 429
    :goto_a6
    const-string v3, "exclusivity"

    invoke-direct {v1, v2, v3, v8}, Lcom/android/role/controller/model/RoleParser;->requireAttributeValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_b2

    .line 431
    invoke-direct/range {p0 .. p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    return-object v9

    .line 434
    :cond_b2
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    const/16 v18, -0x1

    const/4 v5, 0x2

    sparse-switch v4, :sswitch_data_31c

    :goto_bf
    move/from16 v4, v18

    goto :goto_e2

    :sswitch_c2
    const-string v4, "profileGroup"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_cb

    goto :goto_bf

    :cond_cb
    move v4, v5

    goto :goto_e2

    :sswitch_cd
    const-string v4, "user"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_d6

    goto :goto_bf

    :cond_d6
    move v4, v15

    goto :goto_e2

    :sswitch_d8
    const-string v4, "none"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_e1

    goto :goto_bf

    :cond_e1
    move v4, v0

    :goto_e2
    packed-switch v4, :pswitch_data_32a

    .line 449
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "Invalid value for \"exclusivity\" on <role>: "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", exclusivity: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;)V

    .line 451
    invoke-direct/range {p0 .. p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    return-object v9

    .line 444
    :pswitch_102
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastB()Z

    move-result v3

    if-eqz v3, :cond_10a

    move v3, v5

    goto :goto_10d

    :cond_10a
    :pswitch_10a
    move v3, v15

    goto :goto_10d

    :pswitch_10c
    move v3, v0

    .line 465
    :goto_10d
    const-string v4, "fallBackToDefaultHolder"

    invoke-direct {v1, v2, v4, v0}, Lcom/android/role/controller/model/RoleParser;->getAttributeBooleanValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;Z)Z

    move-result v19

    .line 468
    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    move v6, v5

    sget-object v5, Lcom/android/role/controller/model/RoleParser;->sFeatureFlagFallback:Ljava/util/function/Supplier;

    move/from16 v20, v6

    const-string v6, "role"

    move/from16 v21, v3

    const-string v3, "featureFlag"

    move-object/from16 v22, v9

    move/from16 v38, v21

    move/from16 v9, v31

    invoke-direct/range {v1 .. v6}, Lcom/android/role/controller/model/RoleParser;->getAttributeMethodValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;Ljava/lang/Class;Ljava/util/function/Supplier;Ljava/lang/String;)Ljava/util/function/Supplier;

    move-result-object v3

    .line 471
    const-string v4, "maxSdkVersion"

    const/16 v5, 0x2710

    invoke-direct {v1, v2, v4, v5}, Lcom/android/role/controller/model/RoleParser;->getAttributeIntValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;I)I

    move-result v4

    .line 473
    const-string v5, "minSdkVersion"

    invoke-direct {v1, v2, v5, v15}, Lcom/android/role/controller/model/RoleParser;->getAttributeIntValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;I)I

    move-result v5

    if-le v5, v4, :cond_15f

    .line 476
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "minSdkVersion "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " cannot be greater than maxSdkVersion "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " for role: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;)V

    .line 479
    invoke-direct/range {p0 .. p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    return-object v22

    .line 483
    :cond_15f
    const-string v6, "onlyGrantWhenAdded"

    invoke-direct {v1, v2, v6, v0}, Lcom/android/role/controller/model/RoleParser;->getAttributeBooleanValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;Z)Z

    move-result v21

    .line 486
    const-string v6, "overrideUserWhenGranting"

    invoke-direct {v1, v2, v6, v0}, Lcom/android/role/controller/model/RoleParser;->getAttributeBooleanValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;Z)Z

    move-result v6

    move/from16 v23, v15

    .line 489
    const-string v15, "requestable"

    invoke-direct {v1, v2, v15, v9}, Lcom/android/role/controller/model/RoleParser;->getAttributeBooleanValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;Z)Z

    move-result v25

    if-eqz v25, :cond_18d

    .line 493
    const-string v7, "requestDescription"

    invoke-direct {v1, v2, v7, v0, v8}, Lcom/android/role/controller/model/RoleParser;->requireAttributeResourceValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    if-nez v7, :cond_181

    .line 496
    invoke-direct/range {p0 .. p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    return-object v22

    .line 500
    :cond_181
    const-string v15, "requestTitle"

    invoke-direct {v1, v2, v15, v0, v8}, Lcom/android/role/controller/model/RoleParser;->requireAttributeResourceValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v8

    if-nez v8, :cond_18e

    .line 503
    invoke-direct/range {p0 .. p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    return-object v22

    :cond_18d
    move-object v8, v7

    .line 511
    :cond_18e
    const-string v15, "searchKeywords"

    invoke-direct {v1, v2, v15, v0}, Lcom/android/role/controller/model/RoleParser;->getAttributeResourceValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;I)I

    move-result v26

    .line 514
    const-string v15, "showNone"

    invoke-direct {v1, v2, v15, v0}, Lcom/android/role/controller/model/RoleParser;->getAttributeBooleanValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;Z)Z

    move-result v28

    move/from16 v15, v38

    if-eqz v28, :cond_1ad

    if-nez v15, :cond_1ad

    .line 516
    const-string v0, "showNone=\"true\" is invalid for a non-exclusive role: "

    invoke-virtual {v0, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;)V

    .line 517
    invoke-direct/range {p0 .. p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    return-object v22

    :cond_1ad
    move-object/from16 v24, v3

    .line 521
    const-string v3, "static"

    invoke-direct {v1, v2, v3, v0}, Lcom/android/role/controller/model/RoleParser;->getAttributeBooleanValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;Z)Z

    move-result v29

    if-eqz v29, :cond_1c8

    if-nez v9, :cond_1bb

    if-eqz v25, :cond_1c8

    .line 523
    :cond_1bb
    const-string v0, "static=\"true\" is invalid for a visible or requestable role: "

    invoke-virtual {v0, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;)V

    .line 525
    invoke-direct/range {p0 .. p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    return-object v22

    .line 529
    :cond_1c8
    const-string v3, "systemOnly"

    invoke-direct {v1, v2, v3, v0}, Lcom/android/role/controller/model/RoleParser;->getAttributeBooleanValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;Z)Z

    move-result v30

    .line 531
    const-string v3, "uiBehavior"

    invoke-direct {v1, v2, v3}, Lcom/android/role/controller/model/RoleParser;->getAttributeValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v37

    .line 541
    invoke-interface {v2}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    move-object/from16 v27, v22

    move-object/from16 v31, v27

    move-object/from16 v32, v31

    move-object/from16 v33, v32

    .line 542
    :goto_1e2
    invoke-interface {v2}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v0

    move/from16 v2, v23

    if-eq v0, v2, :cond_2d5

    .line 543
    invoke-interface/range {p1 .. p1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v2

    move/from16 v35, v4

    const/4 v4, 0x3

    if-ge v2, v3, :cond_1f5

    if-eq v0, v4, :cond_2d7

    :cond_1f5
    if-gt v2, v3, :cond_24c

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1fc

    goto/16 :goto_2cd

    .line 549
    :cond_1fc
    invoke-interface/range {p1 .. p1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_334

    :goto_20a
    move/from16 v0, v18

    goto :goto_243

    :sswitch_20d
    const-string v2, "required-components"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_216

    goto :goto_20a

    :cond_216
    const/4 v0, 0x4

    goto :goto_243

    :sswitch_218
    const-string v2, "permissions"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_221

    goto :goto_20a

    :cond_221
    move v0, v4

    goto :goto_243

    :sswitch_223
    const-string v2, "app-op-permissions"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_22c

    goto :goto_20a

    :cond_22c
    const/4 v0, 0x2

    goto :goto_243

    :sswitch_22e
    const-string v2, "preferred-activities"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_237

    goto :goto_20a

    :cond_237
    const/4 v0, 0x1

    goto :goto_243

    :sswitch_239
    const-string v2, "app-ops"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_242

    goto :goto_20a

    :cond_242
    const/4 v0, 0x0

    :goto_243
    packed-switch v0, :pswitch_data_34a

    .line 597
    invoke-direct/range {p0 .. p1}, Lcom/android/role/controller/model/RoleParser;->throwOrLogForUnknownTag(Landroid/content/res/XmlResourceParser;)V

    .line 598
    invoke-direct/range {p0 .. p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    :cond_24c
    :goto_24c
    const/4 v2, 0x2

    goto/16 :goto_2cd

    :pswitch_24f
    if-eqz v22, :cond_25e

    .line 552
    const-string v0, "Duplicate <requirements> in role: "

    invoke-virtual {v0, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;)V

    .line 553
    invoke-direct/range {p0 .. p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    goto :goto_24c

    .line 556
    :cond_25e
    invoke-direct/range {p0 .. p1}, Lcom/android/role/controller/model/RoleParser;->parseRequirements(Landroid/content/res/XmlResourceParser;)Ljava/util/List;

    move-result-object v0

    move-object/from16 v22, v0

    goto :goto_24c

    :pswitch_265
    if-eqz v27, :cond_274

    .line 560
    const-string v0, "Duplicate <permissions> in role: "

    invoke-virtual {v0, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;)V

    .line 561
    invoke-direct/range {p0 .. p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    goto :goto_24c

    .line 564
    :cond_274
    invoke-direct/range {p0 .. p2}, Lcom/android/role/controller/model/RoleParser;->parsePermissions(Landroid/content/res/XmlResourceParser;Landroid/util/ArrayMap;)Ljava/util/List;

    move-result-object v0

    move-object/from16 v27, v0

    goto :goto_24c

    :pswitch_27b
    if-eqz v31, :cond_28a

    .line 568
    const-string v0, "Duplicate <app-op-permissions> in role: "

    invoke-virtual {v0, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;)V

    .line 569
    invoke-direct/range {p0 .. p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    goto :goto_24c

    .line 572
    :cond_28a
    invoke-direct/range {p0 .. p1}, Lcom/android/role/controller/model/RoleParser;->parseAppOpPermissions(Landroid/content/res/XmlResourceParser;)Ljava/util/List;

    move-result-object v0

    move-object/from16 v31, v0

    goto :goto_24c

    :pswitch_291
    if-eqz v33, :cond_2a0

    .line 584
    const-string v0, "Duplicate <preferred-activities> in role: "

    invoke-virtual {v0, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;)V

    .line 585
    invoke-direct/range {p0 .. p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    goto :goto_24c

    :cond_2a0
    const/4 v2, 0x2

    if-ne v15, v2, :cond_2b0

    .line 589
    const-string v0, "<preferred-activities> is not supported for a profile-group-exclusive role: "

    invoke-virtual {v0, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;)V

    .line 591
    invoke-direct/range {p0 .. p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    goto :goto_2cd

    .line 594
    :cond_2b0
    invoke-direct/range {p0 .. p1}, Lcom/android/role/controller/model/RoleParser;->parsePreferredActivities(Landroid/content/res/XmlResourceParser;)Ljava/util/List;

    move-result-object v0

    move-object/from16 v33, v0

    goto :goto_2cd

    :pswitch_2b7
    const/4 v2, 0x2

    if-eqz v32, :cond_2c7

    .line 576
    const-string v0, "Duplicate <app-ops> in role: "

    invoke-virtual {v0, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;)V

    .line 577
    invoke-direct/range {p0 .. p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    goto :goto_2cd

    .line 580
    :cond_2c7
    invoke-direct/range {p0 .. p1}, Lcom/android/role/controller/model/RoleParser;->parseAppOps(Landroid/content/res/XmlResourceParser;)Ljava/util/List;

    move-result-object v0

    move-object/from16 v32, v0

    :goto_2cd
    move-object/from16 v2, p1

    move/from16 v4, v35

    const/16 v23, 0x1

    goto/16 :goto_1e2

    :cond_2d5
    move/from16 v35, v4

    :cond_2d7
    if-nez v22, :cond_2db

    .line 603
    sget-object v22, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    :cond_2db
    if-nez v27, :cond_2df

    .line 606
    sget-object v27, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    :cond_2df
    if-nez v31, :cond_2e3

    .line 609
    sget-object v31, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    :cond_2e3
    move-object/from16 v34, v31

    if-nez v32, :cond_2e9

    .line 612
    sget-object v32, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    :cond_2e9
    if-nez v33, :cond_2ed

    .line 615
    sget-object v33, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    :cond_2ed
    move/from16 v31, v9

    move-object/from16 v36, v33

    .line 617
    new-instance v9, Lcom/android/role/controller/model/Role;

    .line 619
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Integer;->intValue()I

    move-result v18

    .line 620
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v23

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 621
    invoke-virtual/range {v16 .. v16}, Ljava/lang/Integer;->intValue()I

    move-result v1

    move/from16 v20, v5

    move/from16 v16, v19

    move-object/from16 v17, v24

    move-object/from16 v33, v27

    move/from16 v19, v35

    move/from16 v24, v0

    move/from16 v27, v1

    move-object/from16 v35, v32

    move-object/from16 v32, v22

    move/from16 v22, v6

    invoke-direct/range {v9 .. v37}, Lcom/android/role/controller/model/Role;-><init>(Ljava/lang/String;ZLcom/android/role/controller/model/RoleBehavior;Ljava/lang/String;IIZLjava/util/function/Supplier;IIIZZIIZIIZZZZLjava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/lang/String;)V

    return-object v9

    nop

    :sswitch_data_31c
    .sparse-switch
        0x33af38 -> :sswitch_d8
        0x36ebcb -> :sswitch_cd
        0x47a01e56 -> :sswitch_c2
    .end sparse-switch

    :pswitch_data_32a
    .packed-switch 0x0
        :pswitch_10c
        :pswitch_10a
        :pswitch_102
    .end packed-switch

    :sswitch_data_334
    .sparse-switch
        -0x2f645afa -> :sswitch_239
        -0x9ab8f47 -> :sswitch_22e
        0x2744d7c4 -> :sswitch_223
        0x4392f484 -> :sswitch_218
        0x72739a04 -> :sswitch_20d
    .end sparse-switch

    :pswitch_data_34a
    .packed-switch 0x0
        :pswitch_2b7
        :pswitch_291
        :pswitch_27b
        :pswitch_265
        :pswitch_24f
    .end packed-switch
.end method

.method private parseRoles(Landroid/content/res/XmlResourceParser;)Landroid/util/Pair;
    .registers 10

    .line 252
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 253
    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    .line 257
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v2

    const/4 v3, 0x1

    add-int/2addr v2, v3

    .line 258
    :cond_10
    :goto_10
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v4

    if-eq v4, v3, :cond_79

    .line 259
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v5

    if-ge v5, v2, :cond_1f

    const/4 v6, 0x3

    if-eq v4, v6, :cond_79

    :cond_1f
    if-gt v5, v2, :cond_10

    const/4 v5, 0x2

    if-eq v4, v5, :cond_25

    goto :goto_10

    .line 265
    :cond_25
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    const-string v5, "permission-set"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5d

    const-string v5, "role"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_43

    .line 286
    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->throwOrLogForUnknownTag(Landroid/content/res/XmlResourceParser;)V

    .line 287
    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    goto :goto_10

    .line 277
    :cond_43
    invoke-direct {p0, p1, v0}, Lcom/android/role/controller/model/RoleParser;->parseRole(Landroid/content/res/XmlResourceParser;Landroid/util/ArrayMap;)Lcom/android/role/controller/model/Role;

    move-result-object v4

    if-nez v4, :cond_4a

    goto :goto_10

    .line 281
    :cond_4a
    invoke-virtual {v4}, Lcom/android/role/controller/model/Role;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v7

    invoke-direct {p0, v6, v7, v5}, Lcom/android/role/controller/model/RoleParser;->validateNoDuplicateElement(Ljava/lang/Object;Ljava/util/Collection;Ljava/lang/String;)V

    .line 282
    invoke-virtual {v4}, Lcom/android/role/controller/model/Role;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_10

    .line 267
    :cond_5d
    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->parsePermissionSet(Landroid/content/res/XmlResourceParser;)Lcom/android/role/controller/model/PermissionSet;

    move-result-object v4

    if-nez v4, :cond_64

    goto :goto_10

    .line 271
    :cond_64
    invoke-virtual {v4}, Lcom/android/role/controller/model/PermissionSet;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v6

    const-string v7, "permission set"

    invoke-direct {p0, v5, v6, v7}, Lcom/android/role/controller/model/RoleParser;->validateNoDuplicateElement(Ljava/lang/Object;Ljava/util/Collection;Ljava/lang/String;)V

    .line 273
    invoke-virtual {v4}, Lcom/android/role/controller/model/PermissionSet;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5, v4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_10

    .line 291
    :cond_79
    new-instance p0, Landroid/util/Pair;

    invoke-direct {p0, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0
.end method

.method private parseXml(Landroid/content/res/XmlResourceParser;)Landroid/util/Pair;
    .registers 8

    .line 222
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    const/4 v2, 0x0

    .line 223
    :cond_7
    :goto_7
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v3

    if-eq v3, v1, :cond_3f

    .line 224
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v4

    if-ge v4, v0, :cond_16

    const/4 v5, 0x3

    if-eq v3, v5, :cond_3f

    :cond_16
    if-gt v4, v0, :cond_7

    const/4 v4, 0x2

    if-eq v3, v4, :cond_1c

    goto :goto_7

    .line 230
    :cond_1c
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "roles"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_38

    if-eqz v2, :cond_33

    .line 232
    const-string v3, "Duplicate <roles>"

    invoke-direct {p0, v3}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;)V

    .line 233
    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    goto :goto_7

    .line 236
    :cond_33
    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->parseRoles(Landroid/content/res/XmlResourceParser;)Landroid/util/Pair;

    move-result-object v2

    goto :goto_7

    .line 238
    :cond_38
    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->throwOrLogForUnknownTag(Landroid/content/res/XmlResourceParser;)V

    .line 239
    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->skipCurrentTag(Landroid/content/res/XmlResourceParser;)V

    goto :goto_7

    :cond_3f
    if-nez v2, :cond_46

    .line 244
    const-string p1, "Missing <roles>"

    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;)V

    :cond_46
    return-object v2
.end method

.method private primitiveToWrapperClass(Ljava/lang/Class;)Ljava/lang/Class;
    .registers 2

    .line 1269
    invoke-virtual {p1}, Ljava/lang/Class;->isPrimitive()Z

    move-result p0

    if-eqz p0, :cond_f

    .line 1270
    sget-object p0, Lcom/android/role/controller/model/RoleParser;->sPrimitiveToWrapperClass:Landroid/util/ArrayMap;

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Class;

    return-object p0

    :cond_f
    return-object p1
.end method

.method private requireAttributeBooleanValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;ZLjava/lang/String;)Ljava/lang/Boolean;
    .registers 5

    .line 1148
    invoke-direct {p0, p1, p2, p4}, Lcom/android/role/controller/model/RoleParser;->requireAttributeValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    if-nez p4, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 1152
    :cond_8
    invoke-direct {p0, p1, p2, p3}, Lcom/android/role/controller/model/RoleParser;->getAttributeBooleanValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;Z)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private requireAttributeResourceValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/Integer;
    .registers 5

    .line 1168
    invoke-direct {p0, p1, p2, p4}, Lcom/android/role/controller/model/RoleParser;->requireAttributeValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    if-nez p4, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 1172
    :cond_8
    invoke-direct {p0, p1, p2, p3}, Lcom/android/role/controller/model/RoleParser;->getAttributeResourceValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private requireAttributeValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 1133
    invoke-direct {p0, p1, p2}, Lcom/android/role/controller/model/RoleParser;->getAttributeValue(Landroid/content/res/XmlResourceParser;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_24

    .line 1135
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Missing attribute \""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\" on <"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ">"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;)V

    :cond_24
    return-object p1
.end method

.method private skipCurrentTag(Landroid/content/res/XmlResourceParser;)V
    .registers 5

    .line 1117
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result p0

    const/4 v0, 0x1

    add-int/2addr p0, v0

    .line 1118
    :cond_6
    :goto_6
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v1

    if-eq v1, v0, :cond_16

    .line 1119
    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getDepth()I

    move-result v2

    if-ge v2, p0, :cond_6

    const/4 v2, 0x3

    if-eq v1, v2, :cond_16

    goto :goto_6

    :cond_16
    return-void
.end method

.method private throwOrLogForUnknownTag(Landroid/content/res/XmlResourceParser;)V
    .registers 4

    .line 1311
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unknown tag: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;)V

    return-void
.end method

.method private throwOrLogMessage(Ljava/lang/String;)V
    .registers 2

    .line 1295
    iget-boolean p0, p0, Lcom/android/role/controller/model/RoleParser;->mThrowOnError:Z

    if-nez p0, :cond_a

    .line 1298
    sget-object p0, Lcom/android/role/controller/model/RoleParser;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1296
    :cond_a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private throwOrLogMessage(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 3

    .line 1303
    iget-boolean p0, p0, Lcom/android/role/controller/model/RoleParser;->mThrowOnError:Z

    if-nez p0, :cond_a

    .line 1306
    sget-object p0, Lcom/android/role/controller/model/RoleParser;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1, p2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    .line 1304
    :cond_a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p0
.end method

.method private validateIntentFilterCategory(Ljava/lang/String;)V
    .registers 3

    .line 850
    const-string v0, "android.intent.category.DEFAULT"

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d

    .line 851
    const-string p1, "<category> should not include android.intent.category.DEFAULT"

    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;)V

    :cond_d
    return-void
.end method

.method private validateIntentFilterDataType(Ljava/lang/String;)V
    .registers 4

    const/16 v0, 0x2f

    .line 861
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-lez v0, :cond_12

    .line 862
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v0, v0, 0x2

    if-ge v1, v0, :cond_11

    goto :goto_12

    :cond_11
    return-void

    .line 863
    :cond_12
    :goto_12
    const-string v0, "Invalid attribute \"mimeType\" value on <data>: "

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;)V

    return-void
.end method

.method private validateNoDuplicateElement(Ljava/lang/Object;Ljava/util/Collection;Ljava/lang/String;)V
    .registers 5

    .line 1289
    invoke-interface {p2, p1}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1f

    .line 1290
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Duplicate "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ": "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;)V

    :cond_1f
    return-void
.end method


# virtual methods
.method public parse()Landroid/util/ArrayMap;
    .registers 1

    .line 183
    invoke-virtual {p0}, Lcom/android/role/controller/model/RoleParser;->parseRolesXml()Landroid/util/Pair;

    move-result-object p0

    if-nez p0, :cond_c

    .line 185
    new-instance p0, Landroid/util/ArrayMap;

    invoke-direct {p0}, Landroid/util/ArrayMap;-><init>()V

    return-object p0

    .line 187
    :cond_c
    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p0, Landroid/util/ArrayMap;

    return-object p0
.end method

.method public parseRolesXml()Landroid/util/Pair;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Pair<",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/android/role/controller/model/PermissionSet;",
            ">;",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/android/role/controller/model/Role;",
            ">;>;"
        }
    .end annotation

    .line 193
    :try_start_0
    invoke-direct {p0}, Lcom/android/role/controller/model/RoleParser;->getRolesXml()Landroid/content/res/XmlResourceParser;

    move-result-object v0
    :try_end_4
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_4} :catch_e
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_4} :catch_e

    .line 194
    :try_start_4
    invoke-direct {p0, v0}, Lcom/android/role/controller/model/RoleParser;->parseXml(Landroid/content/res/XmlResourceParser;)Landroid/util/Pair;

    move-result-object v1
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_11

    if-eqz v0, :cond_10

    .line 195
    :try_start_a
    invoke-interface {v0}, Landroid/content/res/XmlResourceParser;->close()V
    :try_end_d
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_a .. :try_end_d} :catch_e
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_d} :catch_e

    return-object v1

    :catch_e
    move-exception v0

    goto :goto_1d

    :cond_10
    return-object v1

    :catchall_11
    move-exception v1

    if-eqz v0, :cond_1c

    .line 193
    :try_start_14
    invoke-interface {v0}, Landroid/content/res/XmlResourceParser;->close()V
    :try_end_17
    .catchall {:try_start_14 .. :try_end_17} :catchall_18

    goto :goto_1c

    :catchall_18
    move-exception v0

    :try_start_19
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1c
    :goto_1c
    throw v1
    :try_end_1d
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_19 .. :try_end_1d} :catch_e
    .catch Ljava/io/IOException; {:try_start_19 .. :try_end_1d} :catch_e

    .line 196
    :goto_1d
    const-string v1, "Unable to parse roles.xml"

    invoke-direct {p0, v1, v0}, Lcom/android/role/controller/model/RoleParser;->throwOrLogMessage(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0
.end method
