# Java Servlet + JSP + web.xml Setup

(Following is my understanding, always verify official source)


## Introduction: How Things Are Connected (high level thing )
* **OS** - Has TCP, sockets from which we can communicate with the outside world
* **Servlet** - Uses TCP/sockets/HTTP to interact with requests, contains logic to handle communication
* **Tomcat** - Server that runs the servlet

## Project Setup

### Source Structure
```
project/
├── src/                    # Main logic goes here
├── buildJar.sh            # Script to create jar file
└── WebContent/            # Web application root 
    ├── index.jsp          # JSP pages (at root or in subdirectories)
    └── WEB-INF/           # Protected directory
        ├── web.xml        # Servlet mappings and routing config
        └── lib/           # Project dependencies + your app jar
```

### Web Application Root Folder


This folder has the WAR structure that Tomcat understands:
* `index.jsp` (or `jsp/index.jsp`) - JSP pages can be at root or in subdirectories
* `WEB-INF/` - Protected directory (not directly accessible from browser)
    * `web.xml` - Configuration file defining servlet mappings and how to route requests
    * `lib/` - Add all project dependencies and your app jar file (created using buildJar.sh)

## Running Tomcat (Version 9)

### 1. Download and Setup
Download Tomcat and unzip it

### 2. Deploy Application
Put your web application folder in `webapps` directory (or package as .war file)

### 3. Start Tomcat
Use `startup.sh` or `startup.bat` (based on OS) from the `bin` folder inside Tomcat

```bash
# Linux/Mac
sh bin/startup.sh

# Windows
bin\startup.bat
```

### 4. Stop Tomcat
Use `shutdown.sh` or `shutdown.bat`

```bash
# Linux/Mac
sh bin/shutdown.sh

# Windows
bin\shutdown.bat
```

## Enable Debugger (Optional)

### Start Tomcat in Debug Mode
Run this command in `tomcat/bin` folder:

```bash
sh catalina.sh jpda start
```

### Configure IntelliJ IDEA
1. Edit configuration in IntelliJ
2. Choose **Remote JVM Debug**
3. Set port to **8000** (default)

---

### Library needed
Javax-servlet-api (version 4)
Place the JAR file in WebContent/WEB-INF/lib


**Always verify from official docs when learning!**