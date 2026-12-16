## Présentation générale du projet

Vous maîtrisez déjà l'architecture d'agents IA en Python, les API asynchrones et la création d'interfaces réactives avec React et TypeScript.  
Vous entamez aujourd'hui une transition majeure : le passage au développement **Mobile Natif Android** avec **Kotlin** et **Jetpack Compose**.

Pourquoi le natif à l'ère de l'IA ? Parce qu'un agent IA moderne ne vit plus seulement dans un onglet de navigateur. Il doit s'exécuter au plus près de l'utilisateur, avec une latence minimale, une gestion fine des threads matériels et une interface fluide à 120 FPS. 

Durant cette première semaine, nous adoptons une approche **fortement guidée (pas-à-pas)**. Nous n'allons pas réapprendre à programmer : nous allons **mapper vos modèles mentaux existants** (TypeScript, Python, React Hooks) vers l'écosystème Kotlin/JVM. Les trois premiers jours seront consacrés à la maîtrise du langage Kotlin pur (typage, modélisation d'états d'agents, concurrence avec les Coroutines) dans un bac à sable léger, avant de basculer les Jours 4 et 5 sur Android Studio pour construire votre première interface déclarative connectée au réseau avec Jetpack Compose.

**Le regard croisé :**
*   **Pour les Juniors (en Mobile) :** Venant de JavaScript ou Python, le compilateur Kotlin va d'abord vous sembler intransigeant.  
Vous aurez la tentation de contourner le typage strict ou de forcer le déballage des valeurs nulles avec l'opérateur `!!` pour "faire compiler vite". C'est un piège fatal.  
En mobile, une application qui plante (`Crash`) est désinstallée en 30 secondes par l'utilisateur. Vous ne pouvez pas pousser un *hotfix* en production en 2 minutes comme sur Vercel : chaque mise à jour passe par la validation du Google Play Store. Le compilateur est votre meilleur allié.

*   **Pour les Seniors :** L'enjeu de cette semaine est de comprendre comment Kotlin résout élégamment deux problèmes historiques de l'ingénierie logicielle : le *Billion Dollar Mistake* (la référence `null`) via son système de types, et le *Callback Hell* / blocage du Thread UI via la concurrence structurée (Coroutines).  
Vous découvrirez également comment Jetpack Compose dépasse le modèle de *Virtual DOM* de React grâce à un compilateur dédié qui génère un graphe d'exécution ultra-optimisé directement sur le matériel mobile.

---

## Ressources à consulter 

