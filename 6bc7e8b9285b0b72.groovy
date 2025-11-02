// Define a simple build task DSL in Groovy
class BuildTask {
    String name
    String description = ""
    List<String> dependencies = []
    Closure buildAction
    
    void name(String name) {
        this.name = name
    }
    
    void description(String description) {
        this.description = description
    }
    
    void dependsOn(String... tasks) {
        dependencies.addAll(tasks)
    }
    
    void build(Closure action) {
        buildAction = action
    }
    
    void execute() {
        println "Executing build task: $name"
        if (!dependencies.isEmpty()) {
            println "Dependencies: ${dependencies.join(', ')}"
        }
        
        if (buildAction) {
            buildAction()
        } else {
            println "No build action defined for task: $name"
        }
    }
}

// Define a DSL builder method
def buildTask(Closure closure) {
    def task = new BuildTask()
    closure.delegate = task
    closure.resolveStrategy = Closure.DELEGATE_FIRST
    closure()
    return task
}

// Example usage of the DSL
def compileTask = buildTask {
    name "compile"
    description "Compiles source code"
    dependsOn "init", "setup"
    build {
        println "Compiling source files..."
        // Simulate compilation
        println "Compilation completed successfully!"
    }
}

def testTask = buildTask {
    name "test"
    description "Runs unit tests"
    dependsOn "compile"
    build {
        println "Running unit tests..."
        // Simulate test execution
        println "All tests passed!"
    }
}

def packageTask = buildTask {
    name "package"
    description "Packages the application"
    dependsOn "test"
    build {
        println "Packaging application..."
        // Simulate packaging
        println "Application packaged successfully!"
    }
}

// Execute the tasks
println "Build tasks defined:"
println "=================="
compileTask.execute()
println ""
testTask.execute()
println ""
packageTask.execute()