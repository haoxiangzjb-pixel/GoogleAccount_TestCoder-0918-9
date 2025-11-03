// Groovy DSL Definition for Build Task
def buildTask = {
    println "Starting build process..."
    
    // Define task dependencies
    dependsOn 'clean', 'compile', 'test'
    
    // Configuration for the build
    configuration {
        sourceDir = 'src/main/groovy'
        outputDir = 'build/output'
        classpath = ['lib/*', 'dependencies/*']
    }
    
    // Execute build steps
    doFirst {
        println "Preparing build environment..."
        createDirectoryIfNotExists(outputDir)
    }
    
    doLast {
        println "Build completed successfully!"
        println "Output location: ${outputDir}"
    }
}

// Helper function to create directory if not exists
def createDirectoryIfNotExists(path) {
    def dir = new File(path)
    if (!dir.exists()) {
        dir.mkdirs()
        println "Created directory: ${path}"
    }
}

// Task definitions
task clean {
    doLast {
        println "Cleaning build directory..."
        delete 'build'
    }
}

task compile {
    dependsOn 'clean'
    doLast {
        println "Compiling source files..."
        // In a real build script, this would compile the actual source code
    }
}

task test {
    dependsOn 'compile'
    doLast {
        println "Running tests..."
        // In a real build script, this would execute unit tests
    }
}

task build {
    buildTask.delegate = delegate
    buildTask()
    dependsOn 'test'
}

// Execute the build task
build