*   [**Concept 1 (Jour 1) :** Syntaxe Kotlin, Typage Statique et le Bouclier de la Null Safety.](/rltoken/qkpMf28oqdxgyzgCgNM0ag)
*   [**Concept 2 (Jour 2) :** Modélisation de domaine : Data Classes, Sealed Interfaces et Scope Functions.](/rltoken/l5lpWMkSzKDiaIQdp6wXpQ)
*   [**Concept 3 (Jour 3) :** Concurrence Structurée : Asynchronisme avec les Coroutines Kotlin.](/rltoken/Xknbe7wFrOozUe65ctV1jg)
*   [**Concept 4 (Jour 4) :** De React à Jetpack Compose : L'UI Déclarative Native.](/rltoken/lCjnutNqk35fyxymcj7jLQ)
*   [**Concept 5 (Jour 5) :** Cycle de Recomposition, State Hoisting et Client Réseau Ktor.](/rltoken/SFQsHW4BG4jDQRJ_ItgF7A)

--- 

## Objectifs d'apprentissage

*   Transposer ses acquis TypeScript/Python vers la syntaxe idiomatique de Kotlin (`val`/`var`, inférence de type, expressions `when`).
*   Garantir zéro `NullPointerException` au runtime grâce aux types nullables (`?`), à l'opérateur Elvis (`?:`) et aux *Smart Casts*.
*   Modéliser les états déterministes d'un agent IA (Thinking, ToolCall, Response, Error) avec les `data class` et `sealed interface`.
*   Remplacer le modèle `async/await` (Event Loop JS / asyncio Python) par le modèle multi-threadé des **Coroutines Kotlin** (`suspend`, `Dispatchers.IO`, `Dispatchers.Main`).
*   Concevoir une interface mobile déclarative avec **Jetpack Compose**, gérer son état réactif (`remember`, `mutableStateOf`) et consommer une API REST avec **Ktor Client**.

---

## Prérequis 

*   **JDK :** Java Development Kit 17 ou 21 installé (`java -version` pour vérifier).
*   **IDE :** **Android Studio** (version *Ladybug 2024.2+* ou supérieure recommandée). Il servira à la fois d'éditeur Kotlin pur (Jours 1 à 3) et d'environnement Android complet avec émulateur (Jours 4 et 5).
*   **SDK Android :** API Level 34 ou 35 (installé via le SDK Manager d'Android Studio au Jour 4).
*   **Git :** Pour versionner vos travaux quotidiens.

---

## Kit de Démarrage

Vous venez de rejoindre l'équipe d'ingénierie de **CortexFlow**, une startup qui développe un orchestrateur d'agents IA autonomes.  
L'équipe Backend (Python/FastAPI) et l'équipe Web (React) ont déjà livré leurs briques.  
Votre mission pour cette première semaine est de construire le moteur logique en Kotlin (le **Cortex Core**) puis de l'intégrer dans un premier prototype d'application Android (**Cortex Pocket**).

Voici votre espace de travail de départ pour les 3 premiers jours (le module Android complet sera généré au Jour 4).

**Arborescence à recréer sur votre poste :**

```text
Kotlin_Foundations_Compose/
├── README.md
├── build.gradle.kts
├── settings.gradle.kts
└── src/
    └── main/
        └── kotlin/
            └── com/
                └── cortexflow/
                    └── core/
                        └── Main.kt
```

**`settings.gradle.kts`**

```kotlin
rootProject.name = "CortexFlow-Core"
```

**`build.gradle.kts`**

```kotlin
plugins {
    kotlin("jvm") version "2.0.21"
    application
}

group = "com.cortexflow"
version = "1.0-SNAPSHOT"

repositories {
    mavenCentral()
}

dependencies {
    // Nous décommenterons cette ligne au Jour 3 pour les Coroutines :
    // implementation("org.jetbrains.kotlinx:kotlinx-coroutines-core:1.9.0")
    testImplementation(kotlin("test"))
}

kotlin {
    jvmToolchain(17)
}

application {
    mainClass.set("com.cortexflow.core.MainKt")
}
```

**`src/main/kotlin/com/cortexflow/core/Main.kt`**

```kotlin
package com.cortexflow.core

fun main() {
    println("🚀 CortexFlow Core Engine - Initialisation...")
}
```

**`README.md`**

```markdown
# CortexFlow - Semaine 1 (Fondations Kotlin & Compose)
Ce dépôt contient les exercices fondamentaux de prise en main de Kotlin (Jours 1 à 3) 
ainsi que le premier prototype Jetpack Compose (Jours 4 à 5).
```

---

# Tasks

## 0. Initialisation du Cockpit et Premier Run

**Objectif :** Configurer votre projet Kotlin dans Android Studio (ou IntelliJ IDEA), vérifier que la JVM 17+ compile votre code et exécuter votre point d'entrée.

**Instructions pas-à-pas :**
1. Créez le dossier `Kotlin_Foundations_Compose` sur votre machine et reproduisez exactement l'arborescence et les 4 fichiers (`settings.gradle.kts`, `build.gradle.kts`, `Main.kt`, `README.md`) fournis dans le **Kit de Démarrage** du projet. 

2. Ouvrez **Android Studio**, cliquez sur **Open** et sélectionnez le dossier `Kotlin_Foundations_Compose`. 

3. Laissez Gradle synchroniser le projet (une barre de progression apparaît en bas à droite : *Gradle Sync*). La première fois, cela peut prendre 1 à 2 minutes pour télécharger le compilateur Kotlin 2.0. 


4. Ouvrez `src/main/kotlin/com/cortexflow/core/Main.kt`. Vous verrez une petite icône verte **Play (▶️)** dans la gouttière à gauche de `fun main()`. Cliquez dessus et sélectionnez **Run 'MainKt'**. 

---

**✅ Protocole de Self-Validation :**
Dans la console d'exécution (*Run tool window*) en bas de votre IDE (ou en tapant `./gradlew run` dans votre terminal), vous devez obtenir exactement :
```text
🚀 CortexFlow Core Engine - Initialisation...

Process finished with exit code 0
```

---

## 1. Le Formateur de Configuration d'Agent (`val`, `var`, `when` et Expressions)

**Objectif :** Manipuler l'inférence de types, les valeurs par défaut des paramètres de fonctions et utiliser `when` comme une expression retournant une valeur.

**Parallèle Fullstack :** En Python ou TypeScript, vous utilisez souvent des dictionnaires ou des `switch` verbeux pour associer un niveau de raisonnement à une température de LLM. En Kotlin, une fonction à expression unique couplée à `when` permet d'écrire cela de manière purement fonctionnelle et typée.

**Instructions pas-à-pas :**
1. Dans le package `com.cortexflow.core` (le même dossier que `Main.kt`), créez un nouveau fichier Kotlin nommé `AgentConfig.kt`. 


2. Déclarez le package tout en haut du fichier :
```kotlin
package com.cortexflow.core
``` 


3. Créez une fonction **à expression unique** (sans accolades `{}` ni mot-clé `return`, en utilisant `=`) nommée `resolveTemperature` qui prend un paramètre `mode: String` et retourne un `Double` grâce à l'expression `when` :
    * Si `mode` vaut `"CREATIVE"`, retourner `0.9`
    * Si `mode` vaut `"BALANCED"`, retourner `0.5`
    * Si `mode` vaut `"PRECISE"` ou `"CODING"` (astuce : séparez deux valeurs par une virgule dans la même branche `when`), retourner `0.1`
    * Dans tous les autres cas (`else`), retourner `0.7`  
  
    
4. En dessous, écrivez une fonction `buildSystemHeader` avec la signature suivante :  

```kotlin
fun buildSystemHeader(
    agentName: String,
    model: String = "claude-3-7-sonnet",
    mode: String = "PRECISE",
    maxTokens: Int = 4096
): String
```


5. À l'intérieur de `buildSystemHeader` :
    * Déclarez une variable immuable `temp` qui récupère le résultat de `resolveTemperature(mode)`.
    * Déclarez une variable immuable `tokenCategory` via une expression `if / else` directe : si `maxTokens > 8000`, elle vaut `"LONG_CONTEXT"`, sinon `"STANDARD_CONTEXT"`.
    *  Retournez la chaîne formatée suivante à l'aide des *String Templates* (`$` et `${}`) :
     `"AGENT[$agentName] | MODEL[$model] | MODE[${mode.uppercase()}(temp=$temp)] | CTX[$tokenCategory:$maxTokens]"` 
         

6. Dans `Main.kt`, modifiez la fonction `main()` pour tester votre code :

```kotlin
package com.cortexflow.core

fun main() {
    println("🚀 CortexFlow Core Engine - Initialisation...")
    println(buildSystemHeader(agentName = "CoderBot"))
    println(buildSystemHeader("CreativeWriter", model = "gpt-4o", mode = "CREATIVE", maxTokens = 16384))
    println(buildSystemHeader("FallbackBot", mode = "UNKNOWN_MODE"))
}
```

*(Remarquez au passage l'utilisation des **arguments nommés** `agentName = ...`, exactement comme en Python !)*

---

**✅ Protocole de Self-Validation :**
Exécutez `Main.kt`. La sortie console doit correspondre caractère pour caractère à ceci :
```text
🚀 CortexFlow Core Engine - Initialisation...
AGENT[CoderBot] | MODEL[claude-3-7-sonnet] | MODE[PRECISE(temp=0.1)] | CTX[STANDARD_CONTEXT:4096]
AGENT[CreativeWriter] | MODEL[gpt-4o] | MODE[CREATIVE(temp=0.9)] | CTX[LONG_CONTEXT:16384]
AGENT[FallbackBot] | MODEL[claude-3-7-sonnet] | MODE[UNKNOWN_MODE(temp=0.7)] | CTX[STANDARD_CONTEXT:4096]
```

---

## 2. Le Pare-Feu de Null Safety (`?.`, `?:` et Zéro `!!`)

**Objectif :** Nettoyer et sécuriser des entrées/sorties d'API d'agents potentiellement `null` ou vides sans jamais faire planter la JVM.

**Parallèle Fullstack :** En JavaScript, une chaîne vide `""` et `null` sont tous deux *falsy* (`if (!str)`). **Attention :** en Kotlin, il n'existe pas de concept de *truthy/falsy* ! Une condition `if` n'accepte qu'un strict `Boolean` (`true` ou `false`). Un `String?` peut donc être soit `null`, soit vide `""`, soit rempli d'espaces `"   "`.

**Instructions pas-à-pas :**
1. Créez un fichier `PayloadSanitizer.kt` dans `com.cortexflow.core`.

2. Ajoutez la déclaration de package `package com.cortexflow.core`.

3. Nous allons créer une fonction `sanitizeUserPrompt(rawPrompt: String?): String` qui nettoie le message envoyé par l'utilisateur avant de l'envoyer au LLM. Suivez cette logique :

    ```kotlin
    package com.cortexflow.core

    fun sanitizeUserPrompt(rawPrompt: String?): String {
            // Étape 1 : Utilisez le Safe Call (?.) pour appeler .trim() sur rawPrompt.
            // Étape 2 : Chaînez avec .takeIf { it.isNotEmpty() } 
            // (Astuce Kotlin : takeIf renvoie la chaîne si la condition est vraie, ou 'null' si elle est vide !)
            // Étape 3 : Utilisez l'opérateur Elvis (?:) pour retourner "[EMPTY_PROMPT_ABORT]" si le résultat est null.
            return rawPrompt?.trim()?.takeIf { it.isNotEmpty() } ?: "[EMPTY_PROMPT_ABORT]"
    }
    ``` 

4. Maintenant, à vous de coder la fonction suivante dans le même fichier, **sans aucun `if/else` et sans jamais utiliser `!!`**, uniquement avec `?.` et `?:` :
    * **Signature :** `fun extractToolParameter(paramName: String?, rawValue: String?, defaultValue: String = "default"): String`
    *  **Règles métier :**
        *  Si `paramName` est `null` (ou vide après un `.trim()`), la fonction doit retourner immédiatement `"ERROR: INVALID_PARAM_NAME"` (utilisez une *Guard Clause* avec Elvis : `val cleanName = paramName?.trim()?.takeIf { it.isNotEmpty() } ?: return "ERROR: INVALID_PARAM_NAME"`
        *  Nettoyez `rawValue` avec `.trim()` (via `?.`). Si le résultat est `null` ou vide, remplacez-le par `defaultValue` grâce à l'opérateur Elvis `?:`.
        *  Retournez la chaîne `"$cleanName=$resolvedValue"`.

5. Ajoutez ces tests à la suite de votre `Main.kt` : 

    ```kotlin
    println("--- Tests Tâche 2 : Null Safety ---")
    println(sanitizeUserPrompt("   Explique-moi les Coroutines   "))
    println(sanitizeUserPrompt("     "))
    println(sanitizeUserPrompt(null))

    println(extractToolParameter("query", "  kotlin null safety  "))
    println(extractToolParameter("timeout", null, defaultValue = "30s"))
    println(extractToolParameter("   ", "valeur"))
    println(extractToolParameter(null, "valeur"))
    ```

---

**✅ Protocole de Self-Validation :**
Exécutez `Main.kt`. Les lignes affichées sous `--- Tests Tâche 2 : Null Safety ---` doivent être exactement :
```text
--- Tests Tâche 2 : Null Safety ---
Explique-moi les Coroutines
[EMPTY_PROMPT_ABORT]
[EMPTY_PROMPT_ABORT]
query=kotlin null safety
timeout=30s
ERROR: INVALID_PARAM_NAME
ERROR: INVALID_PARAM_NAME
```

---

## 3. Le Routeur de Réponses MCP avec Smart Casts (`Any?`, `is`)

**Objectif :** Exploiter le mécanisme de **Smart Cast** du compilateur Kotlin en combinant l'expression `when` et la vérification de type `is`.

**Contexte :** Lorsqu'un serveur MCP (Model Context Protocol) répond à un outil, la valeur brute désérialisée dynamiquement peut être de type `Any?` (équivalent de `unknown` en TypeScript) : une `String` (texte), un `Int` (code retour), un `Boolean` (statut), ou `null`.

**Instructions pas-à-pas :**
1. Dans `PayloadSanitizer.kt`, ajoutez une fonction `routeMcpResponse(response: Any?): String`.

2. Utilisez un `return when (response)` pour inspecter `response` :
    * Si `response == null` -> retourner `"MCP_NULL: Aucune donnée reçue du serveur"`
    * Si `response is String` -> Grâce au **Smart Cast**, Kotlin sait désormais que `response` est une `String` dans cette branche ! Vous pouvez appeler directement `.length` et `.trim()` dessus sans aucun cast manuel : retourner `"MCP_TEXT(${response.length} chars): ${response.trim()}"`
    * Si `response is Int` -> Grâce au Smart Cast, vous pouvez comparer `response` directement avec un nombre :Utilisez un `if/else` en une ligne : si `response == 0`, retourner `"MCP_EXIT_CODE: SUCCESS (0)"`, sinon `"MCP_EXIT_CODE: FAILURE ($response)"`.
    * Si `response is Boolean` -> retourner `"MCP_FLAG: ${if (response) "ENABLED" else "DISABLED"}"`
    * Dans la branche `else` -> retourner `"MCP_UNKNOWN_TYPE: ${response::class.simpleName}"` (affiche le nom du type inconnu).

3. Ajoutez ces appels à la fin de `Main.kt` :

```kotlin
println("--- Tests Tâche 3 : Smart Casts ---")
println(routeMcpResponse(null))
println(routeMcpResponse("  Fichier main.py lu avec succès  "))
println(routeMcpResponse(0))
println(routeMcpResponse(127))
println(routeMcpResponse(true))
println(routeMcpResponse(3.14159))
```

---

**✅ Protocole de Self-Validation :**
Exécutez `Main.kt`. La sortie de la Tâche 3 doit être strictement identique à :
```text
--- Tests Tâche 3 : Smart Casts ---
MCP_NULL: Aucune donnée reçue du serveur
MCP_TEXT(34 chars): Fichier main.py lu avec succès
MCP_EXIT_CODE: SUCCESS (0)
MCP_EXIT_CODE: FAILURE (127)
MCP_FLAG: ENABLED
MCP_UNKNOWN_TYPE: Double
```

---

## 4. Quiz validation Day 1

Quiz de validation — Jour 1

---

## 5. Modélisation Immuable avec `data class` et `.copy()`

**Objectif :** Créer les modèles de données immuables d'une session d'agent IA, vérifier l'égalité structurelle (`==`), utiliser la déstructuration et mettre à jour un état par copie (`.copy()`).

**Parallèle Fullstack :** En React/Redux ou Zustand, vous ne mutez jamais un objet d'état directement (`state.tokens += 10` est interdit), vous créez un nouvel objet (`{ ...state, tokens: state.tokens + 10 }`). En Kotlin, c'est exactement le rôle des `data class` dont toutes les propriétés sont des `val`, mises à jour via `.copy()`.

**Instructions pas-à-pas :**
1. Ouvrez votre projet `CortexFlow-Core` dans Android Studio. 

2. Dans le package `com.cortexflow.core`, créez un nouveau fichier nommé `AgentModels.kt`. 

3. Ajoutez la déclaration du package en haut du fichier :

```kotlin
package com.cortexflow.core
``` 

4. Déclarez une `data class` nommée `ToolCallSpec` avec deux propriétés immuables (`val`) :
    * `toolName: String`
    * `argumentsJson: String` 

 
 
5. Déclarez une `data class` nommée `SessionContext` avec quatre propriétés immuables (`val`) :
    * `sessionId: String`
    *  `agentName: String`
    *   `consumedTokens: Int = 0` (valeur par défaut `0`)
    *   `activeTool: ToolCallSpec? = null` (nullable, valeur par défaut `null`) 

 
 
6. Dans le même fichier `AgentModels.kt`, écrivez deux fonctions qui retournent un **nouveau** `SessionContext` (sans jamais utiliser `var`, uniquement avec `.copy()`) :
    * `fun addTokens(context: SessionContext, newTokens: Int): SessionContext` : utilise `context.copy(...)` pour additionner `newTokens` à `context.consumedTokens`.
    *  `fun attachTool(context: SessionContext, toolName: String, jsonArgs: String): SessionContext` : utilise `context.copy(...)` pour assigner une nouvelle instance de `ToolCallSpec(toolName, jsonArgs)` à `activeTool`. 

 
 
7. Dans `Main.kt`, ajoutez ce bloc à la fin de votre fonction `main()` pour valider le comportement :

```kotlin
println("--- Tests Jour 2 - Tâche 1 : Data Classes ---")
val initialCtx = SessionContext(sessionId = "sess-100", agentName = "CoderBot")
val sameInitialCtx = SessionContext(sessionId = "sess-100", agentName = "CoderBot")

println("Égalité structurelle (==) : ${initialCtx == sameInitialCtx}")

val step1Ctx = addTokens(initialCtx, 250)
val step2Ctx = attachTool(step1Ctx, "read_file", """{"path": "build.gradle.kts"}""")
val step3Ctx = addTokens(step2Ctx, 150)

// Déstructuration de la data class en 4 variables distinctes :
val (id, agent, totalTokens, tool) = step3Ctx
println("Original intact : $initialCtx")
println("État final : $step3Ctx")
println("Déstructuré -> Session: $id | Agent: $agent | Tokens: $totalTokens | Outil: ${tool?.toolName}")
``` 

*(Astuce Kotlin : Les triples guillemets `"""..."""` permettent d'écrire une Raw String sans avoir besoin d'échapper les guillemets `\"` du JSON !)*

---

**✅ Protocole de Self-Validation :**
Exécutez `Main.kt`. La sortie console pour cette section doit correspondre exactement à :
```text
--- Tests Jour 2 - Tâche 1 : Data Classes ---
Égalité structurelle (==) : true
Original intact : SessionContext(sessionId=sess-100, agentName=CoderBot, consumedTokens=0, activeTool=null)
État final : SessionContext(sessionId=sess-100, agentName=CoderBot, consumedTokens=400, activeTool=ToolCallSpec(toolName=read_file, argumentsJson={"path": "build.gradle.kts"}))
Déstructuré -> Session: sess-100 | Agent: CoderBot | Tokens: 400 | Outil: read_file
```

---

## 6. Machine à États Déterministe avec `sealed interface`

**Objectif :** Modéliser le cycle de vie complet d'un agent IA à l'aide d'une `sealed interface` et écrire un moteur de rendu exhaustif sans branche `else`.

**Instructions pas-à-pas :**
1. Dans `com.cortexflow.core`, créez un fichier `AgentStateMachine.kt`. 

2. Déclarez le package `package com.cortexflow.core`. 

3. Créez une `sealed interface AgentState` contenant exactement les 5 sous-types suivants : 

```kotlin
package com.cortexflow.core

sealed interface AgentState {
    data object Idle : AgentState
    data class Thinking(val thought: String, val iteration: Int) : AgentState
    data class AwaitingToolApproval(val tool: ToolCallSpec, val riskLevel: String) : AgentState
    data class StreamingResponse(val partialText: String, val tokensGenerated: Int) : AgentState
    data class Terminated(val finalAnswer: String?, val errorReason: String? = null) : AgentState
}
``` 

4. En dessous, écrivez la fonction `formatStateBanner(state: AgentState): String` en utilisant une expression `when (state)` **exhaustive (interdiction d'utiliser `else ->`)** :
    * Pour `AgentState.Idle` -> retourner `"[STATUS: IDLE] Agent prêt."`
    *  Pour `is AgentState.Thinking` -> retourner `"[STATUS: THINKING #${state.iteration}] ${state.thought}"`
    *  Pour `is AgentState.AwaitingToolApproval` -> retourner `"[STATUS: APPROVAL_REQUIRED (${state.riskLevel})] Outil: ${state.tool.toolName} | Args: ${state.tool.argumentsJson}"`
    *  Pour `is AgentState.StreamingResponse` -> retourner `"[STATUS: STREAMING (${state.tokensGenerated} tok)] ${state.partialText}..."`
    *  Pour `is AgentState.Terminated` -> À l'intérieur de cette branche :
        *  Si `state.errorReason != null`, retourner `"[STATUS: FAILED] Erreur: ${state.errorReason}"`
        *  Sinon, retourner `"[STATUS: COMPLETED] Réponse: ${state.finalAnswer ?: "Aucune réponse"}"` 

5. Dans `Main.kt`, testez une simulation complète de transitions d'états : 

```kotlin
println("--- Tests Jour 2 - Tâche 2 : Sealed Interface ---")
val lifecycle: List<AgentState> = listOf(
    AgentState.Idle,
    AgentState.Thinking(thought = "Analyse de l'intention utilisateur", iteration = 1),
    AgentState.AwaitingToolApproval(
        tool = ToolCallSpec("execute_bash", """{"cmd": "rm -rf /tmp/cache"}"""),
        riskLevel = "HIGH"
    ),
    AgentState.StreamingResponse(partialText = "Le cache temporaire a été nettoyé", tokensGenerated = 18),
    AgentState.Terminated(finalAnswer = "Opération terminée avec succès."),
    AgentState.Terminated(finalAnswer = null, errorReason = "Timeout du serveur MCP après 30s")
)

for (state in lifecycle) {
    println(formatStateBanner(state))
}
```

---

**✅ Protocole de Self-Validation :**
Exécutez `Main.kt`. Vous devez obtenir exactement la trace suivante : 

```text
--- Tests Jour 2 - Tâche 2 : Sealed Interface ---
[STATUS: IDLE] Agent prêt.
[STATUS: THINKING #1] Analyse de l'intention utilisateur
[STATUS: APPROVAL_REQUIRED (HIGH)] Outil: execute_bash | Args: {"cmd": "rm -rf /tmp/cache"}
[STATUS: STREAMING (18 tok)] Le cache temporaire a été nettoyé...
[STATUS: COMPLETED] Réponse: Opération terminée avec succès.
[STATUS: FAILED] Erreur: Timeout du serveur MCP après 30s
```

---

## 7. Pipeline Idiomatique avec les Scope Functions (`apply`, `let`, `also`)

**Objectif :** Remplacer du code impératif verbeux par un pipeline fonctionnel fluide combinant `apply` (configuration), `?.let` (traitement conditionnel non-null) et `also` (audit/logging).

**Instructions pas-à-pas :**
1. Créez un fichier `McpRequestPipeline.kt` dans `com.cortexflow.core`. 

2. Collez la classe mutable `McpRequestEnvelope` suivante (qui simule un objet de requête issu d'un SDK Java legacy) :
```kotlin
package com.cortexflow.core

class McpRequestEnvelope {
    var endpoint: String = ""
    var method: String = "POST"
    var authHeader: String = "NONE"
    var payload: String = "{}"
    var traceId: String = "untraced"

    override fun toString(): String {
        return "Envelope[$method $endpoint | Auth=$authHeader | Trace=$traceId | Body=$payload]"
    }
}
``` 

3. Dans le même fichier, implémentez la fonction `prepareMcpEnvelope` avec la signature suivante :

```kotlin
fun prepareMcpEnvelope(
    toolName: String,
    rawApiKey: String?,
    rawPayload: String?
): McpRequestEnvelope
```

4. Implémentez le corps de `prepareMcpEnvelope` en une seule chaîne fluide :
    * Instanciez `McpRequestEnvelope()` et appelez immédiatement **`.apply { ... }`** dessus.
    *  À l'intérieur du bloc `apply` :
        * Assignez `endpoint = "/v1/tools/${toolName.lowercase()}"`
        * Assignez `traceId = "trace-${toolName.length * 42}"`
        *  Utilisez **`rawApiKey?.trim()?.takeIf { it.isNotEmpty() }?.let { validKey -> ... }`** : dans le bloc `let`, assignez `authHeader = "Bearer $validKey"`. (Si `rawApiKey` est null ou vide, `authHeader` restera donc à sa valeur par défaut `"NONE"` !).
        *  Utilisez **`rawPayload?.trim()?.takeIf { it.isNotEmpty() }?.let { validJson -> ... }`** : dans le bloc `let`, assignez `payload = validJson`.
    *  Juste après la fermeture du bloc `.apply { ... }`, chaînez avec **`.also { println("[PIPELINE AUDIT] Enveloppe prête -> $it") }`** avant de retourner le résultat. 

5. Ajoutez ces tests dans `Main.kt` : 

```kotlin
println("--- Tests Jour 2 - Tâche 3 : Scope Functions ---")
val env1 = prepareMcpEnvelope(
    toolName = "Search_Web",
    rawApiKey = "  sk-live-998877  ",
    rawPayload = """  {"query": "Kotlin 2.0"}  """
)
val env2 = prepareMcpEnvelope(
    toolName = "Ping",
    rawApiKey = "   ",
    rawPayload = null
)
println("Résultat 1 : ${env1.authHeader}")
println("Résultat 2 : ${env2.authHeader}")
```

---

**✅ Protocole de Self-Validation :**
Exécutez `Main.kt`. La sortie console doit être strictement identique à :
```text
--- Tests Jour 2 - Tâche 3 : Scope Functions ---
[PIPELINE AUDIT] Enveloppe prête -> Envelope[POST /v1/tools/search_web | Auth=Bearer sk-live-998877 | Trace=trace-420 | Body={"query": "Kotlin 2.0"}]
[PIPELINE AUDIT] Enveloppe prête -> Envelope[POST /v1/tools/ping | Auth=NONE | Trace=trace-168 | Body={}]
Résultat 1 : Bearer sk-live-998877
Résultat 2 : NONE
```

---

## 8. Quiz de validation Day 2

Quiz de validation Day 2

---

## 9. Activation du Moteur de Coroutines dans Gradle

**Objectif :** Ajouter la dépendance officielle `kotlinx-coroutines-core` à votre projet Gradle et synchroniser l'environnement.

**Parallèle Fullstack :** En Node.js, vous ajoutez un paquet dans `package.json` puis lancez `npm install`. Dans l'écosystème Kotlin/Android, vous déclarez la dépendance dans le bloc `dependencies { ... }` de `build.gradle.kts` puis cliquez sur **Sync Now** (l'icône d'éléphant Gradle).

**Instructions pas-à-pas :**
1. Ouvrez le fichier `build.gradle.kts` à la racine de votre projet `CortexFlow-Core`.
2. Dans le bloc `dependencies`, décommentez la ligne des coroutines pour obtenir exactement ceci :
```kotlin
dependencies {
    implementation("org.jetbrains.kotlinx:kotlinx-coroutines-core:1.9.0")
    testImplementation(kotlin("test"))
}
```
3. Cliquez sur le bandeau **"Sync Now"** qui apparaît en haut à droite de l'éditeur (ou cliquez sur l'icône d'éléphant avec une flèche bleue *Sync Project with Gradle Files* dans la barre d'outils).
4. Attendez quelques secondes que Gradle télécharge l'artefact depuis Maven Central.

---

**✅ Protocole de Self-Validation :**
Pour vérifier que la bibliothèque est bien active, ouvrez `Main.kt` et ajoutez en haut du fichier (sous `package com.cortexflow.core`) :
```kotlin
import kotlinx.coroutines.runBlocking
```
Si l'import n'est pas souligné en rouge, votre moteur de Coroutines est prêt !

---

## 10. Simulation d'Appel LLM *Main-Safe* (`suspend`, `delay`, `withContext`)

**Objectif :** Créer votre première fonction suspendable qui bascule son exécution sur le pool de threads `Dispatchers.IO` sans bloquer le thread appelant.

**Instructions pas-à-pas :**
1. Dans `com.cortexflow.core`, créez un nouveau fichier nommé `AsyncMcpEngine.kt`.
2. Ajoutez le package et les imports nécessaires en haut du fichier :
    ```kotlin
    package com.cortexflow.core

    import kotlinx.coroutines.Dispatchers
    import kotlinx.coroutines.async
    import kotlinx.coroutines.awaitAll
    import kotlinx.coroutines.coroutineScope
    import kotlinx.coroutines.delay
    import kotlinx.coroutines.withContext
    import kotlinx.coroutines.withTimeoutOrNull
    import kotlin.system.measureTimeMillis
    ```
3. Déclarez une `data class ToolExecutionResult` pour transporter le résultat d'un appel d'outil :
    ```kotlin
    data class ToolExecutionResult(
            val toolName: String,
            val output: String,
            val latencyMs: Long
    )
    ```
4. Écrivez la fonction suspendable `executeMcpTool` avec la signature suivante :
    ```kotlin
    suspend fun executeMcpTool(toolName: String, simulatedLatencyMs: Long): ToolExecutionResult
    ```
5. À l'intérieur de `executeMcpTool`, utilisez `return withContext(Dispatchers.IO) { ... }` pour garantir que le travail s'exécute sur le pool I/O :
   * Appelez `delay(simulatedLatencyMs)` pour simuler l'attente réseau non-bloquante.
   * Vérifiez que le thread courant est bien un worker de coroutine : `val isWorkerThread = Thread.currentThread().name.contains("DefaultDispatcher-worker")`.
   * Retournez une instance de `ToolExecutionResult` où :
     * `toolName` vaut `toolName`
     * `output` vaut `"ACK:$toolName(ioWorker=$isWorkerThread)"`
     * `latencyMs` vaut `simulatedLatencyMs`
6. Dans `Main.kt`, enveloppez la fin de votre fonction `main()` avec un bloc `runBlocking { ... }` pour tester votre fonction :
    ```kotlin
    println("--- Tests Jour 3 - Tâche 1 : Suspend & Dispatchers.IO ---")
    runBlocking {
            val result = executeMcpTool("read_local_file", 150L)
            println("Résultat : $result")
    }
    ```

---

**✅ Protocole de Self-Validation :**
Exécutez `Main.kt`. La sortie console pour cette tâche doit afficher exactement :
```text
--- Tests Jour 3 - Tâche 1 : Suspend & Dispatchers.IO ---
Résultat : ToolExecutionResult(toolName=read_local_file, output=ACK:read_local_file(ioWorker=true), latencyMs=150)
```
*(Le booléen `ioWorker=true` prouve que votre code a bien quitté le thread principal pour s'exécuter sur le pool de threads `Dispatchers.IO` !)*

---

## 11. Orchestration Parallèle d'Outils MCP (`async` & `awaitAll`)

**Objectif :** Exécuter une liste d'appels d'outils MCP simultanément en parallèle (comme `Promise.all` en JS ou `asyncio.gather` en Python) et prouver le gain de performance par rapport à une exécution séquentielle.

**Instructions pas-à-pas :**
1. Dans `AsyncMcpEngine.kt`, écrivez d'abord une version **séquentielle** (naïve) pour constater sa lenteur :
    ```kotlin
    suspend fun runToolsSequentially(tools: List<Pair<String, Long>>): List<ToolExecutionResult> {
            val results = mutableListOf<ToolExecutionResult>()
            for ((name, latency) in tools) {
                    // Chaque appel attend la fin du précédent avant de démarrer !
                    results.add(executeMcpTool(name, latency))
            }
            return results
    }
    ```
2. Maintenant, écrivez la version **parallèle** idiomatique `runToolsInParallel` en utilisant la concurrence structurée (`coroutineScope`), `.map { async { ... } }` et `.awaitAll()` :
    ```kotlin
    suspend fun runToolsInParallel(tools: List<Pair<String, Long>>): List<ToolExecutionResult> = coroutineScope {
            // 1. On transforme chaque paire (name, latency) en un Deferred<ToolExecutionResult> via async { }
            val deferredList = tools.map { (name, latency) ->
                    async {
                            executeMcpTool(name, latency)
                    }
            }
            // 2. On attend que toutes les coroutines parallèles aient terminé et on retourne la liste
            deferredList.awaitAll()
    }
    ```
3. Dans `Main.kt`, à l'intérieur du bloc `runBlocking`, comparez les deux approches avec 3 outils prenant chacun `200ms` :
    ```kotlin
    println("--- Tests Jour 3 - Tâche 2 : Séquentiel vs Parallèle ---")
    val batchTools = listOf(
            "web_search" to 200L,
            "vector_db_lookup" to 200L,
            "github_fetch_pr" to 200L
    )

    var seqOutput: List<ToolExecutionResult>
    val seqTime = measureTimeMillis {
            seqOutput = runToolsSequentially(batchTools)
    }

    var parOutput: List<ToolExecutionResult>
    val parTime = measureTimeMillis {
            parOutput = runToolsInParallel(batchTools)
    }

    println("Outils exécutés (Parallèle) : ${parOutput.map { it.toolName }}")
    println("Séquentiel >= 600ms : ${seqTime >= 600}")
    println("Parallèle < 400ms (Gain x3 validé) : ${parTime < 400}")
    println("Résultats identiques : ${seqOutput == parOutput}")
    ```
*(Note syntaxique : En Kotlin, `"web_search" to 200L` crée une instance de `Pair<String, Long>` de manière ultra-lisible !)*

---

**✅ Protocole de Self-Validation :**
Exécutez `Main.kt`. Les 3 outils de 200ms prennent ~600ms en séquentiel mais seulement ~200ms en parallèle. La sortie console doit être strictement identique à :
```text
--- Tests Jour 3 - Tâche 2 : Séquentiel vs Parallèle ---
Outils exécutés (Parallèle) : [web_search, vector_db_lookup, github_fetch_pr]
Séquentiel >= 600ms : true
Parallèle < 400ms (Gain x3 validé) : true
Résultats identiques : true
```

---

## 12. Disjoncteur (Circuit Breaker) avec `withTimeoutOrNull`

**Objectif :** Protéger le pipeline de votre agent IA contre un serveur MCP gelé en annulant automatiquement la coroutine si elle dépasse le budget temps alloué.

**Instructions pas-à-pas :**
1. Dans `AsyncMcpEngine.kt`, implémentez la fonction `executeToolWithCircuitBreaker` avec la signature suivante :
    ```kotlin
    suspend fun executeToolWithCircuitBreaker(
            toolName: String,
            simulatedLatencyMs: Long,
            timeoutBudgetMs: Long
    ): AgentState
    ```
2. Dans le corps de cette fonction :
   * Utilisez `val result: ToolExecutionResult? = withTimeoutOrNull(timeoutBudgetMs) { ... }` pour appeler `executeMcpTool(toolName, simulatedLatencyMs)`.
   * Utilisez une expression `return if (result != null) ... else ...` (ou `result?.let { ... } ?: ...`) qui renvoie un `AgentState` (la `sealed interface` que vous avez créée au Jour 2 !) :
     * Si `result` n'est pas `null`, retournez `AgentState.Terminated(finalAnswer = "Succès de ${result.toolName} en ${result.latencyMs}ms")`
     * Si `result` est `null` (le timeout a coupé la coroutine), retournez `AgentState.Terminated(finalAnswer = null, errorReason = "CIRCUIT_BREAKER: $toolName a dépassé le budget de ${timeoutBudgetMs}ms")`
3. Ajoutez ces tests dans le bloc `runBlocking` de `Main.kt` (en réutilisant votre fonction `formatStateBanner` du Jour 2) :
    ```kotlin
    println("--- Tests Jour 3 - Tâche 3 : Circuit Breaker & Timeout ---")
    val fastCallState = executeToolWithCircuitBreaker(
            toolName = "fast_cache_lookup",
            simulatedLatencyMs = 100L,
            timeoutBudgetMs = 300L
    )
    val hangingCallState = executeToolWithCircuitBreaker(
            toolName = "frozen_sql_query",
            simulatedLatencyMs = 2000L,
            timeoutBudgetMs = 300L
    )

    println(formatStateBanner(fastCallState))
    println(formatStateBanner(hangingCallState))
    ```

---

**✅ Protocole de Self-Validation :**
Exécutez `Main.kt`. Vous remarquerez que le second appel n'attend pas 2000ms : il est coupé net à 300ms par le Circuit Breaker. La sortie console doit être exactement :
```text
--- Tests Jour 3 - Tâche 3 : Circuit Breaker & Timeout ---
[STATUS: COMPLETED] Réponse: Succès de fast_cache_lookup en 100ms
[STATUS: FAILED] Erreur: CIRCUIT_BREAKER: frozen_sql_query a dépassé le budget de 300ms
```

---

## 13. Quiz validation Day 3

*(Quiz — pas de description.)*

---

## 14. Création du Projet Android "CortexPocket"

**Objectif :** Générer votre premier véritable projet Android natif avec Jetpack Compose dans Android Studio, comprendre son arborescence et afficher votre première `@Preview`.

**Instructions pas-à-pas :**
1. Ouvrez **Android Studio**. Si votre projet des Jours 1-3 est ouvert, allez dans le menu **File > New > New Project...**
2. Dans la fenêtre de sélection de template (*Phone and Tablet*), sélectionnez **`Empty Activity`** (celui qui porte le logo de Jetpack Compose) puis cliquez sur **Next**.
3. Remplissez les paramètres du projet exactement comme suit :
   * **Name :** `CortexPocket`
   * **Package name :** `com.cortexflow.pocket`
   * **Save location :** Choisissez votre dossier de travail habituel.
   * **Minimum SDK :** `API 26 ("Oreo"; Android 8.0)` (ou `API 28`, cela couvre plus de 95% des appareils mondiaux).
   * **Build configuration language :** `Kotlin DSL (build.gradle.kts)`
4. Cliquez sur **Finish** et laissez Android Studio télécharger les dépendances Android et indexer le projet (la première synchronisation Gradle peut prendre 2 à 3 minutes).
5. Une fois la synchronisation terminée, basculez la vue du panneau de gauche sur **Android** (menu déroulant en haut à gauche de l'arbre des fichiers) et ouvrez `app > kotlin+java > com.cortexflow.pocket > MainActivity.kt`.
6. En haut à droite de l'éditeur de code de `MainActivity.kt`, cliquez sur l'icône **Split** (qui affiche le code à gauche et l'aperçu graphique à droite). Cliquez sur **Build & Refresh** dans le panneau de droite si nécessaire.

---

**✅ Protocole de Self-Validation :**
1. La synchronisation Gradle se termine avec succès (*BUILD SUCCESSFUL*).
2. Dans le panneau **Split (Preview)** de `MainActivity.kt`, vous voyez s'afficher le composant par défaut généré par Android Studio contenant le texte `"Hello Android!"`.

---

## 15. Modèles de Conversation & Header de Statut de l'Agent (`Row`, `Column`, `Surface`)

**Objectif :** Réutiliser vos compétences de modélisation Kotlin (`data class`, `sealed interface`) dans un module Android et construire la barre d'en-tête réactive de votre agent IA (`AgentStatusHeader`).

**Instructions pas-à-pas :**
1. Dans le package `com.cortexflow.pocket` (au même endroit que `MainActivity.kt`), faites un clic droit > **New > Kotlin Class/File** et créez le fichier `ChatModels.kt`.
2. Collez-y les modèles immuables de notre interface de chat :
    ```kotlin
    package com.cortexflow.pocket

    enum class SenderRole {
            USER, ASSISTANT, MCP_TOOL
    }

    data class ChatMessage(
            val id: String,
            val role: SenderRole,
            val content: String,
            val timestamp: String,
            val toolName: String? = null
    )

    sealed interface UiAgentStatus {
            data object Ready : UiAgentStatus
            data class Thinking(val step: String) : UiAgentStatus
            data class CallingMcp(val serverName: String) : UiAgentStatus
    }
    ```
3. Créez maintenant un nouveau fichier Kotlin nommé `ChatComponents.kt` dans `com.cortexflow.pocket`.
4. Nous allons coder le composant `@Composable fun AgentStatusHeader` qui affiche le nom de l'agent à gauche et une pilule de statut colorée dynamiquement à droite grâce à une `Row` et une `Surface` Material 3. Écrivez ce code dans `ChatComponents.kt` :
    ```kotlin
    package com.cortexflow.pocket

    import androidx.compose.foundation.background
    import androidx.compose.foundation.layout.Arrangement
    import androidx.compose.foundation.layout.Column
    import androidx.compose.foundation.layout.Row
    import androidx.compose.foundation.layout.fillMaxWidth
    import androidx.compose.foundation.layout.padding
    import androidx.compose.foundation.shape.RoundedCornerShape
    import androidx.compose.material3.MaterialTheme
    import androidx.compose.material3.Surface
    import androidx.compose.material3.Text
    import androidx.compose.runtime.Composable
    import androidx.compose.ui.Alignment
    import androidx.compose.ui.Modifier
    import androidx.compose.ui.graphics.Color
    import androidx.compose.ui.text.font.FontFamily
    import androidx.compose.ui.text.font.FontWeight
    import androidx.compose.ui.tooling.preview.Preview
    import androidx.compose.ui.unit.dp
    import androidx.compose.ui.unit.sp

    @Composable
    fun AgentStatusHeader(
            agentName: String,
            modelName: String,
            status: UiAgentStatus,
            modifier: Modifier = Modifier
    ) {
            // Détermination déclarative du texte et de la couleur du badge selon la sealed interface
            val (badgeText, badgeColor) = when (status) {
                    UiAgentStatus.Ready -> "● READY" to Color(0xFF2E7D32)
                    is UiAgentStatus.Thinking -> "◌ ${status.step.uppercase()}" to Color(0xFFEF6C00)
                    is UiAgentStatus.CallingMcp -> "⚡ MCP: ${status.serverName}" to Color(0xFF6A1B9A)
            }

            Surface(
                    modifier = modifier.fillMaxWidth(),
                    tonalElevation = 4.dp,
                    shadowElevation = 2.dp
            ) {
                    Row(
                            modifier = Modifier
                                    .fillMaxWidth()
                                    .padding(horizontal = 16.dp, vertical = 12.dp),
                            horizontalArrangement = Arrangement.SpaceBetween,
                            verticalAlignment = Alignment.CenterVertically
                    ) {
                            // Colonne gauche : Nom de l'agent + Modèle LLM
                            Column {
                                    Text(
                                            text = agentName,
                                            style = MaterialTheme.typography.titleMedium,
                                            fontWeight = FontWeight.Bold
                                    )
                                    Text(
                                            text = modelName,
                                            style = MaterialTheme.typography.bodySmall,
                                            color = MaterialTheme.colorScheme.onSurfaceVariant,
                                            fontFamily = FontFamily.Monospace
                                    )
                            }

                            // Pilule droite : Statut temps réel de l'agent
                            Surface(
                                    color = badgeColor.copy(alpha = 0.15f),
                                    shape = RoundedCornerShape(50)
                            ) {
                                    Text(
                                            text = badgeText,
                                            color = badgeColor,
                                            fontSize = 11.sp,
                                            fontWeight = FontWeight.Bold,
                                            fontFamily = FontFamily.Monospace,
                                            modifier = Modifier.padding(horizontal = 10.dp, vertical = 4.dp)
                                    )
                            }
                    }
            }
    }

    @Preview(showBackground = true)
    @Composable
    fun AgentStatusHeaderPreview() {
            MaterialTheme {
                    Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                            AgentStatusHeader("Cortex Pocket", "claude-3-7-sonnet", UiAgentStatus.Ready)
                            AgentStatusHeader("Cortex Pocket", "claude-3-7-sonnet", UiAgentStatus.Thinking("Analyse AST"))
                            AgentStatusHeader("Cortex Pocket", "claude-3-7-sonnet", UiAgentStatus.CallingMcp("git-server"))
                    }
            }
    }
    ```
*(Bonne pratique Senior : Remarquez que `AgentStatusHeader` accepte un `modifier: Modifier = Modifier` en paramètre optionnel. En Jetpack Compose, tout composant réutilisable doit exposer ce paramètre pour permettre à son parent de le positionner).*

**✅ Protocole de Self-Validation :**
Ouvrez le mode **Split** sur `ChatComponents.kt`. La preview `AgentStatusHeaderPreview` doit afficher 3 barres d'en-tête empilées :
1. Une avec le badge vert `● READY`
2. Une avec le badge orange `◌ ANALYSE AST`
3. Une avec le badge violet `⚡ MCP: git-server`

---

## 16. Bulles de Message & Traces d'Outils MCP (`Modifier` Ordering & Alignements)

**Objectif :** Créer le composant `@Composable fun MessageBubble(message: ChatMessage)` qui adapte dynamiquement son alignement, ses couleurs et sa typographie selon que l'auteur est l'utilisateur (`USER`), l'agent (`ASSISTANT`) ou un serveur d'outils (`MCP_TOOL`).

**Instructions pas-à-pas :**
1. Toujours dans `ChatComponents.kt`, ajoutez la fonction `@Composable fun MessageBubble(message: ChatMessage, modifier: Modifier = Modifier)`.
2. Implémentez la logique de mise en page suivante :
    ```kotlin
    @Composable
    fun MessageBubble(
            message: ChatMessage,
            modifier: Modifier = Modifier
    ) {
            val isUser = message.role == SenderRole.USER
            val isTool = message.role == SenderRole.MCP_TOOL

            // Alignement horizontal : à droite pour l'utilisateur, à gauche pour l'Agent et les outils MCP
            val horizontalArrangement = if (isUser) Arrangement.End else Arrangement.Start

            // Couleur de fond de la bulle selon le rôle
            val bubbleColor = when (message.role) {
                    SenderRole.USER -> MaterialTheme.colorScheme.primary
                    SenderRole.ASSISTANT -> MaterialTheme.colorScheme.surfaceVariant
                    SenderRole.MCP_TOOL -> Color(0xFF1E1E2E) // Fond sombre type terminal pour les logs MCP
            }

            val textColor = when (message.role) {
                    SenderRole.USER -> MaterialTheme.colorScheme.onPrimary
                    SenderRole.ASSISTANT -> MaterialTheme.colorScheme.onSurfaceVariant
                    SenderRole.MCP_TOOL -> Color(0xFFA6E3A1) // Vert terminal pour la sortie MCP
            }

            Row(
                    modifier = modifier
                            .fillMaxWidth()
                            .padding(horizontal = 12.dp, vertical = 4.dp),
                    horizontalArrangement = horizontalArrangement
            ) {
                    Surface(
                            color = bubbleColor,
                            shape = RoundedCornerShape(
                                    topStart = 16.dp,
                                    topEnd = 16.dp,
                                    bottomStart = if (isUser) 16.dp else 4.dp,
                                    bottomEnd = if (isUser) 4.dp else 16.dp
                            ),
                            modifier = Modifier.fillMaxWidth(0.85f) // Occupe max 85% de la largeur de l'écran
                    ) {
                            Column(modifier = Modifier.padding(12.dp)) {
                                    // Si c'est un outil MCP, on affiche un en-tête de trace technique
                                    if (isTool && message.toolName != null) {
                                            Text(
                                                    text = "🛠️ [MCP TOOL] ${message.toolName}",
                                                    color = Color(0xFFF9E2AF),
                                                    fontSize = 11.sp,
                                                    fontWeight = FontWeight.Bold,
                                                    fontFamily = FontFamily.Monospace,
                                                    modifier = Modifier.padding(bottom = 4.dp)
                                            )
                                    }

                                    // Contenu principal du message
                                    Text(
                                            text = message.content,
                                            color = textColor,
                                            fontSize = if (isTool) 12.sp else 14.sp,
                                            fontFamily = if (isTool) FontFamily.Monospace else FontFamily.Default
                                    )

                                    // Horodatage discret en bas à droite de la bulle
                                    Text(
                                            text = message.timestamp,
                                            color = textColor.copy(alpha = 0.6f),
                                            fontSize = 10.sp,
                                            modifier = Modifier
                                                    .align(Alignment.End)
                                                    .padding(top = 4.dp)
                                    )
                            }
                    }
            }
    }
    ```
3. Ajoutez une fonction `@Preview` juste en dessous dans `ChatComponents.kt` pour tester visuellement les 3 types de bulles :
    ```kotlin
    @Preview(showBackground = true)
    @Composable
    fun MessageBubblePreview() {
            MaterialTheme {
                    Column(modifier = Modifier.padding(vertical = 8.dp)) {
                            MessageBubble(
                                    ChatMessage("1", SenderRole.USER, "Vérifie l'état du serveur Postgres.", "10:41")
                            )
                            MessageBubble(
                                    ChatMessage(
                                            id = "2",
                                            role = SenderRole.MCP_TOOL,
                                            content = """{"status": "healthy", "active_connections": 14, "latency_ms": 3}""",
                                            timestamp = "10:41",
                                            toolName = "pg_health_check"
                                    )
                            )
                            MessageBubble(
                                    ChatMessage(
                                            id = "3",
                                            role = SenderRole.ASSISTANT,
                                            content = "Le cluster PostgreSQL est opérationnel avec 14 connexions actives et une latence de 3ms.",
                                            timestamp = "10:42"
                                    )
                            )
                    }
            }
    }
    ```

---

**✅ Protocole de Self-Validation :**
Dans le panneau **Split (Preview)** de `ChatComponents.kt`, vérifiez `MessageBubblePreview` :
1. La bulle `USER` est alignée à droite sur fond bleu/violet primaire avec un coin inférieur droit plus pointu (`4.dp`).
2. La bulle `MCP_TOOL` est alignée à gauche avec un style terminal sombre (`#1E1E2E`), le titre jaune `🛠️ [MCP TOOL] pg_health_check` et le JSON en vert Monospace.
3. La bulle `ASSISTANT` est alignée à gauche avec une typographie standard lisible.

---

## 17. Assemblage de l'Écran Complet avec `Scaffold` et `LazyColumn`

**Objectif :** Assembler l'écran principal `CortexChatScreen` à l'aide du squelette Material 3 `Scaffold`, afficher la liste virtualisée des messages avec `LazyColumn`, et brancher cet écran dans `MainActivity.kt`.

**Instructions pas-à-pas :**
1. Créez un fichier `CortexChatScreen.kt` dans `com.cortexflow.pocket`.
2. Utilisez le composant `Scaffold` (qui gère automatiquement le placement de la `topBar` et les marges de sécurité de l'écran via `innerPadding`) et la `LazyColumn` pour afficher la conversation :
    ```kotlin
    package com.cortexflow.pocket

    import androidx.compose.foundation.layout.Arrangement
    import androidx.compose.foundation.layout.PaddingValues
    import androidx.compose.foundation.layout.fillMaxSize
    import androidx.compose.foundation.layout.padding
    import androidx.compose.foundation.lazy.LazyColumn
    import androidx.compose.foundation.lazy.items
    import androidx.compose.material3.MaterialTheme
    import androidx.compose.material3.Scaffold
    import androidx.compose.runtime.Composable
    import androidx.compose.ui.Modifier
    import androidx.compose.ui.tooling.preview.Preview
    import androidx.compose.ui.unit.dp

    val sampleConversation = listOf(
            ChatMessage("1", SenderRole.USER, "Analyse les erreurs récentes sur le service d'authentification.", "14:20"),
            ChatMessage(
                    id = "2",
                    role = SenderRole.MCP_TOOL,
                    content = """{"service": "auth-api", "error_rate": "0.02%", "last_incident": "none"}""",
                    timestamp = "14:20",
                    toolName = "datadog_metrics_query"
            ),
            ChatMessage(
                    id = "3",
                    role = SenderRole.ASSISTANT,
                    content = "J'ai interrogé Datadog via MCP. Le taux d'erreur sur auth-api est nominal (0.02%) et aucun incident n'est actif.",
                    timestamp = "14:21"
            ),
            ChatMessage("4", SenderRole.USER, "Peux-tu lister les 2 derniers commits sur la branche main ?", "14:22"),
            ChatMessage(
                    id = "5",
                    role = SenderRole.MCP_TOOL,
                    content = """[{"sha": "a1b2c3d", "msg": "fix: token refresh"}, {"sha": "e4f5g6h", "msg": "feat: add PKCE"}]""",
                    timestamp = "14:22",
                    toolName = "github_list_commits"
            ),
            ChatMessage(
                    id = "6",
                    role = SenderRole.ASSISTANT,
                    content = "Voici les 2 derniers commits sur main :\n• a1b2c3d : fix: token refresh\n• e4f5g6h : feat: add PKCE",
                    timestamp = "14:22"
            )
    )

    @Composable
    fun CortexChatScreen(
            messages: List<ChatMessage>,
            agentStatus: UiAgentStatus,
            modifier: Modifier = Modifier
    ) {
            Scaffold(
                    modifier = modifier.fillMaxSize(),
                    topBar = {
                            AgentStatusHeader(
                                    agentName = "Cortex Pocket",
                                    modelName = "claude-3-7-sonnet",
                                    status = agentStatus
                            )
                    }
            ) { innerPadding ->
                    LazyColumn(
                            modifier = Modifier
                                    .fillMaxSize()
                                    .padding(innerPadding),
                            contentPadding = PaddingValues(vertical = 12.dp),
                            verticalArrangement = Arrangement.spacedBy(6.dp)
                    ) {
                            items(
                                    items = messages,
                                    key = { message -> message.id } // Comme la prop 'key' en React !
                            ) { message ->
                                    MessageBubble(message = message)
                            }
                    }
            }
    }

    @Preview(showBackground = true, showSystemUi = true)
    @Composable
    fun CortexChatScreenPreview() {
            MaterialTheme {
                    CortexChatScreen(
                            messages = sampleConversation,
                            agentStatus = UiAgentStatus.Ready
                    )
            }
    }
    ```
3. Enfin, ouvrez `MainActivity.kt` et remplacez l'appel par défaut `Greeting("Android")` dans le bloc `setContent { ... }` par votre nouvel écran :
    ```kotlin
    package com.cortexflow.pocket

    import android.os.Bundle
    import androidx.activity.ComponentActivity
    import androidx.activity.compose.setContent
    import androidx.activity.enableEdgeToEdge
    import com.cortexflow.pocket.ui.theme.CortexPocketTheme

    class MainActivity : ComponentActivity() {
            override fun onCreate(savedInstanceState: Bundle?) {
                    super.onCreate(savedInstanceState)
                    enableEdgeToEdge()
                    setContent {
                            CortexPocketTheme {
                                    CortexChatScreen(
                                            messages = sampleConversation,
                                            agentStatus = UiAgentStatus.Ready
                                    )
                            }
                    }
            }
    }
    ```

---

**✅ Protocole de Self-Validation :**
1. Dans `CortexChatScreen.kt`, activez la vue **Split** : grâce à `showSystemUi = true` sur `@Preview`, vous voyez l'écran complet dans un châssis de téléphone Android avec la barre d'état en haut et les 6 bulles de conversation parfaitement espacées.
2. Lancez l'application sur l'émulateur Android (ou sur votre téléphone physique en mode Débogage USB) en cliquant sur le bouton vert **Run 'app' (▶️)** en haut d'Android Studio : l'application démarre et vous pouvez faire défiler la liste des messages de manière fluide.

---

## 18. Quiz validation Day 4

*(Quiz — pas de description.)*

---

## 19. Barre de Saisie Réactive avec State Hoisting (`PromptInputBar`)

**Objectif :** Créer le composant *Stateless* de saisie de message (`PromptInputBar`) et faire remonter son état (*State Hoisting*) dans `CortexChatScreen`.

**Instructions pas-à-pas :**
1. Ouvrez votre projet Android **`CortexPocket`** (créé au Jour 4) dans Android Studio.
2. Ouvrez `ChatComponents.kt` et ajoutez les imports suivants en haut du fichier :
```kotlin
import androidx.compose.material3.Button
import androidx.compose.material3.OutlinedTextField
```
3. Tout en bas de `ChatComponents.kt`, créez le composant *Stateless* `PromptInputBar` :
```kotlin
@Composable
fun PromptInputBar(
    inputText: String,
    isSending: Boolean,
    onInputChange: (String) -> Unit,
    onSendClick: () -> Unit,
    modifier: Modifier = Modifier
) {
    Surface(
        modifier = modifier.fillMaxWidth(),
        tonalElevation = 3.dp,
        shadowElevation = 4.dp
    ) {
        Row(
            modifier = Modifier
                .fillMaxWidth()
                .padding(horizontal = 12.dp, vertical = 8.dp),
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.spacedBy(8.dp)
        ) {
            OutlinedTextField(
                value = inputText,
                onValueChange = onInputChange,
                placeholder = { Text("Envoyer une instruction à l'agent...") },
                enabled = !isSending,
                singleLine = true,
                modifier = Modifier.weight(1f) // Prend tout l'espace horizontal restant (comme flex: 1)
            )

            Button(
                onClick = onSendClick,
                // Le bouton n'est cliquable que si le texte n'est pas vide ET qu'aucun envoi n'est en cours
                enabled = inputText.trim().isNotEmpty() && !isSending
            ) {
                Text(if (isSending) "..." else "Envoyer")
            }
        }
    }
}
```
4. Ajoutez une `@Preview` dans `ChatComponents.kt` pour vérifier votre barre de saisie :
```kotlin
@Preview(showBackground = true)
@Composable
fun PromptInputBarPreview() {
    MaterialTheme {
        Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
            PromptInputBar(inputText = "", isSending = false, onInputChange = {}, onSendClick = {})
            PromptInputBar(inputText = "Vérifie les logs", isSending = false, onInputChange = {}, onSendClick = {})
            PromptInputBar(inputText = "Envoi en cours...", isSending = true, onInputChange = {}, onSendClick = {})
        }
    }
}
```

---

**✅ Protocole de Self-Validation :**
Dans le mode **Split (Preview)** de `ChatComponents.kt`, vérifiez `PromptInputBarPreview` :
1. Sur la 1ère barre (texte vide), le bouton `"Envoyer"` est automatiquement grisé (désactivé).
2. Sur la 2ème barre (texte présent), le bouton `"Envoyer"` est actif et coloré.
3. Sur la 3ème barre (`isSending = true`), le champ de texte est verrouillé et le bouton affiche `"..."`.

---

## 20. Configuration de Ktor Client, Serialization et Permission `INTERNET`

**Objectif :** Configurer le client réseau Ktor et le plugin de sérialisation JSON dans Gradle, déclarer la permission système `INTERNET`, et coder le service d'appel réseau `AgentApiService`.

**Instructions pas-à-pas :**
1. **Ajout des dépendances Gradle :** Ouvrez le fichier `app/build.gradle.kts` (celui situé dans le module **`:app`**).
   * Tout en haut, dans le bloc `plugins { ... }`, ajoutez le plugin de sérialisation :
     ```kotlin
     id("org.jetbrains.kotlin.plugin.serialization") version "2.0.21"
     ```
     *(Astuce Gradle : Si votre Android Studio utilise déjà une version de Kotlin définie dans le catalogue du projet et affiche une erreur de version sur cette ligne, écrivez simplement `id("org.jetbrains.kotlin.plugin.serialization")` sans la partie `version "2.0.21"`).*
   * Plus bas, dans le bloc `dependencies { ... }`, ajoutez les bibliothèques Ktor et Serialization :
     ```kotlin
     implementation("io.ktor:ktor-client-core:2.3.12")
     implementation("io.ktor:ktor-client-cio:2.3.12")
     implementation("io.ktor:ktor-client-content-negotiation:2.3.12")
     implementation("io.ktor:ktor-serialization-kotlinx-json:2.3.12")
     implementation("org.jetbrains.kotlinx:kotlinx-serialization-json:1.7.3")
     ```
   * Cliquez sur **Sync Now** en haut à droite pour télécharger Ktor.
2. **Déclaration de la permission Internet :** Ouvrez `app/src/main/AndroidManifest.xml`. Juste au-dessus de la balise `<application ...>`, ajoutez :
```xml
<uses-permission android:name="android.permission.INTERNET" />
```
3. **Création du Client Réseau :** Dans le package `com.cortexflow.pocket`, créez un fichier `AgentApiService.kt` qui effectue un véritable appel HTTP `POST` vers une API REST publique de test (`jsonplaceholder.typicode.com/posts`) et désérialise la réponse JSON en `data class` :

    ```kotlin
    package com.cortexflow.pocket

    import io.ktor.client.HttpClient
    import io.ktor.client.call.body
    import io.ktor.client.engine.cio.CIO
    import io.ktor.client.plugins.contentnegotiation.ContentNegotiation
    import io.ktor.client.request.post
    import io.ktor.client.request.setBody
    import io.ktor.http.ContentType
    import io.ktor.http.contentType
    import io.ktor.serialization.kotlinx.json.json
    import kotlinx.coroutines.Dispatchers
    import kotlinx.coroutines.withContext
    import kotlinx.serialization.Serializable
    import kotlinx.serialization.json.Json

    @Serializable
    data class McpDispatchRequest(
            val title: String,
            val body: String,
            val userId: Int = 42
    )

    @Serializable
    data class McpDispatchResponse(
            val id: Int,
            val title: String,
            val body: String,
            val userId: Int
    )

    object AgentApiService {
            // Configuration du client HTTP Ktor avec négociation JSON
            private val httpClient = HttpClient(CIO) {
                    install(ContentNegotiation) {
                            json(Json {
                                    ignoreUnknownKeys = true
                                    prettyPrint = false
                            })
                    }
            }

            suspend fun dispatchPromptToRemoteMcp(userPrompt: String): Result<McpDispatchResponse> {
                    return withContext(Dispatchers.IO) {
                            try {
                                    val response: McpDispatchResponse = httpClient.post("https://jsonplaceholder.typicode.com/posts") {
                                            contentType(ContentType.Application.Json)
                                            setBody(
                                                    McpDispatchRequest(
                                                            title = "MCP_EXEC_REQUEST",
                                                            body = userPrompt
                                                    )
                                            )
                                    }.body()
                                    Result.success(response)
                            } catch (e: Exception) {
                                    Result.failure(e)
                            }
                    }
            }
    }
    ```
*(Remarquez l'utilisation du type standard Kotlin `Result<T>` qui encapsule proprement soit un succès `Result.success(...)`, soit une exception `Result.failure(...)` sans faire crasher l'application !)*

---

**✅ Protocole de Self-Validation :**
Cliquez sur **Build > Make Project** (le marteau vert en haut d'Android Studio). La compilation doit réussir à 100% sans aucune erreur sur `@Serializable` ni sur les imports `io.ktor.*`.

---

## 21. Connexion Réactive Bout-en-Bout dans `CortexChatScreen`

**Objectif :** Rendre `CortexChatScreen` 100% interactif en gérant l'état de la liste des messages, du champ de saisie et du statut de l'agent avec `remember { mutableStateOf(...) }` et `rememberCoroutineScope()`.

**Instructions pas-à-pas :**
1. Ouvrez `CortexChatScreen.kt` et remplacez son contenu par cette version réactive complète qui orchestre le cycle de vie de l'appel réseau :
    ```kotlin
    package com.cortexflow.pocket

    import androidx.compose.foundation.layout.Arrangement
    import androidx.compose.foundation.layout.PaddingValues
    import androidx.compose.foundation.layout.fillMaxSize
    import androidx.compose.foundation.layout.padding
    import androidx.compose.foundation.lazy.LazyColumn
    import androidx.compose.foundation.lazy.items
    import androidx.compose.material3.MaterialTheme
    import androidx.compose.material3.Scaffold
    import androidx.compose.runtime.Composable
    import androidx.compose.runtime.getValue
    import androidx.compose.runtime.mutableStateOf
    import androidx.compose.runtime.remember
    import androidx.compose.runtime.rememberCoroutineScope
    import androidx.compose.runtime.setValue
    import androidx.compose.ui.Modifier
    import androidx.compose.ui.tooling.preview.Preview
    import androidx.compose.ui.unit.dp
    import kotlinx.coroutines.delay
    import kotlinx.coroutines.launch

    val sampleConversation = listOf(
            ChatMessage("1", SenderRole.USER, "Analyse les erreurs récentes sur le service d'authentification.", "14:20"),
            ChatMessage(
                    id = "2",
                    role = SenderRole.MCP_TOOL,
                    content = """{"service": "auth-api", "error_rate": "0.02%", "last_incident": "none"}""",
                    timestamp = "14:20",
                    toolName = "datadog_metrics_query"
            ),
            ChatMessage(
                    id = "3",
                    role = SenderRole.ASSISTANT,
                    content = "J'ai interrogé Datadog via MCP. Le taux d'erreur sur auth-api est nominal (0.02%) et aucun incident n'est actif.",
                    timestamp = "14:21"
            )
    )

    @Composable
    fun CortexChatScreen(
            initialMessages: List<ChatMessage> = sampleConversation,
            modifier: Modifier = Modifier
    ) {
            // 1. États réactifs mémorisés à travers les recompositions
            var messages by remember { mutableStateOf(initialMessages) }
            var inputText by remember { mutableStateOf("") }
            var agentStatus by remember { mutableStateOf<UiAgentStatus>(UiAgentStatus.Ready) }

            // 2. Scope de coroutine lié au cycle de vie de l'écran Compose
            val coroutineScope = rememberCoroutineScope()

            val isBusy = agentStatus !is UiAgentStatus.Ready

            Scaffold(
                    modifier = modifier.fillMaxSize(),
                    topBar = {
                            AgentStatusHeader(
                                    agentName = "Cortex Pocket",
                                    modelName = "claude-3-7-sonnet",
                                    status = agentStatus
                            )
                    },
                    bottomBar = {
                            PromptInputBar(
                                    inputText = inputText,
                                    isSending = isBusy,
                                    onInputChange = { newText -> inputText = newText },
                                    onSendClick = {
                                            val cleanPrompt = inputText.trim()
                                            if (cleanPrompt.isEmpty()) return@PromptInputBar

                                            // Réinitialisation immédiate du champ de saisie et ajout de la bulle USER
                                            inputText = ""
                                            val userMsg = ChatMessage(
                                                    id = "usr-${System.currentTimeMillis()}",
                                                    role = SenderRole.USER,
                                                    content = cleanPrompt,
                                                    timestamp = "Now"
                                            )
                                            messages = messages + userMsg

                                            // Lancement du pipeline asynchrone réseau
                                            coroutineScope.launch {
                                                    // Étape A : Passage du header en mode Appel MCP
                                                    agentStatus = UiAgentStatus.CallingMcp("remote-rest-node")

                                                    val apiResult = AgentApiService.dispatchPromptToRemoteMcp(cleanPrompt)

                                                    apiResult.onSuccess { dto ->
                                                            // Ajout de la trace technique MCP retournée par le serveur HTTP
                                                            val mcpMsg = ChatMessage(
                                                                    id = "mcp-${System.currentTimeMillis()}",
                                                                    role = SenderRole.MCP_TOOL,
                                                                    content = """{"remote_id": ${dto.id}, "dispatched_body": "${dto.body}", "user_id": ${dto.userId}}""",
                                                                    timestamp = "Now",
                                                                    toolName = "http_post_dispatcher"
                                                            )
                                                            messages = messages + mcpMsg

                                                            // Étape B : Passage du header en mode Synthèse LLM
                                                            agentStatus = UiAgentStatus.Thinking("Synthèse LLM")
                                                            delay(500L)

                                                            val assistantMsg = ChatMessage(
                                                                    id = "ast-${System.currentTimeMillis()}",
                                                                    role = SenderRole.ASSISTANT,
                                                                    content = "Requête exécutée avec succès sur le nœud distant (Ticket #${dto.id}) pour l'instruction : \"${dto.body}\".",
                                                                    timestamp = "Now"
                                                            )
                                                            messages = messages + assistantMsg
                                                    }.onFailure { error ->
                                                            val errorMsg = ChatMessage(
                                                                    id = "err-${System.currentTimeMillis()}",
                                                                    role = SenderRole.ASSISTANT,
                                                                    content = "⚠️ Échec de connexion au serveur MCP : ${error.localizedMessage ?: "Erreur réseau inconnue"}",
                                                                    timestamp = "Now"
                                                            )
                                                            messages = messages + errorMsg
                                                    }

                                                    // Étape C : Retour à l'état Ready
                                                    agentStatus = UiAgentStatus.Ready
                                            }
                                    }
                            )
                    }
            ) { innerPadding ->
                    LazyColumn(
                            modifier = Modifier
                                    .fillMaxSize()
                                    .padding(innerPadding),
                            contentPadding = PaddingValues(vertical = 12.dp),
                            verticalArrangement = Arrangement.spacedBy(6.dp)
                    ) {
                            items(
                                    items = messages,
                                    key = { message -> message.id }
                            ) { message ->
                                    MessageBubble(message = message)
                            }
                    }
            }
    }

    @Preview(showBackground = true, showSystemUi = true)
    @Composable
    fun CortexChatScreenPreview() {
            MaterialTheme {
                    CortexChatScreen()
            }
    }
    ```

2. Dans `MainActivity.kt`, simplifiez l'appel dans `setContent` :
    ```kotlin
    setContent {
            CortexPocketTheme {
                    CortexChatScreen()
            }
    }
    ```

--- 

**✅ Protocole de Self-Validation :**
Lancez l'application sur votre **Émulateur Android** (ou appareil physique connecté en Wi-Fi/4G) via le bouton **Run 'app' (▶️)** :
1. Tapez `"Déploie le worker de staging"` dans la barre en bas de l'écran et cliquez sur **Envoyer**.
2. Votre message apparaît instantanément à droite (`USER`) et le champ texte se vide.
3. En haut à droite, la pilule de statut passe au violet **`⚡ MCP: remote-rest-node`** pendant l'appel HTTP Ktor.
4. Une bulle sombre `[MCP TOOL] http_post_dispatcher` s'affiche avec le JSON contenant `"remote_id": 101` renvoyé par l'API REST.
5. La pilule passe brièvement à l'orange **`◌ SYNTHÈSE LLM`**, puis la réponse de l'assistant s'affiche et la pilule repasse au vert **`● READY`**.

---

## 22. Quiz validation Day 5

*(Quiz — pas de description.)*

---

## 23. Manual Review — Audit Croisé Semaine 1 (`CortexFlow-Core` & `CortexPocket`)

**Objectif :** Présenter et défendre votre code de la Semaine 1 devant un pair (*Peer Reviewer*) lors d'une session de revue technique en direct.

Cette revue évalue à la fois la **rigueur de votre code Kotlin** (absence de raccourcis dangereux, respect de l'immuabilité, concurrence structurée) et le **bon fonctionnement en direct de votre application Android `CortexPocket`** sur émulateur ou appareil physique.

### 📋 Protocole de préparation (À faire AVANT le début de la revue) :
Pour que la revue soit fluide, préparez votre poste de travail avec :
1. Votre premier projet **`CortexFlow-Core`** (Jours 1 à 3) ouvert dans une fenêtre Android Studio, prêt à exécuter `Main.kt`.
2. Votre projet Android **`CortexPocket`** (Jours 4 et 5) ouvert dans une seconde fenêtre Android Studio.
3. Votre **Émulateur Android démarré** (ou votre téléphone physique connecté en USB) avec l'application `CortexPocket` compilée et lancée à l'écran.

### 🚨 Règles d'Hygiène & Red Flags (Pénalités sur le curseur de points) :
Lors de cette revue, votre évaluateur vérifiera particulièrement l'absence des **4 Red Flags architecturaux** suivants :
*   **Aucun opérateur `!!` (Not-null assertion) :** Toute valeur nullable doit être gérée proprement (`?.`, `?:`, `?.let`, Smart Cast).
*   **Aucun blocage du Thread Matériel :** Interdiction absolue d'utiliser `Thread.sleep()` (utilisez `delay()`) ou d'utiliser `runBlocking` dans le code Android de `CortexPocket`.
*   **Exhaustivité des états :** Les `when` évaluant une `sealed interface` (`AgentState`, `UiAgentStatus`) ne doivent contenir aucune branche fourre-tout `else ->`.
*   **Résilience Réseau (Main-Safe) :** Un appel réseau Ktor qui échoue (ex: téléphone en Mode Avion) ne doit **jamais** faire crasher l'application.
