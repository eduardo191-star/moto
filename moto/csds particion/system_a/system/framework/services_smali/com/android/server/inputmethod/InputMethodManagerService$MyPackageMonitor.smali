.class final Lcom/android/server/inputmethod/InputMethodManagerService$MyPackageMonitor;
.super Lcom/android/internal/content/PackageMonitor;
.source "InputMethodManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/inputmethod/InputMethodManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "MyPackageMonitor"
.end annotation


# instance fields
.field private mDataClearedPackages:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/android/server/inputmethod/InputMethodManagerService;


# direct methods
.method private constructor <init>(Lcom/android/server/inputmethod/InputMethodManagerService;)V
    .registers 3
    .param p1, "this$0"    # Lcom/android/server/inputmethod/InputMethodManagerService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 875
    iput-object p1, p0, Lcom/android/server/inputmethod/InputMethodManagerService$MyPackageMonitor;->this$0:Lcom/android/server/inputmethod/InputMethodManagerService;

    .line 876
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/internal/content/PackageMonitor;-><init>(Z)V

    .line 873
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService$MyPackageMonitor;->mDataClearedPackages:Ljava/util/ArrayList;

    .line 877
    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/inputmethod/InputMethodManagerService;Lcom/android/server/inputmethod/InputMethodManagerService$MyPackageMonitor-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService$MyPackageMonitor;-><init>(Lcom/android/server/inputmethod/InputMethodManagerService;)V

    return-void
.end method

.method private clearPackageChangeState()V
    .registers 2

    .line 941
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService$MyPackageMonitor;->mDataClearedPackages:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 942
    return-void
.end method

.method private isChangingPackagesOfCurrentUserLocked()Z
    .registers 3
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 881
    invoke-virtual {p0}, Lcom/android/internal/content/PackageMonitor;->getChangingUserId()I

    move-result v0

    .line 882
    .local v0, "userId":I
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService$MyPackageMonitor;->this$0:Lcom/android/server/inputmethod/InputMethodManagerService;

    invoke-static {v1}, Lcom/android/server/inputmethod/InputMethodManagerService;->-$$Nest$fgetmCurrentUserId(Lcom/android/server/inputmethod/InputMethodManagerService;)I

    move-result v1

    if-ne v0, v1, :cond_e

    const/4 v1, 0x1

    goto :goto_f

    :cond_e
    const/4 v1, 0x0

    .line 888
    .local v1, "retval":Z
    :goto_f
    return v1
.end method

