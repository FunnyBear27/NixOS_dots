warning: Git tree '/home/ruslan/.config/my_homemanager' is dirty
evaluation warning: The default value of `gtk.gtk4.theme` has changed from `config.gtk.theme` to `null`.
                    You are currently using the legacy default (`config.gtk.theme`) because `home.stateVersion` is less than "26.05".
                    To silence this warning and keep legacy behavior, set:
                      gtk.gtk4.theme = config.gtk.theme;
                    To adopt the new default behavior, set:
                      gtk.gtk4.theme = null;
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'home-manager-generation'
         whose name attribute is located at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/pkgs/stdenv/generic/make-derivation.nix:535:11

       … while evaluating attribute 'buildCommand' of derivation 'home-manager-generation'
         at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … while calling the 'getAttr' builtin
         at «nix-internal»/derivation-internal.nix:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'activation-script'
         whose name attribute is located at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/pkgs/stdenv/generic/make-derivation.nix:535:11

       … while evaluating attribute 'text' of derivation 'activation-script'
         at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/pkgs/build-support/trivial-builders/default.nix:129:13:
          128|             pos
          129|             text
             |             ^
          130|             executable

       … while calling the 'concatStringsSep' builtin
         at «github:nix-community/home-manager/e4419d3123b780d5f4c0bceeace450424387638c?narHash=sha256-dGM%2BQCstz/DyLB68%2BJK5GWyMx4QSqmOJEVgZmy63d/g%3D»/modules/home-environment.nix:780:13:
          779|           if sortedCommands ? result then
          780|             lib.concatStringsSep "\n" (map mkCmd sortedCommands.result)
             |             ^
          781|           else

       … while calling 'mkCmd'
         at «github:nix-community/home-manager/e4419d3123b780d5f4c0bceeace450424387638c?narHash=sha256-dGM%2BQCstz/DyLB68%2BJK5GWyMx4QSqmOJEVgZmy63d/g%3D»/modules/home-environment.nix:773:17:
          772|       let
          773|         mkCmd = res: ''
             |                 ^
          774|           _iNote "Activating %s" "${res.name}"

       … while evaluating the attribute 'data'
         at «github:nix-community/home-manager/e4419d3123b780d5f4c0bceeace450424387638c?narHash=sha256-dGM%2BQCstz/DyLB68%2BJK5GWyMx4QSqmOJEVgZmy63d/g%3D»/modules/lib/dag.nix:100:45:
           99|       {
          100|         result = map (v: { inherit (v) name data; }) sorted.result;
             |                                             ^
          101|       }

       … while evaluating the attribute 'data'
         at «github:nix-community/home-manager/e4419d3123b780d5f4c0bceeace450424387638c?narHash=sha256-dGM%2BQCstz/DyLB68%2BJK5GWyMx4QSqmOJEVgZmy63d/g%3D»/modules/lib/dag.nix:92:21:
           91|         name = n;
           92|         inherit (v) data;
             |                     ^
           93|         after = v.after ++ dagBefore dag n;

       … from call site
         at «github:nix-community/home-manager/e4419d3123b780d5f4c0bceeace450424387638c?narHash=sha256-dGM%2BQCstz/DyLB68%2BJK5GWyMx4QSqmOJEVgZmy63d/g%3D»/modules/lib/dag.nix:92:21:
           91|         name = n;
           92|         inherit (v) data;
             |                     ^
           93|         after = v.after ++ dagBefore dag n;

       … while calling anonymous lambda
         at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/lib/attrsets.nix:1187:17:
         1186|         mapAttrs (
         1187|           name: value:
             |                 ^
         1188|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/lib/attrsets.nix:1188:85:
         1187|           name: value:
         1188|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1189|         );

       … while calling anonymous lambda
         at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/lib/modules.nix:283:71:
          282|           # For definitions that have an associated option
          283|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          284|

       … while evaluating the attribute 'value'
         at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/lib/modules.nix:1166:7:
         1165|     // {
         1166|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1167|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `home.activation.installPackages.data':

       … while evaluating the attribute 'mergedValue'
         at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/lib/modules.nix:1263:5:
         1262|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1263|     mergedValue =
             |     ^
         1264|       if isDefined then

       … while evaluating a branch condition
         at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/lib/modules.nix:1264:7:
         1263|     mergedValue =
         1264|       if isDefined then
             |       ^
         1265|         if type.merge ? v2 then

       … while evaluating the attribute 'values'
         at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/lib/modules.nix:1257:11:
         1256|         {
         1257|           values = defsSorted;
             |           ^
         1258|           inherit (defsFiltered) highestPrio;

       … while evaluating a branch condition
         at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/lib/modules.nix:1228:11:
         1227|           # Avoid sorting if we don't have to.
         1228|           if any (def: def.value._type or "" == "order") defsFiltered.values then
             |           ^
         1229|             sortProperties defsFiltered.values

       … while calling the 'any' builtin
         at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/lib/modules.nix:1228:14:
         1227|           # Avoid sorting if we don't have to.
         1228|           if any (def: def.value._type or "" == "order") defsFiltered.values then
             |              ^
         1229|             sortProperties defsFiltered.values

       … while evaluating the attribute 'values'
         at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/lib/modules.nix:1444:7:
         1443|     {
         1444|       values = map strip (filter (def: getPrio def == highestPrio) defs);
             |       ^
         1445|       inherit highestPrio;

       … while calling the 'map' builtin
         at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/lib/modules.nix:1444:16:
         1443|     {
         1444|       values = map strip (filter (def: getPrio def == highestPrio) defs);
             |                ^
         1445|       inherit highestPrio;

       … while calling the 'filter' builtin
         at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/lib/modules.nix:1444:27:
         1443|     {
         1444|       values = map strip (filter (def: getPrio def == highestPrio) defs);
             |                           ^
         1445|       inherit highestPrio;

       … while calling the 'concatMap' builtin
         at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/lib/modules.nix:1208:26:
         1207|         # Process mkMerge and mkIf properties.
         1208|         defsNormalized = concatMap (
             |                          ^
         1209|           m:

       … while calling anonymous lambda
         at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/lib/modules.nix:1209:11:
         1208|         defsNormalized = concatMap (
         1209|           m:
             |           ^
         1210|           map (

       … while calling the 'map' builtin
         at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/lib/modules.nix:1210:11:
         1209|           m:
         1210|           map (
             |           ^
         1211|             value:

       … while evaluating definitions from `/nix/store/nzkmdvzyg896h6ynkm1fxqh47ihc05kp-source/modules/home-environment.nix':

       … from call site
         at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/lib/modules.nix:1219:80:
         1218|               }
         1219|           ) (addErrorContext "while evaluating definitions from `${m.file}':" (dischargeProperties m.value))
             |                                                                                ^
         1220|         ) defs;

       … while calling 'dischargeProperties'
         at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/lib/modules.nix:1395:5:
         1394|   dischargeProperties =
         1395|     def:
             |     ^
         1396|     if def._type or "" == "merge" then

       … while evaluating a branch condition
         at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/lib/modules.nix:1396:5:
         1395|     def:
         1396|     if def._type or "" == "merge" then
             |     ^
         1397|       concatMap dischargeProperties def.contents

       … while evaluating the attribute 'value'
         at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/lib/modules.nix:848:21:
          847|             inherit (module) file;
          848|             inherit value;
             |                     ^
          849|           }) module.config

       … while calling the 'getAttr' builtin
         at «nix-internal»/derivation-internal.nix:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'home-manager-path'
         whose name attribute is located at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/pkgs/stdenv/generic/make-derivation.nix:535:11

       … while evaluating attribute 'chosenOutputs' of derivation 'home-manager-path'
         at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/pkgs/build-support/buildenv/default.nix:115:9:
          114|
          115|         chosenOutputs = map (drv: {
             |         ^
          116|           paths =

       … while evaluating list element at index 5

       … while evaluating attribute 'paths'
         at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/pkgs/build-support/buildenv/default.nix:116:11:
          115|         chosenOutputs = map (drv: {
          116|           paths =
             |           ^
          117|             # First add the usual output(s): respect if user has chosen explicitly,

       … while evaluating list element at index 0
         at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/pkgs/build-support/buildenv/default.nix:116:11:
          115|         chosenOutputs = map (drv: {
          116|           paths =
             |           ^
          117|             # First add the usual output(s): respect if user has chosen explicitly,

       … while calling the 'getAttr' builtin
         at «nix-internal»/derivation-internal.nix:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nixvim'
         whose name attribute is located at «github:NixOS/nixpkgs/afc5551119aae6eab73a95c1960891cfe63204f6?narHash=sha256-7QiZv0LcW1yIOLo2LNuCQjWon1Z1r99FwK24hbtBOF4%3D»/pkgs/stdenv/generic/make-derivation.nix:535:11

       … while evaluating attribute 'paths' of derivation 'nixvim'
         at «github:NixOS/nixpkgs/afc5551119aae6eab73a95c1960891cfe63204f6?narHash=sha256-7QiZv0LcW1yIOLo2LNuCQjWon1Z1r99FwK24hbtBOF4%3D»/pkgs/build-support/trivial-builders/default.nix:559:9:
          558|         ];
          559|         paths = mapPaths (path: "${path}${stripPrefix}") paths;
             |         ^
          560|         buildCommand = ''

       … while calling anonymous lambda
         at «github:NixOS/nixpkgs/afc5551119aae6eab73a95c1960891cfe63204f6?narHash=sha256-7QiZv0LcW1yIOLo2LNuCQjWon1Z1r99FwK24hbtBOF4%3D»/pkgs/build-support/trivial-builders/default.nix:543:13:
          542|           map (
          543|             path:
             |             ^
          544|             if path == null then

       … from call site
         at «github:NixOS/nixpkgs/afc5551119aae6eab73a95c1960891cfe63204f6?narHash=sha256-7QiZv0LcW1yIOLo2LNuCQjWon1Z1r99FwK24hbtBOF4%3D»/pkgs/build-support/trivial-builders/default.nix:549:15:
          548|             else
          549|               f path
             |               ^
          550|           );

       … while calling anonymous lambda
         at «github:NixOS/nixpkgs/afc5551119aae6eab73a95c1960891cfe63204f6?narHash=sha256-7QiZv0LcW1yIOLo2LNuCQjWon1Z1r99FwK24hbtBOF4%3D»/pkgs/build-support/trivial-builders/default.nix:559:27:
          558|         ];
          559|         paths = mapPaths (path: "${path}${stripPrefix}") paths;
             |                           ^
          560|         buildCommand = ''

       … while calling the 'getAttr' builtin
         at «nix-internal»/derivation-internal.nix:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'neovim-0.12.2'
         whose name attribute is located at «github:NixOS/nixpkgs/afc5551119aae6eab73a95c1960891cfe63204f6?narHash=sha256-7QiZv0LcW1yIOLo2LNuCQjWon1Z1r99FwK24hbtBOF4%3D»/pkgs/stdenv/generic/make-derivation.nix:535:11

       … while evaluating attribute 'postBuild' of derivation 'neovim-0.12.2'
         at «github:NixOS/nixpkgs/afc5551119aae6eab73a95c1960891cfe63204f6?narHash=sha256-7QiZv0LcW1yIOLo2LNuCQjWon1Z1r99FwK24hbtBOF4%3D»/pkgs/applications/editors/neovim/wrapper.nix:280:9:
          279|         # extra actions upon
          280|         postBuild =
             |         ^
          281|           lib.optionalString stdenv.hostPlatform.isLinux ''

       … from call site
         at «github:NixOS/nixpkgs/afc5551119aae6eab73a95c1960891cfe63204f6?narHash=sha256-7QiZv0LcW1yIOLo2LNuCQjWon1Z1r99FwK24hbtBOF4%3D»/pkgs/applications/editors/neovim/wrapper.nix:292:13:
          291|           ''
          292|           + lib.optionalString (manifestRc != null) (
             |             ^
          293|             let

       … while calling 'optionalString'
         at «github:NixOS/nixpkgs/afc5551119aae6eab73a95c1960891cfe63204f6?narHash=sha256-7QiZv0LcW1yIOLo2LNuCQjWon1Z1r99FwK24hbtBOF4%3D»/lib/strings.nix:767:26:
          766|   */
          767|   optionalString = cond: string: if cond then string else "";
             |                          ^
          768|

       … while evaluating a branch condition
         at «github:NixOS/nixpkgs/afc5551119aae6eab73a95c1960891cfe63204f6?narHash=sha256-7QiZv0LcW1yIOLo2LNuCQjWon1Z1r99FwK24hbtBOF4%3D»/pkgs/applications/editors/neovim/wrapper.nix:151:26:
          150|
          151|         wrapperArgsStr = if lib.isString wrapperArgs then wrapperArgs else lib.escapeShellArgs wrapperArgs;
             |                          ^
          152|

       … while calling the 'isString' builtin
         at «github:NixOS/nixpkgs/afc5551119aae6eab73a95c1960891cfe63204f6?narHash=sha256-7QiZv0LcW1yIOLo2LNuCQjWon1Z1r99FwK24hbtBOF4%3D»/pkgs/applications/editors/neovim/wrapper.nix:151:29:
          150|
          151|         wrapperArgsStr = if lib.isString wrapperArgs then wrapperArgs else lib.escapeShellArgs wrapperArgs;
             |                             ^
          152|

       … while calling the 'concatStringsSep' builtin
         at «github:nix-community/nixvim/7986a276960b4dfaed9bb2c3c438b5ba71ae08f1?narHash=sha256-DFwjggMV%2BnzCZpwK6Obxj9F%2BP59rbLVowGqHETfctBk%3D»/modules/top-level/output.nix:279:26:
          278|
          279|       extraWrapperArgs = builtins.concatStringsSep " " (
             |                          ^
          280|         # Setting environment variables in the wrapper

       … from call site
         at «github:nix-community/nixvim/7986a276960b4dfaed9bb2c3c438b5ba71ae08f1?narHash=sha256-DFwjggMV%2BnzCZpwK6Obxj9F%2BP59rbLVowGqHETfctBk%3D»/modules/top-level/output.nix:289:13:
          288|         ) config.env)
          289|         ++ (optional (
             |             ^
          290|           config.extraPackages != [ ]

       … while calling 'optional'
         at «github:NixOS/nixpkgs/afc5551119aae6eab73a95c1960891cfe63204f6?narHash=sha256-7QiZv0LcW1yIOLo2LNuCQjWon1Z1r99FwK24hbtBOF4%3D»/lib/lists.nix:785:20:
          784|   */
          785|   optional = cond: elem: if cond then [ elem ] else [ ];
             |                    ^
          786|

       … while evaluating a branch condition
         at «github:NixOS/nixpkgs/afc5551119aae6eab73a95c1960891cfe63204f6?narHash=sha256-7QiZv0LcW1yIOLo2LNuCQjWon1Z1r99FwK24hbtBOF4%3D»/lib/lists.nix:785:26:
          784|   */
          785|   optional = cond: elem: if cond then [ elem ] else [ ];
             |                          ^
          786|

       … from call site
         at «github:nix-community/nixvim/7986a276960b4dfaed9bb2c3c438b5ba71ae08f1?narHash=sha256-DFwjggMV%2BnzCZpwK6Obxj9F%2BP59rbLVowGqHETfctBk%3D»/modules/top-level/output.nix:290:11:
          289|         ++ (optional (
          290|           config.extraPackages != [ ]
             |           ^
          291|         ) ''--prefix PATH : "${lib.makeBinPath config.extraPackages}"'')

       … while calling anonymous lambda
         at «github:NixOS/nixpkgs/afc5551119aae6eab73a95c1960891cfe63204f6?narHash=sha256-7QiZv0LcW1yIOLo2LNuCQjWon1Z1r99FwK24hbtBOF4%3D»/lib/attrsets.nix:1187:17:
         1186|         mapAttrs (
         1187|           name: value:
             |                 ^
         1188|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value

       … from call site
         at «github:NixOS/nixpkgs/afc5551119aae6eab73a95c1960891cfe63204f6?narHash=sha256-7QiZv0LcW1yIOLo2LNuCQjWon1Z1r99FwK24hbtBOF4%3D»/lib/attrsets.nix:1188:85:
         1187|           name: value:
         1188|           if isAttrs value && cond value then recurse (path ++ [ name ]) value else f (path ++ [ name ]) value
             |                                                                                     ^
         1189|         );

       … while calling anonymous lambda
         at «github:NixOS/nixpkgs/afc5551119aae6eab73a95c1960891cfe63204f6?narHash=sha256-7QiZv0LcW1yIOLo2LNuCQjWon1Z1r99FwK24hbtBOF4%3D»/lib/modules.nix:283:71:
          282|           # For definitions that have an associated option
          283|           declaredConfig = mapAttrsRecursiveCond (v: !isOption v) (_: v: v.value) options;
             |                                                                       ^
          284|

       … while evaluating the attribute 'value'
         at «github:NixOS/nixpkgs/afc5551119aae6eab73a95c1960891cfe63204f6?narHash=sha256-7QiZv0LcW1yIOLo2LNuCQjWon1Z1r99FwK24hbtBOF4%3D»/lib/modules.nix:1166:7:
         1165|     // {
         1166|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1167|       inherit (res.defsFinal') highestPrio;

       … while evaluating the option `programs.nixvim.extraPackages':

       … while calling the 'filter' builtin
         at «github:NixOS/nixpkgs/afc5551119aae6eab73a95c1960891cfe63204f6?narHash=sha256-7QiZv0LcW1yIOLo2LNuCQjWon1Z1r99FwK24hbtBOF4%3D»/lib/modules.nix:1157:35:
         1156|       # yield a value computed from the definitions
         1157|       value = if opt ? apply then opt.apply res.mergedValue else res.mergedValue;
             |                                   ^
         1158|

       … while evaluating the attribute 'mergedValue'
         at «github:NixOS/nixpkgs/afc5551119aae6eab73a95c1960891cfe63204f6?narHash=sha256-7QiZv0LcW1yIOLo2LNuCQjWon1Z1r99FwK24hbtBOF4%3D»/lib/modules.nix:1263:5:
         1262|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
         1263|     mergedValue =
             |     ^
         1264|       if isDefined then

       … while evaluating the attribute 'value'
         at «github:NixOS/nixpkgs/afc5551119aae6eab73a95c1960891cfe63204f6?narHash=sha256-7QiZv0LcW1yIOLo2LNuCQjWon1Z1r99FwK24hbtBOF4%3D»/lib/types.nix:773:13:
          772|             headError = checkDefsForError check loc defs;
          773|             value = map (x: x.optionalValue.value or x.mergedValue) evals;
             |             ^
          774|             valueMeta.list = map (v: v.checkedAndMerged.valueMeta) evals;

       … while calling the 'map' builtin
         at «github:NixOS/nixpkgs/afc5551119aae6eab73a95c1960891cfe63204f6?narHash=sha256-7QiZv0LcW1yIOLo2LNuCQjWon1Z1r99FwK24hbtBOF4%3D»/lib/types.nix:773:21:
          772|             headError = checkDefsForError check loc defs;
          773|             value = map (x: x.optionalValue.value or x.mergedValue) evals;
             |                     ^
          774|             valueMeta.list = map (v: v.checkedAndMerged.valueMeta) evals;

       … while calling the 'filter' builtin
         at «github:NixOS/nixpkgs/afc5551119aae6eab73a95c1960891cfe63204f6?narHash=sha256-7QiZv0LcW1yIOLo2LNuCQjWon1Z1r99FwK24hbtBOF4%3D»/lib/types.nix:754:21:
          753|           let
          754|             evals = filter (x: x.optionalValue ? value) (
             |                     ^
          755|               concatLists (

       … while calling anonymous lambda
         at «github:NixOS/nixpkgs/afc5551119aae6eab73a95c1960891cfe63204f6?narHash=sha256-7QiZv0LcW1yIOLo2LNuCQjWon1Z1r99FwK24hbtBOF4%3D»/lib/types.nix:754:29:
          753|           let
          754|             evals = filter (x: x.optionalValue ? value) (
             |                             ^
          755|               concatLists (

       … while evaluating the attribute 'optionalValue'
         at «github:NixOS/nixpkgs/afc5551119aae6eab73a95c1960891cfe63204f6?narHash=sha256-7QiZv0LcW1yIOLo2LNuCQjWon1Z1r99FwK24hbtBOF4%3D»/lib/modules.nix:1329:5:
         1328|
         1329|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |     ^
         1330|   };

       … while evaluating a branch condition
         at «github:NixOS/nixpkgs/afc5551119aae6eab73a95c1960891cfe63204f6?narHash=sha256-7QiZv0LcW1yIOLo2LNuCQjWon1Z1r99FwK24hbtBOF4%3D»/lib/modules.nix:1329:21:
         1328|
         1329|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |                     ^
         1330|   };

       … while evaluating a branch condition
         at «github:NixOS/nixpkgs/afc5551119aae6eab73a95c1960891cfe63204f6?narHash=sha256-7QiZv0LcW1yIOLo2LNuCQjWon1Z1r99FwK24hbtBOF4%3D»/lib/modules.nix:1240:7:
         1239|       # above are lazy and thus never forced on this branch.
         1240|       if
             |       ^
         1241|         length defs == 1

       … in the right operand of the AND (&&) operator
         at «github:NixOS/nixpkgs/afc5551119aae6eab73a95c1960891cfe63204f6?narHash=sha256-7QiZv0LcW1yIOLo2LNuCQjWon1Z1r99FwK24hbtBOF4%3D»/lib/modules.nix:1242:9:
         1241|         length defs == 1
         1242|         && (
             |         ^
         1243|           let

       … while evaluating definitions from `/nix/store/3am5qv1jgljq8xhc61jj2vmm4arkjdnk-source/modules/cli/nixvim/nixvim.nix':

       … in the argument of the not operator
         at «github:NixOS/nixpkgs/afc5551119aae6eab73a95c1960891cfe63204f6?narHash=sha256-7QiZv0LcW1yIOLo2LNuCQjWon1Z1r99FwK24hbtBOF4%3D»/lib/modules.nix:1247:31:
         1246|           addErrorContext "while evaluating definitions from `${d.file}':" (
         1247|             !(isAttrs d.value && d.value ? _type)
             |                               ^
         1248|           )

       … in the left operand of the AND (&&) operator
         at «github:NixOS/nixpkgs/afc5551119aae6eab73a95c1960891cfe63204f6?narHash=sha256-7QiZv0LcW1yIOLo2LNuCQjWon1Z1r99FwK24hbtBOF4%3D»/lib/modules.nix:1247:31:
         1246|           addErrorContext "while evaluating definitions from `${d.file}':" (
         1247|             !(isAttrs d.value && d.value ? _type)
             |                               ^
         1248|           )

       … while calling the 'isAttrs' builtin
         at «github:NixOS/nixpkgs/afc5551119aae6eab73a95c1960891cfe63204f6?narHash=sha256-7QiZv0LcW1yIOLo2LNuCQjWon1Z1r99FwK24hbtBOF4%3D»/lib/modules.nix:1247:15:
         1246|           addErrorContext "while evaluating definitions from `${d.file}':" (
         1247|             !(isAttrs d.value && d.value ? _type)
             |               ^
         1248|           )

       … while evaluating the attribute 'value'
         at «github:NixOS/nixpkgs/afc5551119aae6eab73a95c1960891cfe63204f6?narHash=sha256-7QiZv0LcW1yIOLo2LNuCQjWon1Z1r99FwK24hbtBOF4%3D»/lib/types.nix:763:25:
          762|                         inherit (def) file;
          763|                         value = def';
             |                         ^
          764|                       }

       … while calling the 'elemAt' builtin
         at «github:NixOS/nixpkgs/afc5551119aae6eab73a95c1960891cfe63204f6?narHash=sha256-7QiZv0LcW1yIOLo2LNuCQjWon1Z1r99FwK24hbtBOF4%3D»/lib/lists.nix:347:43:
          346|   */
          347|   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
             |                                           ^
          348|

       … from call site
         at /home/ruslan/.config/my_homemanager/modules/cli/nixvim/nixvim.nix:18:4:
           17|                        texlab
           18|                    nodePackages.vscode-langservers-extracted
             |    ^
           19|

       … while calling anonymous lambda
         at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/pkgs/top-level/aliases.nix:222:31:
          221|   mapAliases =
          222|     aliases: lib.mapAttrs (n: alias: removeRecurseForDerivations (checkInPkgs n alias)) aliases;
             |                               ^
          223|

       … from call site
         at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/pkgs/top-level/aliases.nix:222:38:
          221|   mapAliases =
          222|     aliases: lib.mapAttrs (n: alias: removeRecurseForDerivations (checkInPkgs n alias)) aliases;
             |                                      ^
          223|

       … while calling 'removeRecurseForDerivations'
         at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/pkgs/top-level/aliases.nix:26:5:
           25|   removeRecurseForDerivations =
           26|     alias:
             |     ^
           27|     if alias.recurseForDerivations or false then

       … while evaluating a branch condition
         at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/pkgs/top-level/aliases.nix:27:5:
           26|     alias:
           27|     if alias.recurseForDerivations or false then
             |     ^
           28|       lib.removeAttrs alias [ "recurseForDerivations" ]

       … from call site
         at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/pkgs/top-level/aliases.nix:222:67:
          221|   mapAliases =
          222|     aliases: lib.mapAttrs (n: alias: removeRecurseForDerivations (checkInPkgs n alias)) aliases;
             |                                                                   ^
          223|

       … while calling 'checkInPkgs'
         at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/pkgs/top-level/aliases.nix:218:8:
          217|   checkInPkgs =
          218|     n: alias:
             |        ^
          219|     if builtins.hasAttr n super then abort "Alias ${n} is still in all-packages.nix" else alias;

       … while calling the 'throw' builtin
         at «github:NixOS/nixpkgs/549bd84d6279f9852cae6225e372cc67fb91a4c1?narHash=sha256-hGdgeU2Nk87RAuZyYjyDjFL6LK7dAZN5RE9%2BhrDTkDU%3D»/pkgs/top-level/aliases.nix:1526:18:
         1525|   node2nix = throw "node2nix has been removed because it was only used to maintain the now-removed nodePackages set. Use the newer builders in nixpkgs instead, such as buildNpmPackage"; # Added 2026-03-03
         1526|   nodePackages = throw "nodePackages has been removed. Many packages are now available at the top level (e.g. `pkgs.package-name`). Check on https://search.nixos.org to see if the package is still available."; # Added 2026-03-03
             |                  ^
         1527|   nodePackages_latest = throw "nodePackages has been removed. Many packages are now available at the top level (e.g. `pkgs.package-name`). Check on https://search.nixos.org to see if the package is still available."; # Added 2026-03-03

       error: nodePackages has been removed. Many packages are now available at the top level (e.g. `pkgs.package-name`). Check on https://search.nixos.org to see if the package is still available.