.method private onFinishPackageChangesInternal()V
    .registers 27

    .line 945
    move-object/from16 v1, p0

    invoke-virtual/range {p0 .. p0}, Lcom/android/internal/content/PackageMonitor;->getChangingUserId()I

    move-result v2

    .line 949
    .local v2, "userId":I
    iget-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService$MyPackageMonitor;->this$0:Lcom/android/server/inputmethod/InputMethodManagerService;

    iget-object v0, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    sget-object v3, Lcom/android/server/inputmethod/AdditionalSubtypeMap;->EMPTY_MAP:Lcom/android/server/inputmethod/AdditionalSubtypeMap;

    .line 950
    const/4 v4, 0x0

    invoke-static {v0, v2, v3, v4}, Lcom/android/server/inputmethod/InputMethodManagerService;->queryInputMethodServicesInternal(Landroid/content/Context;ILcom/android/server/inputmethod/AdditionalSubtypeMap;I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v0

    .line 952
    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v3

    .line 954
    .local v3, "newMethodMapWithoutAdditionalSubtypes":Lcom/android/server/inputmethod/InputMethodMap;
    const-class v5, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v5

    .line 955
    :try_start_18
    iget-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService$MyPackageMonitor;->this$0:Lcom/android/server/inputmethod/InputMethodManagerService;

    invoke-static {v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->-$$Nest$fgetmCurrentUserId(Lcom/android/server/inputmethod/InputMethodManagerService;)I

    move-result v0

    if-ne v2, v0, :cond_22

    const/4 v0, 0x1

    goto :goto_23

    :cond_22
    move v0, v4

    :goto_23
    move v7, v0

    .line 956
    .local v7, "isCurrentUser":Z
    nop

    .line 957
    invoke-static {v2}, Lcom/android/server/inputmethod/AdditionalSubtypeMapRepository;->get(I)Lcom/android/server/inputmethod/AdditionalSubtypeMap;

    move-result-object v0

    move-object v8, v0

    .line 958
    .local v8, "additionalSubtypeMap":Lcom/android/server/inputmethod/AdditionalSubtypeMap;
    invoke-static {v2}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v0

    move-object v9, v0

    .line 960
    .local v9, "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    const/4 v0, 0x0

    .line 961
    .local v0, "curIm":Landroid/view/inputmethod/InputMethodInfo;
    invoke-virtual {v9}, Lcom/android/server/inputmethod/InputMethodSettings;->getSelectedInputMethod()Ljava/lang/String;

    move-result-object v10

    .line 962
    .local v10, "curInputMethodId":Ljava/lang/String;
    invoke-virtual {v9}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodList()Ljava/util/List;

    move-result-object v11

    .line 964
    .local v11, "methodList":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 965
    .local v12, "imesToClearAdditionalSubtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v13
    :try_end_41
    .catchall {:try_start_18 .. :try_end_41} :catchall_1be

    .line 966
    .local v13, "numImes":I
    const/4 v14, 0x0

    move/from16 v25, v14

    move-object v14, v0

    move/from16 v0, v25

    .local v0, "i":I
    .local v14, "curIm":Landroid/view/inputmethod/InputMethodInfo;
    :goto_47
    if-ge v0, v13, :cond_ea

    .line 967
    :try_start_49
    invoke-interface {v11, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Landroid/view/inputmethod/InputMethodInfo;

    .line 968
    .local v16, "imi":Landroid/view/inputmethod/InputMethodInfo;
    invoke-virtual/range {v16 .. v16}, Landroid/view/inputmethod/InputMethodInfo;->getId()Ljava/lang/String;

    move-result-object v17

    move-object/from16 v18, v17

    .line 969
    .local v18, "imiId":Ljava/lang/String;
    move-object/from16 v6, v18

    .end local v18    # "imiId":Ljava/lang/String;
    .local v6, "imiId":Ljava/lang/String;
    invoke-virtual {v6, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_5f

    .line 970
    move-object/from16 v14, v16

    .line 972
    :cond_5f
    iget-object v4, v1, Lcom/android/server/inputmethod/InputMethodManagerService$MyPackageMonitor;->mDataClearedPackages:Ljava/util/ArrayList;

    invoke-virtual/range {v16 .. v16}, Landroid/view/inputmethod/InputMethodInfo;->getPackageName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v4, v15}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_76

    .line 973
    invoke-virtual {v12, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_76

    .line 1061
    .end local v0    # "i":I
    .end local v6    # "imiId":Ljava/lang/String;
    .end local v7    # "isCurrentUser":Z
    .end local v8    # "additionalSubtypeMap":Lcom/android/server/inputmethod/AdditionalSubtypeMap;
    .end local v9    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    .end local v10    # "curInputMethodId":Ljava/lang/String;
    .end local v11    # "methodList":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    .end local v12    # "imesToClearAdditionalSubtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v13    # "numImes":I
    .end local v14    # "curIm":Landroid/view/inputmethod/InputMethodInfo;
    .end local v16    # "imi":Landroid/view/inputmethod/InputMethodInfo;
    :catchall_6f
    move-exception v0

    move/from16 v24, v2

    move-object/from16 v17, v3

    goto/16 :goto_1e9

    .line 975
    .restart local v0    # "i":I
    .restart local v6    # "imiId":Ljava/lang/String;
    .restart local v7    # "isCurrentUser":Z
    .restart local v8    # "additionalSubtypeMap":Lcom/android/server/inputmethod/AdditionalSubtypeMap;
    .restart local v9    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    .restart local v10    # "curInputMethodId":Ljava/lang/String;
    .restart local v11    # "methodList":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    .restart local v12    # "imesToClearAdditionalSubtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v13    # "numImes":I
    .restart local v14    # "curIm":Landroid/view/inputmethod/InputMethodInfo;
    .restart local v16    # "imi":Landroid/view/inputmethod/InputMethodInfo;
    :cond_76
    :goto_76
    invoke-virtual/range {v16 .. v16}, Landroid/view/inputmethod/InputMethodInfo;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/android/internal/content/PackageMonitor;->isPackageDisappearing(Ljava/lang/String;)I

    move-result v4

    .line 976
    .local v4, "change":I
    const/4 v15, 0x3

    if-ne v4, v15, :cond_bd

    .line 977
    const-string v15, "InputMethodManagerService"

    move-object/from16 v20, v11

    .end local v11    # "methodList":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    .local v20, "methodList":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v21, v13

    .end local v13    # "numImes":I
    .local v21, "numImes":I
    const-string v13, "Input method uninstalled, disabling: "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {v16 .. v16}, Landroid/view/inputmethod/InputMethodInfo;->getComponent()Landroid/content/ComponentName;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v15, v11}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 978
    if-eqz v7, :cond_ac

    .line 979
    iget-object v11, v1, Lcom/android/server/inputmethod/InputMethodManagerService$MyPackageMonitor;->this$0:Lcom/android/server/inputmethod/InputMethodManagerService;

    invoke-virtual/range {v16 .. v16}, Landroid/view/inputmethod/InputMethodInfo;->getId()Ljava/lang/String;

    move-result-object v13

    const/4 v15, 0x0

    invoke-static {v11, v13, v15}, Lcom/android/server/inputmethod/InputMethodManagerService;->-$$Nest$msetInputMethodEnabledLocked(Lcom/android/server/inputmethod/InputMethodManagerService;Ljava/lang/String;Z)Z

    goto :goto_e1

    .line 981
    :cond_ac
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    .line 983
    invoke-virtual {v9}, Lcom/android/server/inputmethod/InputMethodSettings;->getEnabledInputMethodsAndSubtypeList()Ljava/util/List;

    move-result-object v13

    .line 984
    invoke-virtual/range {v16 .. v16}, Landroid/view/inputmethod/InputMethodInfo;->getId()Ljava/lang/String;

    move-result-object v15

    .line 981
    invoke-virtual {v9, v11, v13, v15}, Lcom/android/server/inputmethod/InputMethodSettings;->buildAndPutEnabledInputMethodsStrRemovingId(Ljava/lang/StringBuilder;Ljava/util/List;Ljava/lang/String;)Z

    goto :goto_e1

    .line 986
    .end local v20    # "methodList":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    .end local v21    # "numImes":I
    .restart local v11    # "methodList":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    .restart local v13    # "numImes":I
    :cond_bd
    move-object/from16 v20, v11

    move/from16 v21, v13

    .end local v11    # "methodList":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    .end local v13    # "numImes":I
    .restart local v20    # "methodList":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    .restart local v21    # "numImes":I
    const/4 v11, 0x1

    if-ne v4, v11, :cond_e1

    .line 987
    const-string v13, "InputMethodManagerService"

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Input method reinstalling, clearing additional subtypes: "

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 988
    invoke-virtual/range {v16 .. v16}, Landroid/view/inputmethod/InputMethodInfo;->getComponent()Landroid/content/ComponentName;

    move-result-object v11

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 987
    invoke-static {v13, v11}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 989
    invoke-virtual {v12, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_e1
    .catchall {:try_start_49 .. :try_end_e1} :catchall_6f

    .line 966
    .end local v4    # "change":I
    .end local v6    # "imiId":Ljava/lang/String;
    .end local v16    # "imi":Landroid/view/inputmethod/InputMethodInfo;
    :cond_e1
    :goto_e1
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v11, v20

    move/from16 v13, v21

    const/4 v4, 0x0

    goto/16 :goto_47

    .end local v20    # "methodList":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    .end local v21    # "numImes":I
    .restart local v11    # "methodList":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    .restart local v13    # "numImes":I
    :cond_ea
    move-object/from16 v20, v11

    move/from16 v21, v13

    .line 994
    .end local v0    # "i":I
    .end local v11    # "methodList":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    .end local v13    # "numImes":I
    .restart local v20    # "methodList":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    .restart local v21    # "numImes":I
    nop

    .line 995
    :try_start_ef
    invoke-virtual {v8, v12}, Lcom/android/server/inputmethod/AdditionalSubtypeMap;->cloneWithRemoveOrSelf(Ljava/util/Collection;)Lcom/android/server/inputmethod/AdditionalSubtypeMap;

    move-result-object v0
    :try_end_f3
    .catchall {:try_start_ef .. :try_end_f3} :catchall_1be

    move-object v4, v0

    .line 996
    .local v4, "newAdditionalSubtypeMap":Lcom/android/server/inputmethod/AdditionalSubtypeMap;
    if-eq v4, v8, :cond_f8

    const/4 v6, 0x1

    goto :goto_f9

    :cond_f8
    const/4 v6, 0x0

    .line 998
    .local v6, "additionalSubtypeChanged":Z
    :goto_f9
    if-eqz v6, :cond_103

    .line 999
    nop

    .line 1000
    :try_start_fc
    invoke-virtual {v9}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v0

    .line 999
    invoke-static {v2, v4, v0}, Lcom/android/server/inputmethod/AdditionalSubtypeMapRepository;->putAndSave(ILcom/android/server/inputmethod/AdditionalSubtypeMap;Lcom/android/server/inputmethod/InputMethodMap;)V
    :try_end_103
    .catchall {:try_start_fc .. :try_end_103} :catchall_6f

    .line 1003
    :cond_103
    nop

    .line 1004
    :try_start_104
    invoke-virtual {v3, v4}, Lcom/android/server/inputmethod/InputMethodMap;->applyAdditionalSubtypes(Lcom/android/server/inputmethod/AdditionalSubtypeMap;)Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v0

    move-object v11, v0

    .line 1006
    .local v11, "newMethodMap":Lcom/android/server/inputmethod/InputMethodMap;
    invoke-virtual {v9}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v0

    invoke-static {v0, v11}, Lcom/android/server/inputmethod/InputMethodMap;->areSame(Lcom/android/server/inputmethod/InputMethodMap;Lcom/android/server/inputmethod/InputMethodMap;)Z

    move-result v0
    :try_end_111
    .catchall {:try_start_104 .. :try_end_111} :catchall_1be

    if-eqz v0, :cond_115

    .line 1008
    :try_start_113
    monitor-exit v5
    :try_end_114
    .catchall {:try_start_113 .. :try_end_114} :catchall_6f

    return-void

    .line 1011
    :cond_115
    nop

    .line 1012
    :try_start_116
    invoke-static {v11, v2}, Lcom/android/server/inputmethod/InputMethodSettings;->create(Lcom/android/server/inputmethod/InputMethodMap;I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v0

    move-object v13, v0

    .line 1013
    .local v13, "newSettings":Lcom/android/server/inputmethod/InputMethodSettings;
    invoke-static {v2, v13}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->put(ILcom/android/server/inputmethod/InputMethodSettings;)V
    :try_end_11e
    .catchall {:try_start_116 .. :try_end_11e} :catchall_1be

    .line 1014
    if-nez v7, :cond_122

    .line 1015
    :try_start_120
    monitor-exit v5
    :try_end_121
    .catchall {:try_start_120 .. :try_end_121} :catchall_6f

    return-void

    .line 1017
    :cond_122
    :try_start_122
    iget-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService$MyPackageMonitor;->this$0:Lcom/android/server/inputmethod/InputMethodManagerService;

    const/4 v15, 0x0

    invoke-virtual {v0, v15}, Lcom/android/server/inputmethod/InputMethodManagerService;->postInputMethodSettingUpdatedLocked(Z)V

    .line 1019
    const/4 v15, 0x0

    .line 1021
    .local v15, "changed":Z
    if-eqz v14, :cond_1c4

    .line 1022
    invoke-virtual {v14}, Landroid/view/inputmethod/InputMethodInfo;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/android/internal/content/PackageMonitor;->isPackageDisappearing(Ljava/lang/String;)I

    move-result v0
    :try_end_133
    .catchall {:try_start_122 .. :try_end_133} :catchall_1be

    move/from16 v16, v0

    .line 1023
    .local v16, "change":I
    const/4 v0, 0x2

    move-object/from16 v17, v3

    move/from16 v3, v16

    .end local v16    # "change":I
    .local v3, "change":I
    .local v17, "newMethodMapWithoutAdditionalSubtypes":Lcom/android/server/inputmethod/InputMethodMap;
    if-eq v3, v0, :cond_13f

    const/4 v0, 0x3

    if-ne v3, v0, :cond_140

    :cond_13f
    goto :goto_144

    :cond_140
    move/from16 v24, v2

    goto/16 :goto_1c8

    .line 1025
    :goto_144
    :try_start_144
    iget-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService$MyPackageMonitor;->this$0:Lcom/android/server/inputmethod/InputMethodManagerService;

    iget-object v0, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    .line 1026
    invoke-static {v0, v2}, Lcom/android/server/inputmethod/InputMethodManagerService;->-$$Nest$smgetPackageManagerForUser(Landroid/content/Context;I)Landroid/content/pm/PackageManager;

    move-result-object v0
    :try_end_14c
    .catchall {:try_start_144 .. :try_end_14c} :catchall_172

    move-object/from16 v16, v0

    .line 1027
    .local v16, "userAwarePackageManager":Landroid/content/pm/PackageManager;
    const/16 v19, 0x0

    .line 1029
    .local v19, "si":Landroid/content/pm/ServiceInfo;
    :try_start_150
    invoke-virtual {v14}, Landroid/view/inputmethod/InputMethodInfo;->getComponent()Landroid/content/ComponentName;

    move-result-object v0
    :try_end_154
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_150 .. :try_end_154} :catch_177
    .catchall {:try_start_150 .. :try_end_154} :catchall_172

    .line 1030
    const-wide/16 v22, 0x0

    move/from16 v24, v2

    .end local v2    # "userId":I
    .local v24, "userId":I
    :try_start_158
    invoke-static/range {v22 .. v23}, Landroid/content/pm/PackageManager$ComponentInfoFlags;->of(J)Landroid/content/pm/PackageManager$ComponentInfoFlags;

    move-result-object v2
    :try_end_15c
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_158 .. :try_end_15c} :catch_16c
    .catchall {:try_start_158 .. :try_end_15c} :catchall_167

    .line 1029
    move/from16 v22, v3

    move-object/from16 v3, v16

    .end local v16    # "userAwarePackageManager":Landroid/content/pm/PackageManager;
    .local v3, "userAwarePackageManager":Landroid/content/pm/PackageManager;
    .local v22, "change":I
    :try_start_160
    invoke-virtual {v3, v0, v2}, Landroid/content/pm/PackageManager;->getServiceInfo(Landroid/content/ComponentName;Landroid/content/pm/PackageManager$ComponentInfoFlags;)Landroid/content/pm/ServiceInfo;

    move-result-object v0
    :try_end_164
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_160 .. :try_end_164} :catch_16a
    .catchall {:try_start_160 .. :try_end_164} :catchall_167

    move-object/from16 v19, v0

    .line 1032
    goto :goto_17e

    .line 1061
    .end local v3    # "userAwarePackageManager":Landroid/content/pm/PackageManager;
    .end local v4    # "newAdditionalSubtypeMap":Lcom/android/server/inputmethod/AdditionalSubtypeMap;
    .end local v6    # "additionalSubtypeChanged":Z
    .end local v7    # "isCurrentUser":Z
    .end local v8    # "additionalSubtypeMap":Lcom/android/server/inputmethod/AdditionalSubtypeMap;
    .end local v9    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    .end local v10    # "curInputMethodId":Ljava/lang/String;
    .end local v11    # "newMethodMap":Lcom/android/server/inputmethod/InputMethodMap;
    .end local v12    # "imesToClearAdditionalSubtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v13    # "newSettings":Lcom/android/server/inputmethod/InputMethodSettings;
    .end local v14    # "curIm":Landroid/view/inputmethod/InputMethodInfo;
    .end local v15    # "changed":Z
    .end local v19    # "si":Landroid/content/pm/ServiceInfo;
    .end local v20    # "methodList":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    .end local v21    # "numImes":I
    .end local v22    # "change":I
    :catchall_167
    move-exception v0

    goto/16 :goto_1e9

    .line 1031
    .restart local v3    # "userAwarePackageManager":Landroid/content/pm/PackageManager;
    .restart local v4    # "newAdditionalSubtypeMap":Lcom/android/server/inputmethod/AdditionalSubtypeMap;
    .restart local v6    # "additionalSubtypeChanged":Z
    .restart local v7    # "isCurrentUser":Z
    .restart local v8    # "additionalSubtypeMap":Lcom/android/server/inputmethod/AdditionalSubtypeMap;
    .restart local v9    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    .restart local v10    # "curInputMethodId":Ljava/lang/String;
    .restart local v11    # "newMethodMap":Lcom/android/server/inputmethod/InputMethodMap;
    .restart local v12    # "imesToClearAdditionalSubtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v13    # "newSettings":Lcom/android/server/inputmethod/InputMethodSettings;
    .restart local v14    # "curIm":Landroid/view/inputmethod/InputMethodInfo;
    .restart local v15    # "changed":Z
    .restart local v19    # "si":Landroid/content/pm/ServiceInfo;
    .restart local v20    # "methodList":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    .restart local v21    # "numImes":I
    .restart local v22    # "change":I
    :catch_16a
    move-exception v0

    goto :goto_17e

    .end local v22    # "change":I
    .local v3, "change":I
    .restart local v16    # "userAwarePackageManager":Landroid/content/pm/PackageManager;
    :catch_16c
    move-exception v0

    move/from16 v22, v3

    move-object/from16 v3, v16

    .end local v16    # "userAwarePackageManager":Landroid/content/pm/PackageManager;
    .local v3, "userAwarePackageManager":Landroid/content/pm/PackageManager;
    .restart local v22    # "change":I
    goto :goto_17e

    .line 1061
    .end local v3    # "userAwarePackageManager":Landroid/content/pm/PackageManager;
    .end local v4    # "newAdditionalSubtypeMap":Lcom/android/server/inputmethod/AdditionalSubtypeMap;
    .end local v6    # "additionalSubtypeChanged":Z
    .end local v7    # "isCurrentUser":Z
    .end local v8    # "additionalSubtypeMap":Lcom/android/server/inputmethod/AdditionalSubtypeMap;
    .end local v9    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    .end local v10    # "curInputMethodId":Ljava/lang/String;
    .end local v11    # "newMethodMap":Lcom/android/server/inputmethod/InputMethodMap;
    .end local v12    # "imesToClearAdditionalSubtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v13    # "newSettings":Lcom/android/server/inputmethod/InputMethodSettings;
    .end local v14    # "curIm":Landroid/view/inputmethod/InputMethodInfo;
    .end local v15    # "changed":Z
    .end local v19    # "si":Landroid/content/pm/ServiceInfo;
    .end local v20    # "methodList":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    .end local v21    # "numImes":I
    .end local v22    # "change":I
    .end local v24    # "userId":I
    .restart local v2    # "userId":I
    :catchall_172
    move-exception v0

    move/from16 v24, v2

    .end local v2    # "userId":I
    .restart local v24    # "userId":I
    goto/16 :goto_1e9

    .line 1031
    .end local v24    # "userId":I
    .restart local v2    # "userId":I
    .local v3, "change":I
    .restart local v4    # "newAdditionalSubtypeMap":Lcom/android/server/inputmethod/AdditionalSubtypeMap;
    .restart local v6    # "additionalSubtypeChanged":Z
    .restart local v7    # "isCurrentUser":Z
    .restart local v8    # "additionalSubtypeMap":Lcom/android/server/inputmethod/AdditionalSubtypeMap;
    .restart local v9    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    .restart local v10    # "curInputMethodId":Ljava/lang/String;
    .restart local v11    # "newMethodMap":Lcom/android/server/inputmethod/InputMethodMap;
    .restart local v12    # "imesToClearAdditionalSubtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v13    # "newSettings":Lcom/android/server/inputmethod/InputMethodSettings;
    .restart local v14    # "curIm":Landroid/view/inputmethod/InputMethodInfo;
    .restart local v15    # "changed":Z
    .restart local v16    # "userAwarePackageManager":Landroid/content/pm/PackageManager;
    .restart local v19    # "si":Landroid/content/pm/ServiceInfo;
    .restart local v20    # "methodList":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    .restart local v21    # "numImes":I
    :catch_177
    move-exception v0

    move/from16 v24, v2

    move/from16 v22, v3

    move-object/from16 v3, v16

    .line 1033
    .end local v2    # "userId":I
    .end local v16    # "userAwarePackageManager":Landroid/content/pm/PackageManager;
    .local v3, "userAwarePackageManager":Landroid/content/pm/PackageManager;
    .restart local v22    # "change":I
    .restart local v24    # "userId":I
    :goto_17e
    if-nez v19, :cond_1bb

    .line 1036
    :try_start_180
    const-string v0, "InputMethodManagerService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v3

    .end local v3    # "userAwarePackageManager":Landroid/content/pm/PackageManager;
    .restart local v16    # "userAwarePackageManager":Landroid/content/pm/PackageManager;
    const-string v3, "Current input method removed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1037
    iget-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService$MyPackageMonitor;->this$0:Lcom/android/server/inputmethod/InputMethodManagerService;

    iget-object v2, v1, Lcom/android/server/inputmethod/InputMethodManagerService$MyPackageMonitor;->this$0:Lcom/android/server/inputmethod/InputMethodManagerService;

    iget v2, v2, Lcom/android/server/inputmethod/InputMethodManagerService;->mBackDisposition:I

    const/4 v3, 0x0

    invoke-static {v0, v3, v2}, Lcom/android/server/inputmethod/InputMethodManagerService;->-$$Nest$mupdateSystemUiLocked(Lcom/android/server/inputmethod/InputMethodManagerService;II)V

    .line 1038
    iget-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService$MyPackageMonitor;->this$0:Lcom/android/server/inputmethod/InputMethodManagerService;

    invoke-static {v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->-$$Nest$mchooseNewDefaultIMELocked(Lcom/android/server/inputmethod/InputMethodManagerService;)Z

    move-result v0

    if-nez v0, :cond_1c8

    .line 1039
    const/4 v15, 0x1

    .line 1040
    const/4 v14, 0x0

    .line 1041
    const-string v0, "InputMethodManagerService"

    const-string v2, "Unsetting current input method"

    invoke-static {v0, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1042
    iget-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService$MyPackageMonitor;->this$0:Lcom/android/server/inputmethod/InputMethodManagerService;

    const-string v2, ""

    invoke-static {v0, v2}, Lcom/android/server/inputmethod/InputMethodManagerService;->-$$Nest$mresetSelectedInputMethodAndSubtypeLocked(Lcom/android/server/inputmethod/InputMethodManagerService;Ljava/lang/String;)V

    goto :goto_1c8

    .line 1033
    .end local v16    # "userAwarePackageManager":Landroid/content/pm/PackageManager;
    .restart local v3    # "userAwarePackageManager":Landroid/content/pm/PackageManager;
    :cond_1bb
    move-object/from16 v16, v3

    .end local v3    # "userAwarePackageManager":Landroid/content/pm/PackageManager;
    .restart local v16    # "userAwarePackageManager":Landroid/content/pm/PackageManager;
    goto :goto_1c8

    .line 1061
    .end local v4    # "newAdditionalSubtypeMap":Lcom/android/server/inputmethod/AdditionalSubtypeMap;
    .end local v6    # "additionalSubtypeChanged":Z
    .end local v7    # "isCurrentUser":Z
    .end local v8    # "additionalSubtypeMap":Lcom/android/server/inputmethod/AdditionalSubtypeMap;
    .end local v9    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    .end local v10    # "curInputMethodId":Ljava/lang/String;
    .end local v11    # "newMethodMap":Lcom/android/server/inputmethod/InputMethodMap;
    .end local v12    # "imesToClearAdditionalSubtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v13    # "newSettings":Lcom/android/server/inputmethod/InputMethodSettings;
    .end local v14    # "curIm":Landroid/view/inputmethod/InputMethodInfo;
    .end local v15    # "changed":Z
    .end local v16    # "userAwarePackageManager":Landroid/content/pm/PackageManager;
    .end local v17    # "newMethodMapWithoutAdditionalSubtypes":Lcom/android/server/inputmethod/InputMethodMap;
    .end local v19    # "si":Landroid/content/pm/ServiceInfo;
    .end local v20    # "methodList":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    .end local v21    # "numImes":I
    .end local v22    # "change":I
    .end local v24    # "userId":I
    .restart local v2    # "userId":I
    .local v3, "newMethodMapWithoutAdditionalSubtypes":Lcom/android/server/inputmethod/InputMethodMap;
    :catchall_1be
    move-exception v0

    move/from16 v24, v2

    move-object/from16 v17, v3

    .end local v2    # "userId":I
    .end local v3    # "newMethodMapWithoutAdditionalSubtypes":Lcom/android/server/inputmethod/InputMethodMap;
    .restart local v17    # "newMethodMapWithoutAdditionalSubtypes":Lcom/android/server/inputmethod/InputMethodMap;
    .restart local v24    # "userId":I
    goto :goto_1e9

    .line 1021
    .end local v17    # "newMethodMapWithoutAdditionalSubtypes":Lcom/android/server/inputmethod/InputMethodMap;
    .end local v24    # "userId":I
    .restart local v2    # "userId":I
    .restart local v3    # "newMethodMapWithoutAdditionalSubtypes":Lcom/android/server/inputmethod/InputMethodMap;
    .restart local v4    # "newAdditionalSubtypeMap":Lcom/android/server/inputmethod/AdditionalSubtypeMap;
    .restart local v6    # "additionalSubtypeChanged":Z
    .restart local v7    # "isCurrentUser":Z
    .restart local v8    # "additionalSubtypeMap":Lcom/android/server/inputmethod/AdditionalSubtypeMap;
    .restart local v9    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    .restart local v10    # "curInputMethodId":Ljava/lang/String;
    .restart local v11    # "newMethodMap":Lcom/android/server/inputmethod/InputMethodMap;
    .restart local v12    # "imesToClearAdditionalSubtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .restart local v13    # "newSettings":Lcom/android/server/inputmethod/InputMethodSettings;
    .restart local v14    # "curIm":Landroid/view/inputmethod/InputMethodInfo;
    .restart local v15    # "changed":Z
    .restart local v20    # "methodList":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    .restart local v21    # "numImes":I
    :cond_1c4
    move/from16 v24, v2

    move-object/from16 v17, v3

    .line 1048
    .end local v2    # "userId":I
    .end local v3    # "newMethodMapWithoutAdditionalSubtypes":Lcom/android/server/inputmethod/InputMethodMap;
    .restart local v17    # "newMethodMapWithoutAdditionalSubtypes":Lcom/android/server/inputmethod/InputMethodMap;
    .restart local v24    # "userId":I
    :cond_1c8
    :goto_1c8
    if-nez v14, :cond_1d2

    .line 1051
    iget-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService$MyPackageMonitor;->this$0:Lcom/android/server/inputmethod/InputMethodManagerService;

    invoke-static {v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->-$$Nest$mchooseNewDefaultIMELocked(Lcom/android/server/inputmethod/InputMethodManagerService;)Z

    move-result v0

    move v15, v0

    goto :goto_1df

    .line 1052
    :cond_1d2
    if-nez v15, :cond_1df

    invoke-virtual {v14}, Landroid/view/inputmethod/InputMethodInfo;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/android/internal/content/PackageMonitor;->isPackageModified(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1df

    .line 1055
    const/4 v15, 0x1

    .line 1058
    :cond_1df
    :goto_1df
    if-eqz v15, :cond_1e7

    .line 1059
    iget-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService$MyPackageMonitor;->this$0:Lcom/android/server/inputmethod/InputMethodManagerService;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/android/server/inputmethod/InputMethodManagerService;->updateFromSettingsLocked(Z)V

    .line 1061
    .end local v4    # "newAdditionalSubtypeMap":Lcom/android/server/inputmethod/AdditionalSubtypeMap;
    .end local v6    # "additionalSubtypeChanged":Z
    .end local v7    # "isCurrentUser":Z
    .end local v8    # "additionalSubtypeMap":Lcom/android/server/inputmethod/AdditionalSubtypeMap;
    .end local v9    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    .end local v10    # "curInputMethodId":Ljava/lang/String;
    .end local v11    # "newMethodMap":Lcom/android/server/inputmethod/InputMethodMap;
    .end local v12    # "imesToClearAdditionalSubtypes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v13    # "newSettings":Lcom/android/server/inputmethod/InputMethodSettings;
    .end local v14    # "curIm":Landroid/view/inputmethod/InputMethodInfo;
    .end local v15    # "changed":Z
    .end local v20    # "methodList":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    .end local v21    # "numImes":I
    :cond_1e7
    monitor-exit v5

    .line 1062
    return-void

    .line 1061
    :goto_1e9
    monitor-exit v5
    :try_end_1ea
    .catchall {:try_start_180 .. :try_end_1ea} :catchall_167

    throw v0
.end method


# virtual methods
.method public onBeginPackageChanges()V
    .registers 1

    .line 925
    invoke-direct {p0}, Lcom/android/server/inputmethod/InputMethodManagerService$MyPackageMonitor;->clearPackageChangeState()V

    .line 926
    return-void
.end method

.method public onFinishPackageChanges()V
    .registers 1

    .line 935
    invoke-direct {p0}, Lcom/android/server/inputmethod/InputMethodManagerService$MyPackageMonitor;->onFinishPackageChangesInternal()V

    .line 936
    invoke-direct {p0}, Lcom/android/server/inputmethod/InputMethodManagerService$MyPackageMonitor;->clearPackageChangeState()V

    .line 937
    return-void
.end method

.method public onHandleForceStop(Landroid/content/Intent;[Ljava/lang/String;IZ)Z
    .registers 19
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "packages"    # [Ljava/lang/String;
    .param p3, "uid"    # I
    .param p4, "doit"    # Z

    .line 893
    move-object v1, p0

    move-object/from16 v2, p2

    const-class v3, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v3

    .line 894
    :try_start_6
    invoke-direct {p0}, Lcom/android/server/inputmethod/InputMethodManagerService$MyPackageMonitor;->isChangingPackagesOfCurrentUserLocked()Z

    move-result v0

    const/4 v4, 0x0

    if-nez v0, :cond_11

    .line 895
    monitor-exit v3

    return v4

    .line 919
    :catchall_f
    move-exception v0

    goto :goto_68

    .line 897
    :cond_11
    iget-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService$MyPackageMonitor;->this$0:Lcom/android/server/inputmethod/InputMethodManagerService;

    invoke-static {v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->-$$Nest$fgetmCurrentUserId(Lcom/android/server/inputmethod/InputMethodManagerService;)I

    move-result v0

    .line 898
    invoke-static {v0}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v0

    .line 899
    .local v0, "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodSettings;->getSelectedInputMethod()Ljava/lang/String;

    move-result-object v5

    .line 900
    .local v5, "curInputMethodId":Ljava/lang/String;
    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodList()Ljava/util/List;

    move-result-object v6

    .line 901
    .local v6, "methodList":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    .line 902
    .local v7, "numImes":I
    if-eqz v5, :cond_66

    .line 903
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_2a
    if-ge v8, v7, :cond_66

    .line 904
    invoke-interface {v6, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/view/inputmethod/InputMethodInfo;

    .line 905
    .local v9, "imi":Landroid/view/inputmethod/InputMethodInfo;
    invoke-virtual {v9}, Landroid/view/inputmethod/InputMethodInfo;->getId()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_63

    .line 906
    array-length v10, v2

    move v11, v4

    :goto_3e
    if-ge v11, v10, :cond_63

    aget-object v12, v2, v11

    .line 907
    .local v12, "pkg":Ljava/lang/String;
    invoke-virtual {v9}, Landroid/view/inputmethod/InputMethodInfo;->getPackageName()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_5f

    .line 908
    const/4 v4, 0x1

    if-nez p4, :cond_51

    .line 909
    monitor-exit v3

    return v4

    .line 911
    :cond_51
    iget-object v10, v1, Lcom/android/server/inputmethod/InputMethodManagerService$MyPackageMonitor;->this$0:Lcom/android/server/inputmethod/InputMethodManagerService;

    const-string v11, ""

    invoke-static {v10, v11}, Lcom/android/server/inputmethod/InputMethodManagerService;->-$$Nest$mresetSelectedInputMethodAndSubtypeLocked(Lcom/android/server/inputmethod/InputMethodManagerService;Ljava/lang/String;)V

    .line 912
    iget-object v10, v1, Lcom/android/server/inputmethod/InputMethodManagerService$MyPackageMonitor;->this$0:Lcom/android/server/inputmethod/InputMethodManagerService;

    invoke-static {v10}, Lcom/android/server/inputmethod/InputMethodManagerService;->-$$Nest$mchooseNewDefaultIMELocked(Lcom/android/server/inputmethod/InputMethodManagerService;)Z

    .line 913
    monitor-exit v3

    return v4

    .line 907
    :cond_5f
    nop

    .line 906
    .end local v12    # "pkg":Ljava/lang/String;
    add-int/lit8 v11, v11, 0x1

    goto :goto_3e

    .line 903
    .end local v9    # "imi":Landroid/view/inputmethod/InputMethodInfo;
    :cond_63
    add-int/lit8 v8, v8, 0x1

    goto :goto_2a

    .line 919
    .end local v0    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    .end local v5    # "curInputMethodId":Ljava/lang/String;
    .end local v6    # "methodList":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    .end local v7    # "numImes":I
    .end local v8    # "i":I
    :cond_66
    monitor-exit v3

    .line 920
    return v4

    .line 919
    :goto_68
    monitor-exit v3
    :try_end_69
    .catchall {:try_start_6 .. :try_end_69} :catchall_f

    throw v0
.end method

.method public onPackageDataCleared(Ljava/lang/String;I)V
    .registers 4
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "uid"    # I

    .line 930
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService$MyPackageMonitor;->mDataClearedPackages:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 931
    return-void
.end method
